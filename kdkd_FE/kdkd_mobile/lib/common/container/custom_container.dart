import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CustomContainer extends StatelessWidget {
  final double width;
  final double height;
  final Widget? child;
  final double? borderRadius;

  const CustomContainer({
    super.key,
    this.width = 320.0,
    this.height = 214.0,
    this.child,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(borderRadius ?? 6.0),
        boxShadow: const [
          BoxShadow(
            color: AppColors.basicShadow,
            offset: Offset(0, 6),
            blurRadius: 11.8,
          ),
        ],
      ),
      child: child,
    );
  }
}
