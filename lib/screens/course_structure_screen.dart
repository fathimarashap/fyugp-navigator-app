import 'package:flutter/material.dart';
import '../data/course_structure_data.dart';

class CourseStructureScreen extends StatelessWidget {
  const CourseStructureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFF86E3CE),
        title: const Text('Course Structure', style: TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courseStructureData.length,
        itemBuilder: (context, index) {
          final semester = courseStructureData[index];
          return _buildSemesterCard(semester);
        },
      ),
    );
  }

  Widget _buildSemesterCard(SemesterStructure semester) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Semester ${semester.semesterNumber}',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
                ),
                Text(
                  '${semester.totalCredits} Credits',
                  style: const TextStyle(fontSize: 13, color: Color(0xFF888888)),
                ),
              ],
            ),
            const Divider(height: 16),
            ...semester.courses.map((course) => _buildCourseRow(course)),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseRow(StructureCourse course) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF86E3CE).withOpacity(0.3),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              course.type,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF2E7D6B)),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              course.title,
              style: const TextStyle(fontSize: 14, color: Color(0xFF444444)),
            ),
          ),
          Text(
            '${course.credits} cr',
            style: const TextStyle(fontSize: 12, color: Color(0xFF999999)),
          ),
        ],
      ),
    );
  }
}