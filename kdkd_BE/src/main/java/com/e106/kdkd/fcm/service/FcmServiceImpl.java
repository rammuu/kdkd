package com.e106.kdkd.fcm.service;

import com.e106.kdkd.fcm.dto.request.ToMultiRequest;
import com.e106.kdkd.fcm.dto.request.ToSingleRequest;
import com.e106.kdkd.fcm.dto.response.MultiFcmResponse;
import com.e106.kdkd.fcm.dto.response.SingleFcmResponse;
import com.google.firebase.messaging.AndroidConfig;
import com.google.firebase.messaging.AndroidNotification;
import com.google.firebase.messaging.BatchResponse;
import com.google.firebase.messaging.FirebaseMessaging;
import com.google.firebase.messaging.FirebaseMessagingException;
import com.google.firebase.messaging.Message;
import com.google.firebase.messaging.MulticastMessage;
import java.util.ArrayList;
import java.util.List;
import lombok.AllArgsConstructor;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
@AllArgsConstructor
@Slf4j
public class FcmServiceImpl implements FcmService {

    private final FirebaseMessaging firebaseMessaging;

    @Override
    public SingleFcmResponse sendSingleDevice(ToSingleRequest toSingleRequest)
        throws FirebaseMessagingException {
        Message message = Message.builder()
            .setToken(toSingleRequest.getRegistrationToken())
            .setAndroidConfig(AndroidConfig.builder()
                .setPriority(AndroidConfig.Priority.HIGH)
                .setNotification(AndroidNotification.builder()
                    .setChannelId("FCM Channel")
                    .setTitle(toSingleRequest.getTitle())
                    .setBody(toSingleRequest.getBody())
                    .build())
                .build())
            .build();

        String messageId = firebaseMessaging.send(message);
        return new SingleFcmResponse(messageId);
    }

    @Override
    public MultiFcmResponse sendMultipleDevices(ToMultiRequest toMultiRequest)
        throws FirebaseMessagingException {
        MulticastMessage message = MulticastMessage.builder()
            .addAllTokens(toMultiRequest.getRegistrationToken())
            .setAndroidConfig(AndroidConfig.builder()
                .setPriority(AndroidConfig.Priority.HIGH)
                .setNotification(AndroidNotification.builder()
                    .setChannelId("FCM Channel")
                    .setTitle(toMultiRequest.getTitle())
                    .setBody(toMultiRequest.getBody())
                    .build())
                .build())
            .build();

        BatchResponse response = firebaseMessaging.sendMulticast(message); // 전파
        List<String> failed = new ArrayList<>();
        if (response.getFailureCount() > 0) {
            var rs = response.getResponses();
            for (int i = 0; i < rs.size(); i++) {
                if (!rs.get(i).isSuccessful()) {
                    failed.add(toMultiRequest.getRegistrationToken().get(i));
                }
            }
        }
        String msg = String.format("%d개의 메시지가 성공적으로 전송되었습니다.", response.getSuccessCount());
        return new MultiFcmResponse(msg, failed);
    }
}
