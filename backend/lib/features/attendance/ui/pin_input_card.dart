import 'package:flutter/material.dart';

class PinInputCard extends StatelessWidget {
  final bool isLoading;
  final String? errorText;
  final TextEditingController controller;
  final VoidCallback onSubmit;

  const PinInputCard({super.key, required this.isLoading, required this.errorText, required this.controller, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter session pin',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8,),
            const Text(
              'Ask your lecturer for the 6-digit attendance code.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24,),
            TextField(
              controller: controller,
              enabled: !isLoading,
              keyboardType: TextInputType.number,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, letterSpacing: 8, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                counterText: "",
                errorText: errorText,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                hintText: "000000"
              ),
            ),
            const SizedBox(height: 24,),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : onSubmit, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(8))
                ),
                child: isLoading 
                    ? const CircularProgressIndicator(color: Colors.white,)
                    : const Text('Submit Attendance', style: TextStyle(fontSize: 16),)
              ),
            )
          ],
        ),
      ),
    );
  }
}