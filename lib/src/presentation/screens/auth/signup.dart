import 'package:flutter/material.dart';
import '../../common/buttons.dart';
import '../../common/inputs.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(children: [
          AppTextField(hintText: 'Full Name', controller: nameCtrl),
          const SizedBox(height: 12),
          AppTextField(hintText: 'Email', controller: emailCtrl),
          const SizedBox(height: 12),
          AppTextField(hintText: 'Password', controller: passCtrl, obscureText: true),
          const SizedBox(height: 24),
          PrimaryButton(label: 'Create Account', onPressed: () {}),
        ]),
      ),
    );
  }
}
