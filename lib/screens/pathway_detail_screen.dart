import 'package:flutter/material.dart';
import '../models/fourth_year_models.dart';
import 'fy_course_list_screen.dart';

class PathwayDetailScreen extends StatelessWidget {
  final Pathway pathway;
  final FourthYearData data;

  const PathwayDetailScreen({super.key, required this.pathway, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFA897B),
        title: Text(pathway.name, style: const TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoCard('Eligibility', pathway.eligibility),
            const SizedBox(height: 12),
            _buildInfoCard('Semester 8 Structure', pathway.structure),
            const SizedBox(height: 24),
            const Text(
              'Syllabus',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333)),
            ),
            const SizedBox(height: 12),
            _buildNavButton(
              context,
              'Semester 7 (Common for all pathways)',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FYCourseListScreen(
                      title: 'Semester 7',
                      courses: data.semester7Courses,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            _buildNavButton(
              context,
              'Semester 8 (${pathway.name})',
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FYCourseListScreen(
                      title: 'Semester 8 - ${pathway.name}',
                      courses: _buildSemester8Courses(),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<FYCourse> _buildSemester8Courses() {
    if (pathway.id == 'regular') {
      return [...data.semester8MajorRegular, ...data.electivesBasket];
    } else if (pathway.id == 'project') {
      final projectPlaceholder = FYCourse(
        title: 'Honours Project (12 credits)',
        hasSyllabus: false,
        note: 'Project topic, supervisor, and scope vary per student - no fixed syllabus.',
      );
      return [projectPlaceholder, ...data.electivesBasket];
    } else {
      final researchProjectPlaceholder = FYCourse(
        title: 'Research Project (12 credits, Mandatory)',
        hasSyllabus: false,
        note: 'Research topic, supervisor, and scope vary per student - no fixed syllabus.',
      );
      return [researchProjectPlaceholder, data.researchMethodology, ...data.electivesBasket];
    }
  }

  Widget _buildInfoCard(String label, String content) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF999999), fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(content, style: const TextStyle(fontSize: 14, color: Color(0xFF333333))),
        ],
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFA897B).withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFFA897B)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF333333))),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFFFA897B)),
          ],
        ),
      ),
    );
  }
}