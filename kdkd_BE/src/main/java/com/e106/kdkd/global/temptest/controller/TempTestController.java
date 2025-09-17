package com.e106.kdkd.global.temptest.controller;

import com.e106.kdkd.global.common.entity.Account;
import com.e106.kdkd.global.common.entity.User;
import com.e106.kdkd.global.exception.UserNotFoundException;
import com.e106.kdkd.global.temptest.dto.RequestTestAccountInfo;
import com.e106.kdkd.global.temptest.dto.RequestTestUserInfo;
import com.e106.kdkd.global.temptest.service.TempTestService;
import com.e106.kdkd.users.repository.UserRepository;
import io.swagger.v3.oas.annotations.Hidden;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "임시 테스트용 API 모음", description = "테스트용 API 모음")
@RestController
@RequiredArgsConstructor
@RequestMapping("/test")
@Slf4j
public class TempTestController {

    private final TempTestService tempTestService;
    private final UserRepository userRepository;

    @PostMapping("/users")
    @Operation(summary = "임시 테스트 사용자 등록 API")
    public ResponseEntity<User> createTempTestUser(
        @Valid @RequestBody RequestTestUserInfo requestTestUserInfo) {
        User user = tempTestService.createTempTestUser(requestTestUserInfo);
        return ResponseEntity.ok(user);
    }

    @PostMapping("/accounts")
    @Operation(summary = "임시 테스트 계좌 등록 API")
    public ResponseEntity<Account> registerAccount(
        @Valid @RequestBody RequestTestAccountInfo requestTestAccountInfo) {
        Account account = tempTestService.registerTempTestAccount(requestTestAccountInfo);
        return ResponseEntity.ok(account);
    }

    @PostMapping("/print")
    @Operation(summary = "엔티티 데이터 확인용 API")
    @Hidden
    public ResponseEntity<User> printEntity() {
        User user = userRepository.findById("030077c3-a1e9-4c4d-98b7-d6563ab738c4").orElseThrow(
            () -> new UserNotFoundException("없는 유저입니다."));

        return ResponseEntity.ok(user);
    }

}
