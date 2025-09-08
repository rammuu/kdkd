import 'package:flutter/material.dart';

class ChildMainPage extends StatelessWidget {
  const ChildMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Child Main Page")),
      body: Column(children: [Text("Child Main Page")]),
    );
  }
}
