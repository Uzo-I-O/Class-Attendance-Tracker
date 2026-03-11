import 'package:attendancetrackerapp/features/auth/auth_navigator.dart';
import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/auth/auth_state.dart';
import 'package:attendancetrackerapp/features/auth/screens/auth_errorscreen.dart';
import 'package:attendancetrackerapp/features/lecturer/lecturer_navigator.dart';
import 'package:attendancetrackerapp/features/student/student_navigator.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:splashscreen/splashscreen.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the state. Whenever notifyListeners() is called in AuthProvider,
    // this build method runs again.
    final AuthState authState = context.watch<AuthProvider>().state;

    return MaterialApp(
      title: 'Attendance Tracker',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: _getHomeWidget(authState),
    );
  }

  Widget _getHomeWidget(AuthState state) {
    switch (state.status) {
      case AuthStatus.authenticating:
        return const Scaffold(
          body: Center(child: CircularProgressIndicator(),),
        );

      case AuthStatus.unauthenticated:
        return const AuthNavigator();

      case AuthStatus.authenticated:
        if (state.user?.role == 'STUDENT') {
          return const StudentNavigator();
        } else if (state.user?.role == 'LECTURER') {
          return const LecturerNavigator();
        } else {
          return const AuthErrorscreen(message: 'Unknown User Role');
        }

      case AuthStatus.error:
        return AuthErrorscreen(message: state.errorMessage ?? 'An unknown error occurred');
    }
  }
}