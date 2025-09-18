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
        // 드롭 박스로 자녀 이름
        const CustomTextFieldWithLabel(
          title: "자녀",
        ),
        const DottedLineSeparator(),

        // 돈이니까 100,000 형식으로 표시 그리고 마지막에 "원"
        const CustomTextFieldWithLabel(
          title: "성공 보상",
        ),
        const DottedLineSeparator(),

        // 날짜 인데
        // 날짜 직접 입력하게 하는데
        // 빈칸 안에 0000 / 00 / 00 이렇게 되어있음
        const CustomTextFieldWithLabel(
          title: "종료일",
        ),
        const DottedLineSeparator(),

        // 말 그대로 미션 이름 작성하는 곳
        const CustomTextFieldWithLabel(
          title: "미션 이름",
        ),
        const DottedLineSeparator(),

        // 다른 인풋 값보다 입력하는 창이 더 큼 height가 3줄 까지 입력 가능
        const CustomTextFieldWithLabel(
          title: "미션 설명",
        ),
      ],
    );
  }
}

class DottedLineSeparator extends StatelessWidget {
  const DottedLineSeparator({super.key});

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
