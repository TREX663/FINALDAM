import 'package:flutter/material.dart';
import '../../models/student.dart';
import '../../services/marks_service.dart';

class ViewMarks extends StatelessWidget {
  final Student student;
  const ViewMarks({super.key, required this.student});


  @override
  Widget build(BuildContext context) {
    final marks = MarksService.getMarksFor(student.email);

    return Scaffold(
      appBar: AppBar(title: const Text('View Marks')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: marks == null
            ? const Center(child: Text('No marks available yet.'))
            : ListView(
                children: marks.entries
                    .map(
                      (e) => Card(
                        child: ListTile(
                          title: Text(e.key),
                          trailing: Text(e.value.toString()),
                        ),
                      ),
                    )
                    .toList(),
              ),
      ),
    );
  }
}

