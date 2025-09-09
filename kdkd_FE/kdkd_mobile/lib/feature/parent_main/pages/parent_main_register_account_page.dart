import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';

class ParentMainRegisterAccountPage extends StatelessWidget {
  const ParentMainRegisterAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(isLogo: false, title: '내 계좌 등록'),
      body: const Center(child: Text('계좌 등록 페이지')),
    );
  }
}
