class AttendanceRecord{
  final String id;
  final String studentName;
  final String studentRegId;
  final DateTime createdAt;
  final double distance;
  final bool flagged; 

  AttendanceRecord({
    required this.id,
    required this.studentName,
    required this.studentRegId,
    required this.createdAt,
    required this.distance,
    required this.flagged
  });

  // Factory constructor to create an AttendanceRecord from JSON
  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      id: json['id'] as String, 
      // Mapping the custom keys from your Service's return object
      studentName: json['studentName'] ?? 'Unknown Student', 
      studentRegId: json['studentRegId'] ?? 'N/A', 
      // Convert the ISO8601 string from Prisma to a DateTime object
      createdAt: json['time'] != null
          ? DateTime.parse(json['time'])
          : DateTime.now(), 
      // Ensure the distance is treated as a double
      distance: (json['distance'] as num).toDouble(), 
      flagged: json['flagged'] as bool? ?? false
    );
  }

  // Method to convert an AttendanceRecord instance back to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentName': studentName,
      'studentRegId': studentRegId,
      'time': createdAt.toIso8601String(),
      'distance': distance,
      'flagged': flagged
    };
  }
}