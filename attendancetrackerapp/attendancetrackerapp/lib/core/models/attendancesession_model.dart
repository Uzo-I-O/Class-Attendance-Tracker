class AttendanceSession {
  final String id;
  final String courseId;
  final DateTime expiresAt;
  final String pin;

  AttendanceSession({
    required this.id,
    required this.courseId,
    required this.expiresAt,
    required this.pin,
  });

  factory AttendanceSession.fromJson(Map<String, dynamic> json) {
    return AttendanceSession(
      id: json['id'],
      courseId: json['courseId'],
      expiresAt: DateTime.parse(json['expiresAt']),
      pin: json['pin'],
    );
  }
}