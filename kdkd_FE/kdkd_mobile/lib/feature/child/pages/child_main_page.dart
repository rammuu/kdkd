import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';

class ChildMainPage extends StatelessWidget {
  const ChildMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "키득키득"),
      body: Column(children: [CustomTextField()]),
    );
  }
}
