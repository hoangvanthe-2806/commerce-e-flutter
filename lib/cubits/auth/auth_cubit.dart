import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user.dart';
import '../../services/auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService = AuthService();
  User? _currentUser;
  
  static const String _userIdKey = 'user_id';
  static const String _userEmailKey = 'user_email';
  static const String _userNameKey = 'user_name';

  AuthCubit() : super(AuthInitial());

  User? get currentUser => _currentUser;
  int? get currentUserId => _currentUser?.id;

  /// Check authentication status on app start
  Future<void> checkAuthStatus() async {
    try {
      final isLoggedIn = await _authService.isLoggedIn();
      if (isLoggedIn) {
        // Try to restore user from local storage
        final prefs = await SharedPreferences.getInstance();
        final userId = prefs.getInt(_userIdKey);
        final email = prefs.getString(_userEmailKey);
        final name = prefs.getString(_userNameKey);
        
        if (userId != null && email != null) {
          _currentUser = User(
            id: userId,
            username: name ?? '',
            firstName: name?.split(' ').first ?? '',
            lastName: name?.split(' ').skip(1).join(' ') ?? '',
            email: email,
          );
          final token = await _authService.getToken();
          emit(AuthAuthenticated(user: _currentUser!, token: token ?? ''));
        } else {
          emit(AuthUnauthenticated());
        }
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  /// Login with email and password
  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await _authService.login(email, password);
      _currentUser = response.user;
      
      // Save user info to local storage
      await _saveUserToLocal(response.user);
      
      emit(AuthAuthenticated(user: response.user, token: response.token));
    } catch (e) {
      emit(AuthError(_getErrorMessage(e)));
    }
  }

  /// Register new user
  Future<void> register({
    required String username,
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      final response = await _authService.register(
        username: username,
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      );
      _currentUser = response.user;
      
      // Save user info to local storage
      await _saveUserToLocal(response.user);
      
      emit(AuthAuthenticated(user: response.user, token: response.token));
    } catch (e) {
      emit(AuthError(_getErrorMessage(e)));
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      await _authService.logout();
      await _clearUserFromLocal();
      _currentUser = null;
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(_getErrorMessage(e)));
    }
  }

  /// Save user to local storage
  Future<void> _saveUserToLocal(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_userIdKey, user.id);
    await prefs.setString(_userEmailKey, user.email);
    await prefs.setString(_userNameKey, user.fullName);
  }

  /// Clear user from local storage
  Future<void> _clearUserFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userIdKey);
    await prefs.remove(_userEmailKey);
    await prefs.remove(_userNameKey);
  }

  /// Get user-friendly error message
  String _getErrorMessage(dynamic error) {
    if (error.toString().contains('401')) {
      return 'Email hoặc mật khẩu không đúng';
    } else if (error.toString().contains('409')) {
      return 'Email đã được sử dụng';
    } else if (error.toString().contains('SocketException') ||
               error.toString().contains('Connection')) {
      return 'Không thể kết nối đến server';
    }
    return 'Đã có lỗi xảy ra. Vui lòng thử lại.';
  }
}
