class Course{
  final String id;
  final String courseCode;
  final String courseName;
  final String lecturerId;

  Course({required this.id, required this.courseCode, required this.courseName, required this.lecturerId});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      courseCode: json['courseCode'],
      courseName: json['courseName'],
      lecturerId: json['lecturerId']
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