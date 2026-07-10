import 'package:attendancetrackerapp/features/attendance/student_attendance_provider.dart';
import 'package:attendancetrackerapp/features/attendance/student_attendance_state.dart';
import 'package:attendancetrackerapp/features/attendance/ui/attendance_result_dialog.dart';
import 'package:attendancetrackerapp/features/attendance/ui/pin_input_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StudentAttendanceEntryScreen extends StatefulWidget {
  final String courseId;

  const StudentAttendanceEntryScreen({super.key, required this.courseId});

  @override
  State<StudentAttendanceEntryScreen> createState() => _StudentAttendanceEntryScreenState();
}

class _StudentAttendanceEntryScreenState extends State<StudentAttendanceEntryScreen> {
  final TextEditingController _pinController = TextEditingController();
  String? _localError;

  @override
  void initState() {
    super.initState();
    // Step 1: Check if a session is even active for this course
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StudentAttendanceProvider>().checkActiveSession(widget.courseId);
    });
  }

  void _handleSubmit() async {
    // Basic local validation
    if (_pinController.text.length != 6) {
      setState(() => _localError = 'PIN must be 6 digits');
      return;
    }

    setState(() => _localError = null);

    // Step 2: Trigger submission via Provider
    final provider = context.read<StudentAttendanceProvider>();
    await provider.submitAttendance(widget.courseId, _pinController.text);

    // Step 3: If success, show the result dialog
    if (mounted && provider.state.status == StudentAttendanceStatus.success) {
      _showResultDialog(provider.state);
    }
  }

  void _showResultDialog(StudentAttendanceState state) {
    showDialog(
      context: context, 
      barrierDismissible: false,
      builder: (context) => AttendanceResultDialog(
        isFlagged: state.result?.flagged ?? false, 
        distance: state.result?.distance ?? 0.0, 
        onClose: () {
          Navigator.of(context).pop();// Close dialog
          Navigator.pushNamed(context, "courses/enrolled");
        }
      )
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<StudentAttendanceProvider>().state;

    return Scaffold(
      appBar: AppBar(title: const Text('Attendance Entry'),),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildBody(state),
      ),
    );
  }

  Widget _buildBody(StudentAttendanceState state) {
    // Case 1: Initial Loading / Checking Session
    if (state.status == StudentAttendanceStatus.loadingSession){
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16,),
            Text('Checking for active session...')
          ],
        ),
      );
    }

    // Case 2: No session found
    if (state.status == StudentAttendanceStatus.noSession) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.event_busy, size: 64, color: Colors.grey,),
            const SizedBox(height: 16,),
            const Text('No active attendance session found for this course'),
            const SizedBox(height: 16,),
            TextButton(
              onPressed: () => Navigator.pop(context), 
              child: const Text('Go back')
            )
          ],
        ),
      );
    }

    // Case 3 & 4: Active session (Input or Submitting)
    return Center(
      child: SingleChildScrollView(
        child: PinInputCard(
          isLoading: state.status == StudentAttendanceStatus.submitting, 
          errorText: _localError ?? state.errorMessage, 
          controller: _pinController, 
          onSubmit: _handleSubmit
        ),
      ),
    );
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }
}