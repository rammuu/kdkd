package com.e106.kdkd.fcm.service;

import com.e106.kdkd.fcm.dto.request.ToMultiRequest;
import com.e106.kdkd.fcm.dto.request.ToSingleRequest;
import com.e106.kdkd.fcm.dto.response.MultiFcmResponse;
import com.e106.kdkd.fcm.dto.response.SingleFcmResponse;
import com.google.firebase.messaging.FirebaseMessagingException;


public interface FcmService {

    SingleFcmResponse sendSingleDevice(ToSingleRequest toSingleRequest)
        throws FirebaseMessagingException;

    MultiFcmResponse sendMultipleDevices(ToMultiRequest toMultiRequest)
        throws FirebaseMessagingException;
}
