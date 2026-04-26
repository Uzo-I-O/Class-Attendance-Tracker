class Course{
  final String id;
  final String courseCode;
  final String courseName;
  final String lecturerId;
  final String? lecturerName;
  final String? lecturerStaffId;
  final int? studentCount;

  Course({required this.id, required this.courseCode, required this.courseName, required this.lecturerId, this.lecturerName, this.lecturerStaffId, this.studentCount});

  factory Course.fromJson(Map<String, dynamic> json) {
    final countMap = json['_count'] as Map<String, dynamic>?;
    final countFromMap = (countMap?['enrollment'] as num?)?.toInt();
    final countDirect = (json['studentCount'] as num?)?.toInt();

    return Course(
      id: json['id'] as String,
      courseCode: json['courseCode'] as String,
      courseName: json['courseName'] as String,
      lecturerId: json['lecturerId'] as String,
      lecturerName: json['lecturerName'] as String?,
      lecturerStaffId: json['lecturerStaffId'] as String?,
      studentCount: countFromMap ?? countDirect
        //Former code for 'studentCount'
            //(json['_count'] is Map)
          // ? json['_count']['enrollment'] as int?
          // : json['studentCount'] as int?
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