import 'employee.dart';

class Department {
  final String name;
  final List<Employee> _employees = [];

  Department(this.name);

  List<Employee> get employees => List.unmodifiable(_employees);

  void addEmployee(Employee employee) {
    if (!_employees.contains(employee)) {
      _employees.add(employee);
      employee.department = this;
    }
  }

  void removeEmployee(Employee employee) {
    if (_employees.remove(employee)) {
      employee.department = null;
    }
  }
}