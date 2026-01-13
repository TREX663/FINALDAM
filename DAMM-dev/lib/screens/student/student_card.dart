import 'package:flutter/material.dart';
import '../../models/student.dart';

class StudentCardScreen extends StatelessWidget {
  final Student student;
  const StudentCardScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Card')),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Photo area: reserve space for an asset image
                Container(
                  width: 110,
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[200],
                  ),
                  child: student.photoPath != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            student.photoPath!,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => const Icon(Icons.person, size: 56),
                          ),
                        )
                      : const Icon(Icons.person, size: 56),
                ),
                const SizedBox(width: 16),

                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(' University 2 ',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      Text('${student.firstName} ${student.lastName}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text('Field: ${student.fieldOfStudy}'),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(child: Text('Place of Birth: ${student.place.isNotEmpty ? student.place : "constantine"}')),
                          const SizedBox(width: 8),
                          Expanded(child: Text('DOB: ${student.dateOfBirth.isNotEmpty ? student.dateOfBirth : "15/08/2005"}')),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(student.email, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
