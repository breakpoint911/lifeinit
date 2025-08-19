import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../profile/domain/repositories/profile_repository.dart';
import '../../../family_group/domain/repositories/family_repository.dart';
import '../../domain/entities/user.dart';

class LoginScreen extends StatefulWidget {
  final AuthRepository authRepository;
  final ProfileRepository profileRepository;
  final FamilyRepository familyRepository; // Add Family Repository

  const LoginScreen({
    Key? key,
    required this.authRepository,
    required this.profileRepository,
    required this.familyRepository, // Add to constructor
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
  bool _isLoading = false;
  bool _passwordVisible = false;

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      error = '';

      try {
        User? user;
        if (isLogin) {
          user = await widget.authRepository.signInWithEmailAndPassword(
            email,
            password,
          );
        } else {
          // Registration Flow
          user = await widget.authRepository.registerWithEmailAndPassword(
            name,
            email,
            password,
          );
          if (user != null) {
            // CONSOLIDATED LOGIC: This single function now handles both profile creation and invite processing.
            widget.familyRepository.processNewUserRegistration(
              userEmail: user.email!,
              userId: user.uid,
              userName: name, // Use the name from the form
            );
          }
        }
        if (user == null && mounted) {
          setState(() => error = 'Could not sign in with those credentials');
        }
      } catch (e) {
        if (mounted) setState(() => error = e.toString());
      } finally {
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  void _socialSignIn(Future<User?> signInMethod) async {
    setState(() => _isLoading = true);
    error = '';
    try {
      final user = await signInMethod;
      if (user != null) {
<<<<<<< HEAD
        final profile = await widget.profileRepository.getUserProfile(user.uid);
        if (profile == null) {
          // This is a first-time social sign-in
          // CONSOLIDATED LOGIC: This single function handles profile creation and invites.
          widget.familyRepository.processNewUserRegistration(
            userEmail: user.email!,
            userId: user.uid,
            userName:
                user.name ?? 'New User', // Use display name from Google/Apple
          );
=======
        // Check if a profile already exists for this user
        final profile = await widget.profileRepository.getUserProfile(user.uid);
        if (profile == null) {
          // If no profile exists, create one
          await widget.profileRepository.createUserProfile(user);
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
        }
      } else if (mounted) {
        setState(() => error = 'Could not sign in with the selected provider.');
      }
    } catch (e) {
      if (mounted) setState(() => error = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: AnimationLimiter(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: AnimationConfiguration.toStaggeredList(
                      duration: const Duration(milliseconds: 375),
                      childAnimationBuilder:
                          (widget) => SlideAnimation(
                            verticalOffset: 50.0,
                            child: FadeInAnimation(child: widget),
                          ),
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.shield_outlined,
                              color: Colors.white,
                              size: 40,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              'LIFEINIT',
                              textAlign: TextAlign.center,
                              style: Theme.of(
                                context,
                              ).textTheme.headlineLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24.0),
                        Text(
                          isLogin ? 'Welcome Back!' : 'Create Account',
                          textAlign: TextAlign.center,
                          style: Theme.of(
                            context,
                          ).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          isLogin
                              ? 'Sign in to continue'
                              : 'Sign up to get started',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: Colors.white70),
                        ),
                        const SizedBox(height: 48.0),
                        if (!isLogin)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: TextFormField(
                              validator:
                                  (val) =>
                                      val!.isEmpty ? 'Enter your name' : null,
                              onChanged: (val) => setState(() => name = val),
                              decoration: const InputDecoration(
                                hintText: 'Name',
                                prefixIcon: Icon(Icons.person_outline),
                              ),
                            ),
                          ),
                        TextFormField(
                          validator:
                              (val) => val!.isEmpty ? 'Enter an email' : null,
                          onChanged: (val) => setState(() => email = val),
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            hintText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        TextFormField(
                          obscureText: !_passwordVisible,
                          validator:
                              (val) =>
                                  val!.length < 6
                                      ? 'Enter a password 6+ chars long'
                                      : null,
                          onChanged: (val) => setState(() => password = val),
                          decoration: InputDecoration(
                            hintText: 'Password',
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _passwordVisible
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed:
                                  () => setState(
                                    () => _passwordVisible = !_passwordVisible,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24.0),
                        if (error.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Text(
                              error,
                              style: const TextStyle(
                                color: Colors.yellowAccent,
                                fontSize: 14.0,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF0072FF),
                          ),
                          onPressed: _isLoading ? null : _submitForm,
                          child:
                              _isLoading
                                  ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF0072FF),
                                    ),
                                  )
                                  : Text(isLogin ? 'Login' : 'Register'),
                        ),
                        const SizedBox(height: 16.0),
                        Row(
                          children: [
                            const Expanded(
                              child: Divider(color: Colors.white54),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                              ),
                              child: Text(
                                'OR',
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.8),
                                ),
                              ),
                            ),
                            const Expanded(
                              child: Divider(color: Colors.white54),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.g_mobiledata, size: 28),
                          label: const Text('Sign in with Google'),
                          onPressed:
                              _isLoading
                                  ? null
                                  : () => _socialSignIn(
                                    widget.authRepository.signInWithGoogle(),
                                  ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                          ),
                        ),
<<<<<<< HEAD
=======
                        const SizedBox(height: 12.0),
                        ElevatedButton.icon(
                          icon: const Icon(Icons.apple, size: 24),
                          label: const Text('Sign in with Apple'),
                          onPressed:
                              _isLoading
                                  ? null
                                  : () => _socialSignIn(
                                    widget.authRepository.signInWithApple(),
                                  ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                        ),
>>>>>>> a721da8e315f3d35457bc664b2df3c4d417bee13
                        const SizedBox(height: 16.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              isLogin
                                  ? "Don't have an account?"
                                  : "Already have an account?",
                              style: const TextStyle(color: Colors.white70),
                            ),
                            TextButton(
                              child: Text(
                                isLogin ? 'Register' : 'Login',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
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
          ),
        ),
      ),
    );
  }
}
