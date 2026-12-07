import 'transaction_type.dart';

class Transaction {
  final TransactionType type;
  final double amount;
  final DateTime date;

  Transaction(this.type, this.amount) : date = DateTime.now();

  String _two(int n) => n.toString().padLeft(2, '0');

  String toStatementLine() {
    String day = '${date.year}-${_two(date.month)}-${_two(date.day)}';
    return '$day | ${type.name} | $amount EGP';
  }
}