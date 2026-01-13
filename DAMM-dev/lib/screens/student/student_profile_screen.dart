import 'package:flutter/material.dart';
import '../../models/student.dart';
import 'student_card.dart';
import 'timetable_screen.dart';
import 'view_marks.dart';

class StudentProfileScreen extends StatefulWidget {
  final Student student;

  const StudentProfileScreen({super.key, required this.student});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _ProfileTab(student: widget.student),
      StudentCardScreen(student: widget.student),
      TimetableScreen(group: widget.student.group),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('student portal'),
        actions: [
          IconButton(
            tooltip: 'View Marks',
            icon: const Icon(Icons.assessment),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ViewMarks(student: widget.student)),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.badge), label: 'My Card'),
            BottomNavigationBarItem(icon: Icon(Icons.schedule), label: 'Timetable'),
        ],
      ),
    );
  }
}

class _ProfileTab extends StatelessWidget {
  final Student student;

  const _ProfileTab({required this.student});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person, size: 60),
              const SizedBox(height: 10),
              Text(
                "${student.firstName} ${student.lastName}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              ListTile(
                leading: const Icon(Icons.email),
                title: Text(student.email),
              ),
              ListTile(
                leading: const Icon(Icons.group),
                  title: Text("Group: ${student.group}"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
