import 'department.dart';
import 'person.dart';

abstract class Employee extends Person {
  double salary;
  Department? department;

  Employee(String id, String name, String password, this.salary)
      : super(id, name, password);
}