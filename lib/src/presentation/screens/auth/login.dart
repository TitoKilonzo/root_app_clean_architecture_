import 'package:flutter/material.dart';
import '../../common/buttons.dart';
import '../../common/inputs.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          AppTextField(hintText: 'Email', controller: emailCtrl),
          const SizedBox(height: 12),
          AppTextField(hintText: 'Password', controller: passCtrl, obscureText: true),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Sign In', onPressed: () {}),
        ]),
      ),
    );
  }
}
