import 'package:flutter/material.dart';
import '../models/fourth_year_models.dart';

class FYCourseListScreen extends StatelessWidget {
  final String title;
  final List<FYCourse> courses;

  const FYCourseListScreen({super.key, required this.title, required this.courses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFA897B),
        title: Text(title, style: const TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ListTile(
              title: Text(course.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: course.type.isNotEmpty ? Text(course.type) : null,
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                if (course.hasSyllabus) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => FYCourseDetailScreen(course: course)),
                  );
                } else {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('No Fixed Syllabus'),
                      content: Text(course.note ?? 'This varies per student and is not displayed here.'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
                      ],
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}

class FYCourseDetailScreen extends StatelessWidget {
  final FYCourse course;

  const FYCourseDetailScreen({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFA897B),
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
          if (course.note != null) ...[
            const SizedBox(height: 8),
            Text(course.note!, style: const TextStyle(fontSize: 13, color: Color(0xFF888888), fontStyle: FontStyle.italic)),
          ],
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

  Widget _buildModule(FYModule module) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFFA897B).withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFA897B)),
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