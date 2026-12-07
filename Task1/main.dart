void main() {
  const int monthlyFee = 450;
  final int membershipId = 1024;
  final String memberName = 'Youssef';
  int age = 24;
  double weight = 80.0;
  double height = 1.78;
  weight = 70.5;
  bool isActive = true;
  late String coachName;
  coachName = 'Captain Hamada';
  double bmi = weight / (height * height);
  String category;

  if (bmi < 18.5) {
    category = 'نحيف';
  } else if (bmi < 25) {
    category = 'طبيعي';
  } else if (bmi < 30) {
    category = 'زيادة وزن';
  } else {
    category = 'سمنة';
  }
  print('''
========== GYM CARD ==========
ID: $membershipId | Name: $memberName
Age: $age | Weight: $weight kg | Height: $height m
BMI: ${bmi.toStringAsFixed(1)} ($category)
Coach: $coachName
Active: $isActive | Monthly fee: $monthlyFee EGP
==============================
''');
}
