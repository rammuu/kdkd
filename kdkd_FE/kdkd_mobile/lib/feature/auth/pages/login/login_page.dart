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
import 'package:flutter_svg/flutter_svg.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF9B6BFF),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                    fontFamily: "Chab",
                    color: Colors.white,
                    fontSize: 54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 178),
          Container(
            width: 335,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/google.svg',
                  width: 24,
                  height: 24,
                ),
                SizedBox(width: 8),
                Text(
                  "구글로 시작하기",
                  style: TextStyle(
                    fontFamily: "Pretendard",
                    color: Color(0xFF191919),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Container(
            width: 335,
            height: 52,

            decoration: BoxDecoration(
              color: Color(0xffFFE812),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/svgs/kakao.svg',
                  width: 24,
                  height: 24,
                ),
                SizedBox(width: 8),
                Text(
                  "카카오로 시작하기",
                  style: TextStyle(
                    fontFamily: "Pretendard",
                    color: Color(0xFF191919),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 158),
        ],
      ),
    );
  }
}
