import 'package:attendancetrackerapp/core/models/course_model.dart';
import 'package:flutter/material.dart';

class CourseCard extends StatelessWidget {
  final Course course;
  final bool isEnrolled;
  final bool isLoading;
  final VoidCallback onEnroll;

  const CourseCard({super.key, required this.course, required this.isEnrolled, required this.isLoading, required this.onEnroll});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            // Course Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.courseName,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4,),
                  Text(
                    course.courseCode,
                    style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8,),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 16, color: Colors.blue,),
                      const SizedBox(width: 4,),
                      Text("Lecturer: ${course.lecturerStaffId ?? course.lecturerName ?? 'Unknown'}"),
                    ],
                  )
                ],
              )
            ),
            
            // Action Button
            _buildActionButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton() {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2,),
        ),
      );
    }

    if (isEnrolled) {
      return TextButton.icon(
        onPressed: null, // Disabled 
        icon: const Icon(Icons.check_circle, color: Colors.green,),
        label: const Text('Enrolled', style: TextStyle(color: Colors.green),)
      );
    }

    return ElevatedButton(
      onPressed: onEnroll,
      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white), 
      child: const Text('Enroll'),
    );
  }
}