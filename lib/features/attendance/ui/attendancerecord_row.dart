import 'package:attendancetrackerapp/core/models/attendancerecord_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AttendanceRecordRow extends StatelessWidget{
  final int index;
  final AttendanceRecord record;

  const AttendanceRecordRow({super.key, required this.index, required this.record});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
        color: record.flagged ? Colors.red.withOpacity(0.05) : null
      ),
      child: Row(
        children: [
          SizedBox(width: 30, child: Text("${index+1}"),),
          Expanded(flex: 3, child: Text(record.studentRegId)),
          Expanded(flex: 2, child: Text(DateFormat('HH:mm').format(record.createdAt))),
          Expanded(flex: 2, child: Text("${record.distance.toStringAsFixed(1)}m")),
          Icon(
            record.flagged ? Icons.warning_amber_rounded : Icons.check_circle_outline,
            color: record.flagged ? Colors.red : Colors.green,
            size: 20,
          )
        ],
      ),
    );
  }
}