class StudentSummaryModel {
  final String id;
  final String name;
  final String studentId;

  StudentSummaryModel({required this.id, required this.name, required this.studentId});

  factory StudentSummaryModel.fromJson(Map<String, dynamic> json) {
    return StudentSummaryModel(
      id: json['id'], 
      name: json['name'] ?? 'Unknown', 
      studentId: json['studentId'] ?? 'N/A'
    );
  }
}

class StudentSessionAttendance {
  final String sessionId;
  final DateTime date;
  final String status; // PRESENT, ABSENT, FLAGGED

  StudentSessionAttendance({required this.sessionId, required this.date, required this.status});

  factory StudentSessionAttendance.fromJson(Map<String, dynamic> json) {
    return StudentSessionAttendance(
      sessionId: json['sessionId'], 
      date: DateTime.parse(json['sessionDate']), 
      status: json['status']
    );
  }
}

class StudentAttendanceStatsModel {
  final int totalSessions;
  final int presentCount;
  final int absentCount;
  final int flaggedCount;
  final List<StudentSessionAttendance> sessions;

  StudentAttendanceStatsModel({
    required this.totalSessions,
    required this.presentCount,
    required this.absentCount,
    required this.flaggedCount,
    required this.sessions
  });

  // Percentage calculation logic
  double get attendancePercentage {
    if (totalSessions == 0) return 0.0;
    return (presentCount/totalSessions)*100;
  }

  factory StudentAttendanceStatsModel.fromJson(Map<String, dynamic> json) {
    return StudentAttendanceStatsModel(
      totalSessions: json['totalSessions'], 
      presentCount: json['presentCount'], 
      absentCount: json['absentCount'], 
      flaggedCount: json['flaggedCount'], 
      sessions: (json['sessionBreakdown'] as List)
          .map((s) => StudentSessionAttendance.fromJson(s))
          .toList()
    );
  }
}