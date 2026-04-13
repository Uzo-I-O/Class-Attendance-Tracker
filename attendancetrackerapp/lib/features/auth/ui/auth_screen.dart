import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_form.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_header.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_role_selector.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_toggle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthScreen extends StatefulWidget{
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLoginMode = true;
  String _selectedRole = 'STUDENT';
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  void _handleAuth() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<AuthProvider>();

    if (_isLoginMode) {
      if (_selectedRole == 'STUDENT') {
        await provider.loginWithStudentId(studentId: _idController.text, password: _passwordController.text);
      } else {
        await provider.loginWithStaffId(staffId: _idController.text, password: _passwordController.text);
      }
    } else {
      if (_selectedRole == 'STUDENT') {
        await provider.signupStudent(
          name: _nameController.text, 
          studentId: _idController.text, 
          email: _emailController.text, 
          password: _passwordController.text
        );
      } else {
        await provider.signupLecturer(
          name: _nameController.text, 
          staffId: _idController.text, 
          email: _emailController.text, 
          password: _passwordController.text
        );
      }
    }

    if (mounted && provider.state.isAuthenticated) {
      if (_selectedRole == 'STUDENT') {
        Navigator.pushReplacementNamed(context, 'courses/enrolled');
      } else {
        Navigator.pushReplacementNamed(context, 'courses/myCourses');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthProvider>().state;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              AuthHeader(isLoginMode: _isLoginMode, selectedRole: _selectedRole),
              const SizedBox(height: 32,),
              AuthRoleSelector(
                selectedRole: _selectedRole, 
                onRoleChanged: (role) => setState(() => _selectedRole = role)
              ),
              const SizedBox(height: 24,),
              if (state.hasError) ...[
                Text(state.errorMessage!, style: const TextStyle(color: Colors.red),),
                const SizedBox(height: 16,)
              ],
              AuthForm(
                isLoginMode: _isLoginMode, 
                selectedRole: _selectedRole, 
                formKey: _formKey, 
                nameController: _nameController, 
                idController: _idController, 
                emailController: _emailController, 
                passwordController: _passwordController, 
                confirmPasswordController: _confirmPasswordController, 
                isLoading: state.isLoading, 
                onSubmit: _handleAuth
              ),
              const SizedBox(height: 16,),
              AuthToggle(
                isLoginMode: _isLoginMode, 
                onToggle: () => setState(() => _isLoginMode = !_isLoginMode)
              )
            ],
          ),
        ),
      ),
    );
  }
}