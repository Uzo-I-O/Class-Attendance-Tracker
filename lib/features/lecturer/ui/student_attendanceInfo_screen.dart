import 'package:attendancetrackerapp/core/models/coursestudents_model.dart';
import 'package:attendancetrackerapp/features/attendance/coursestudents_provider.dart';
import 'package:attendancetrackerapp/features/lecturer/ui/attendance_stats_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class StudentAttendanceInfoScreen extends StatefulWidget{
  final String courseId;
  final String studentId;
  final String studentName;

  const StudentAttendanceInfoScreen({
    super.key,
    required this.courseId,
    required this.studentId,
    required this.studentName
  });

  @override
  State<StudentAttendanceInfoScreen> createState() => _StudentAttendanceInfoScreenState();
}

class _StudentAttendanceInfoScreenState extends State<StudentAttendanceInfoScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => context.read<CourseStudentsProvider>().fetchStudentAttendance(widget.courseId, widget.studentId));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CourseStudentsProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(widget.studentName),),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator(),)
          : SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                if (provider.selectedStats != null) ...[
                  AttendanceStatsCard(stats: provider.selectedStats!),
                  const SizedBox(height: 20,),
                  _buildSessionTable(provider.selectedStats!.sessions)
                ]
              ],
            ),
          ),
    );
  }

  Widget _buildSessionTable(List<StudentSessionAttendance> sessions) {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {
        0: FixedColumnWidth(40),
        1: FlexColumnWidth(),
        2: FixedColumnWidth(100)
      },
      children: [
        const TableRow(
          decoration: BoxDecoration(color: Colors.blueGrey),
          children: [
            Padding(padding: EdgeInsets.all(8), child: Text('No.', style: TextStyle(color: Colors.white),),),
            Padding(padding: EdgeInsets.all(8), child: Text('Date', style: TextStyle(color: Colors.white),),),
            Padding(padding: EdgeInsets.all(8), child: Text('Status', style: TextStyle(color: Colors.white),),),
          ]
        ),
        ...sessions.asMap().entries.map((entry) {
          int idx = entry.key;
          var session = entry.value;
          return TableRow(
            children: [
              Padding(padding: const EdgeInsets.all(8), child: Text("${idx+1}"),),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(DateFormat("dd/MM/yyyy").format(session.date)),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  session.status,
                  style: TextStyle(
                    color: session.status == 'PRESENT' ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold
                  ),
                ),
              )
            ]
          );
        })
      ],
    );
  }
}