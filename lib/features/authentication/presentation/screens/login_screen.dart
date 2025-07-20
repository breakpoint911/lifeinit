import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;

  const LoginScreen({Key? key, required this.authRepository}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  String email = '';
  String password = '';
  String error = '';
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(isLogin ? 'Login' : 'Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextFormField(
                validator: (val) => val!.isEmpty ? 'Enter an email' : null,
                onChanged: (val) {
                  setState(() => email = val);
                },
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20.0),
              TextFormField(
                obscureText: true,
                validator:
                    (val) =>
                        val!.length < 6
                            ? 'Enter a password 6+ chars long'
                            : null,
                onChanged: (val) {
                  setState(() => password = val);
                },
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Text(isLogin ? 'Login' : 'Register'),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final User? user =
                        isLogin
                            ? await widget.authRepository
                                .signInWithEmailAndPassword(email, password)
                            : await widget.authRepository
                                .registerWithEmailAndPassword(email, password);
                    if (user == null && mounted) {
                      setState(
                        () =>
                            error = 'Could not sign in with those credentials',
                      );
                    }
                  }
                },
              ),
              const SizedBox(height: 12.0),
              Text(
                error,
                style: const TextStyle(color: Colors.red, fontSize: 14.0),
              ),
              TextButton(
                child: Text(
                  isLogin
                      ? 'Need an account? Register'
                      : 'Have an account? Login',
                ),
                onPressed: () {
                  setState(() {
                    isLogin = !isLogin;
                    error = '';
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
