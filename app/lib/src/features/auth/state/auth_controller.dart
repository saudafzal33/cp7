import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/core_providers.dart';
import '../data/auth_api.dart';

class AuthState {
  final bool loading;
  final String? error;
  final bool loggedIn;
  const AuthState({this.loading = false, this.error, this.loggedIn = false});

  AuthState copyWith({bool? loading, String? error, bool? loggedIn}) =>
      AuthState(loading: loading ?? this.loading, error: error, loggedIn: loggedIn ?? this.loggedIn);
}

final authControllerProvider = StateNotifierProvider<AuthController, AuthState>((ref) => AuthController(ref));

class AuthController extends StateNotifier<AuthState> {
  final Ref ref;
  AuthController(this.ref) : super(const AuthState());

  Future<void> signup(String email, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final http = await ref.read(httpClientProvider.future);
      final api = AuthApi(http.dio);
      final token = await api.signup(email: email, password: password);
      await ref.read(tokenStoreProvider).write(token);
      state = state.copyWith(loading: false, loggedIn: true);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final http = await ref.read(httpClientProvider.future);
      final api = AuthApi(http.dio);
      final token = await api.login(email: email, password: password);
      await ref.read(tokenStoreProvider).write(token);
      state = state.copyWith(loading: false, loggedIn: true);
    } catch (e) {
      state = state.copyWith(loading: false, error: e.toString());
    }
  }

  Future<void> logout() async {
    await ref.read(tokenStoreProvider).clear();
    state = const AuthState();
  }
}
