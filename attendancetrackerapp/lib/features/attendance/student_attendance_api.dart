import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/models/attendanceresult_model.dart';
import 'package:attendancetrackerapp/core/models/attendancesession_model.dart';

class StudentAttendanceApi {
  final ApiClient _apiClient;

  StudentAttendanceApi(this._apiClient);

  Future<AttendanceSession?> fetchActiveSession(String courseId) async {
    final response = await _apiClient.get("/attendance/$courseId/session/active");
    if (response == null) return null;
    return AttendanceSession.fromJson(response as Map<String, dynamic>);
    // if (response == null || response['session'] == null) {
    //   return null;
    // }
    // return AttendanceSession.fromJson(response['session']);
  }

  Future<AttendanceResult> markAttendance({required String courseId, required String pin, required double latitude, required double longitude}) async {
    final response = await _apiClient.post('/attendance/mark', {
      'courseId': courseId,
      'pin': pin,
      'latitude': latitude,
      'longitude': longitude
    });

    return AttendanceResult.fromJson(response);
  }
}