
import 'dart:io';

void main() {
  Map<String, int> menu = {
    'Koshary large': 40,
    'Rice pudding': 20,
    'Pepsi': 15,
    'Hummus extra': 5,
  };
  List<String> orderedItems = [];
  int total = 0;
  String mostExpensiveItem = '';
  int highestPrice = 0;

  for (var item in menu.entries) {
    stdout.write('${item.key} (${item.value} EGP) - qty? ');

    int quantity = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

    if (quantity > 0) {
      orderedItems.add('${item.key} x$quantity');

      total += item.value * quantity;

      if (item.value > highestPrice) {
        highestPrice = item.value;
        mostExpensiveItem = item.key;
      }
    }
  }

  int discount = 0;

  if (total > 200) {
    discount = total ~/ 10;
  }

  int finalTotal = total - discount;

  stdout.write('Customer paid: ');

  int paid = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

  print('\n----- RECEIPT -----');

  print('Items: $orderedItems');
  print('Total: $total EGP');
  print('Discount: $discount EGP');
  print('Final total: $finalTotal EGP');
  print('Paid: $paid EGP');

  if (paid >= finalTotal) {
    int change = paid - finalTotal;

    print('Change: $change EGP');

    int notes50 = change ~/ 50;
    change = change % 50;
    int notes10 = change ~/ 10;
    change = change % 10;
    int notes5 = change ~/ 5;
    change = change % 5;
    int notes1 = change;

    print(
      'Change in notes: '
      '50 x $notes50, '
      '10 x $notes10, '
      '5 x $notes5, '
      '1 x $notes1'
    );
  } else {
    print('Not enough money!');
    print('Remaining: ${finalTotal - paid} EGP');
  }

  if (mostExpensiveItem != '') {
    print('Most expensive ordered item: $mostExpensiveItem');
  }

  print('-------------------');
}
