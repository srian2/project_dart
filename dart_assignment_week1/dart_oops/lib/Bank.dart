import 'bank_account.dart';
import 'account_types.dart';
class Bank {
  List<BankAccount> accounts = [];

  // Add a new account
  void createAccount(BankAccount account) {
    accounts.add(account);
    print('Account ${account.accountNumber} created.');
  }

  // Find account by account number
  BankAccount findAccount(int accNo) {
    for (var acc in accounts) {
      if (acc.accountNumber == accNo) return acc;
    }
    throw Exception('Account not found');
  }

  // Transfer money between accounts
  void transfer(int fromAccNo, int toAccNo, double amount) {
    var from = findAccount(fromAccNo);
    var to = findAccount(toAccNo);

    from.withdraw(amount);
    to.deposit(amount);

    print('Transferred \$${amount.toStringAsFixed(2)} from $fromAccNo to $toAccNo.');
  }
  void applyMonthlyInterest() {
    for (var acc in accounts) {
      if (acc is InterestBearing) {
        acc.calculateInterest();
        print('Interest added to account ${acc.accountNumber}');
      }
    }
  }
  // Print info of all accounts
  void generateReport() {
    print('--- Bank Accounts Report ---');
    for (var acc in accounts) {
      acc.displayInfo();
    }
    print('----------------------------');
  } 

}
