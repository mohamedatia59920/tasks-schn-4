void main() {
  List<Map<String, dynamic>>students= [
    {'name': 'Ahmed', 'grade': 85},
    {'name': 'Mona', 'grade': 42},
    {'name': 'Omar', 'grade': 50},
    {'name': 'Sara', 'grade': 96},
    {'name': 'Youssef', 'grade': 38},
  ];

  if (students.isEmpty) {
    print('No students found.');
    return;
  }

  List<String> passed = [];
  List<String> failed = [];
  double totalGrades = 0;

  Map<String, dynamic> topStudent = students.first;

  print('--- All Students ---');
  for (final student in students) {
    final String name = student['name'] as String;
    final num grade = student['grade'] as num;

    print('$name: $grade');

    if (grade >= 50) {
      passed.add('$name ($grade)');
    } else {
      failed.add('$name ($grade)');
    }

    totalGrades += grade;

    final num topGrade = topStudent['grade'] as num;
    if (grade > topGrade) {
      topStudent = student;
    }
  }

  final double average = totalGrades / students.length;

  print('\n--- Summary ---');
  print('Passed (>= 50): ${passed.isEmpty ? "None" : passed.join(", ")}');
  print('Failed (< 50): ${failed.isEmpty ? "None" : failed.join(", ")}');
  print('Class average: $average');
  print('Highest grade: ${topStudent['name']} (${topStudent['grade']})');
}