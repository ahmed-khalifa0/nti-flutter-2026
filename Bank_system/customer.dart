import 'person.dart';

class Customer extends Person {
  Customer(String id, String name, String password) : super(id, name, password);

  @override
  void showMenu() {
    print('--- Customer menu ---');
    print('1) Balance  2) Deposit  3) Withdraw  4) Transfer  5) Statement');
  }
}