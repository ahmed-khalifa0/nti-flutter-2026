import 'account.dart';
import 'customer.dart';
import 'department.dart';
import 'employee.dart';
import 'person.dart';

class Bank {
  final String name;
  final List<Customer> _customers = [];
  final List<Employee> _employees = [];
  final List<Department> _departments = [];

  Bank(this.name);

  void addCustomer(Customer customer) => _customers.add(customer);
  void addEmployee(Employee employee) => _employees.add(employee);
  void removeEmployee(Employee employee) => _employees.remove(employee);
  void addDepartment(Department department) => _departments.add(department);

  List<Person> _everyone() {
    List<Person> all = [..._customers, ..._employees];
    return all;
  }

  Account? findAccount(String accountNumber) {
    for (Person person in _everyone()) {
      for (Account account in person.accounts) {
        if (account.accountNumber == accountNumber) return account;
      }
    }
    return null;
  }

  Person? login(String id, String password) {
    for (Person person in _everyone()) {
      if (person.id == id && person.checkPassword(password)) return person;
    }
    return null;
  }
}