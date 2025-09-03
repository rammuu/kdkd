import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

ThemeData buildAppTheme() {
  final base = ThemeData(useMaterial3: true);
  return base.copyWith(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  );
}
