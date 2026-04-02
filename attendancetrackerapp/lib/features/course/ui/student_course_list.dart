import 'package:attendancetrackerapp/core/models/course_model.dart';
import 'package:attendancetrackerapp/features/course/ui/student_course_card.dart';
import 'package:flutter/material.dart';

class StudentCourseList extends StatelessWidget {
  final List<Course> courses;
  final void Function(String) onWithdraw;
  final void Function(String) onMarkAttendance;
  final String? withdrawingCourseId;

  const StudentCourseList({super.key, required this.courses, required this.onWithdraw, required this.onMarkAttendance, required this.withdrawingCourseId});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 16),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];

        // Match the specific course to the loading state in the provider
        final bool isWithdrawing = withdrawingCourseId == course.id;

        return StudentCourseCard(
          course: course, 
          isWithdrawing: isWithdrawing, 
          onWithdraw: () => onWithdraw(course.id), 
          onMarkAttendance: () => onMarkAttendance(course.id)
        );
      }
    );
  }
}