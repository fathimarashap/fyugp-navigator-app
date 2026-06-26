class StructureCourse {
  final String title;
  final String type;
  final int credits;

  StructureCourse({required this.title, required this.type, required this.credits});
}

class SemesterStructure {
  final int semesterNumber;
  final int totalCredits;
  final List<StructureCourse> courses;

  SemesterStructure({
    required this.semesterNumber,
    required this.totalCredits,
    required this.courses,
  });
}

final List<SemesterStructure> courseStructureData = [
  SemesterStructure(
    semesterNumber: 1,
    totalCredits: 21,
    courses: [
      StructureCourse(title: 'Fundamentals of Computers and Computational Thinking', type: 'Major', credits: 4),
      StructureCourse(title: 'Minor Course 1', type: 'Minor', credits: 4),
      StructureCourse(title: 'Minor Course 2', type: 'Minor', credits: 4),
      StructureCourse(title: 'English Language Skills for Sciences', type: 'AEC 1', credits: 3),
      StructureCourse(title: 'Language Course', type: 'AEC 2', credits: 3),
      StructureCourse(title: 'Multi-Disciplinary Course (MDC)', type: 'MDC', credits: 3),
    ],
  ),
  SemesterStructure(
    semesterNumber: 2,
    totalCredits: 21,
    courses: [
      StructureCourse(title: 'Fundamentals of Programming in C Language', type: 'Major', credits: 4),
      StructureCourse(title: 'Minor Course 1', type: 'Minor', credits: 4),
      StructureCourse(title: 'Minor Course 2', type: 'Minor', credits: 4),
      StructureCourse(title: 'Advanced English Language Skills for Sciences', type: 'AEC 3', credits: 3),
      StructureCourse(title: 'Language Course', type: 'AEC 4', credits: 3),
      StructureCourse(title: 'Multi-Disciplinary Course (MDC 2)', type: 'MDC 2', credits: 3),
    ],
  ),
  SemesterStructure(
    semesterNumber: 3,
    totalCredits: 22,
    courses: [
      StructureCourse(title: 'Software Project Management', type: 'Major', credits: 4),
      StructureCourse(title: 'Data Structures and Algorithm', type: 'Major', credits: 4),
      StructureCourse(title: 'Minor Course 1', type: 'Minor', credits: 4),
      StructureCourse(title: 'Minor Course 2', type: 'Minor', credits: 4),
      StructureCourse(title: 'Framing Values: Literary and Cultural Narratives for Sciences', type: 'VAC 1', credits: 3),
      StructureCourse(title: 'Multi-Disciplinary Course (MDC 3)', type: 'MDC 3', credits: 3),
    ],
  ),
  SemesterStructure(
    semesterNumber: 4,
    totalCredits: 21,
    courses: [
      StructureCourse(title: 'Database Management System', type: 'Major', credits: 4),
      StructureCourse(title: 'Fundamentals of Python Programming', type: 'Major', credits: 4),
      StructureCourse(title: 'Computer Networks', type: 'Major', credits: 4),
      StructureCourse(title: 'Framing Perspectives: Literary and Cultural Narratives for Sciences ', type: 'VAC 2', credits: 3),
      StructureCourse(title: 'Contemporary Language Skills for Sciences', type: 'SEC', credits: 3),
      StructureCourse(title: 'Value added Course (VAC 3)', type: 'VAC 3', credits: 3),
    ],
  ),
  SemesterStructure(
    semesterNumber: 5,
    totalCredits: 23,
    courses: [
      StructureCourse(title: 'Data Mining', type: 'Major', credits: 4),
      StructureCourse(title: 'Object Oriented Programming (Java)', type: 'Major', credits: 4),
      StructureCourse(title: 'Full Stack Web Development', type: 'Major', credits: 4),
      StructureCourse(title: 'Elective 1 in major', type: 'Elective', credits: 4),
      StructureCourse(title: 'Elective 2 in major', type: 'Elective', credits: 4),
      StructureCourse(title: 'Introduction to Digital Marketing', type: 'SEC 2', credits: 3),
    ],
  ),
  SemesterStructure(
    semesterNumber: 6,
    totalCredits: 25,
    courses: [
      StructureCourse(title: 'Digital Electronics and Computer Architecture', type: 'Major', credits: 4),
      StructureCourse(title: 'Principles of Operating Systems', type: 'Major', credits: 4),
      StructureCourse(title: 'Introduction to Artificial Intelligence and Machine Learning', type: 'Major', credits: 4),
      StructureCourse(title: 'Elective 3 in major', type: 'Elective', credits: 4),
      StructureCourse(title: 'Elective 4 in major', type: 'Elective', credits: 4),
      StructureCourse(title: 'Project Implementation', type: 'SEC 3', credits: 3),
      StructureCourse(title: 'Internship (evaluated this semester)', type: 'Internship', credits: 2),
    ],
  ),
];