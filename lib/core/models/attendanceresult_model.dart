class AttendanceResult {
  final String id;
  final double distance;
  final bool flagged;

  AttendanceResult({
    required this.id,
    required this.distance,
    required this.flagged,
  });

  factory AttendanceResult.fromJson(Map<String, dynamic> json) {
    return AttendanceResult(
      id: json['id'],
      distance: json['distance'].toDouble(),
      flagged: json['flagged'],
    );
  }
}