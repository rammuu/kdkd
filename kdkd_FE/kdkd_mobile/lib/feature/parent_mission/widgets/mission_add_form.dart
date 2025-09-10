import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class MissionAddForm extends StatelessWidget {
  final TextEditingController controller;

  const MissionAddForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomTextFieldWithLabel(
          title: "자녀",
        ),
        const _DottedLineSeparator(),
        const CustomTextFieldWithLabel(
          title: "미션 이름",
        ),
        const _DottedLineSeparator(),
        const CustomTextFieldWithLabel(
          title: "미션 설명",
        ),
        const _DottedLineSeparator(),
        const CustomTextFieldWithLabel(
          title: "성공 보상",
        ),
        const _DottedLineSeparator(),
        const CustomTextFieldWithLabel(
          title: "시작일",
        ),
        const _DottedLineSeparator(),
        const CustomTextFieldWithLabel(
          title: "종료일",
        ),
      ],
    );
  }
}

class _DottedLineSeparator extends StatelessWidget {
  const _DottedLineSeparator({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: CustomPaint(
        painter: _DottedLinePainter(),
        child: Container(height: 1),
      ),
    );
  }
}

class _DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.grayBorder
      ..strokeWidth = 1;
    const double dashWidth = 3;
    const double dashSpace = 3;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
