import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

// This class implements the AuthRepository contract from the domain layer.
// Its responsibility is to call the data source and map the data model (firebase_auth.User)
// to your domain model (User).
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  // Helper function to map from the Firebase User to your domain User.
  User? _mapFirebaseUserToDomainUser(firebase_auth.User? firebaseUser) {
    if (firebaseUser == null) {
      return null;
    }
    return User(uid: firebaseUser.uid, email: firebaseUser.email);
  }

  @override
  Stream<User?> get user {
    return remoteDataSource.user.map(_mapFirebaseUserToDomainUser);
  }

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
    // After registration, we return a user object that includes the name
    if (firebaseUser == null) return null;
    return User(uid: firebaseUser.uid, email: firebaseUser.email, name: name);
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }
}
