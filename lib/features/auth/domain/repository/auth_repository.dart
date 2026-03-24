import 'package:prode_app/core/api/api_client.dart';
import 'package:prode_app/features/auth/domain/login_response.dart';

class AuthRepository {
  final ApiClient api;

  AuthRepository(this.api);

  Future<LoginResponse> login(String username, String password) async {
    final response = await api.post("/login", {
      "username": username,
      "password": password,
    });

    return LoginResponse.fromJson(response);
  }
}
