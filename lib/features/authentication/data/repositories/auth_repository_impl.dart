import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  AuthRepositoryImpl(this.remoteDataSource);

  User? _mapFirebaseUserToDomainUser(firebase_auth.User? firebaseUser) {
    if (firebaseUser == null) return null;
    return User(
      uid: firebaseUser.uid,
      email: firebaseUser.email,
      name: firebaseUser.displayName,
    );
  }

  @override
  Stream<User?> get user =>
      remoteDataSource.user.map(_mapFirebaseUserToDomainUser);

  @override
  Future<User?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    final firebaseUser = await remoteDataSource.signInWithEmailAndPassword(
      email,
      password,
    );
    return _mapFirebaseUserToDomainUser(firebaseUser);
  }

  @override
  Future<User?> registerWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    final firebaseUser = await remoteDataSource.registerWithEmailAndPassword(
      email,
      password,
    );
    if (firebaseUser == null) return null;
    return User(uid: firebaseUser.uid, email: firebaseUser.email, name: name);
  }

  @override
  Future<User?> signInWithGoogle() async {
    final firebaseUser = await remoteDataSource.signInWithGoogle();
    return _mapFirebaseUserToDomainUser(firebaseUser);
  }

  @override
  Future<User?> signInWithApple() async {
    final firebaseUser = await remoteDataSource.signInWithApple();
    return _mapFirebaseUserToDomainUser(firebaseUser);
  }

  @override
  Future<void> signOut() => remoteDataSource.signOut();
}
