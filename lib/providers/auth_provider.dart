import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:mesook_mobile/services/auth_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  StreamSubscription<User?>? _authSubscription;

  AuthProvider({AuthService? authService})
    : _authService = authService ?? AuthService();

  AuthStatus _status = AuthStatus.initial;
  AuthStatus get status => _status;

  User? _user;
  User? get user => _user;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isBypassedSession = false;
  bool get isBypassedSession => _isBypassedSession;

  Future<void> init() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      _authSubscription = _authService.authStateChanges().listen((user) {
        debugPrint('Auth state changed: ${user?.email ?? 'null'}');
        _user = user;
        _status = user != null
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated;
        notifyListeners();
      });
    } catch (e) {
      debugPrint('Auth init failed: $e');
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }

  Future<void> signIn({required String email, required String password}) async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      await _authService.signInWithEmail(email: email, password: password);
      _errorMessage = null;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      await _authService.registerWithEmail(email: email, password: password);
      _errorMessage = null;
    } catch (e) {
      _status = AuthStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<void> signOut() async {
    if (_isBypassedSession) {
      _isBypassedSession = false;
      _user = null;
      _errorMessage = null;
      _status = AuthStatus.unauthenticated;
      notifyListeners();
      return;
    }

    await _authService.signOut();
  }

  void bypassSignIn() {
    _isBypassedSession = true;
    _user = null;
    _errorMessage = null;
    _status = AuthStatus.authenticated;
    notifyListeners();
  }
}
