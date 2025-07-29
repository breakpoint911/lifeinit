import '../entities/user.dart';

abstract class AuthRepository {
  Stream<User?> get user;
  Future<User?> signInWithEmailAndPassword(String email, String password);
  Future<User?> registerWithEmailAndPassword(
    String name,
    String email,
    String password,
  );
  Future<User?> signInWithGoogle();
  Future<User?> signInWithApple();
  Future<void> signOut();
}
