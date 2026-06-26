import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/syllabus_models.dart';

class SyllabusLoader {
  static List<Semester>? _cachedSemesters;

  static Future<List<Semester>> loadSyllabus() async {
    if (_cachedSemesters != null) {
      return _cachedSemesters!;
    }

    final String jsonString = await rootBundle.loadString('assets/data/syllabus.json');
    final Map<String, dynamic> jsonData = json.decode(jsonString);
    final List<dynamic> semestersJson = jsonData['semesters'];

    _cachedSemesters = semestersJson.map((s) => Semester.fromJson(s)).toList();
    return _cachedSemesters!;
  }
}