import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class SignUpStep2Page extends StatefulWidget {
  const SignUpStep2Page({super.key});

  @override
  State<SignUpStep2Page> createState() => _SignUpStep2PageState();
}

class _SignUpStep2PageState extends State<SignUpStep2Page> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  DateTime? _birthDate;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _birthDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final assetPath = 'assets/svgs/parent_avatar.svg';

    return Scaffold(
      appBar: CustomAppBar(
        title: '회원가입',
        useBackspace: true,
        actionType: AppBarActionType.none,
      ),
      body: Padding(
        padding: const EdgeInsets.all(36),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomProgressBar(value: 1),
                    const SizedBox(height: 24),
                    Center(
                      child: SvgPicture.asset(assetPath, width: 80, height: 80),
                    ),
                    const SizedBox(height: 24),
                    CustomTextFieldWithLabel(
                      title: "이름",
                      onChanged: (val) => _nameController.text = val,
                    ),
                    const SizedBox(height: 16),
                    CustomTextFieldWithLabel(
                      title: "전화번호",
                      onChanged: (val) => _phoneController.text = val,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: _pickDate,
                      child: CustomTextFieldWithLabel(
                        title: "생년월일",
                        value: _birthDate == null
                            ? "날짜를 선택해주세요"
                            : "${_birthDate!.year}년 ${_birthDate!.month}월 ${_birthDate!.day}일",
                        readOnly: true,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 👇 하단 고정 버튼
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  print("다음 버튼 클릭됨");
                  context.go(AppRoutes.signUpStep3);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.violet,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "다음 →",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
