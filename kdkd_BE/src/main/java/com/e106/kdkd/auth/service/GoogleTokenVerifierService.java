package com.e106.kdkd.auth.service;

import com.google.api.client.googleapis.auth.oauth2.GoogleIdToken;
import com.google.api.client.googleapis.auth.oauth2.GoogleIdTokenVerifier;
import com.google.api.client.http.javanet.NetHttpTransport;
import com.google.api.client.json.jackson2.JacksonFactory;
import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.Collection;
import java.util.Collections;
import java.util.List;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;

@Service
public class GoogleTokenVerifierService {

    /**
     * Google ID token 검증 서비스. - app.google.client-id (Web client ID)와 일치하는지 aud를 검증합니다. - 서명(공개키)
     * 검증과 issuer 검증도 수행합니다.
     */
    private final GoogleIdTokenVerifier verifier;
    private final List<String> allowedClientIds;

    public GoogleTokenVerifierService(@Value("${app.google.client-id}") String clientId) {
        if (clientId == null || clientId.isBlank()) {
            throw new IllegalArgumentException(
                "Google client id is not configured (app.google.client-id)");
        }
        this.allowedClientIds = Collections.singletonList(clientId);

        NetHttpTransport transport = new NetHttpTransport();
        JacksonFactory jsonFactory = JacksonFactory.getDefaultInstance();

        this.verifier = new GoogleIdTokenVerifier.Builder(transport, jsonFactory)
            .setAudience(allowedClientIds)
            .build();
    }

    /**
     * idToken 문자열을 검증하고 payload 를 반환한다.
     *
     * @param idTokenString 클라이언트가 전달한 id_token (JWT)
     * @return 검증된 GoogleIdToken.Payload
     * @throws IllegalArgumentException 입력이 잘못된 경우 (null/blank)
     * @throws GeneralSecurityException 서명/aud/issuer/expiry 검증 실패 등
     * @throws IOException              네트워크/IO 에러
     */
    public GoogleIdToken.Payload verify(String idTokenString)
        throws GeneralSecurityException, IOException {
        if (idTokenString == null || idTokenString.isBlank()) {
            throw new IllegalArgumentException("idToken is required");
        }

        // verifier.verify 는 서명/expiry/aud 기본 검증을 수행(설치된 audience 목록 기반)
        GoogleIdToken idToken = verifier.verify(idTokenString);
        if (idToken == null) {
            throw new GeneralSecurityException(
                "Invalid ID token (signature/audience/expiry check failed)");
        }

        GoogleIdToken.Payload payload = idToken.getPayload();

        // issuer 검증
        String issuer = payload.getIssuer();
        if (!"accounts.google.com".equals(issuer) && !"https://accounts.google.com".equals(
            issuer)) {
            throw new GeneralSecurityException("Invalid token issuer: " + issuer);
        }

        // audience 검사: payload.get("aud") 는 String 또는 Collection 으로 올 수 있으므로 안전하게 처리
        Object audObj = payload.get("aud");
        String azp = payload.get("azp") != null ? payload.get("azp").toString() : null;

        boolean audOk = false;

        if (audObj instanceof String) {
            audOk = allowedClientIds.contains(audObj);
        } else if (audObj instanceof Collection) {
            for (Object o : (Collection<?>) audObj) {
                if (o != null && allowedClientIds.contains(o.toString())) {
                    audOk = true;
                    break;
                }
            }
        } else if (audObj != null) {
            // fallback: 문자열 형태로 비교
            audOk = allowedClientIds.contains(audObj.toString());
        }

        // authorized party (azp) 로도 허용 체크
        if (!audOk && azp != null) {
            audOk = allowedClientIds.contains(azp);
        }

        if (!audOk) {
            throw new GeneralSecurityException("Token audience mismatch");
        }

        // 검증 통과
        return payload;
    }
}
