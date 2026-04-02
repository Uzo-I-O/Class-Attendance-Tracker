class Course{
  final String id;
  final String courseCode;
  final String courseName;
  final String lecturerId;
  final String? lecturerName;

  Course({required this.id, required this.courseCode, required this.courseName, required this.lecturerId, this.lecturerName});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      courseCode: json['courseCode'],
      courseName: json['courseName'],
      lecturerId: json['lecturerId'],
      lecturerName: json['lecturerName'] as String?
    );
  }
}

class EnrollmentResult{
  final String courseId;
  final String studentId;
  final DateTime enrolledAt;

  EnrollmentResult({required this.courseId, required this.studentId, required this.enrolledAt});

  factory EnrollmentResult.fromJson(Map<String, dynamic> json) {
    return EnrollmentResult(
      courseId: json['courseId'], 
      studentId: json['studentId'], 
      enrolledAt: DateTime.parse(json['enrolledAt'] ?? DateTime.now().toIso8601String())
    );
  }
}