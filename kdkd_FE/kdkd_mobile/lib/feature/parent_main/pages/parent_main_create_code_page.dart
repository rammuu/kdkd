import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ParentMainCreateCodePage extends StatelessWidget {
  const ParentMainCreateCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "자녀등록", useBackspace: true),
      body: Padding(
        padding: const EdgeInsets.all(36.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("부모 코드", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
              SizedBox(height: 36),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: 'AIFUQHWNFKQDQ'));
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("복사되었습니다!")));
                },
                child: Container(
                  height: 40,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    border: Border.all(color: AppColors.grayBorder),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(width: 24),
                        Text(
                          'AIFUQHWNFKQDQ',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: -1.5),
                          textAlign: TextAlign.center,
                        ),
                        SvgPicture.asset('assets/svgs/copy.svg', width: 24, height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 60),
              Text(
                "자녀 앱에서 부모 코드를 입력하시면\n자동으로 연동됩니다.",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, letterSpacing: -1.5),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
