import 'package:attendancetrackerapp/core/models/attendancesession_model.dart';
import 'package:attendancetrackerapp/core/services/location_service.dart';
import 'package:attendancetrackerapp/features/course/course_api.dart';
import 'package:flutter/material.dart';

class AttendanceSessionsProvider extends ChangeNotifier{
  final CourseApi _courseApi;
  final LocationService _locationService;

  AttendanceSessionsProvider(this._courseApi, this._locationService);

  bool _isSubmitting = false;
  bool _isLoading = false;
  List<AttendanceSession> _sessions = [];

  bool get isSubmitting => _isSubmitting;
  bool get isLoading => _isLoading;
  List<AttendanceSession> get sessions => _sessions;

  // Fetch history of sessions for a specific course
  Future<void> fetchSessions(String courseId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _sessions = await _courseApi.getSessionsByCourse(courseId);
    } catch (e) {
      debugPrint("Error fetching sessions: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Create a new session
  Future<AttendanceSession?> createSession({
    required String courseId,
    required int durationMinutes
  }) async {
    _isSubmitting = true;
    notifyListeners();

    try {
      final coordinates = await _locationService.getCurrentLocation();
      final newSession = await _courseApi.createSession(courseId: courseId, latitude: coordinates.latitude, longitude: coordinates.longitude, durationMinutes: durationMinutes);

      // Add the new session to the top of the list locally
      _sessions.insert(0, newSession);
      return newSession;
    } catch (e) {
      rethrow; // Let the UI handle the specific error message
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}