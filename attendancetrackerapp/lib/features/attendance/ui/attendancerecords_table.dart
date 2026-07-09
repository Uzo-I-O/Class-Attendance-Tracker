import 'package:attendancetrackerapp/core/models/attendancerecord_model.dart';
import 'package:attendancetrackerapp/features/attendance/ui/attendancerecord_row.dart';
import 'package:flutter/material.dart';

class AttendanceRecordsTable extends StatelessWidget{
  final List<AttendanceRecord> records;

  const AttendanceRecordsTable({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.grey.shade100,
          child: const Row(
            children: [
              SizedBox(width: 30, child: Text('No.', style: TextStyle(fontWeight: FontWeight.bold),),),
              Expanded(flex: 3, child: Text('Student ID', style: TextStyle(fontWeight: FontWeight.bold),)),
              Expanded(flex: 2, child: Text('Time', style: TextStyle(fontWeight: FontWeight.bold),)),
              Expanded(flex: 2, child: Text('Dist.', style: TextStyle(fontWeight: FontWeight.bold),)),
              Icon(Icons.flag_outlined, size: 20,)
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: records.length,
          itemBuilder: (context, index) => AttendanceRecordRow(index: index, record: records[index])
        )
      ],
    );
  }
}