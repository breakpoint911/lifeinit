import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart'
    as firebase_auth; // Alias to avoid name conflicts
import 'features/authentication/presentation/screens/home_screen.dart';
import 'features/authentication/presentation/screens/login_screen.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/data/datasources/auth_remote_datasource.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/entities/user.dart'; // Import your domain User entity

void main() async {
  // Ensure that Flutter bindings are initialized before calling Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Firebase.
  await Firebase.initializeApp();

  // In a real app, you would use a dependency injection tool like get_it or Provider
  // to provide the AuthRepository instance to the rest of the app.
  // For simplicity, we are creating it here.
  final AuthRepository authRepository = AuthRepositoryImpl(
    AuthRemoteDataSourceImpl(firebase_auth.FirebaseAuth.instance),
  );

  runApp(MyApp(authRepository: authRepository));
}

class MyApp extends StatelessWidget {
  final AuthRepository authRepository;

  const MyApp({Key? key, required this.authRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Firebase Auth',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Use a StreamBuilder to listen to authentication state changes.
      // It now streams your domain User, not the firebase one.
      home: StreamBuilder<User?>(
        stream: authRepository.user,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show a loading indicator while checking the auth state.
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          } else if (snapshot.hasData) {
            // If the user is logged in, show the home screen.
            return HomeScreen(authRepository: authRepository);
          } else {
            // If the user is not logged in, show the login screen.
            return LoginScreen(authRepository: authRepository);
          }
        },
      ),
    );
  }
}
