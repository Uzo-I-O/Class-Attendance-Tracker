import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:attendancetrackerapp/features/course/course_api.dart';
import 'package:attendancetrackerapp/features/course/course_state.dart';
import 'package:flutter/material.dart';

class CourseProvider extends ChangeNotifier {
  final CourseApi _courseApi;
  final AuthProvider _authProvider;

  CourseState _state = CourseState.initial();

  // Public getter - UI reads this, but cannot change it directly
  CourseState get state => _state;

  CourseProvider({
    required CourseApi courseApi,
    required AuthProvider authProvider
  }) : _courseApi = courseApi,
       _authProvider = authProvider {
        // Auth Coupling: Listen for logout to clear course data
        _authProvider.addListener(_handleAuthChange);
       }

  void _handleAuthChange() {
    // Access .state first, then .isAuthenticated
    if (!_authProvider.state.isAuthenticated) {
      _reset();
    }
  }

  void _reset() {
    _state = CourseState.initial();
    notifyListeners();
  }

  // 1. Fetch all available courses for discovery
  Future<void> loadAllCourses() async{
    _state = CourseState.loadingAll(_state.enrolledCourses);
    notifyListeners();

    try {
      final courses = await _courseApi.getAllCourses();
      _state = CourseState.loaded(all: courses, enrolled: _state.enrolledCourses);
    } catch (e) {
      _state = CourseState.error(e.toString(), all: _state.allCourses, enrolled: _state.enrolledCourses);
    } finally {
      notifyListeners();
    }
  }

  // 2. Fetch courses the student is currently signed up for
  Future<void> loadEnrolledCourses() async {
    _state = CourseState.loadingEnrolled(_state.allCourses);
    notifyListeners();

    try {
      final myCourses = await _courseApi.getEnrolledCourses();
      _state = CourseState.loaded(all: _state.allCourses, enrolled: myCourses);
    } catch (e) {
      _state = CourseState.error(e.toString(), all: _state.allCourses, enrolled: _state.enrolledCourses);
    } finally {
      notifyListeners();
    }
  }

  // 3. Join a new course
  Future<void> enrollInCourse(String courseId) async {
    _state = CourseState.enrolling(courseId: courseId, all: _state.allCourses, enrolled: _state.enrolledCourses);
    notifyListeners();

    try {
      await _courseApi.enrollInCourse(courseId);
      // Re-fetch list from server to ensure data integrity
      await loadEnrolledCourses();
    } catch (e) {
      _state = CourseState.error(e.toString(), all: _state.allCourses, enrolled: _state.enrolledCourses);
    } finally {
      notifyListeners();
    }
  }

  // Withdraw from a course
  Future<void> withdrawFromCourse(String courseId) async {
    _state = CourseState.withdrawing(courseId: courseId, all: _state.allCourses, enrolled: _state.enrolledCourses);
    notifyListeners();

    try {
      await _courseApi.withdrawFromCourse(courseId);
      // Re-fetch list to update dashboard
      await loadEnrolledCourses();
    } catch (e) {
      _state = CourseState.error(e.toString(), all: _state.allCourses, enrolled: _state.enrolledCourses);
    } finally {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authProvider.removeListener(_handleAuthChange);
    super.dispose();
  }
}