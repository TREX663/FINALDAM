import 'package:flutter/material.dart';

class TimetableScreen extends StatelessWidget {
  final String group;
  const TimetableScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context) {
    // exemple: choisir image selon group
    final imagePath = (group == "G1")
        ? 'assets/timetables/g1.png'
        : 'assets/timetables/g1.png'; // tu changeras après (g2.png...)

    return Scaffold(
      appBar: AppBar(title: Text('Emploi du temps - $group')),
      body: Center(
        child: Image.asset(imagePath, fit: BoxFit.contain),
      ),
    );
  }
}
