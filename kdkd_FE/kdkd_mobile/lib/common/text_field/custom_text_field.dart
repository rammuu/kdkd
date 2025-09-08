import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class CustomTextField extends StatelessWidget {
  /// 라벨 표시 여부
  final bool showLabel;

  /// 라벨 텍스트 (showLabel이 true일 때 사용)
  final String? labelText;

  /// 플레이스홀더 텍스트
  final String? placeholder;

  const CustomTextField({
    super.key,
    this.showLabel = false,
    this.labelText,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        labelText: showLabel ? labelText : null,
        hintText: placeholder,
        hintStyle: AppFonts.bodyMedium.copyWith(
          letterSpacing: -1.0,
          color: AppColors.grayNeutral,
        ),
        labelStyle: AppFonts.titleSmall.copyWith(
          fontSize: 16,
          letterSpacing: -1.0,
          color: AppColors.darkGray,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: AppColors.grayBorder, width: 1.0),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: AppColors.primary, width: 2.0),
        ),
      ),
    );
  }
}
