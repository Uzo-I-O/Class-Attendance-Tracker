import 'package:attendancetrackerapp/core/models/attendancesession_model.dart';
import 'package:flutter/material.dart';

class AttendanceSessionCard extends StatelessWidget{
  final AttendanceSession session;

  const AttendanceSessionCard({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: session.expiresAt.isAfter(DateTime.now()) ? Colors.green : Colors.grey,
          child: Icon(session.expiresAt.isAfter(DateTime.now()) ? Icons.bolt : Icons.history, color: Colors.white,),
        ),
        title: Text("PIN: ${session.pin}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
        subtitle: Text("Expires: ${session.expiresAt.toString().substring(0, 16)}"),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: session.expiresAt.isAfter(DateTime.now()) ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4)
          ),
          child: Text(
            session.expiresAt.isAfter(DateTime.now()) ? "ACTIVE" : "EXPIRED",
            style: TextStyle(color: session.expiresAt.isAfter(DateTime.now()) ? Colors.green : Colors.red, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}