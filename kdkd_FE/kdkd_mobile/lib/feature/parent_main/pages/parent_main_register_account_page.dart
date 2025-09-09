import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ParentMainRegisterAccountPage extends StatelessWidget {
  const ParentMainRegisterAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(isLogo: false, title: '내 계좌 등록', useBackspace: true),
      body: Column(
        children: [
          _RenderCard(),
          _RenderInput(title: "은행"),

          _RenderInput(title: "계좌번호"),

          _RenderInput(title: "비밀번호"),
          ElevatedButton(onPressed: () {}, child: Text("등록")),
        ],
      ),
    );
  }
}

class _RenderCard extends StatelessWidget {
  const _RenderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, left: 36, right: 36),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          decoration: BoxDecoration(color: AppColors.violet, borderRadius: BorderRadius.circular(16)),
          // ! Add Button 추가
          child: Center(),
        ),
      ),
    );
  }
}

class _RenderInput extends StatelessWidget {
  const _RenderInput({super.key, required this.title, this.onChanged});

  final String title;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 36, right: 36),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.darkGray),
          ),
          CustomTextField(),
        ],
      ),
    );
  }
}
