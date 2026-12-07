import 'dart:io';

double balance = 1000.0;
List<String> history = [];

void deposit(double amount) {
  if (amount <= 0) {
    print('X Invalid amount.');
    return;
  }

  balance += amount;

  history.add('Deposited $amount');

  print('Deposit successful. New balance: $balance');
}

bool withdraw(double amount) {
  if (amount <= 0) {
    print('X Invalid amount.');
    return false;
  }

  if (amount > balance) {
    print('X Insufficient balance. Your balance is $balance.');
    return false;
  }

  balance -= amount;

  history.add('Withdrawn $amount');

  print('Withdraw successful. New balance: $balance');

  return true;
}

void transfer({
  required String toAccount,
  required double amount,
  String? note,
}) {
  if (amount <= 0) {
    print('X Invalid amount.');
    return;
  }

  double transferFee = fee(amount);
  double totalAmount = amount + transferFee;

  if (totalAmount > balance) {
    print('X Insufficient balance. Your balance is $balance.');
    return;
  }

  balance -= totalAmount;

  String operation =
      'Transfer $amount to $toAccount (fee $transferFee)';

  if (note != null && note.isNotEmpty) {
    operation += ' - note: $note';
  }

  history.add(operation);

  print('OK Transferred $amount to $toAccount (fee $transferFee)');

  if (note != null && note.isNotEmpty) {
    print('Note: $note');
  }
}

double fee(double amount) => amount * 0.01;

void showBalance() {
  print('Your balance is: $balance EGP');
}

void showHistory() {
  if (history.isEmpty) {
    print('No transactions yet.');
    return;
  }

  print('----- Transaction History -----');

  for (var operation in history) {
    print(operation);
  }
}

double? readAmount() {
  try {
    stdout.write('Amount: ');
    return double.parse(stdin.readLineSync() ?? '');
  } catch (e) {
    print('X Please enter a number.');
    return null;
  }
}

void main() {
  int choice;

  int failedWithdrawals = 0;

  do {
    print('\n========== ATM ==========');
    print('1) Deposit');
    print('2) Withdraw');
    print('3) Transfer');
    print('4) Balance');
    print('5) History');
    print('0) Exit');

    stdout.write('> ');

    try {
      choice = int.parse(stdin.readLineSync() ?? '');
    } catch (e) {
      print('X Please enter a valid menu number.');
      choice = -1;
      continue;
    }

    switch (choice) {
      case 1:
        double? amount = readAmount();

        if (amount != null) {
          deposit(amount);
        }
        break;

      case 2:
        double? amount = readAmount();

        if (amount != null) {
          bool success = withdraw(amount);

          if (success) {
            failedWithdrawals = 0;
          } else {
            failedWithdrawals++;
          }

          if (failedWithdrawals >= 3) {
            print('Card swallowed! ATM is closed.');
            return;
          }
        }
        break;

      case 3:
        stdout.write('To account: ');
        String toAccount = stdin.readLineSync() ?? '';

        double? amount = readAmount();

        if (amount != null) {
          stdout.write('Note (optional): ');
          String? note = stdin.readLineSync();

          transfer(
            toAccount: toAccount,
            amount: amount,
            note: note == null || note.isEmpty ? null : note,
          );
        }
        break;

      case 4:
        showBalance();
        break;

      case 5:
        showHistory();
        break;

      case 0:
        print('Bye!');
        break;

      default:
        print('Invalid choice. Try again.');
    }
  } while (choice != 0);
}
