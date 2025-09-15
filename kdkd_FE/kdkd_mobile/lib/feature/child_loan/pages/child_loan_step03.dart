import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_half_round.dart';
import 'package:kdkd_mobile/common/container/custom_container.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_loan/data/mock_data.dart';
import 'package:kdkd_mobile/feature/child_loan/provider/loan_provider.dart';

class ChildLoanStep03 extends ConsumerWidget {
  const ChildLoanStep03({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loanOptions = ref.watch(loanOptionsProvider);
    final selected = ref.watch(selectedLoanOptionProvider);

    return Scaffold(
      appBar: const CustomAppBar(title: "빌리기"),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const CustomProgressBar(value: 0.75),
                  const SizedBox(height: 20),
                  Text(
                    "STEP 03",
                    style:
                        AppFonts.labelLarge.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(height: 20),
                  Text("이자율 정하기", style: AppFonts.labelLarge),
                  Text(
                    "돈을 빌려준 사람은 그 돈을 다른 데 쓰지 못해요. 대신 빌려주는 동안 위험도 있고, 시간이 지나면 돈의 가치도 달라지죠. 그래서 빌린 사람은 “돈을 사용하는 값” 으로 이자를 내는 거예요",
                    style: AppFonts.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 15),

                  // 👉 라디오 버튼 리스트
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: loanOptions.map((option) {
                      final isSelected = selected == option;

                      return GestureDetector(
                        onTap: () {
                          ref.read(selectedLoanOptionProvider.notifier).state =
                              option;
                        },
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<LoanOption>(
                              value: option,
                              groupValue: selected,
                              onChanged: (value) {
                                ref
                                    .read(selectedLoanOptionProvider.notifier)
                                    .state = value;
                              },
                              activeColor: AppColors.primary,
                            ),
                            Text(
                              "${option.rate}%",
                              style: AppFonts.labelLarge
                                  .copyWith(color: AppColors.primary),
                            ),
                            Text(
                              "${option.amount}원",
                              style: AppFonts.bodyMedium,
                            ),
                            Text(
                              option.period,
                              style: AppFonts.bodySmall,
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 80),
                  Stack(
                    children: [
                      CustomContainer(
                        height: 206,
                        width: 320,
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(SAMPLEDATA, style: AppFonts.bodySmall),
                              SizedBox(
                                height: 10,
                              ),
                              Text(SAMPLEDATA2, style: AppFonts.bodySmall),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 300,
                      ),
                      Positioned(
                        bottom: 0,
                        child: SizedBox(
                          width: 320,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/parent_duck.png",
                                height: 140,
                              ),
                              Transform.scale(
                                scaleX: -1,
                                child: Image.asset(
                                  "assets/images/kids_duck_side.png",
                                  height: 99,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomButtonHalfRound(
        text: "다음",
        onPressed: () {
          if (selected != null) {
            debugPrint("선택된 옵션: ${selected.rate}% / ${selected.period}");
            // TODO: 다음 단계 이동 or 서버 전송
          }
        },
      ),
    );
  }
}
