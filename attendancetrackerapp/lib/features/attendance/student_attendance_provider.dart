 import 'package:attendancetrackerapp/core/services/location_service.dart';
import 'package:attendancetrackerapp/features/attendance/student_attendance_api.dart';
import 'package:attendancetrackerapp/features/attendance/student_attendance_state.dart';
import 'package:flutter/material.dart';

class StudentAttendanceProvider extends ChangeNotifier  {
  final StudentAttendanceApi _attendanceApi;
  final LocationService _locationService;

  StudentAttendanceState _state = StudentAttendanceState.initial();
  StudentAttendanceState get state => _state;

  StudentAttendanceProvider({
    required attendanceApi,
    required locationService
  }): _attendanceApi = attendanceApi, _locationService = locationService;

  Future<void> checkActiveSession(String courseId) async {
    _state = StudentAttendanceState.loading();
    notifyListeners();

    try {
      final session =await _attendanceApi.fetchActiveSession(courseId);
      _state = session != null ? StudentAttendanceState.sessionFound(session) : StudentAttendanceState.noSession();
    } catch (e) {
      _state = StudentAttendanceState.error("Failed to check for sessions.");
    } finally {
      notifyListeners();
    }
  }

  Future<void> submitAttendance(String courseId, String pin) async {
    _state = StudentAttendanceState.submitting();
    notifyListeners();

    try {
      // 1. Get GPS
      final coordinates = await _locationService.getCurrentLocation();

      // 2. Call API
      final response = await _attendanceApi.markAttendance(courseId: courseId, pin: pin, latitude: coordinates.latitude, longitude: coordinates.longitude);

      _state = StudentAttendanceState.success(response);
    } catch (e) {
      _state = StudentAttendanceState.error(e.toString());
    } finally {
      notifyListeners();
    }
  }
 }