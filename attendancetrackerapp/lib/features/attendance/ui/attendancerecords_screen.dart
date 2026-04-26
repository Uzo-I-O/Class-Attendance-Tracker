import 'package:attendancetrackerapp/features/attendance/attendanceRecords_provider.dart';
import 'package:attendancetrackerapp/features/attendance/ui/attendancerecords_table.dart';
import 'package:attendancetrackerapp/features/attendance/ui/attendancesummary_card.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AttendanceRecordsScreen extends StatefulWidget{
  final String sessionId;
  final String courseName;
  final DateTime sessionDate;

  const AttendanceRecordsScreen({super.key, required this.sessionId, required this.courseName, required this.sessionDate});

  @override
  State<AttendanceRecordsScreen> createState() => _AttendanceRecordsScreenState();

}

class _AttendanceRecordsScreenState extends State<AttendanceRecordsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AttendanceRecordsProvider>().fetchSessionRecords(widget.sessionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceRecordsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.courseName, style: const TextStyle(fontSize: 18),),
            Text(
              DateFormat('dd/MM/yyyy').format(widget.sessionDate),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
            )
          ],
        ),
      ),
      body: _buildBody(provider),
    );
  }

  Widget _buildBody(AttendanceRecordsProvider provider) {
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator(),);
    }

    if (provider.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Error: ${provider.error}"),
            ElevatedButton(
              onPressed: () => provider.fetchSessionRecords(widget.sessionId), 
              child: const Text('Retry')
            )
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => provider.fetchSessionRecords(widget.sessionId),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (provider.sessionEnded)
              AttendanceSummaryCard(total: provider.totalCount, flagged: provider.flaggedCount),
            const SizedBox(height: 16,),
            if (provider.records.isEmpty)
              const Center(child: Padding(
                padding: EdgeInsets.only(top: 40),
                child: Text('No records found for this session.'),
              ),)
            else 
              AttendanceRecordsTable(records: provider.records)
          ],
        ),
      ),
    );
  }
}