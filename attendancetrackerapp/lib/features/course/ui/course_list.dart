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
  final String? enrollingCourseId;

  const CourseList({super.key, required this.courses, required this.enrolledCourses, required this.onEnroll, required this.enrollingCourseId});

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

        final bool isThisCourseLoading = enrollingCourseId == course.id;

        return CourseCard(course: course, isEnrolled: isEnrolled, isLoading: isThisCourseLoading, onEnroll: () => onEnroll(course.id));


        // 2. Watch ONLY for loading status of THIS specific course
        // return Builder(
        //   builder: (innerContext) {
        //     final bool isThisCourseLoading = innerContext.select<CourseProvider, bool>(
        //         (p) => p.state.status == CourseStatus.enrolling &&
        //           p.state.lastActionCourseId == course.id
        //     );

        //     return CourseCard(course: course, isEnrolled: isEnrolled, isLoading: isThisCourseLoading, onEnroll: () => onEnroll(course.id));
        //   }
        //);
        
      }
    );
  }
}