import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'package:logger/logger.dart';

import 'package:mesook_mobile/services/auth_service.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  StreamSubscription<User?>? _authSubscription;

  AuthProvider({AuthService? authService}) : _authService = authService ?? AuthService();

  AuthStatus _status = AuthStatus.initial;
  AuthStatus get status => _status;

  User? _user;
  User? get user => _user;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> init() async {
    _status = AuthStatus.loading;
    notifyListeners();

    try {
      _authSubscription = _authService.authStateChanges().listen((user) {
        print('Auth state changed: ${user?.email ?? 'null'}');
        _user = user;
        _status = user != null ? AuthStatus.authenticated : AuthStatus.unauthenticated;
        notifyListeners();
      });
    } catch (e) {
      print('Auth init failed: $e');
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

  Future<void> register({required String email, required String password}) async {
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
    await _authService.signOut();
  }
}
