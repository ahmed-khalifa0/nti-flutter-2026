void main() {
  List<String> scans = ['ali', 'mona', 'ali', 'omar', 'sara', 'mona', 'ghost'];

  List<String> registered = ['ali', 'mona', 'omar', 'sara', 'hassan'];

  Set<String> present = scans.toSet();

  print('Scans: ${scans.length} | Real attendance: ${present.length}');

  Set<String> notRegistered = present.difference(registered.toSet());

  print('Not registered: $notRegistered');

  List<String> absent = registered
      .where((student) => !present.contains(student))
      .toList();

  print('Absent: $absent');

  bool allNamesLongerThan2 = present.every((name) => name.length > 2);

  print('All names longer than 2 letters? $allNamesLongerThan2');

  bool anyoneStartsWithS = present.any((name) => name.startsWith('s'));

  print("Anyone starts with 's'? $anyoneStartsWithS");

  int registeredPresent = present
      .where((student) => registered.contains(student))
      .length;

  double attendancePercentage = (registeredPresent / registered.length) * 100;

  print('Attendance percentage: ${attendancePercentage.toStringAsFixed(1)}%');
}
