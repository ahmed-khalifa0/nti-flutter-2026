import 'person.dart';
import 'transaction.dart';
import 'transaction_type.dart';

class Account {
  final String accountNumber;
  final Person owner;
  double _balance;
  final String _pin;
  final List<Transaction> _transactions = [];
  final double _dailyLimit;
  double _withdrawnToday = 0;

  Account(
    this.accountNumber,
    this.owner,
    String pin, {
    double openingBalance = 0,
    double dailyLimit = 5000,
  }) : _pin = pin,
       _balance = openingBalance,
       _dailyLimit = dailyLimit;

  bool deposit(double amount) {
    if (amount <= 0) return false;
    _balance += amount;
    _recordTransaction(TransactionType.deposit, amount);
    return true;
  }

  bool withdraw(double amount, String pin) {
    if (!_canPay(amount, pin)) return false;
    _balance -= amount + _calculateFees(amount);
    _withdrawnToday += amount;
    _recordTransaction(TransactionType.withdraw, amount);
    return true;
  }

  bool transfer(Account to, double amount, String pin) {
    if (!_canPay(amount, pin)) return false;
    _balance -= amount + _calculateFees(amount);
    _withdrawnToday += amount;
    _recordTransaction(TransactionType.transfer, amount);

    to._balance += amount;
    to._recordTransaction(TransactionType.transfer, amount);
    return true;
  }

  double getBalance() => _balance;

  List<Transaction> getStatement() => List.unmodifiable(_transactions);

  String getInfo() {
    return 'Account $accountNumber | Owner: ${owner.name} | Balance: $_balance EGP';
  }

  bool _verifyPin(String pin) => pin == _pin;

  bool _canPay(double amount, String pin) {
    if (amount <= 0) return false;
    if (!_verifyPin(pin)) return false;
    if (amount + _calculateFees(amount) > _balance) return false;
    if (_withdrawnToday + amount > _dailyLimit) return false;
    return true;
  }

  void _recordTransaction(TransactionType type, double amount) {
    _transactions.add(Transaction(type, amount));
  }

  double _calculateFees(double amount) {
    return amount > 1000 ? amount * 0.005 : 0;
  }
}
