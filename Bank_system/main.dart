import 'account.dart';
import 'bank.dart';
import 'customer.dart';
import 'department.dart';
import 'hr_employee.dart';
import 'person.dart';
import 'teller.dart';

void main() {
  Bank bank = Bank('Nile Bank');
  Department cashDesk = Department('Cash Desk');
  Department hrDept = Department('HR');
  bank.addDepartment(cashDesk);
  bank.addDepartment(hrDept);

  Customer ali = Customer('C1', 'Ali', '1111');
  Customer mona = Customer('C2', 'Mona', '2222');
  Teller omar = Teller('E1', 'Omar', '3333', 8000);
  HrEmployee sara = HrEmployee('E2', 'Sara', '4444', 9000);

  bank.addCustomer(ali);
  bank.addCustomer(mona);
  bank.addEmployee(sara);
  hrDept.addEmployee(sara);
  sara.hire(omar, cashDesk, bank);

  Account aliAcc = ali.openAccount('A-100', '1234', openingBalance: 1000);
  Account monaAcc = mona.openAccount('A-200', '4321');

  aliAcc.deposit(500);
  aliAcc.withdraw(200, '1234');
  print('Wrong PIN worked? ${aliAcc.withdraw(100, '0000')}');
  aliAcc.transfer(monaAcc, 300, '1234');
  omar.depositFor(monaAcc, 50);

  print('--- Accounts ---');
  print(aliAcc.getInfo());
  print(monaAcc.getInfo());

  print('--- Ali statement ---');
  for (var t in aliAcc.getStatement()) {
    print(t.toStatementLine());
  }

  print('--- HR ---');
  Teller huda = Teller('E3', 'Huda', '5555', 7000);
  sara.hire(huda, cashDesk, bank);
  print('Cash Desk: ${cashDesk.employees.map((e) => e.name).toList()}');

  sara.updateEmployee(huda, salary: 8500, department: hrDept);
  print('Cash Desk: ${cashDesk.employees.map((e) => e.name).toList()}');
  print('HR: ${hrDept.employees.map((e) => e.name).toList()}');

  sara.fire(huda, bank);
  print('HR after firing Huda: ${hrDept.employees.map((e) => e.name).toList()}');

  print('--- Login ---');
  List<List<String>> logins = [
    ['C1', '1111'],
    ['E1', '3333'],
    ['E2', '4444'],
  ];
  for (List<String> login in logins) {
    Person? person = bank.login(login[0], login[1]);
    if (person != null) {
      print('Welcome ${person.name}');
      person.showMenu();
    }
  }
}