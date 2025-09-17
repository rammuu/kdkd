import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/auth/models/auth_model.dart';
import 'package:kdkd_mobile/feature/auth/repositories/auth_api.dart';

final authStateProvider = StateNotifierProvider<AuthController, UiState<AuthModel>>(
  (ref) => AuthController(ref),
);

class AuthController extends StateNotifier<UiState<AuthModel>> {
  final Ref ref;
  AuthController(this.ref) : super(const Idle());

  Future<void> login(SocialType provider) async {
    state = const Loading();
    try {
      final repo = ref.read(authApiProvider);
      final token = await repo.login(provider);
      if (token == null) {
        state = const Failure('로그인 실패 또는 취소');
      } else {
        state = Success(token);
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
