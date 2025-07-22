import '../entities/user.dart' as firebase_auth;

abstract class AuthRepository {
  Stream<firebase_auth.User?> get user;
  Future<firebase_auth.User?> signInWithEmailAndPassword(
    String email,
    String password,
  );
  Future<firebase_auth.User?> registerWithEmailAndPassword(
    String name,
    String email,
    String password,
  );
  Future<void> signOut();
}
