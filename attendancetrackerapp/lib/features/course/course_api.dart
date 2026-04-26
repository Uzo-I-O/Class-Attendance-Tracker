
import 'package:attendancetrackerapp/core/api/api_client.dart';
import 'package:attendancetrackerapp/core/models/attendancesession_model.dart';
import 'package:attendancetrackerapp/core/models/course_model.dart';

class CourseApi {
  final ApiClient _apiClient;

  //a constructor that accepts an ApiClient instance and assigns it to your private field
  CourseApi(this._apiClient);

  Future<List<Course>> getAllCourses() async {
    // Hits GET /courses/all to find new courses
    final response = await _apiClient.get('/courses/all');

    // Assuming the backend returns { "courses": [...] } 
    // or a direct List [...]
    final List<dynamic> data = (response is Map) ? response['courses'] : response;

    //Use the .map() function to convert every item in that list into a Course object using Course.fromJson
    return data.map((json) => Course.fromJson(json)).toList();
  }

  // Hits GET /courses/enrolled for the student's personal list
  Future<List<Course>> getEnrolledCourses() async {
    final response = await _apiClient.get('/courses/enrolled');

    final List<dynamic> data = (response is Map) ? response['courses'] : response;

    return data.map((json) => Course.fromJson(json)).toList();
  }

  Future<Course> createCourse(String courseCode, String courseName) async {
    final response = await _apiClient.post('/courses/', {
      'courseCode': courseCode,
      'courseName': courseName
    });

    // The backend returns the created course object
    return Course.fromJson(response);
  }

  Future<AttendanceSession> createSession({required String courseId, required double latitude, required double longitude, required int durationMinutes}) async {
    final response = await _apiClient.post('/attendance/session', {
      'courseId': courseId,
      'latitude': latitude,
      'longitude': longitude,
      'durationMinutes': durationMinutes
    });

    return AttendanceSession.fromJson(response);
  } // This might cause an error because I have no idea how the user is getting the courseId

  Future<List<Course>> getLecturerCourses() async {
    final response = await _apiClient.get('/courses/myCourses');

    final List<dynamic> data = (response is Map) ? response['data'] : response;

    return data.map((json) => Course.fromJson(json)).toList();
  }

  Future<List<AttendanceSession>> getSessionsByCourse(String courseId) async {
    final response = await _apiClient.get('/courses/$courseId/sessions');

    final List<dynamic> data = (response is Map) ? response['data'] : response;

    return data.map((json) => AttendanceSession.fromJson(json)).toList();
  } // This might cause an error because the AttendanceSession model is different from what the backend is expecting

  Future<EnrollmentResult> enrollInCourse(String courseId) async {
    final response = await _apiClient.post('/courses/enroll', {'courseId': courseId});

    return EnrollmentResult.fromJson(response);
  }

  // Hits DELETE /courses/{courseId}/enroll
  Future<void> withdrawFromCourse(String courseId) async {
    await _apiClient.delete('/courses/$courseId/enroll');
  }

  Future<void> deleteCourse(String courseId) async {
    await _apiClient.delete('/courses/$courseId');
  }
}