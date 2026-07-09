import 'package:attendancetrackerapp/features/attendance/coursestudents_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/student_attendanceInfo_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CourseStudentsScreen extends StatefulWidget{
  final String courseId;
  final String courseName;

  const CourseStudentsScreen({super.key, required this.courseId, required this.courseName});

  @override
  State<CourseStudentsScreen> createState() => _CourseStudentsScreenState();
}

class _CourseStudentsScreenState extends State<CourseStudentsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CourseStudentsProvider>().fetchCourseStudents(widget.courseId));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseStudentsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Students: ${widget.courseName}"),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(CourseStudentsProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator(),);
    }

    if (provider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 48,),
            const SizedBox(height: 16,),
            Text("Error: ${provider.error}"),
            TextButton(
              onPressed: () => provider.fetchCourseStudents(widget.courseId), 
              child: const Text('Retry')
            )
          ],
        ),
      );
    }

    if (provider.students.isEmpty) {
      return const Center(
        child: Text('No students are currently enrolled in this course.'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => provider.fetchCourseStudents(widget.courseId),
      child: ListView.separated(
        separatorBuilder: (context, index) => const Divider(), 
        itemCount: provider.students.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final student = provider.students[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: Text(student.name[0].toUpperCase()),
            ),
            title: Text(
              student.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("ID: ${student.studentId}"),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Clear previous student stats before navigating
              provider.clearSelectedStudent();
              
              Navigator.push(
                context, 
                MaterialPageRoute(
                  builder: (context) => StudentAttendanceInfoScreen(
                    courseId: widget.courseId, 
                    studentId: student.id, 
                    studentName: student.name
                  )
                )
              );
            },
          );
        }, 
      ),
    );
  }
}