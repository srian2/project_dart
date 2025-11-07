// requirement4.dart
import 'bank_account.dart';

class Bank {
  List<BankAccount> accounts = [];

  void addAccount(BankAccount account) {
    accounts.add(account);
    print('Account for ${account.holderName} created successfully.\n');
  }

  BankAccount? findAccount(int accNo) {
    try {
      return accounts.firstWhere((a) => a.accountNumber == accNo);
    } catch (e) {
      return null;
    }
  }

  void transferMoney(int fromAccNo, int toAccNo, double amount) {
    var from = findAccount(fromAccNo);
    var to = findAccount(toAccNo);

    if (from == null || to == null) {
      print('One or both accounts not found.');
      return;
    }

    from.withdraw(amount);
    to.deposit(amount);
    print('Transferred \$${amount.toStringAsFixed(2)} '
        'from ${from.holderName} to ${to.holderName}.\n');
  }
}
