import 'package:attendancetrackerapp/features/course/course_provider.dart';
import 'package:attendancetrackerapp/features/course/course_state.dart';
import 'package:attendancetrackerapp/features/course/ui/course_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CourseDiscoveryScreen extends StatefulWidget{
  const CourseDiscoveryScreen({super.key});

  @override
  State<CourseDiscoveryScreen> createState() => _CourseDiscoveryScreenState();
}

class _CourseDiscoveryScreenState extends State<CourseDiscoveryScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger the fetch as soon as the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CourseProvider>().loadAllCourses();
      // Also load enrolled courses so we can show "Enrolled" badges
      context.read<CourseProvider>().loadEnrolledCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Watch the provider for state changes
    final provider = context.watch<CourseProvider>();
    final state = provider.state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover Courses'),
        actions: [
          IconButton(
            onPressed: () => provider.loadAllCourses(), 
            icon: const Icon(Icons.refresh)
          )
        ],
      ),
      body: _buildBody(context, state, provider),
    );
  }

  Widget _buildBody(BuildContext context, CourseState state, CourseProvider provider) {
    // 1. Handle Full Screen Loading
    if (state.status == CourseStatus.loadingAll && state.allCourses.isEmpty) {
      return const Center(child: CircularProgressIndicator(),);
    }

    // 2. Handle Errors
    if (state.status == CourseStatus.error && state.allCourses.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red,),
            const SizedBox(height: 16,),
            Text(state.errorMessage ?? "An error occurred"),
            const SizedBox(height: 16,),
            ElevatedButton(
              onPressed: () => provider.loadAllCourses(), 
              child: const Text("Retry")
            )
          ],
        ),
      );
    }

    // 3. Handle Success (and minor error overlays)
    return Column(
      children: [
        if (state.status == CourseStatus.error)
          Container(
            color: Colors.red[100],
            padding: const EdgeInsets.all(8),
            width: double.infinity,
            child: Text(
              state.errorMessage ?? "Update failed",
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              child: CourseList(
                courses: state.allCourses, 
                enrolledCourses: state.enrolledCourses, 
                onEnroll: (courseId) => provider.enrollInCourse(courseId),
                enrollingCourseId: state.status == CourseStatus.enrolling ? state.lastActionCourseId : null,
              ), 
              onRefresh: () => provider.loadAllCourses()
            )
          )
      ],
    );
  }
}