package com.e106.kdkd.children.service;

import com.e106.kdkd.children.dto.request.AutoDistributionRequest;
import com.e106.kdkd.children.dto.request.AutoDistributionRequestItem;
import com.e106.kdkd.children.dto.response.ChildrenRegisterResponse;
import com.e106.kdkd.users.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.core.StringRedisTemplate;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@Slf4j
public class ChildrenServiceImpl implements ChildrenService {

    private final StringRedisTemplate redisTemplate;
    private final UserRepository userRepository;

    @Override
    public ChildrenRegisterResponse registerChild(String code) {
        String parentUuid = redisTemplate.opsForValue().get(code);

        if (parentUuid == null) {
            throw new IllegalArgumentException("유효하지 않은 등록 코드입니다.");
        }

        String parentName = userRepository.findNameByUserUuid(parentUuid).getName();

        // 알림 보내는 부분 필요함

        redisTemplate.delete(code);

        return ChildrenRegisterResponse.builder()
            .parentName(parentName)
            .build();
    }

    @Override
    public void setupAutoDistribution(String childrenUuid, AutoDistributionRequest request) {
        for (AutoDistributionRequestItem item : request.getAutoDistributions()) {
            log.info("버킷 {}에 {}원 자동 분배 설정", item.getBucketUuid(), item.getSaving());
        }

        log.info("자동 분배 설정 완료");
    }
}
