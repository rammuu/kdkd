import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CollectionPatternButton extends StatelessWidget {
  const CollectionPatternButton({super.key, required this.buttonAreaHeight, required this.buttonAreaMargin});

  final double buttonAreaHeight;
  final double buttonAreaMargin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: buttonAreaHeight,
      padding: const EdgeInsets.symmetric(horizontal: 36),
      margin: EdgeInsets.only(bottom: buttonAreaMargin),
      color: AppColors.grayBG, // Match the background color
      child: ElevatedButton(
        onPressed: () {
          // TODO: Navigate to spending pattern page
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.violet,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          minimumSize: const Size(double.infinity, 54), // Full width
        ),
        child: const Text(
          '소비패턴 보러가기 ->',
          style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
