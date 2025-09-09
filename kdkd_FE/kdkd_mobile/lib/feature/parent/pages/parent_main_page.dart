import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  void _openBottomSheet(BuildContext context) {
    CustomBottomModal.show(
      context: context,
      confirmText: "등록",
      child: const Text("내용입니다"),
      onConfirm: () => debugPrint("Bottom Confirm"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () => _openBottomSheet(context),
            child: const Text("바텀 모달 열기"),
          ),
        ],
      ),
    );
  }
}
