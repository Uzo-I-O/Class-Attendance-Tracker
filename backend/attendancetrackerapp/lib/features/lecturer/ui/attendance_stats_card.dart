import 'package:attendancetrackerapp/core/models/coursestudents_model.dart';
import 'package:flutter/material.dart';

class AttendanceStatsCard extends StatelessWidget{
  final StudentAttendanceStatsModel stats;

  const AttendanceStatsCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              "${stats.attendancePercentage.toStringAsFixed(1)}%",
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const Text('Attendance Rate'),
            const Divider(height: 24,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem('Total', stats.totalSessions.toString(), Colors.black),
                _statItem('Present', stats.presentCount.toString(), Colors.green),
                _statItem('Absent', stats.absentCount.toString(), Colors.red),
                _statItem('Flagged', stats.flaggedCount.toString(), Colors.orange),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _statItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color),),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey),)
      ],
    );
  }
}