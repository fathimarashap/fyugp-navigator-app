import 'package:flutter/material.dart';
import '../models/syllabus_models.dart';
import 'syllabus_detail_screen.dart';

class CourseListScreen extends StatelessWidget {
  final Semester semester;

  const CourseListScreen({super.key, required this.semester});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFD0E6A5),
        title: Text('Semester ${semester.semesterNumber}', style: const TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: semester.items.length,
        itemBuilder: (context, index) {
          final item = semester.items[index];

          if (item is ElectiveGroupSet) {
            return _buildElectiveGroupCard(context, item);
          } else if (item is Course) {
            return _buildCourseCard(context, item);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCourseCard(BuildContext context, Course course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        title: Text(course.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(course.type),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          if (course.hasSyllabus) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SyllabusDetailScreen(course: course)),
            );
          } else {
            _showVariesDialog(context);
          }
        },
      ),
    );
  }

  Widget _buildElectiveGroupCard(BuildContext context, ElectiveGroupSet groupSet) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ExpansionTile(
        title: Text(groupSet.title, style: const TextStyle(fontWeight: FontWeight.w600)),
        children: groupSet.groups.map((group) {
          return Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Text(
                    group.groupName,
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF666666)),
                  ),
                ),
                ...group.courses.map((course) {
                  return ListTile(
                    contentPadding: const EdgeInsets.only(left: 16),
                    title: Text(course.title),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () {
                      if (course.hasSyllabus) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SyllabusDetailScreen(course: course)),
                        );
                      } else {
                        _showVariesDialog(context);
                      }
                    },
                  );
                }),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  void _showVariesDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Varies by Student'),
        content: const Text('This course content depends on your individual selection and is not displayed here.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}