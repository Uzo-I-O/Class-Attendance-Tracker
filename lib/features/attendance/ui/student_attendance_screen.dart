// import 'package:attendancetrackerapp/features/attendance/student_attendance_provider.dart';
// import 'package:attendancetrackerapp/features/attendance/student_attendance_state.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// class StudentAttendanceScreen extends StatefulWidget{
//   final String courseId;
//   const StudentAttendanceScreen({super.key, required this.courseId});

//   @override
//   State<StudentAttendanceScreen> createState() => _StudentAttendanceScreenState();
// }

// class _StudentAttendanceScreenState extends State<StudentAttendanceScreen> {
//   final _pinController = TextEditingController();

//   @override
//   void initState() {
//     super.initState();
//     //kick off the session check immediately
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<StudentAttendanceProvider>().checkActiveSession(widget.courseId);
//     });
//   }

//   @override
//   Widget build (BuildContext context) {
//     final state = context.watch<StudentAttendanceProvider>().state;

//     return Scaffold(
//       appBar: AppBar(title: const Text('Mark Attendance'),),
//       body: _buildBody(state),
//     );
//   }

//   Widget _buildBody(StudentAttendanceState state) {
//     switch (state.status) {
//       case StudentAttendanceStatus.loadingSession:
//         return const Center(child: CircularProgressIndicator());

//       case StudentAttendanceStatus.noSession:
//         return const Center(child: Text("No active session found for this course."));

//       case StudentAttendanceStatus.sessionAvailable:
//       case StudentAttendanceStatus.submitting:
//         return _buildPinInput(state);

//       case StudentAttendanceStatus.success:
//         return const Center(child: Icon(Icons.check_circle, color: Colors.green, size: 100));

//       case StudentAttendanceStatus.error:
//         return Center(child: Text(state.errorMessage ?? "Error occured"));

//       default:
//         return const SizedBox.shrink();
//     }
//   }

//   Widget _buildPinInput(StudentAttendanceState state) {
//     final isSubmitting = state.status == StudentAttendanceStatus.submitting;
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           TextField(
//             controller: _pinController,
//             decoration: const InputDecoration(labelText: "Enter Session PIN"),
//             keyboardType: TextInputType.number,
//             enabled: !isSubmitting,
//           ),
//           const SizedBox(height: 20,),
//           ElevatedButton(
//             onPressed: isSubmitting 
//               ? null
//               : () => context.read<StudentAttendanceProvider>().submitAttendance(widget.courseId, _pinController.text), 
//             child: isSubmitting ? const CircularProgressIndicator() : const Text('Check In'),
//           )
//         ],
//       ),
//     );
//   }
// }