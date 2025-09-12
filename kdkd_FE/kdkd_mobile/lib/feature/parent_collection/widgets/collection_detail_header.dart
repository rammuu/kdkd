import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/button/custom_button_round_basic.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CollectionDetailHeader extends StatelessWidget {
  final Map<String, dynamic> collectionItem;
  final VoidCallback? onPressCancel;
  const CollectionDetailHeader({super.key, required this.collectionItem, this.onPressCancel});

  @override
  Widget build(BuildContext context) {
    final name = collectionItem['name'] as String;
    final price = collectionItem['price'] as int;
    final saved = collectionItem['saved'] as int;
    final image = collectionItem['image'] as String;
    final endDate = collectionItem['endDate'] as DateTime;
    final progress = saved / price;
    final remaining = price - saved;

    return Column(
      children: [
        // 상품 - 배경 primary
        Container(
          height: 176,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 36),
          color: AppColors.primary,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 44.43,
                              height: 18.88,
                              decoration: BoxDecoration(
                                color: AppColors.violet,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Center(
                                child: Text(
                                  'D-7',
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '목표금액 $price원 까지',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                letterSpacing: -.5,
                              ),
                            ),
                            Text(
                              '$remaining 원 남았어요!',
                              style: const TextStyle(
                                color: AppColors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                letterSpacing: -.5,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Image.asset(image, width: 90, height: 90),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                "25%",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w300, color: AppColors.white),
              ),
              CustomProgressBar(value: .25),
            ],
          ),
        ),
        SizedBox(
          height: 13,
        ),
        // 총금액, 만기일 - 배경 white
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '총 금액',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -.5,
                    ),
                  ),
                  Text(
                    '$price원',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -.5,
                    ),
                  ),
                ],
              ),
              SizedBox(
                width: double.infinity,
                child: CustomButtonRoundBasic(
                  color: AppColors.mint,
                  text: '추가입금',
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '만기일 ${DateFormat('yyyy.MM.dd').format(endDate)}',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -.5,
                    ),
                  ),
                  CustomButtonRoundBasic(
                    onPressed: onPressCancel,
                    text: '해지',
                    width: 67,
                    height: 27,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
