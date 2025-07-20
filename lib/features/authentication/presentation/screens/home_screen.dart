import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';

class HomeScreen extends StatelessWidget {
  final AuthRepository authRepository;

  const HomeScreen({Key? key, required this.authRepository}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: <Widget>[
          TextButton.icon(
            icon: const Icon(Icons.person, color: Colors.white),
            label: const Text('Logout', style: TextStyle(color: Colors.white)),
            onPressed: () async {
              await authRepository.signOut();
            },
          ),
        ],
      ),
      body: const Center(child: Text('You are logged in!')),
    );
  }
}
