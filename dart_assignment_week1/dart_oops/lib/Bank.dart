// requirement4.dart
import 'bank_account.dart';

class Bank {
  List<BankAccount> accounts = [];

  void createAccount(BankAccount account) {
    accounts.add(account);
    print('Account created successfully for ${account.holderName}.\n');
  }

  BankAccount? findAccount(int accNo) {
    try {
      return accounts.firstWhere((a) => a.accountNumber == accNo);
    } catch (e) {
      return null;
    }
  }
}
