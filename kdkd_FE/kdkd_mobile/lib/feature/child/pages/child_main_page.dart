// c:\Users\SSAFY\Desktop\project\S13P21E106\kdkd_FE\kdkd_mobile\lib\feature\child\pages\child_main_page.dart

import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_half_round.dart';
import 'package:kdkd_mobile/common/card/custom_NFC_card.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ChildMainPage extends StatelessWidget {
  const ChildMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(title: '키득 페이 NFC'),
      body: Center(
        child: CustomNfcCard(
          childName: "강태욱",
          accountNumber: "123-456-7890",
          characterImagePath: "assets/images/kids_duck.png",
        ),
      ),

      // 화면 하단에 고정되는 버튼
      bottomNavigationBar: CustomButtonHalfRound(
        text: "신청하기",
        onPressed: () {},
      ),
    );
  }

  /// '내 정보' 컨테이너를 생성하는 위젯입니다.
  // Widget _buildMyInfoContainer() {
  //   return CustomContainer(
  //     // 높이를 고정하지 않고 내용에 따라 유동적으로 변하게 합니다.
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
  // Widget _buildInfoRow(String label, String value) {
  //   return Row(
  //     children: [
  //       // 라벨 부분에 고정된 너비를 주어 값들의 시작 위치를 맞춥니다.
  //       SizedBox(
  //         width: 80,
  //         child: Text(
  //           label,
  //           style: const TextStyle(
  //             fontSize: 16,
  //             fontWeight: FontWeight.w500,
  //             color: AppColors.darkGray,
  //           ),
  //         ),
  //       ),
  //       Text(value, style: const TextStyle(fontSize: 16)),
  //     ],
  //   );
  // }
}
