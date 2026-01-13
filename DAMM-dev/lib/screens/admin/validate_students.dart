import 'package:flutter/material.dart';

class ValidateStudents extends StatefulWidget {
  const ValidateStudents({super.key});

  @override
  State<ValidateStudents> createState() => _ValidateStudentsState();
}

class _ValidateStudentsState extends State<ValidateStudents> {
  List<Map<String, dynamic>> students = [
    {'name': 'Student 1', 'approved': false},
    {'name': 'Student 2', 'approved': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Valider étudiants')),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(students[index]['name']),
            trailing: students[index]['approved']
                ? const Icon(Icons.check, color: Colors.green)
                : ElevatedButton(
                    onPressed: () {
                      setState(() {
                        students[index]['approved'] = true;
                      });
                    },
                    child: const Text('Valider'),
                  ),
          );
        },
      ),
    );
  }
}
