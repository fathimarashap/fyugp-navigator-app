class Course {
  final String? code;
  final String title;
  final String type;
  final bool hasSyllabus;
  final List<Module>? modules;
  final List<String>? references;

  Course({
    this.code,
    required this.title,
    required this.type,
    required this.hasSyllabus,
    this.modules,
    this.references,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      code: json['code'],
      title: json['title'],
      type: json['type'] ?? '',
      hasSyllabus: json['hasSyllabus'] ?? false,
      modules: json['modules'] != null
          ? (json['modules'] as List).map((m) => Module.fromJson(m)).toList()
          : null,
      references: json['references'] != null
          ? List<String>.from(json['references'])
          : null,
    );
  }
}

class Module {
  final int moduleNumber;
  final String title;
  final List<String> units;

  Module({required this.moduleNumber, required this.title, required this.units});

  factory Module.fromJson(Map<String, dynamic> json) {
    return Module(
      moduleNumber: json['moduleNumber'],
      title: json['title'],
      units: List<String>.from(json['units']),
    );
  }
}

class ElectiveGroupSet {
  final String title;
  final List<ElectiveGroup> groups;

  ElectiveGroupSet({required this.title, required this.groups});

  factory ElectiveGroupSet.fromJson(Map<String, dynamic> json) {
    return ElectiveGroupSet(
      title: json['title'],
      groups: (json['groups'] as List).map((g) => ElectiveGroup.fromJson(g)).toList(),
    );
  }
}

class ElectiveGroup {
  final String groupName;
  final List<Course> courses;

  ElectiveGroup({required this.groupName, required this.courses});

  factory ElectiveGroup.fromJson(Map<String, dynamic> json) {
    return ElectiveGroup(
      groupName: json['groupName'],
      courses: (json['courses'] as List).map((c) => Course.fromJson(c)).toList(),
    );
  }
}

class Semester {
  final int semesterNumber;
  final List<dynamic> items; // Mix of Course and ElectiveGroupSet

  Semester({required this.semesterNumber, required this.items});

  factory Semester.fromJson(Map<String, dynamic> json) {
    List<dynamic> parsedItems = (json['courses'] as List).map((item) {
      if (item['type'] == 'ElectiveGroups') {
        return ElectiveGroupSet.fromJson(item);
      } else {
        return Course.fromJson(item);
      }
    }).toList();

    return Semester(
      semesterNumber: json['semesterNumber'],
      items: parsedItems,
    );
  }
}