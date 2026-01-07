import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/user.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Login with email and password
  Future<LoginResponse> login(String email, String password) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      final loginResponse = LoginResponse.fromJson(response.data);
      
      // Save token
      await _apiClient.saveToken(loginResponse.token);
      
      return loginResponse;
    } catch (e) {
      rethrow;
    }
  }

  /// Register new user
  Future<LoginResponse> register({
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.register,
        data: {
          'username': username,
          'firstName': firstName,
          'lastName': lastName,
          'email': email,
          'password': password,
        },
      );

      final loginResponse = LoginResponse.fromJson(response.data);
      
      // Save token
      await _apiClient.saveToken(loginResponse.token);
      
      return loginResponse;
    } catch (e) {
      rethrow;
    }
  }

  /// Logout - clear token
  Future<void> logout() async {
    await _apiClient.clearToken();
  }

  /// Check if user is logged in
  Future<bool> isLoggedIn() async {
    return await _apiClient.hasToken();
  }

  /// Get current token
  Future<String?> getToken() async {
    return await _apiClient.getToken();
  }
}
