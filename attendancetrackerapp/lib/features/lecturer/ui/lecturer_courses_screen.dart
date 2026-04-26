import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/lecturer_courses_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/create_course_modal.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/lecturer_courseDetails_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LecturerCoursesScreen extends StatefulWidget {
  const LecturerCoursesScreen({super.key});

  @override
  State<LecturerCoursesScreen> createState() => _LecturerCoursesScreenState();
}

class _LecturerCoursesScreenState extends State<LecturerCoursesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      context.read<LecturerCoursesProvider>().fetchOwnedCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<LecturerCoursesProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Managed Courses'),
        leading: IconButton(
          onPressed: () => _showLogoutDialog(context), 
          icon: const Icon(Icons.logout, color: Colors.redAccent,)
        ),
        actions: [
          IconButton(
            onPressed: () => _showCreateCourseModal(context), 
            icon: const Icon(Icons.add)
          )
        ],
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(),)
          : ListView.builder(
            itemCount: provider.courses.length,
            itemBuilder: (context, index) {
              final course = provider.courses[index];
              return ListTile(
                title: Text(course.courseName),
                subtitle: Text(course.courseCode),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16,),
                onTap: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => LecturerCourseDetailsScreen(course: course))
                  );
                },
              );
            }
          ),
    );
  }

  void _showCreateCourseModal(BuildContext context) {
    showModalBottomSheet(
      context: context, 
      isScrollControlled: true,
      builder: (_) => const CreateCourseModal(),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), 
            child: const Text('Cancel')
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context); // Close dialog
              context.read<AuthProvider>().logout();
            }, 
            child: const Text('Logout', style: TextStyle(color: Colors.white),)
          )
        ],
      )
    );
  }
}