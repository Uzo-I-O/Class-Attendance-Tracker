import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/api/api_exception.dart';
import 'package:attendancetrackerapp/features/auth/auth_api.dart';
import 'package:attendancetrackerapp/features/auth/auth_state.dart';
import 'package:attendancetrackerapp/features/auth/auth_storage.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  // Step 1: Injected dependencies
  final AuthApi _authApi;
  final ApiClient _apiClient;
  final AuthStorage _authStorage;

  // Step 2 & 3: Private state initialized to unauthenticated
  AuthState _state = AuthState.unauthenticated();

  AuthProvider({required ApiClient apiClient, required AuthApi authApi, required AuthStorage authStorage})
      :_apiClient = apiClient,
      _authApi = authApi,
      _authStorage = authStorage;

  // Step 2: Public getter for the UI to read  
  AuthState get state => _state;

  // Method to restore session on app startup
  Future<void> restoreSession() async {
    _state = AuthState.authenticating();
    notifyListeners();
    
    try {
      final token = await _authStorage.getToken();
      if (token == null) {
        _state = AuthState.unauthenticated();
        notifyListeners();
      } else {
        _apiClient.setToken(token);

        _state = AuthState.authenticating();
      }
    } catch (e) {
      _state = AuthState.unauthenticated();
    } finally {
      notifyListeners();
    }
  }

  Future<void> signupStudent({
    required String name,
    required String studentId,
    required String email,
    required String password,
  }) async {
    await _performAuthAction(()=> _authApi.signupStudent(name: name, studentId: studentId, email: email, password: password));
  }

  Future<void> signupLecturer({
    required String name,
    required String staffId,
    required String email,
    required String password,
  }) async {
    await _performAuthAction(()=> _authApi.signupLecturer(name: name, staffId: staffId, email: email, password: password));
  }

  Future<void> loginWithStudentId({
    required String studentId,
    required String password
  }) async {
    await _performAuthAction(()=> _authApi.loginWithStudentId(studentId: studentId, password: password));
  }

  Future<void> loginWithStaffId({
    required String staffId,
    required String password
  }) async {
    await _performAuthAction(()=> _authApi.loginWithStaffId(staffId: staffId, password: password));
  }

  void logout() async {
    try {
      // 1. (Optional) Call backend logout if you implemented the blacklist
      await _authApi.logout(); 

      // 2. Clear local storage (removes the JWT from disk)
      await _authStorage.deleteToken();

      // 3. Clear the ApiClient (removes the JWT from memory/headers)
      _apiClient.clearToken();

      // 4. Update state (This triggers MainApp's build and swaps the UI to AuthScreen)
      _state = AuthState.unauthenticated();
      notifyListeners();
    } catch (e) {
      debugPrint("Logout Error: $e");
      // Even if the API call fails, we still clear local state
      _state = AuthState.unauthenticated();
      notifyListeners();
    }
  }

  Future<void> _performAuthAction(Future<AuthResponse> Function() action) async {
    // 1. Set status to authenticating
    _state = AuthState.authenticating();
    notifyListeners();

    try {
      // 2. Execute the API call
      final AuthResponse response = await action();

      // 3. Update ApiClient and State on success
      await _authStorage.saveToken(response.token);
      _apiClient.setToken(response.token);
      _state = AuthState.authenticated(response.user);
    } on ApiException catch (e) {
      // 4. Convert API error to State error
      _state = AuthState.error(e.message);
    } catch (e) {
      // Catch-all for unexpected errors (network timeout, etc.)
      _state = AuthState.error("An unexpected error occurred.");
    } finally {
      // 5. Always notify the UI to stop loading spinners
      notifyListeners();
    }
  }

}