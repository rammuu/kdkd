import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/state/ui_state.dart';
import '../data/auth_models.dart';
import '../data/auth_repository.dart';

final authStateProvider =
    StateNotifierProvider<AuthController, UiState<AuthToken>>(
      (ref) => AuthController(ref),
    );

class AuthController extends StateNotifier<UiState<AuthToken>> {
  final Ref ref;
  AuthController(this.ref) : super(const Idle());

  Future<void> signIn(String email, String pw) async {
    state = const Loading();
    try {
      final repo = ref.read(authRepositoryProvider);
      final token = await repo.login(email, pw);
      state = Success(token);
    } catch (e, st) {
      state = Failure(e, st);
    }
  }

  Future<void> signOut() async {
    await ref.read(authRepositoryProvider).logout();
    state = const Idle();
  }
}
