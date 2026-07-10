import 'package:attendancetrackerapp/features/lecturer/lecturer_courses_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateCourseModal extends StatefulWidget{
  const CreateCourseModal({super.key});

  @override
  State<CreateCourseModal> createState() => _CreateCourseModalState();
}

class _CreateCourseModalState extends State<CreateCourseModal> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await context.read<LecturerCoursesProvider>().createCourse(_nameController.text.trim(), _codeController.text.trim().toUpperCase());

    if (mounted && success) {
      Navigator.pop(context); // Close modal on success
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Course created successfully!"))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // This padding ensures the modal sits above the keyboard
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 20,
        left: 20,
        right: 20,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Create New Course", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            const SizedBox(height: 20,),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Course Name', border: OutlineInputBorder()),
              validator: (v) => v!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 15,),
            TextFormField(
              controller: _codeController,
              decoration: const InputDecoration(labelText: "Course Code (e.g., DCIT101)", border: OutlineInputBorder()),
              validator: (v) => v!.isEmpty ? "Required" : null,
            ),
            const SizedBox(height: 20,),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _submit, 
                child: const Text("Create Course")
              ),
            ),

            //New thing AI gave me
            const SizedBox(height: 12,),
            Consumer<LecturerCoursesProvider>(
              builder: (_, provider, __) => provider.errorMessage != null
                  ? Text(
                    provider.errorMessage!,
                    style: const TextStyle(color: Colors.red, fontSize: 14),
                    textAlign: TextAlign.center,
                    )
                  : const SizedBox.shrink(),
            ),
            const SizedBox(height: 20,)
          ],
        )
      ),
    );
  }
}