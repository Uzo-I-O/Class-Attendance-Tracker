import 'package:attendancetrackerapp/core/models/course_model.dart';
import 'package:flutter/material.dart';

class StudentCourseCard extends StatelessWidget {
  final Course course;
  final bool isWithdrawing;
  final VoidCallback onWithdraw;
  final VoidCallback onMarkAttendance;

  const StudentCourseCard({super.key, required this.course, required this.isWithdrawing, required this.onWithdraw, required this.onMarkAttendance});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course Details
            Text(
              course.courseName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4,),
            Text(
              "${course.courseCode} • ${course.lecturerName}",
              style: TextStyle(color: Colors.grey[600]),
            ),
            const Divider(height: 24,),

            // Actions Row
            Row(
              children: [
                // Primary Action: Mark Attendance
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: isWithdrawing ? null: onMarkAttendance, 
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Mark Attendance'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white
                    ),
                  )
                ),
                const SizedBox(width: 12,),

                // Secondary Action: Withdraw
                SizedBox(
                  width: 180,
                  child: OutlinedButton(
                    onPressed: isWithdrawing ? null : onWithdraw, 
                    style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                    child: isWithdrawing
                            ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.red,),
                            )
                            : const Text('Withdraw')
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}