import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_Large.dart';
import 'package:kdkd_mobile/common/text_field/custom_input_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_loan/widgets/rate_selection_box.dart';

class ChildLoanPage extends StatefulWidget {
  const ChildLoanPage({super.key});

  @override
  State<ChildLoanPage> createState() => _ChildLoanPageState();
}

class _ChildLoanPageState extends State<ChildLoanPage> {
  DateTime _selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        useBackspace: true,
        title: "빌리기 요청",
        actionType: AppBarActionType.none,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(36.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              children: [
                Text(
                  "요청 금액",
                  style: AppFonts.headlineSmall
                      .copyWith(color: const Color(0xFF2F2F2F)),
                ),
                const SizedBox(width: 2),
                SvgPicture.asset('assets/svgs/badge-check.svg'),
              ],
            ),
            CustomInputField(
              hintText: "요청 금액 입력",
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 34),
            Row(
              children: [
                Text(
                  "사유",
                  style: AppFonts.headlineSmall
                      .copyWith(color: const Color(0xFF2F2F2F)),
                ),
                const SizedBox(width: 2),
                SvgPicture.asset('assets/svgs/badge-check.svg'),
              ],
            ),
            CustomInputField(
              hintText: "사유를 입력하세요",
              maxLines: 3, // 여러 줄 입력 가능
            ),
            const SizedBox(height: 34),
            Row(
              children: [
                Text(
                  "이자율",
                  style: AppFonts.headlineSmall
                      .copyWith(color: const Color(0xFF2F2F2F)),
                ),
                const SizedBox(width: 2),
                SvgPicture.asset('assets/svgs/badge-check.svg'),
              ],
            ),
            const SizedBox(height: 12),
            RateSelectionBox(
              rates: const ['2.0%', '3.0%', '4.0%', '5.0%'],
              onRateSelected: (index) {
                // TODO: 선택된 이자율 처리
                print('Selected rate index: $index');
              },
            ),
            const SizedBox(height: 34),
            Text(
              "이자는 왜 내는 거예요?",
              style: AppFonts.labelMedium.copyWith(color: AppColors.darkGray),
            ),
            const SizedBox(height: 8),
            Text(
              "빌려주는 동안 위험도 있고, 시간이 지나면 돈의 가치도 달라지죠.\n"
              "그래서 빌린 사람은 '돈을 사용하는 값'으로 이자를 내는 거예요.",
              style: AppFonts.bodySmall.copyWith(color: AppColors.darkGray),
            ),
            const SizedBox(height: 34),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      "만기일",
                      style: AppFonts.headlineSmall
                          .copyWith(color: AppColors.darkGray),
                    ),
                    const SizedBox(width: 8), // 텍스트와 아이콘 사이 간격
                    SvgPicture.asset('assets/svgs/badge-check.svg'), // 아이콘
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    showCupertinoModalPopup(
                      context: context,
                      builder: (BuildContext context) {
                        return Localizations.override(
                          context: context,
                          locale: const Locale('ko', 'KR'),
                          child: Builder(
                            builder: (context) {
                              return Container(
                                height: 250,
                                padding: const EdgeInsets.only(top: 6.0),
                                margin: EdgeInsets.only(
                                  bottom:
                                      MediaQuery.of(context).viewInsets.bottom,
                                ),
                                color: CupertinoColors.systemBackground
                                    .resolveFrom(context),
                                child: SafeArea(
                                  top: false,
                                  child: CupertinoDatePicker(
                                    initialDateTime: _selectedDate,
                                    mode: CupertinoDatePickerMode.date,
                                    use24hFormat: true,
                                    onDateTimeChanged: (DateTime newDate) =>
                                        setState(() => _selectedDate = newDate),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
                    child: Text(
                      DateFormat('yyyy년 MM월 dd일').format(_selectedDate),
                      style: AppFonts.titleSmall.copyWith(
                        color: AppColors.blueAccent,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24.0),
        child: CustomButtonLarge(
          text: '빌리기 요청',
          onPressed: () {
            // TODO: 빌리기 요청 로직 구현
          },
        ),
      ),
    );
  }
}
