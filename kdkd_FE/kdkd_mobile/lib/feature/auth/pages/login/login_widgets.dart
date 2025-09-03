import 'package:flutter/material.dart';

class LoginForm extends StatefulWidget {
  final void Function(String email, String password) onSubmit;
  const LoginForm({super.key, required this.onSubmit});
  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _k = GlobalKey<FormState>();
  final _email = TextEditingController(text: 'test@example.com');
  final _pw = TextEditingController(text: 'password');

  @override
  void dispose() {
    _email.dispose();
    _pw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _k,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            controller: _email,
            decoration: const InputDecoration(labelText: 'Email'),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _pw,
            decoration: const InputDecoration(labelText: 'Password'),
            obscureText: true,
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              if (_k.currentState?.validate() ?? false) {
                widget.onSubmit(_email.text.trim(), _pw.text.trim());
              }
            },
            child: const Text('Sign In'),
          ),
        ],
      ),
    );
  }
}
