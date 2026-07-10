import 'package:attendancetrackerapp/features/course/course_api.dart';
import 'package:flutter/material.dart';

class LecturerCoursesProvider extends ChangeNotifier {
  final CourseApi _courseApi;

  LecturerCoursesProvider(this._courseApi);

  List<dynamic> _courses = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<dynamic> get courses => _courses;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchOwnedCourses() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _courses = await _courseApi.getLecturerCourses();
    } catch (e) {
      _errorMessage = "Failed to load courses: $e";
      rethrow; // I just added this
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createCourse(String name, String code) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _courseApi.createCourse(code, name);
      await fetchOwnedCourses(); // Refresh list automatically
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

    Future<bool> deleteCourse(String courseId) async {
      _isLoading = true;
      notifyListeners();

      try {
        await _courseApi.deleteCourse(courseId);
        // Remove from local list so UI updates without a refresh
        _courses.removeWhere((course) => course.id == courseId);
        return true;
      } catch (e) {
        _errorMessage = e.toString();
        return false;
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    }

}