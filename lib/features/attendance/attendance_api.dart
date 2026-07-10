import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/models/coursestudents_model.dart';

class AttendanceApi{
  final ApiClient _apiClient;

  AttendanceApi(this._apiClient);

  Future<Map<String, dynamic>> getSessionRecords(String sessionId) async {
    try {
      final response = await _apiClient.get("/attendance/sessions/$sessionId/records");
      if (response is Map<String, dynamic>) {
        return response;
      }
      throw Exception("Invalid response format for session records");
      // return response.data;
    } catch(e) {
      rethrow;
    }
  }

  Future<List<StudentSummaryModel>> getCourseStudents(String courseId) async {
    final response = await _apiClient.get('/courses/$courseId/students');
    final List<dynamic> data = response is Map<String, dynamic>
                                ? (response['data'] as List<dynamic>? ?? <dynamic>[])
                                : (response as List<dynamic>);
    return data
        .map((s) => StudentSummaryModel.fromJson(s))
        .toList();
  }

  Future<StudentAttendanceStatsModel> getStudentAttendanceStats(String courseId, String studentId) async {
    final response = await _apiClient.get('/courses/$courseId/students/$studentId/attendance');
    final Map<String, dynamic> data = response is Map<String, dynamic>
                                        ? response
                                        : <String, dynamic>{};
    return StudentAttendanceStatsModel.fromJson(data);
  }
}