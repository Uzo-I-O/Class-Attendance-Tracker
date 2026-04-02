import 'package:flutter/material.dart';

class AttendanceResultDialog extends StatelessWidget {
  final bool isFlagged;
  final double distance;
  final VoidCallback onClose;

  const AttendanceResultDialog({super.key, required this.isFlagged, required this.distance, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Icon(
        isFlagged ? Icons.warning_amber_rounded : Icons.check_circle_outline,
        color: isFlagged ? Colors.orange : Colors.green,
        size: 64,
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isFlagged ? 'Location Flagged' : 'Attendance Recorded',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12,),
          Text(
            isFlagged
              ? "Your attendance was marked, but you are ${distance.toStringAsFixed(1)}m away from the classroom. This has been flagged for the lecturer"
              : "Successfully checked in.",
            textAlign: TextAlign.center,
          )
        ],
      ),
      actions: [
        TextButton(
          onPressed: onClose, 
          child: const Text('Close', style: TextStyle(fontSize: 16),)
        )
      ],
    );
  }
}