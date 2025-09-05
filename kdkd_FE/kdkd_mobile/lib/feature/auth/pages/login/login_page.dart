// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:kdkd_mobile/common/state/ui_state.dart';
// import 'package:kdkd_mobile/feature/auth/providers/auth_provider.dart';

// import '../../data/auth_models.dart';
// import 'login_widgets.dart';

// class LoginPage extends ConsumerWidget {
//   const LoginPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final s = ref.watch(authStateProvider);
//     final c = ref.read(authStateProvider.notifier);

//     final body = s.when(
//       idle: () => LoginForm(onSubmit: c.signIn),
//       loading: () => const Center(child: CircularProgressIndicator()),
//       refreshing: (prev) => Stack(
//         children: [
//           Center(child: Text('이전 토큰 유지 중: ${prev.accessToken}')),
//           const Align(
//             alignment: Alignment.topCenter,
//             child: Padding(
//               padding: EdgeInsets.all(8),
//               child: CircularProgressIndicator(strokeWidth: 2),
//             ),
//           ),
//         ],
//       ),
//       success: (AuthToken token, _, __) =>
//           Center(child: Text('로그인 성공: ${token.accessToken}')),
//       failure: (e, _, __) => Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text('오류: $e'),
//           const SizedBox(height: 12),
//           LoginForm(onSubmit: c.signIn),
//         ],
//       ),
//     );

//     return Scaffold(
//       appBar: AppBar(title: const Text('Login')),
//       body: Padding(padding: const EdgeInsets.all(16), child: body),
//     );
//   }
// }

import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF9B6BFF),
      body: const Column(
        children: [
          SizedBox(height: 100),
          Text(
            "아기오리가 스스로\n물고기를 척척 잡는 그날까지!",
            style: TextStyle(
              fontFamily: "Pretendard",
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "키득키득",
            style: TextStyle(
              fontFamily: "Chop",
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
