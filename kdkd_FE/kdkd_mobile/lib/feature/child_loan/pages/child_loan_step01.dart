import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_half_round.dart';
import 'package:kdkd_mobile/common/container/custom_container.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class ChildLoanStep01 extends StatelessWidget {
  const ChildLoanStep01({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: "빌리기",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  const CustomProgressBar(
                    value: 0.25,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "STEP 01",
                    style:
                        AppFonts.labelLarge.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "금액과 사유 작성하기",
                    style: AppFonts.labelLarge,
                  ),
                  Text(
                    "희망하는 빌리기의 금액과\n이러한 금액을 빌리는 이유를 작성해보세요",
                    style: AppFonts.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 113,
                  ),
                  CustomContainer(
                    height: 135,
                    width: 320,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18.0),
                      child: Column(
                        children: [
                          Text(
                            "희망하는 빌리기 금액",
                            style: AppFonts.titleSmall,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          CustomTextField(
                            placeholder: "100,000원",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 11,
                  ),
                  CustomContainer(
                    height: 232,
                    width: 320,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 18.0),
                      child: Column(
                        children: [
                          Text(
                            "빌리기가 필요한 이유",
                            style: AppFonts.titleSmall,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          CustomTextField(
                            placeholder:
                                "ex) 엄마 아빠, 요즘 친구들이랑 밖에서 활동하는 일도 많고, 학원이나 스터디카페 갈 때 교통비랑 간단한 식비가 많이 들어요. 동아리 활동이나 필요한 물건도 제 용돈으로 해결하고 싶은데 지금은 조금 모자라요.",
                            maxLines: 6,
                            height: 156,
                            width: 240,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomButtonHalfRound(
        text: "등록",
        onPressed: () {},
      ),
    );
  }
}
