import '../services/auth_service.dart';
import '../services/session_service.dart';
import 'package:flutter/material.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;
  bool loading = false;

  AuthViewModel(this._authService);

  get currentUser => _authService.currentUser;

  Future<bool> tryAutoLogin() async {
    return SessionService.isLoggedIn && _authService.currentUser != null;
  }

  Future<String?> signIn(String email, String password) async {
    try {
      loading = true;
      notifyListeners();
      final cred = await _authService.signIn(email, password);
      await SessionService.saveLogin(cred.user!.uid);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<String?> signUp(String email, String password) async {
    try {
      loading = true;
      notifyListeners();
      final cred = await _authService.signUp(email, password);
      await SessionService.saveLogin(cred.user!.uid);
      return null;
    } catch (e) {
      return e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    await SessionService.clear();
    notifyListeners();
  }
}
