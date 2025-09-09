package com.e106.kdkd.global.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    @Bean
    SecurityFilterChain securityFilterChain(HttpSecurity http) throws Exception {
        http
                .csrf(csrf -> csrf.disable())
                .authorizeHttpRequests(auth -> auth
                        .requestMatchers(
                                "/swagger-ui/**",
                                "/v3/api-docs/**",
                                "/swagger-ui.html",
                                "/api/ssafy/**"          // ← Swagger로 테스트할 프록시 API 오픈
                        ).permitAll()
                        .anyRequest().permitAll()    // ← 개발 동안 전부 오픈 (운영에서 변경)
                )
                .httpBasic(basic -> basic.disable())   // ← 기본 인증 팝업 비활성화
                .formLogin(form -> form.disable());    // ← 폼 로그인 비활성화

        return http.build();
    }
}
