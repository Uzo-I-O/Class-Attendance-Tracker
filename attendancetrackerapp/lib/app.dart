import 'package:attendancetrackerapp/features/attendance/ui/student_attendance_entry_screen.dart';
import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/auth/auth_state.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_errorscreen.dart';
import 'package:attendancetrackerapp/features/auth/ui/auth_screen.dart';
import 'package:attendancetrackerapp/features/course/ui/course_discovery_screen.dart';
import 'package:attendancetrackerapp/features/course/ui/student_courses_screen.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/lecturer_courses_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Watch the state. Whenever notifyListeners() is called in AuthProvider,
    // this build method runs again.
    final AuthState authState = context.watch<AuthProvider>().state;

    return MaterialApp(
      title: 'Attendance Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      // This is the "Root" of your app
      home: _getHomeWidget(authState),

      // Define named routes to support your Navigator.pushNamed calls
      routes: {
        'auth': (context) => const AuthScreen(),
        'courses/enrolled': (context) => const StudentCoursesScreen(),
        'courses/myCourses': (context) => const LecturerCoursesScreen(),
        'courses/all': (context) => const CourseDiscoveryScreen()
      },

      // Handle routes that require arguments (like attendance/mark)
      onGenerateRoute: (settings) {
        if (settings.name == 'attendance/mark') {
          final courseId = settings.arguments as String;
          // Return your Attendance Marking Screen here once created
          return MaterialPageRoute(builder: (_) => StudentAttendanceEntryScreen(courseId: courseId));
        }
        return null;
      },
    );
  }

  Widget _getHomeWidget(AuthState state) {
    switch (state.status) {
      case AuthStatus.authenticating:
        return const Scaffold(
          body: Center(child: CircularProgressIndicator(),),
        );

      case AuthStatus.unauthenticated:
        return const AuthScreen();

      case AuthStatus.authenticated:
      // Role-based routing for the landing page
        if (state.user?.role == 'STUDENT') {
          return const StudentCoursesScreen();
        } else if (state.user?.role == 'LECTURER') {
          return const LecturerCoursesScreen();
        } else {
          return const AuthErrorscreen(message: 'Unknown User Role');
        }

      case AuthStatus.error:
      // If it's a transient error, show error screen; 
      // if user isn't logged in, stay on AuthScreen
        return state.isAuthenticated
            ? AuthErrorscreen(message: state.errorMessage ?? 'An unknown error occurred')
            : const AuthScreen();
    }
  }
}