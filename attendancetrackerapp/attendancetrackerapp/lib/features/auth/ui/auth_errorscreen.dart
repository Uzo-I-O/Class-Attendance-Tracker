import 'package:attendancetrackerapp/features/auth/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthErrorscreen extends StatelessWidget {
  final String message;

  const AuthErrorscreen({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding:   const EdgeInsets.all(16.0), 
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Visual error cue
              const Icon(Icons.cloud_off_rounded, color: Colors.redAccent, size: 80,),
              const SizedBox(height: 24,),

              // Heading
              Text('Something went wrong', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),),
              const SizedBox(height: 12,),

              // 3. Dynamic Error Message
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 40,),

              // 4. Retry Button (Primary Action)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.read<AuthProvider>().restoreSession(), 
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  )
                )
              ),
              const SizedBox(height: 12,),

              // 5. Logout/Reset Button (Secondary Action)
              TextButton(
                onPressed: () => context.read<AuthProvider>().logout(),
                child: const Text('Back to login'),
              )
            ],
          )
        )
      ),
    );
  } 
}