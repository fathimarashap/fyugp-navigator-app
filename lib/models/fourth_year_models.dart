class Pathway {
  final String id;
  final String name;
  final String eligibility;
  final String structure;

  Pathway({
    required this.id,
    required this.name,
    required this.eligibility,
    required this.structure,
  });

  factory Pathway.fromJson(Map<String, dynamic> json) {
    return Pathway(
      id: json['id'],
      name: json['name'],
      eligibility: json['eligibility'],
      structure: json['structure'],
    );
  }
}

class FYModule {
  final int moduleNumber;
  final String title;
  final List<String> units;

  FYModule({required this.moduleNumber, required this.title, required this.units});

  factory FYModule.fromJson(Map<String, dynamic> json) {
    return FYModule(
      moduleNumber: json['moduleNumber'],
      title: json['title'],
      units: List<String>.from(json['units']),
    );
  }
}

class FYCourse {
  final String? code;
  final String title;
  final String type;
  final bool hasSyllabus;
  final String? note;
  final List<FYModule>? modules;
  final List<String>? references;

  FYCourse({
    this.code,
    required this.title,
    this.type = '',
    required this.hasSyllabus,
    this.note,
    this.modules,
    this.references,
  });

  factory FYCourse.fromJson(Map<String, dynamic> json) {
    return FYCourse(
      code: json['code'],
      title: json['title'],
      type: json['type'] ?? '',
      hasSyllabus: json['hasSyllabus'] ?? false,
      note: json['note'],
      modules: json['modules'] != null
          ? (json['modules'] as List).map((m) => FYModule.fromJson(m)).toList()
          : null,
      references: json['references'] != null
          ? List<String>.from(json['references'])
          : null,
    );
  }
}

class FourthYearData {
  final List<Pathway> pathways;
  final List<FYCourse> semester7Courses;
  final List<FYCourse> semester8MajorRegular;
  final FYCourse researchMethodology;
  final List<FYCourse> electivesBasket;

  FourthYearData({
    required this.pathways,
    required this.semester7Courses,
    required this.semester8MajorRegular,
    required this.researchMethodology,
    required this.electivesBasket,
  });

  factory FourthYearData.fromJson(Map<String, dynamic> json) {
    return FourthYearData(
      pathways: (json['pathways'] as List).map((p) => Pathway.fromJson(p)).toList(),
      semester7Courses: (json['semester7']['courses'] as List)
          .map((c) => FYCourse.fromJson(c))
          .toList(),
      semester8MajorRegular: (json['semester8']['majorCoursesRegular'] as List)
          .map((c) => FYCourse.fromJson(c))
          .toList(),
      researchMethodology: FYCourse.fromJson(json['semester8']['researchMethodology']),
      electivesBasket: (json['semester8']['electivesBasket'] as List)
          .map((c) => FYCourse.fromJson(c))
          .toList(),
    );
  }
}