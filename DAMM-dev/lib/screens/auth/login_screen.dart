
//import '../student/student_home.dart';
import 'package:flutter/material.dart';

import '../../models/student.dart';
import '../student/student_profile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  String errorMessage = '';

  void login() {
    final u = usernameController.text.trim();
    final p = passwordController.text.trim();

    // Admin
    if (u == 'admin' && p == '1234') {
      Navigator.pushReplacementNamed(context, '/adminHome');
      return;
    }

    // Teacher
    if (u == 'teacher' && p == '1234') {
      Navigator.pushReplacementNamed(context, '/teacherHome');
      return;
    }

    // Students (exemples: student1 / 1234, student2 / 1234 ...)
    // Tu peux ajouter autant d'étudiants que tu veux ici.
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

    if (students.containsKey(u) && p == '1234') {
      final student = students[u]!;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => StudentProfileScreen(student: student),
        ),
      );
      return;
    }

    // sinon erreur
    setState(() => errorMessage = 'Login incorrect');
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login - projetdam')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(Icons.school, size: 80),
                const SizedBox(height: 16),
                const Text(
                  'Campus Connect',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 10),
                Text(errorMessage, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: login, // ✅ ici on appelle la nouvelle logique
                    child: const Text('Login'),
                  ),
                ),

                const SizedBox(height: 18),
                const Text(
                  'Comptes test:\nadmin / 1234\nteacher / 1234\nstudent1 / 1234\nstudent2 / 1234',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
