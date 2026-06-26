import 'package:flutter/material.dart';
import '../models/syllabus_models.dart';

class SyllabusDetailScreen extends StatelessWidget {
  final Course course;

  const SyllabusDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFD0E6A5),
        title: Text(course.code ?? course.title, style: const TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            course.title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
          ),
          const SizedBox(height: 20),
          if (course.modules != null)
            ...course.modules!.map((module) => _buildModule(module)),
          if (course.references != null && course.references!.isNotEmpty) ...[
            const SizedBox(height: 12),
            const Text(
              'References',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
            ),
            const SizedBox(height: 8),
            ...course.references!.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  '${entry.key + 1}. ${entry.value}',
                  style: const TextStyle(fontSize: 13, color: Color(0xFF555555)),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildModule(Module module) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFD0E6A5).withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFD0E6A5)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Module ${module.moduleNumber}: ${module.title}',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF444444)),
            ),
            const SizedBox(height: 10),
            ...module.units.asMap().entries.map((entry) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 6, left: 4),
                child: Text(
                  'Unit ${entry.key + 1}: ${entry.value}',
                  style: const TextStyle(fontSize: 13, color: Color(0xFF555555)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}