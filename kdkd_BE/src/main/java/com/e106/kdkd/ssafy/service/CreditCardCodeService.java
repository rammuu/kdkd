package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.CardIssuerCodeItem;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import java.util.List;

public interface CreditCardCodeService {

    ResponseEnvelope<List<CardIssuerCodeItem>> inquireCardIssuerCodesList();
}
