import 'package:flutter/material.dart';

class AuthToggle extends StatelessWidget {
  final bool isLoginMode;
  final VoidCallback onToggle;

  const AuthToggle({super.key, required this.isLoginMode, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onToggle, 
      child: Text(
        isLoginMode ? "Don't have an account? Sign Up" : "Already have an account? Login",
        style: const TextStyle(fontWeight: FontWeight.bold),
      )
    );
  }
}