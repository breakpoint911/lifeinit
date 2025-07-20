import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;

// This class is responsible for making the actual calls to Firebase Auth.
// It correctly uses the firebase_auth User object.
abstract class AuthRemoteDataSource {
  Stream<firebase_auth.User?> get user;
  Future<firebase_auth.User?> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<firebase_auth.User?> registerWithEmailAndPassword(
    String email,
    String password,
  );
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final firebase_auth.FirebaseAuth _firebaseAuth;

  AuthRemoteDataSourceImpl(this._firebaseAuth);

  @override
  Stream<firebase_auth.User?> get user => _firebaseAuth.authStateChanges();

  @override
  Future<firebase_auth.User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  @override
  Future<firebase_auth.User?> registerWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      final result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result.user;
    } catch (e) {
      print(e.toString());
      return null;
    }
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }
}
