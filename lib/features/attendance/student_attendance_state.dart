import 'package:attendancetrackerapp/core/models/attendanceresult_model.dart';
import 'package:attendancetrackerapp/core/models/attendancesession_model.dart';

enum StudentAttendanceStatus {
  idle, 
  loadingSession, 
  noSession, 
  sessionAvailable, 
  submitting, 
  success, 
  error
}

class StudentAttendanceState {
  final StudentAttendanceStatus status;
  final AttendanceSession? session;
  final AttendanceResult? result;
  final String? errorMessage;

  StudentAttendanceState({
    required this.status,
    this.session,
    this.result,
    this.errorMessage
  });

  factory StudentAttendanceState.initial() => StudentAttendanceState(status: StudentAttendanceStatus.idle);

  factory StudentAttendanceState.loading() => StudentAttendanceState(status: StudentAttendanceStatus.loadingSession);

  factory StudentAttendanceState.noSession() => StudentAttendanceState(status: StudentAttendanceStatus.noSession);

  factory StudentAttendanceState.sessionFound(AttendanceSession session) => StudentAttendanceState(status: StudentAttendanceStatus.sessionAvailable, session: session);

  factory StudentAttendanceState.submitting() => StudentAttendanceState(status: StudentAttendanceStatus.submitting);

  factory StudentAttendanceState.success(AttendanceResult result) => StudentAttendanceState(status: StudentAttendanceStatus.success, result: result);

  factory StudentAttendanceState.error(String message) => StudentAttendanceState(status: StudentAttendanceStatus.error, errorMessage: message);
}