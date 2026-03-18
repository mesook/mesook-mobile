import 'package:firebase_auth/firebase_auth.dart';

/// A small wrapper around `FirebaseAuth` to keep our app code testable and
/// encapsulate authentication behavior.
class AuthService {
  final FirebaseAuth? _auth;

  AuthService({FirebaseAuth? firebaseAuth}) : _auth = firebaseAuth;

  Stream<User?> authStateChanges() => _auth?.authStateChanges() ?? Stream.value(null);

  User? get currentUser => _auth?.currentUser;

  Future<User?> signInWithEmail({required String email, required String password}) async {
    if (_auth == null) throw Exception('Firebase not initialized');
    final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    return credential.user;
  }

  Future<User?> registerWithEmail({required String email, required String password}) async {
    if (_auth == null) throw Exception('Firebase not initialized');
    final credential = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    return credential.user;
  }

  Future<void> signOut() async {
    await _auth?.signOut();
  }
}
