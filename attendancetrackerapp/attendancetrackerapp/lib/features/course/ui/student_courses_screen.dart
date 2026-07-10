import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/course/course_provider.dart';
import 'package:attendancetrackerapp/features/course/course_state.dart';
import 'package:attendancetrackerapp/features/course/ui/student_course_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentCoursesScreen extends StatefulWidget {
  const StudentCoursesScreen({super.key});

  @override
  State<StudentCoursesScreen> createState() => _StudentCoursesScreenState();

}

  class _StudentCoursesScreenState extends State<StudentCoursesScreen> {
    @override
    void initState() {
      super.initState();
      // Fetch only the student's specific enrollments on load
      WidgetsBinding.instance.addPostFrameCallback((_) {        
        context.read<CourseProvider>().loadEnrolledCourses();
      });
    }

    @override
    Widget build(BuildContext context) {
      final provider = context.watch<CourseProvider>();
      final state = provider.state;

      return Scaffold(
        appBar: AppBar(
          title: const Text('My Courses'),
          leading: IconButton(
            onPressed: () => _showLogoutDialog(context), 
            icon: const Icon(Icons.logout, color: Colors.redAccent,)
          ),
          // OPTIONAL: You could also put the "Add" button here as an alternative to the FAB
          actions: [
            IconButton(
              onPressed: () => Navigator.pushNamed(context, 'courses/all'), 
              icon: const Icon(Icons.search),
              tooltip: 'Browse All Courses',
            )
          ],
          elevation: 0,
        ),
        body: _buildBody(context, state, provider),

        // ADDED: The Floating Action Button for easy discovery
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.pushNamed(context, 'courses/all'), 
          label: const Text('Enroll'),
          icon: const Icon(Icons.add),
          backgroundColor: Colors.blue,
        ),
      );
    }

    Widget _buildBody(BuildContext context, CourseState state, CourseProvider provider) {
      // 1. Loading State
      if (state.status == CourseStatus.loadingEnrolled && state.enrolledCourses.isEmpty) {
        return const Center(child: CircularProgressIndicator(),);
      }

      // 2. Error State
      if (state.status == CourseStatus.error && state.enrolledCourses.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wifi_off, size: 64, color: Colors.grey,),
                const SizedBox(height: 16,),
                Text(state.errorMessage ?? "Failed to load courses"),
                const SizedBox(height: 24,),
                ElevatedButton(
                  onPressed: () => provider.loadEnrolledCourses(), 
                  child: const Text('Retry')
                )
              ],
            ),
          ),
        );
      }

      // 3. Empty State
      if (state.enrolledCourses.isEmpty) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.book_outlined, size: 80, color: Colors.blueGrey,),
              const SizedBox(height: 16,),
              const Text(
                "You aren't enrolled in any courses yet",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24,),
              ElevatedButton(
                onPressed: () {
                  // Replace with your actual Discovery Screen route
                  Navigator.pushNamed(context, "courses/all");
                }, 
                child: const Text('Browse Courses')
              )
            ],
          ),
        );
      }

      // 4. Success List State
      return RefreshIndicator(
        onRefresh: () => provider.loadEnrolledCourses(),
        child: StudentCourseList(
          courses: state.enrolledCourses, 
          onWithdraw: (courseId) => provider.withdrawFromCourse(courseId), 
          onMarkAttendance: (courseId) {
            // Navigate to Attendance module and pass the courseId
            Navigator.pushNamed(context, 'attendance/mark', arguments: courseId);
          }, 
          withdrawingCourseId: state.lastActionCourseId
        ), 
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
