import 'package:flutter/material.dart';
import '../../models/student.dart';
import 'student_card.dart';
import 'timetable_screen.dart';
import 'view_marks.dart';

class StudentHome extends StatelessWidget {
  final Student student;
  const StudentHome({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome Student 🎓',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),

            // ✅ Carte étudiant
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentCardScreen(student: student),
                  ),
                );
              },
              child: const Text('View Student Card'),
            ),

            const SizedBox(height: 12),

            // ✅ Emploi du temps (selon le groupe)
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TimetableScreen(group: student.group),
                  ),
                );
              },
              child: const Text('View Timetable'),
            ),
            const SizedBox(height: 12),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ViewMarks(student: student),
                  ),
                );
              },
              child: const Text('View Marks'),
            ),
          ],
        ),
      ),
    );
  }
}
