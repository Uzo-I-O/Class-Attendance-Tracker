import 'package:flutter/material.dart';

class AttendanceSummaryCard extends StatelessWidget{
  final int total;
  final int flagged;

  const AttendanceSummaryCard({super.key, required this.total, required this.flagged});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatColumn('Total Present', total.toString(), Colors.blue),
            _buildStatColumn('Flagged', flagged.toString(), flagged>0 ? Colors.red : Colors.green)
          ],
        ),
      ),
    );
  }

  Widget _buildStatColumn(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 14, color: Colors.grey),),
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),)
      ],
    );
  }
}