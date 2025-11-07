import 'bank.dart';
import 'account_types.dart';
import 'bank_account.dart';

void main() {
  var bank = Bank();

  var acc1 = SavingsAccount(accNo: 1001, holderName: 'Numa', balance: 1000);
  var acc2 = CheckingAccount(accNo: 1002, holderName: 'Uma', balance: 200);
  var acc3 = PremiumAccount(accNo: 1003, holderName: 'Sita', balance: 20000);

  // Add accounts to bank
  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);

  // Display info
  acc1.displayInfo();
  acc2.displayInfo();
  acc3.displayInfo();

  // Transactions
  acc1.deposit(500);
  acc2.withdraw(300);
  acc3.withdraw(5000);

  // Transfer
  bank.transfer(1001, 1002, 100);

  // Final info
  acc1.displayInfo();
  acc2.displayInfo();
  acc3.displayInfo();
}
