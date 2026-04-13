// import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
// import 'package:attendancetrackerapp/features/course/ui/course_discovery_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class StudentNavigator extends StatelessWidget {
//   const StudentNavigator({super.key});

//   @override
//   Widget build (BuildContext context) {
//     return Scaffold(
//       appBar: Appbar(
//         title: const Text('Student Portal'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () => context.read<AuthProvider>().logout()
//           )
//         ]
//       ),
//       body: const CourseDiscoveryScreen() // StudentDashboard()
//     );
//   }
// }