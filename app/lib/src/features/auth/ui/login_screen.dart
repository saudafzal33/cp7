import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../state/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool signupMode = true;

  @override
  void dispose() {
    _email.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final st = ref.watch(authControllerProvider);
    final ctrl = ref.read(authControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(signupMode ? 'Sign up' : 'Login')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 12),
            TextField(controller: _pass, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: st.loading
                  ? null
                  : () async {
                      final email = _email.text.trim();
                      final pass = _pass.text.trim();

                      if (signupMode) {
                        await ctrl.signup(email, pass);
                      } else {
                        await ctrl.login(email, pass);
                      }

                      if (!context.mounted) {
                        return;
                      }

                      if (ref.read(authControllerProvider).loggedIn) {
                        context.go('/role');
                      }
                    },
              child: Text(signupMode ? 'Create account' : 'Login'),
            ),
            TextButton(
              onPressed: () => setState(() => signupMode = !signupMode),
              child: Text(signupMode ? 'Already have an account? Login' : 'New here? Create account'),
            ),
            if (st.error != null) Text(st.error!, style: const TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}
