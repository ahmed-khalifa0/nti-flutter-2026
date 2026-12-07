
void main() {
  List<String> names = [
    'Alice',
    'Bob',
    'Charlie',
    'Dina',
    'Essam'
  ];

  List<int> grades = [85, 92, 41, 74, 63];

  Map<String, int> students =
      Map.fromIterables(names, grades);

  Map<String, int> bonusGrades = students.map(
    (name, grade) => MapEntry(
      name,
      (grade + 5 > 100) ? 100 : grade + 5,
    ),
  );

  print('After bonus: $bonusGrades');

  bonusGrades.forEach((name, grade) {
    String evaluation;

    if (grade >= 85) {
      evaluation = 'Excellent';
    } else if (grade >= 75) {
      evaluation = 'Very good';
    } else if (grade >= 65) {
      evaluation = 'Good';
    } else if (grade >= 50) {
      evaluation = 'Pass';
    } else {
      evaluation = 'Fail';
    }

    print('$name: $evaluation');
  });

  print('\nUsing switch:');

  bonusGrades.forEach((name, grade) {
    String evaluation;

    switch (grade ~/ 10) {
      case 10:
      case 9:
        evaluation = 'Excellent';
        break;

      case 8:
        evaluation = 'Very good';
        break;

      case 7:
        evaluation = 'Good';
        break;

      case 6:
      case 5:
        evaluation = 'Pass';
        break;

      default:
        evaluation = 'Fail';
    }

    print('$name: $evaluation');
  });

  List<MapEntry<String, int>> sortedStudents =
      bonusGrades.entries.toList();

  sortedStudents.sort(
    (a, b) => b.value.compareTo(a.value),
  );

  print('\nTop 3:');

  for (int i = 0; i < 3; i++) {
    print('${i + 1}) ${sortedStudents[i].key} ${sortedStudents[i].value}');
  }

  Map<String, int> honorList = Map.from(bonusGrades);

  honorList.removeWhere(
    (name, grade) => grade < 50,
  );

  print('\nHonor list: $honorList');

  Map<String, int> sortedMap = {
    for (var e in sortedStudents) e.key: e.value
  };

  print('\nSorted Map: $sortedMap');
}
