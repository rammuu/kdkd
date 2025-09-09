import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  /// 라벨 표시 여부
  final bool showLabel;

  /// 라벨 텍스트 (showLabel이 true일 때 사용)
  final String? labelText;

  /// 플레이스홀더 텍스트
  final String? placeholder;

  /// onChanged 콜백
  final ValueChanged<String>? onChanged;

  const CustomTextField({super.key, this.showLabel = false, this.labelText, this.placeholder, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      height: 40,
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          label: showLabel ? Text(labelText ?? '') : null,
          hintText: placeholder,
          contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Color(0xFFD9D9D9), width: 1.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide: const BorderSide(color: Color(0xFFD9D9D9), width: 1.0),
          ),
        ),
      ),
    );
  }
}
