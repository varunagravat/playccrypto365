import 'package:flutter/foundation.dart';

enum AuthStatus { idle, loading, success, error }

class AuthViewModel extends ChangeNotifier {
  AuthStatus _status = AuthStatus.idle;
  String? _errorMessage;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _agreedToTerms = false;
  int _loginTabIndex = 0; // 0 = Password, 1 = OTP

  AuthStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;
  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;
  bool get agreedToTerms => _agreedToTerms;
  int get loginTabIndex => _loginTabIndex;

  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  void toggleAgreement(bool? value) {
    _agreedToTerms = value ?? false;
    notifyListeners();
  }

  void setLoginTab(int index) {
    _loginTabIndex = index;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    _status = AuthStatus.idle;
    notifyListeners();
  }

  Future<bool> login({
    required String usernameOrEmail,
    required String password,
  }) async {
    if (usernameOrEmail.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields.';
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }

    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call - Replace with actual ApiService.login()
      await Future.delayed(const Duration(seconds: 2));

      // Mock success for now
      _status = AuthStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register({
    required String phone,
    required String email,
    required String password,
  }) async {
    if (phone.isEmpty || email.isEmpty || password.isEmpty) {
      _errorMessage = 'Please fill in all fields.';
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }

    if (!_agreedToTerms) {
      _errorMessage = 'Please agree to the terms and conditions.';
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }

    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Simulate API call - Replace with actual ApiService.register()
      await Future.delayed(const Duration(seconds: 2));

      // Mock success for now
      _status = AuthStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _status = AuthStatus.error;
      notifyListeners();
      return false;
    }
  }

  void reset() {
    _status = AuthStatus.idle;
    _errorMessage = null;
    _isPasswordVisible = false;
    _isConfirmPasswordVisible = false;
    _agreedToTerms = false;
    _loginTabIndex = 0;
    notifyListeners();
  }
}
