import 'package:flutter/material.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2, // 텍스트 영역 비율
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "아기오리가 스스로\n물고기를 척척 잡는 그날까지!",
                    style: TextStyle(
                      fontFamily: "Pretendard",
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -0.5,
                      height: 1.2,
                    ),
                  ),
                  Text(
                    "키득키득",
                    style: TextStyle(
                      fontFamily: "Chab",
                      fontSize: 54,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3, // 이미지 영역 비율
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Image.asset("assets/images/splash_ref.png"),
                  const SizedBox(height: 49),
                ],
              ),
            ),
          ],
        ),
      ),
      backgroundColor: Color(0xFF9B6BFF),
    );
  }
}
