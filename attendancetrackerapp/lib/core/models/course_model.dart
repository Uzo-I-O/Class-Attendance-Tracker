class Course{
  final String id;
  final String courseCode;
  final String courseName;

  Course({required this.id, required this.courseCode, required this.courseName});

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      courseCode: json['courseCode'],
      courseName: json['courseName'],
    );
  }
}