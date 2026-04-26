import 'package:attendancetrackerapp/core/models/course_model.dart';
import 'package:attendancetrackerapp/features/lecturer/attendanceSessions_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/lecturer_courses_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/attendance_session_card.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/create_session_modal.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LecturerCourseDetailsScreen extends StatefulWidget{
  final Course course;

  const LecturerCourseDetailsScreen({super.key, required this.course});

  @override
  State<LecturerCourseDetailsScreen> createState() => _LecturerCourseDetailsScreenState();
}

class _LecturerCourseDetailsScreenState extends State<LecturerCourseDetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch sessions for this specific course on load
    Future.microtask(() => context.read<AttendanceSessionsProvider>().fetchSessions(widget.course.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course.courseCode),
        actions: [
          IconButton(
            icon: const Icon(Icons.people_alt_outlined),
            tooltip: "Enrolled Students",
            onPressed: () {
              Navigator.pushNamed(
                context, 
                'lecturer/course/students',
                arguments: {
                  'courseId': widget.course.id,
                  'courseName': widget.course.courseName
                }
              );
            }, 
          ),
          IconButton(
            onPressed: () => _handleDelete(context), 
            icon: const Icon(Icons.delete_outline, color: Colors.red,)
          )
        ],
      ),
      body: Column(
        children: [
          _buildCourseHeader(),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Attendance History", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
          ),
          Expanded(child: _buildSessionList())
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateSessionModal(context), 
        label: const Text('New Session'),
        icon: const Icon(Icons.qr_code_scanner),
      ),
    );
  }

  Widget _buildCourseHeader() {
    return Container(
      padding: const EdgeInsets.all(20.0),
      width: double.infinity,
      color: Colors.blue.withOpacity(0.1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.course.courseName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),),
          Text("ID: ${widget.course.id}", style: const TextStyle(color: Colors.grey),)
        ],
      ),
    );
  }

  Widget _buildSessionList() {
    final provider = context.watch<AttendanceSessionsProvider>();

    if (provider.isLoading) return const Center(child: CircularProgressIndicator(),);
    if (provider.sessions.isEmpty) return const Center(child: Text("No sessions created yet."),);

    return ListView.builder(
      itemCount: provider.sessions.length,
      itemBuilder: (context, index) {
        // 1. Reference the current session
        final session = provider.sessions[index];

        // 2. Make the card tappable
        return InkWell(
          onTap: () {
            // 3. Navigate and pass data
            Navigator.pushNamed(
              context, 
              'attendance/records',
              // "/attendance/sessions/$sessionId/records",
              arguments: {
                'sessionId': session.id,
                'courseName': widget.course.courseName,
                'sessionDate': session.expiresAt
              }
            );
          },
          child: AttendanceSessionCard(session: session),
        );
      }
      // => AttendanceSessionCard(session: provider.sessions[index])
    );
  }

  void _showCreateSessionModal(BuildContext context) {
    showModalBottomSheet(
      context: context, 
      isScrollControlled: true,
      builder: (_) => CreateSessionModal(courseId: widget.course.id)
    );
  }

  void _handleDelete(BuildContext context) async {
    // 1. Show confirmation dialog
    final confirm = await showDialog<bool>(
      context: context, 
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Course?"),
        content: const Text("This will permanently delete all attendance history and student enrollments. This action cannot be undone."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false), 
            child: const Text('Cancel')
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true), 
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete Course', style: TextStyle(color: Colors.white),)
          )
        ],
      )
    ); 
    if (confirm == true) {
      final success = await context.read<LecturerCoursesProvider>().deleteCourse(widget.course.id);

      if (success && context.mounted) {
        // 2. Navigate back to the course list
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Course deleted successfully"))
        );
      }
    }
  }
}