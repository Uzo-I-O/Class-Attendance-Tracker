import 'package:attendancetrackerapp/core/models/course_model.dart';
import 'package:attendancetrackerapp/features/course/course_provider.dart';
import 'package:attendancetrackerapp/features/course/course_state.dart';
import 'package:attendancetrackerapp/features/course/ui/course_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CourseList extends StatelessWidget {
  final List<Course> courses;
  final List<Course> enrolledCourses;
  final Function(String) onEnroll;

  const CourseList({super.key, required this.courses, required this.enrolledCourses, required this.onEnroll});

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return const Center(child: Text("No courses available for discovery."),);
    }

    return ListView.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];

        // 1. Check if the student is already enrolled in this specific course
        final bool isEnrolled = enrolledCourses.any((e) => e.id == course.id);

        // 2. Watch ONLY for loading status of THIS specific course
        final bool isThisCourseLoading = context.select<CourseProvider, bool>(
          (p) => p.state.status == CourseStatus.enrolling &&
                 p.state.lastActionCourseId == course.id
        );

        return CourseCard(course: course, isEnrolled: isEnrolled, isLoading: isThisCourseLoading, onEnroll: () => onEnroll(course.id));
      }
    );
  }
}