import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LecturerNavigator extends StatelessWidget {
  const LecturerNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lecturer Portal'),
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => context.read<AuthProvider>().logout()
          )
        ],
      ),
      body: const Center(child: Text('Lecturer Dashboard'),),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Text('Lecturer Menu', style: TextStyle(color: Colors.white),),
            ),
            ListTile(
              leading: const Icon(Icons.add_box),
              title: const Text('Create New Session'),
              onTap: () {
                
              },
            ),
            ListTile(
              leading: const Icon(Icons.analytics),
              title: const Text('View Attendance Records'),
              onTap: () {
                
              },
            )
          ],
        ),
      ),
    );
  }
}