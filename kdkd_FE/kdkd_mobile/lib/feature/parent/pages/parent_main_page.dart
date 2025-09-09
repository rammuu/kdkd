import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/button/custom_button_Large.dart';
import 'package:kdkd_mobile/common/button/custom_button_date.dart';
import 'package:kdkd_mobile/common/button/custom_button_radio.dart';
import 'package:kdkd_mobile/common/button/custom_button_round_basic.dart';
import 'package:kdkd_mobile/common/button/custom_button_square_basic.dart';
import 'package:kdkd_mobile/common/container/custom_container.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      // 스크롤이 필요할 수 있으므로 SingleChildScrollView로 감쌌습니다.
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // 세로축 가운데 정렬
          children: [
            // SizedBox로 감싸서 원하는 크기 지정
            SizedBox(
              width: 240,
              height: 40,
              child: CustomTextField(
                showLabel: true,
                placeholder: "아이디를 입력하세요",
                labelText: "아이디",
              ),
            ),
            const SizedBox(height: 16), // 위젯 사이 간격
            // 다른 크기로 재사용
            SizedBox(
              width: 300,
              height: 50,
              child: CustomTextField(placeholder: "비밀번호를 입력하세요"),
            ),
            const SizedBox(height: 16),
            SizedBox(height: 16),
            CustomButtonRoundBasic(
              text: '해지하기',
              onPressed: () {},
              width: 100,
              textStyle: AppFonts.labelLarge, // AppFonts에 정의된 스타일 사용
            ),
            CustomButtonSquareBasic(text: '성공', onPressed: () {}),
            const SizedBox(height: 16),

            CustomButtonDate(text: '4', onPressed: () {}),
            const SizedBox(height: 16),
            CustomContainer(
              width: 200,
              height: 150,
              child: Center(child: Text("커스텀 컨테이너")),
            ),
            const SizedBox(height: 16),

            // 요청하신 '내 정보' 컨테이너 예시
            // _buildMyInfoContainer(),
            CustomButtonRadio(
              options: const [
                RadioOptionData(
                  line1: '2%',
                  line2: '159,000원',
                  line3: '3개월 기준',
                ),
                RadioOptionData(line1: '직접입력'),
              ],
            ),
            const SizedBox(height: 16),
            CustomButtonLarge(text: "다음", onPressed: () {}),
          ],
        ),
      ),
    );
  }

  /// '내 정보' 컨테이너를 생성하는 위젯입니다.
  // Widget _buildMyInfoContainer() {
  //   return CustomContainer(
  // 높이를 고정하지 않고 내용에 따라 유동적으로 변하게 합니다.
  //     height: 250,
  //     child: Padding(
  //       padding: const EdgeInsets.all(20.0),
  //       child: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           const Text(
  //             "내 정보",
  //             style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
  //           ),
  //           const SizedBox(height: 24),
  //           _buildInfoRow("이름", "강태욱"),
  //           const SizedBox(height: 12),
  //           _buildInfoRow("이메일", "example@ssafy.com"),
  //           const SizedBox(height: 12),
  //           _buildInfoRow("나이", "만 28세"),
  //           const SizedBox(height: 12),
  //           _buildInfoRow("생일", "11월 1일"),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  /// 정보 라인(라벨 + 값)을 생성하는 위젯입니다.
  Widget _buildInfoRow(String label, String value) {
    return Row(
      children: [
        // 라벨 부분에 고정된 너비를 주어 값들의 시작 위치를 맞춥니다.
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: AppColors.darkGray,
            ),
          ),
        ),
        Text(value, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}
