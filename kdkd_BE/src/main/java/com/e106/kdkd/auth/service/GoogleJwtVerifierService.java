package com.e106.kdkd.auth.service;

import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.nimbusds.jose.JWSVerifier;
import com.nimbusds.jose.crypto.RSASSAVerifier;
import com.nimbusds.jose.jwk.JWK;
import com.nimbusds.jose.jwk.JWKSet;
import com.nimbusds.jose.jwk.RSAKey;
import com.nimbusds.jwt.SignedJWT;
import java.net.URL;
import java.security.interfaces.RSAPublicKey;
import java.text.ParseException;
import java.time.Instant;
import java.util.Arrays;
import java.util.Date;
import java.util.List;
import java.util.stream.Collectors;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Slf4j
@Service
public class GoogleJwtVerifierService {

    private final List<String> allowedClientIds;
    private volatile JWKSet cachedJwkSet;
    private volatile Instant jwkFetchedAt;
    private final URL jwksUrl = new URL("https://www.googleapis.com/oauth2/v3/certs");

    public GoogleJwtVerifierService(@Value("${app.google.client-ids}") String googleClientIdsCsv)
        throws Exception {
        // CSV -> 리스트 (trim)
        this.allowedClientIds = Arrays.stream(googleClientIdsCsv.split(","))
            .map(String::trim)
            .filter(s -> !s.isEmpty())
            .collect(Collectors.toList());
        refreshJwkSet();
    }

    private synchronized void refreshJwkSet() {
        try {
            cachedJwkSet = JWKSet.load(jwksUrl);
            jwkFetchedAt = Instant.now();
            log.debug("Fetched Google JWKS, keys={}", cachedJwkSet.getKeys().size());
        } catch (Exception e) {
            log.warn("Failed to fetch Google JWKS: {}", e.getMessage());
        }
    }

    private void ensureJwkFresh() {
        if (jwkFetchedAt == null || Instant.now().isAfter(jwkFetchedAt.plusSeconds(60 * 60))) {
            refreshJwkSet();
        }
    }

    public GoogleIdToken.Payload verify(String idTokenString) throws Exception {
        if (idTokenString == null || idTokenString.isBlank()) {
            throw new IllegalArgumentException("idToken required");
        }

        SignedJWT signed;
        try {
            signed = SignedJWT.parse(idTokenString);
        } catch (ParseException e) {
            throw new IllegalArgumentException("Invalid JWT format", e);
        }

        ensureJwkFresh();

        String kid = signed.getHeader().getKeyID();
        log.debug("Verifying token kid={}", kid);

        // JWK 찾기, 시그 검증 (기존 로직 유지)
        JWK jwk = (cachedJwkSet != null) ? cachedJwkSet.getKeyByKeyId(kid) : null;
        if (jwk == null) {
            refreshJwkSet();
            jwk = (cachedJwkSet != null) ? cachedJwkSet.getKeyByKeyId(kid) : null;
            if (jwk == null) {
                throw new IllegalArgumentException("No matching JWK for kid=" + kid);
            }
        }
        if (!(jwk instanceof RSAKey)) {
            throw new IllegalArgumentException("Unexpected JWK type");
        }
        RSAPublicKey publicKey = ((RSAKey) jwk).toRSAPublicKey();
        JWSVerifier verifier = new RSASSAVerifier(publicKey);
        boolean sigOk = signed.verify(verifier);
        if (!sigOk) {
            throw new IllegalArgumentException("JWT signature verification failed");
        }

        var claims = signed.getJWTClaimsSet();

        // issuer 체크 (기존)
        String iss = claims.getIssuer();
        if (!"https://accounts.google.com".equals(iss) && !"accounts.google.com".equals(iss)) {
            throw new IllegalArgumentException("Invalid issuer: " + iss);
        }

        // audience / azp 검사 - 변경된 부분
        List<String> aud = claims.getAudience();             // 토큰의 aud 리스트
        Object azpObj = claims.getClaim("azp");             // azp (optional)
        String azp = azpObj != null ? azpObj.toString() : null;

        boolean audOk = false;
        if (aud != null) {
            for (String a : aud) {
                if (allowedClientIds.contains(a)) {
                    audOk = true;
                    break;
                }
            }
        }
        if (!audOk && azp != null && allowedClientIds.contains(azp)) {
            audOk = true;
        }

        if (!audOk) {
            log.warn("Audience mismatch. token.aud={}, token.azp={}, allowed={}", aud, azp,
                allowedClientIds);
            throw new IllegalArgumentException("Audience mismatch: " + aud);
        }

        // expiry 등 기존 체크 유지
        Date exp = claims.getExpirationTime();
        if (exp == null || exp.before(new Date(System.currentTimeMillis() - 60_000))) {
            throw new IllegalArgumentException("Token expired");
        }

        // email_verified 체크 (기존)
        Object ev = claims.getClaim("email_verified");
        boolean emailVerified = false;
        if (ev instanceof Boolean) {
            emailVerified = (Boolean) ev;
        } else if (ev instanceof String) {
            emailVerified = Boolean.parseBoolean((String) ev);
        }

        if (!emailVerified) {
            throw new IllegalArgumentException("Email not verified");
        }

        // payload 작성 (기존)
        GoogleIdToken.Payload payload = new GoogleIdToken.Payload();
        payload.setIssuer(iss);
        payload.setSubject(claims.getSubject());
        payload.setEmail((String) claims.getClaim("email"));
        payload.setEmailVerified(emailVerified);
        if (claims.getClaim("name") != null) {
            payload.set("name", claims.getClaim("name"));
        }
        return payload;
    }
}
