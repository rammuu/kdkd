import 'package:flutter/material.dart';

class CustomButtonBasic extends StatelessWidget {
  const CustomButtonBasic({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () => {}, child: Text("data"));
  }
}
