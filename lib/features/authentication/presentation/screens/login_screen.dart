import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../domain/entities/user.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;

  const LoginScreen({
    Key? key,
    required this.authRepository,
    required this.profileRepository,
  }) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String email = '';
  String password = '';
  String error = '';
  bool isLogin = true;
  bool _isLoading = false; // State for loading indicator

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        error = '';
      });

      try {
        User? user;
        if (isLogin) {
          user = await widget.authRepository.signInWithEmailAndPassword(
            email,
            password,
          );
        } else {
          user = await widget.authRepository.registerWithEmailAndPassword(
            name,
            email,
            password,
          );
          if (user != null) {
            await widget.profileRepository.createUserProfile(user);
          }
        }
        if (user == null && mounted) {
          setState(() => error = 'Could not sign in with those credentials');
        }
      } catch (e) {
        setState(() => error = e.toString());
      } finally {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const FlutterLogo(
                    size: 100,
                    style: FlutterLogoStyle.markOnly,
                  ),
                  const SizedBox(height: 24.0),
                  Text(
                    isLogin ? 'Welcome Back!' : 'Create Account',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    isLogin ? 'Sign in to continue' : 'Sign up to get started',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 48.0),
                  if (!isLogin)
                    TextFormField(
                      validator:
                          (val) => val!.isEmpty ? 'Enter your name' : null,
                      onChanged: (val) => setState(() => name = val),
                      decoration: const InputDecoration(
                        hintText: 'Name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                    ),
                  if (!isLogin) const SizedBox(height: 16.0),
                  TextFormField(
                    validator: (val) => val!.isEmpty ? 'Enter an email' : null,
                    onChanged: (val) => setState(() => email = val),
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      hintText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  TextFormField(
                    obscureText: true,
                    validator:
                        (val) =>
                            val!.length < 6
                                ? 'Enter a password 6+ chars long'
                                : null,
                    onChanged: (val) => setState(() => password = val),
                    decoration: const InputDecoration(
                      hintText: 'Password',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  const SizedBox(height: 24.0),
                  if (error.isNotEmpty)
                    Text(
                      error,
                      style: const TextStyle(color: Colors.red, fontSize: 14.0),
                      textAlign: TextAlign.center,
                    ),
                  if (error.isNotEmpty) const SizedBox(height: 12.0),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _submitForm,
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                            : Text(isLogin ? 'Login' : 'Register'),
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        isLogin
                            ? "Don't have an account?"
                            : "Already have an account?",
                      ),
                      TextButton(
                        child: Text(isLogin ? 'Register' : 'Login'),
                        onPressed:
                            () => setState(() {
                              isLogin = !isLogin;
                              error = '';
                              _formKey.currentState?.reset();
                            }),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
