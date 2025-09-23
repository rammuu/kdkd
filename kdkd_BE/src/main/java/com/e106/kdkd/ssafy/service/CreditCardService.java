package com.e106.kdkd.ssafy.service;

import com.e106.kdkd.ssafy.dto.CardIssuerCodeItem;
import com.e106.kdkd.ssafy.dto.ResponseEnvelope;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardProductRec;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardProductRequest;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRec;
import com.e106.kdkd.ssafy.dto.card.CreateCreditCardRequest;
import com.e106.kdkd.ssafy.dto.card.SignUpCreditCardRec;
import java.util.List;

public interface CreditCardService {

    ResponseEnvelope<List<CardIssuerCodeItem>> inquireCardIssuerCodesList();

    ResponseEnvelope<CreateCreditCardProductRec> createCreditCardProduct(
        CreateCreditCardProductRequest request);

    ResponseEnvelope<List<CreateCreditCardProductRec>> inquireCreditCardList(); // userKey 불필요

    ResponseEnvelope<CreateCreditCardRec> createCreditCard(CreateCreditCardRequest request, String userUuid);

    ResponseEnvelope<List<SignUpCreditCardRec>> inquireSignUpCreditCardList(String userUuid);
}
