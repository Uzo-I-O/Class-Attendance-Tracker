import 'package:flutter/material.dart';

class AuthForm extends StatelessWidget{
  final bool isLoginMode;
  final String selectedRole;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController idController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isLoading;
  final VoidCallback onSubmit;

  const AuthForm ({
    super.key,
    required this.isLoginMode,
    required this.selectedRole,
    required this.formKey,
    required this.nameController,
    required this.idController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isLoading,
    required this.onSubmit
  });

  @override
  Widget build(BuildContext context) {
    final idLabel = selectedRole == 'STUDENT' ? 'Student ID' : 'Staff ID';

    return Form(
      key: formKey,
      child: Column(
        children: [
          if (!isLoginMode) ...[
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Full Name", prefixIcon: Icon(Icons.person)),
              validator: (val) => val!.isEmpty ? "Enter your name" : null,
            ),
            const SizedBox(height: 16,)
          ],
          TextFormField(
            controller: idController,
            decoration: InputDecoration(labelText: idLabel, prefixIcon: const Icon(Icons.badge)),
            validator: (val) => val!.isEmpty ? "Enter your $idLabel" : null,
          ),
          if (!isLoginMode) ...[
            const SizedBox(height: 16,),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email Address', prefixIcon: Icon(Icons.email)),
              validator: (val) => !val!.contains('@') ? 'Enter a valid email' : null,
            )
          ],
          const SizedBox(height: 16,),
          TextFormField(
            controller: passwordController,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock)),
            validator: (val) => val!.length < 5 ? 'Password too short' : null,
          ),
          if (!isLoginMode) ...[
            const SizedBox(height: 16,),
            TextFormField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: "Confirm Password", prefixIcon: Icon(Icons.lock_reset)),
              validator: (val) => val != passwordController.text ? "Passwords do not match" : null,
            )
          ],
          const SizedBox(height: 32,),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: isLoading ? null : onSubmit, 
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white,)
                  : Text(isLoginMode ? 'Login' : 'Create account')
            ),
          )
        ],
      )
    );
  }
}