import 'package:attendancetrackerapp/core/models/coursestudents_model.dart';
import 'package:attendancetrackerapp/features/attendance/attendance_api.dart';
import 'package:flutter/material.dart';

class CourseStudentsProvider extends ChangeNotifier{
  final AttendanceApi _api;

  CourseStudentsProvider(this._api);

  List<StudentSummaryModel> _students = [];
  StudentAttendanceStatsModel? _selectedStats;
  bool _isloading = false;
  String? _error;

  List<StudentSummaryModel> get students => _students;
  StudentAttendanceStatsModel? get selectedStats => _selectedStats;
  bool get isLoading => _isloading;
  String? get error => _error;

  Future<void> fetchCourseStudents(String courseId) async {
    _isloading = true;
    _error = null;
    notifyListeners();
    try {
      _students = await _api.getCourseStudents(courseId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  Future<void> fetchStudentAttendance(String courseId, String studentId) async {
    _isloading = true;
    _error = null;
    notifyListeners();
    try {
      _selectedStats = await _api.getStudentAttendanceStats(courseId, studentId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isloading = false;
      notifyListeners();
    }
  }

  void clearSelectedStudent() {
    _selectedStats = null;
    notifyListeners();
  }
}