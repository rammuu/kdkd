// c:\Users\SSAFY\Desktop\project\S13P21E106\kdkd_FE\kdkd_mobile\lib\feature\child\pages\child_main_page.dart

import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';

class ChildMainPage extends StatelessWidget {
  const ChildMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "키득키득", isLogo: true),
      body: Center(
        // 가운데 정렬을 위해 Center 추가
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
          ],
        ),
      ),
    );
  }
}
