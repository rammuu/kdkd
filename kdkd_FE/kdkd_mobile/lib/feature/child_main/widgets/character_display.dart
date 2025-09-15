import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_main/widgets/progress_bar.dart';

class CharacterDisplay extends StatelessWidget {
  const CharacterDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 393 / 421, // 약 0.93
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFE7E7FF),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Lv. 10",
              style: TextStyle(
                fontFamily: "Chab", // ⚠️ chab 변수가 Fonts에 정의되어 있어야 함
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              "프로 낚시꾼 키덕이",
              style: AppFonts.labelMedium,
            ),
            Image.asset(
              "assets/images/kids_duck.png",
              width: 280,
            ),
            const SizedBox(height: 8),
            const ProgressBar(progress: 0.75),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
