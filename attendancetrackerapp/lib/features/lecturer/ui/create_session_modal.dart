import 'package:attendancetrackerapp/features/lecturer/attendanceSessions_provider.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';

class CreateSessionModal extends StatefulWidget{
  final String courseId;

  const CreateSessionModal({super.key, required this.courseId});

  @override
  State<CreateSessionModal> createState() => _CreateSessionModalState();
}

class _CreateSessionModalState extends State<CreateSessionModal> {
  int _durationMinutes = 60;
  bool _isLocating = false;

  Future<void> _startSession() async {
    setState(() => _isLocating = true);

    try {
      // 1. Get GPS Location
      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      //Position position = await Geolocator.getCurrentPosition();

      // 2. Call Provider
      final result = await context.read<AttendanceSessionsProvider>().createSession(courseId: widget.courseId, durationMinutes: _durationMinutes);

      if (mounted && result != null) {
        _showPinDialog(result.pin);  // AI gave me _showPinDialog(result['pin']);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: ${e.toString()}"))
      );
    } finally {
      setState(() => _isLocating = false);
    }
  }

  void _showPinDialog(String pin) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text("Session Started!"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Share this PIN with your students:"),
            const SizedBox(height: 20,),
            Text(pin, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 4),)
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Done'))
        ],
      )
    ).then((_) => Navigator.pop(context));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, top: 20, left: 20, right: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("Start Attendance Session", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          const SizedBox(height: 20,),
          Text("Duration: $_durationMinutes minutes"),
          Slider(
            value: _durationMinutes.toDouble(), 
            min: 10,
            max: 180,
            divisions: 17,
            onChanged: (val) => setState(() => _durationMinutes = val.toInt())
          ),
          const SizedBox(height: 20,),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isLocating ? null : _startSession, 
              child: _isLocating 
                 ? const CircularProgressIndicator() 
                 : const Text("Get Location & Start")
            ),
          ),
          const SizedBox(height: 20,)
        ],
      ),
    );
  }
}