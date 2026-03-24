import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prode_app/features/auth/domain/repository/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(AuthInitial());

  Future<void> checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    final userName = prefs.getString("userName");

    if (token != null && userName != null) {
      emit(AuthAuthenticated(userName));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> login(String username, String password) async {
    try {
      emit(AuthLoading());

      final response = await repository.login(username, password);

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString("token", response.token);
      await prefs.setString("userName", response.userName);

      emit(AuthAuthenticated(response.userName));
    } catch (e) {
      emit(AuthError("Login failed"));
      emit(AuthUnauthenticated());
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    emit(AuthUnauthenticated());
  }
}
