import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

enum InputFormatType { none, phone, money }

class CustomTextFieldWithLabel extends StatefulWidget {
  const CustomTextFieldWithLabel({
    super.key,
    required this.title,
    this.value,
    this.controller,
    this.onChanged,
    this.onTap,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.autoFormat = false,
    this.maxLines = 1,
    this.suffix,
  });

  final String title;
  final String? value;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;
  final bool autoFormat;
  final int maxLines;
  final String? suffix;

  @override
  State<CustomTextFieldWithLabel> createState() =>
      _CustomTextFieldWithLabelState();
}

class _CustomTextFieldWithLabelState extends State<CustomTextFieldWithLabel> {
  late TextEditingController _internalController;
  bool _isUsingInternalController = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller == null) {
      _internalController = TextEditingController(text: widget.value);
      _isUsingInternalController = true;
    } else {
      _internalController = widget.controller!;
      _isUsingInternalController = false;
    }
  }

  @override
  void dispose() {
    if (_isUsingInternalController) {
      _internalController.dispose();
    }
    super.dispose();
  }

  InputFormatType _detectInputType(String value) {
    if (!widget.autoFormat) return InputFormatType.none;

    // 숫자만 추출
    String numbers = value.replaceAll(RegExp(r'[^0-9]'), '');

    // keyboardType이 phone이면 전화번호로 간주
    if (widget.keyboardType == TextInputType.phone) {
      return InputFormatType.phone;
    }

    // 전화번호 패턴 (10-11자리이고 0으로 시작)
    if (numbers.length >= 10 &&
        numbers.length <= 11 &&
        numbers.startsWith('0')) {
      return InputFormatType.phone;
    }

    // 돈 패턴 (4자리 이상의 숫자)
    if (numbers.length >= 4) {
      return InputFormatType.money;
    }

    return InputFormatType.none;
  }

  String _formatPhoneNumber(String value) {
    String numbers = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (numbers.length > 11) {
      numbers = numbers.substring(0, 11);
    }

    if (numbers.length <= 3) {
      return numbers;
    } else if (numbers.length <= 7) {
      return '${numbers.substring(0, 3)}-${numbers.substring(3)}';
    } else {
      return '${numbers.substring(0, 3)}-${numbers.substring(3, 7)}-${numbers.substring(7)}';
    }
  }

  String _formatMoney(String value) {
    String numbers = value.replaceAll(RegExp(r'[^0-9]'), '');

    if (numbers.isEmpty) return '';

    // 숫자를 천 단위로 구분
    int number = int.parse(numbers);
    return number.toString().replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
  }

  String _formatInput(String value) {
    if (!widget.autoFormat) return value;

    InputFormatType type = _detectInputType(value);

    switch (type) {
      case InputFormatType.phone:
        return _formatPhoneNumber(value);
      case InputFormatType.money:
        return _formatMoney(value);
      case InputFormatType.none:
        return value;
    }
  }

  void _handleTextChange(String value) {
    if (!widget.autoFormat) {
      widget.onChanged?.call(value);
      return;
    }

    String formatted = _formatInput(value);

    if (formatted != _internalController.text) {
      _internalController.value = TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: formatted.length),
      );
    }

    // 원본 숫자만 onChanged로 전달
    String numbersOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
    widget.onChanged?.call(numbersOnly);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: widget.maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          widget.title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.darkGray,
          ),
        ),
        Row(
          children: [
            CustomTextField(
              textAlign: TextAlign.end,
              value: widget.value,
              controller: _internalController,
              onChanged: _handleTextChange,
              onTap: widget.onTap,
              readOnly: widget.readOnly,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText,
              maxLines: widget.maxLines,
              height: widget.maxLines > 1 ? (widget.maxLines * 20.0 + 20) : 40,
            ),
            if (widget.suffix != null)
              Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  widget.suffix!,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.darkGray,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
