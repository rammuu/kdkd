package com.e106.kdkd.account.repository.custom;

import com.e106.kdkd.global.common.entity.AccountItem;
import java.time.LocalDate;
import java.util.List;

public interface CustomAccountItemRepository {

    List<AccountItem> findAllByAccountSeqAndDate(Long accountSeq, LocalDate date);
}
