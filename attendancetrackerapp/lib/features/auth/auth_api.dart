import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/models/user_model.dart';

/// DTO used internally between AuthApi and AuthProvider
class AuthResponse {
  final User user;
  final String token;

  AuthResponse({
    required this.user,
    required this.token,
  });
}

class AuthApi {
  final ApiClient _apiClient;

  AuthApi(this._apiClient);

  /// -------------------------
  /// SIGNUP
  /// -------------------------

  /// Student signup
  Future<AuthResponse> signupStudent({
    required String name,
    required String studentId,
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post('/auth/signup', {
      'role': 'STUDENT',
      'name': name,
      'studentId': studentId,
      'email': email,
      'password': password,
    });

    return AuthResponse(
      token: response['token'],
      user: User.fromJson(response['user']),
    );
  }

  /// Lecturer signup
  Future<AuthResponse> signupLecturer({
    required String name,
    required String staffId,
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post('/auth/signup', {
      'role': 'LECTURER',
      'name': name,
      'staffId': staffId,
      'email': email,
      'password': password,
    });

    return AuthResponse(
      token: response['token'],
      user: User.fromJson(response['user']),
    );
  }

  /// -------------------------
  /// LOGIN
  /// -------------------------

  Future<AuthResponse> loginWithStudentId({
    required String studentId,
    required String password,
  }) async {
    final response = await _apiClient.post('/auth/login', {
      'identifier': studentId,
      'password': password,
    });

    return AuthResponse(
      token: response['token'],
      user: User.fromJson(response['user']),
    );
  }

  Future<AuthResponse> loginWithStaffId({
    required String staffId,
    required String password,
  }) async {
    final response = await _apiClient.post('/auth/login', {
      'identifier': staffId,
      'password': password,
    });

    return AuthResponse(
      token: response['token'],
      user: User.fromJson(response['user']),
    );
  }
}
