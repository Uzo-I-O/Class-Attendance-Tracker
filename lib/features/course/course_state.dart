import 'package:attendancetrackerapp/core/models/course_model.dart';

enum CourseStatus {
  idle,
  loadingAll,
  loadingEnrolled,
  loaded,
  enrolling,
  withdrawing,
  error
}

class CourseState {
  final CourseStatus status;
  final List<Course> allCourses;
  final List<Course> enrolledCourses;
  final String? errorMessage;
  final String? lastActionCourseId;

  //Private constructor
  const CourseState._({
    required this.status,
    this.allCourses = const [],
    this.enrolledCourses = const [],
    this.errorMessage,
    this.lastActionCourseId
  });

  // 1. Initial State
  factory CourseState.initial () => const CourseState._(status: CourseStatus.idle);

  // 2. Loading All Courses (Preserve current enrolled list)
  factory CourseState.loadingAll(List<Course> currentEnrolled) =>  CourseState._(status: CourseStatus.loadingAll, enrolledCourses: currentEnrolled);

  // 3. Loading Enrolled Courses (Preserve current discovery list)
  factory CourseState.loadingEnrolled(List<Course> currentAll) => CourseState._(status: CourseStatus.loadingEnrolled, allCourses: currentAll);

  // 4. Success State
  factory CourseState.loaded({required List<Course> all, required List<Course> enrolled}) => CourseState._(status: CourseStatus.loaded, allCourses: all, enrolledCourses: enrolled);

  // 5. Enrolling (Track specific ID for card-level spinners)
  factory CourseState.enrolling({required String courseId, required List<Course> all, required List<Course> enrolled}) => CourseState._(status: CourseStatus.enrolling, allCourses: all, enrolledCourses: enrolled, lastActionCourseId: courseId);

  // 6. Withdrawing
  factory CourseState.withdrawing({required String courseId, required List<Course> all, required List<Course> enrolled}) => CourseState._(status: CourseStatus.withdrawing, allCourses: all, enrolledCourses: enrolled, lastActionCourseId: courseId);

  // 7. Error state
  factory CourseState.error(String message, {required List<Course> all, required List<Course> enrolled}) => CourseState._(status: CourseStatus.error, allCourses: all, enrolledCourses: enrolled, errorMessage: message);
}