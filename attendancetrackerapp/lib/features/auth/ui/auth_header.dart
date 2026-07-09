import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget{
  final bool isLoginMode ;
  final String selectedRole;

  const AuthHeader({super.key, required this.isLoginMode, required this.selectedRole});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(Icons.lock_person, size: 80, color: Colors.blue,),
        const SizedBox(height: 16,),
        Text(
          isLoginMode ? "Welcome Back" : "Create Account",
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8,),
        Text(
          "${isLoginMode ? 'Login' : 'Sign up'} as a ${selectedRole.toLowerCase()}",
          style: TextStyle(color: Colors.grey[600], fontSize: 16),
        )
      ],
    );
  }
}