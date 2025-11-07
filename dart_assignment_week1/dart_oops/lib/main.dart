// main.dart
import 'bank_account.dart';
import 'account_types.dart';
import 'bank.dart';


void main() {
  // Create bank object
  Bank bank = Bank();

  // Create accounts
  var acc1 = SavingsAccount(1001, 'Numa', 1000);
  var acc2 = CheckingAccount(1002, 'Uma', 200);
  var acc3 = PremiumAccount(1003, 'Sita', 20000);

  bank.addAccount(acc1);
  bank.addAccount(acc2);
  bank.addAccount(acc3);

  // Test different actions
  acc1.deposit(300);
  acc1.withdraw(200);
  acc1.calculateInterest();
  acc1.showInfo();

  acc2.withdraw(400); // overdraft case
  acc2.showInfo();

  acc3.calculateInterest();
  acc3.withdraw(5000);
  acc3.showInfo();

  // Transfer money between accounts
  bank.transferMoney(1001, 1002, 100);
}
