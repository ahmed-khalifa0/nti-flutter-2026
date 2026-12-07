import 'account.dart';
import 'employee.dart';

class Teller extends Employee {
  Teller(String id, String name, String password, double salary)
      : super(id, name, password, salary);

  bool depositFor(Account account, double amount) {
    return account.deposit(amount);
  }

  bool withdrawFor(Account account, double amount, String pin) {
    return account.withdraw(amount, pin);
  }

  bool transferFor(Account from, Account to, double amount, String pin) {
    return from.transfer(to, amount, pin);
  }

  @override
  void showMenu() {
    print('--- Teller menu ---');
    print('1) Deposit for customer  2) Withdraw for customer  3) Transfer for customer');
    print('4) My accounts');
  }
}