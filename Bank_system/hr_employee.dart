import 'bank.dart';
import 'department.dart';
import 'employee.dart';

class HrEmployee extends Employee {
  HrEmployee(String id, String name, String password, double salary)
      : super(id, name, password, salary);

  void hire(Employee newEmployee, Department department, Bank bank) {
    bank.addEmployee(newEmployee);
    department.addEmployee(newEmployee);
  }

  void fire(Employee employee, Bank bank) {
    employee.department?.removeEmployee(employee);
    bank.removeEmployee(employee);
  }

  void updateEmployee(Employee employee, {double? salary, Department? department}) {
    if (salary != null) {
      employee.salary = salary;
    }
    if (department != null) {
      employee.department?.removeEmployee(employee);
      department.addEmployee(employee);
    }
  }

  @override
  void showMenu() {
    print('--- HR menu ---');
    print('1) Hire employee  2) Fire employee  3) Update employee  4) My accounts');
  }
}