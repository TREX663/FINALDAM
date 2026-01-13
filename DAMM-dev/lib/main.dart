import 'package:flutter/material.dart';

import 'screens/auth/login_screen.dart';
import 'screens/admin/admin_home.dart';
import 'screens/teacher/teacher_home.dart';
import 'screens/student/student_home.dart';
import 'screens/student/student_card.dart';
import 'screens/student/timetable_screen.dart';
import 'models/student.dart';

void main() {
  runApp(const ProjetDamApp());
}

class ProjetDamApp extends StatelessWidget {
  const ProjetDamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'projetdam',
      theme: ThemeData(useMaterial3: true),
      initialRoute: '/login',

      routes: {
  '/login': (context) => const LoginScreen(),
  '/adminHome': (context) => const AdminHome(),
  '/teacherHome': (context) => const TeacherHome(),
  '/studentHome': (context) {
    final student = ModalRoute.of(context)!.settings.arguments as Student;
    return StudentHome(student: student);
  },
  '/studentCard': (context) {
    final student = ModalRoute.of(context)!.settings.arguments as Student;
    return StudentCardScreen(student: student);
  },
  '/timetable': (context) {
    final group = ModalRoute.of(context)!.settings.arguments as String;
    return TimetableScreen(group: group);
  },

},

    );
  }
}
