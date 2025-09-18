import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/auth/models/auth_model.dart';
import 'package:kdkd_mobile/feature/auth/providers/sign_up_provider.dart';
import 'package:kdkd_mobile/feature/auth/repositories/auth_api.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

final authStateProvider = StateNotifierProvider<AuthController, UiState<AuthModel>>(
  (ref) => AuthController(ref),
);

class AuthController extends StateNotifier<UiState<AuthModel>> {
  final Ref ref;
  AuthController(this.ref) : super(const Idle());

  Future<void> login(SocialType provider, BuildContext context) async {
    state = const Loading();
    try {
      final repo = ref.read(authApiProvider);
      final token = await repo.login(provider);
      if (token == null) {
        state = const Failure('로그인 실패 또는 취소');
      } else {
        state = Success(token);

        // 로그인 성공 후 사용자 타입에 따라 라우팅
        if (token.isExistingUser) {
          // 기존 유저 → 메인 페이지로 (부모/자식 구분 로직 필요시 추가)
          if (context.mounted) {
            context.go(AppRoutes.parentRoot); // 또는 사용자 역할에 따라 childRoot
          }
        } else if (token.isNewUser) {
          // 신규 유저 → signupToken 저장 후 회원가입 첫 단계로
          if (token.signupToken != null) {
            ref.read(signUpProvider.notifier).setSignupToken(token.signupToken!);
          }
          if (context.mounted) {
            context.go(AppRoutes.signUpStep1);
          }
        }
      }
    } catch (e) {
      state = Failure(e);
    }
  }

  Future<void> signOut() async {
    await ref.read(authApiProvider).logout();
    state = const Idle();
  }
}
