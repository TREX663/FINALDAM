import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../services/marks_service.dart';

class AddMarks extends StatefulWidget {
  const AddMarks({super.key});

  @override
  State<AddMarks> createState() => _AddMarksState();
}

class _AddMarksState extends State<AddMarks> {
  final TextEditingController markController = TextEditingController();

  String selectedCourse = 'Maths';
  String message = '';

  // sample students (should match login/test students)
  final Map<String, Student> students = {
    'student1': const Student(
      firstName: 'Mey',
      lastName: 'Ghorab',
      email: 'meyghorab@gmail.com',
      group: 'G1',
    ),
    'student2': const Student(
      firstName: 'Student',
      lastName: 'Two',
      email: 'student2@gmail.com',
      group: 'G2',
    ),
  };

  String selectedStudentKey = 'student1';

  final List<String> courses = ['Maths', 'Computer Science', 'Physics'];

  void saveMark() {
    final text = markController.text.trim();
    final value = double.tryParse(text);

    if (value == null || value < 0 || value > 20) {
      setState(() {
        message = 'Invalid mark (0 to 20)';
      });
      return;
    }

    final student = students[selectedStudentKey]!;
    MarksService.setMark(student.email, selectedCourse, value);

    setState(() {
      message = 'Mark $value/20 saved for ${student.firstName} ${student.lastName} ($selectedCourse) ✅';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Mark')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Select which student to add a mark for
            DropdownButtonFormField<String>(
              value: selectedStudentKey,
              decoration: const InputDecoration(
                labelText: 'Student',
                border: OutlineInputBorder(),
              ),
              items: students.entries
                  .map((e) => DropdownMenuItem(value: e.key, child: Text('${e.value.firstName} ${e.value.lastName}')))
                  .toList(),
              onChanged: (v) => setState(() => selectedStudentKey = v!),
            ),
            const SizedBox(height: 12),
            const SizedBox(height: 12),

            // ✅ CHOIX DE LA MATIÈRE
            DropdownButtonFormField<String>(
              initialValue: selectedCourse,
              decoration: const InputDecoration(
                labelText: 'Subject',
                border: OutlineInputBorder(),
              ),
              items: courses
                  .map(
                    (course) => DropdownMenuItem(
                      value: course,
                      child: Text(course),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value!;
                });
              },
            ),

            const SizedBox(height: 12),

            TextField(
              controller: markController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Mark /20',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: saveMark,
                child: const Text('Save'),
              ),
            ),

            const SizedBox(height: 12),
            Text(
              message,
              style: TextStyle(
                color: message.contains('✅') ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

