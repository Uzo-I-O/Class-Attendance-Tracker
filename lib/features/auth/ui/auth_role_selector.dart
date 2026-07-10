import 'package:flutter/material.dart';

class AuthRoleSelector extends StatelessWidget{
  final String selectedRole;
  final Function(String) onRoleChanged;

  const AuthRoleSelector({super.key, required this.selectedRole, required this.onRoleChanged});

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<String>(
      segments: const [
        ButtonSegment(
          value: 'STUDENT',
          label: Text('Student'),
          icon: Icon(Icons.school)
        ),
        ButtonSegment(
          value: 'LECTURER',
          label: Text('Lecturer'),
          icon: Icon(Icons.work)
        ) 
      ],
      selected: {selectedRole},
      onSelectionChanged: (Set<String> newSelection) {
        onRoleChanged(newSelection.first);
      },
    );
  }
}