import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Home')),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('홈'),
          ElevatedButton(
            onPressed: () {
              // 현재 스택 위에 푸시하려면 push, 화면 교체는 go
              context.push(AppRoutes.login);
              // context.go(AppRoutes.login); // ← 교체 이동
            },
            child: const Text('로그인 페이지 이동'),
          ),
        ],
      ),
    ),
  );
}
