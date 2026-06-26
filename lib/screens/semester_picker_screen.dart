import 'package:flutter/material.dart';
import '../models/syllabus_models.dart';
import '../services/syllabus_loader.dart';
import 'course_list_screen.dart';

class SemesterPickerScreen extends StatefulWidget {
  const SemesterPickerScreen({super.key});

  @override
  State<SemesterPickerScreen> createState() => _SemesterPickerScreenState();
}

class _SemesterPickerScreenState extends State<SemesterPickerScreen> {
  List<Semester>? semesters;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final data = await SyllabusLoader.loadSyllabus();
    setState(() {
      semesters = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFD0E6A5),
        title: const Text('Syllabus', style: TextStyle(color: Color(0xFF333333))),
        iconTheme: const IconThemeData(color: Color(0xFF333333)),
      ),
      body: semesters == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.3,
                ),
                itemCount: semesters!.length,
                itemBuilder: (context, index) {
                  final semester = semesters![index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CourseListScreen(semester: semester),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFD0E6A5).withOpacity(0.4),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFD0E6A5), width: 2),
                      ),
                      child: Center(
                        child: Text(
                          'Semester ${semester.semesterNumber}',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF444444),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}