import 'package:flutter/material.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            key: const Key('emailField'),
            controller: emailController,
            decoration: const InputDecoration(labelText: "Email"),
          ),
          TextField(
            key: const Key('passwordField'),
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: "Password"),
          ),
          ElevatedButton(
            key: const Key('loginButton'),
            onPressed: () {
              if (emailController.text == "admin" &&
                  passwordController.text == "12345") {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Berhasil")),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Login Gagal")),
                );
              }
            },
            child: const Text('Login'),
          )
        ],
      ),
    );
  }
}
