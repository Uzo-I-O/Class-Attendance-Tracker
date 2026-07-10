import 'package:attendancetrackerapp/core/models/attendancerecord_model.dart';
import 'package:attendancetrackerapp/features/attendance/attendance_api.dart';
import 'package:flutter/material.dart';

class AttendanceRecordsProvider extends ChangeNotifier{
  final AttendanceApi _attendanceApi;

  AttendanceRecordsProvider(this._attendanceApi);

  List<AttendanceRecord> _records = [];
  bool _isLoading = false;
  String? _error = null;
  int _totalCount = 0;
  int _flaggedCount = 0;
  bool _sessionEnded = false;

  //Public Getters: Create read-only getters for all private variables.
  List<AttendanceRecord> get records => _records;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get totalCount => _totalCount;
  int get flaggedCount => _flaggedCount;
  bool get sessionEnded => _sessionEnded;

  Future<void> fetchSessionRecords(String sessionId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final data = await _attendanceApi.getSessionRecords(sessionId);

      // Map JSON to AttendanceRecord list
      final List<dynamic> recordsJson = data['records'];
      _records = recordsJson.map((json) => AttendanceRecord.fromJson(json)).toList();

      // Compute stats
      _totalCount = _records.length;
      _flaggedCount = _records.where((r) => r.flagged).length;

      // Check if session is ended (expiresAt is from the API result)
      final DateTime expiresAt = DateTime.parse(data['expiresAt']);
      _sessionEnded = DateTime.now().isAfter(expiresAt);
    } catch(e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clear() {
    _records = [];
    _isLoading = false;
    _error = null;
    _totalCount = 0;
    _flaggedCount = 0;
    _sessionEnded = false;
    notifyListeners();
  }
}