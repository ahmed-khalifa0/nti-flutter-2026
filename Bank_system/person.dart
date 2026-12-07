import 'account.dart';

abstract class Person {
  final String id;
  final String name;
  final String _password;  
  final List<Account> _accounts = [];

  Person(this.id, this.name, this._password);

  bool checkPassword(String password) => password == _password;

  List<Account> get accounts => List.unmodifiable(_accounts);

  Account openAccount(String accountNumber, String pin, {double openingBalance = 0}) {
    Account account = Account(accountNumber, this, pin, openingBalance: openingBalance);
    _accounts.add(account);
    return account;
  }

  void showMenu();
}