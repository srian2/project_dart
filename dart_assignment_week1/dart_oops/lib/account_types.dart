import 'bank_account.dart';
// SavingsAccount:
// • Minimum balance requirement of $500
// • 2% interest calculation method
// • Withdrawal limit of 3 transactions per month
class SavingsAccount extends BankAccount implements InterestBearing{
double _interestRate = 0.02;
int _withdrawalCount = 0;
static const double _minBalance = 500;

SavingsAccount({
    required super.accNo,
    required super.holderName,
    required super.balance,
  });

@override
void deposit(double amount){
  balance += amount;
  addTransaction('Deposited \$${amount}');
  print('Deposited $amount.toStringAsFixed(2) to savings account.');
}

@override
void withdraw(double amount){
if(_withdrawalCount >= 3){
    print('Withdrawal limit reached for this month.');
    return;
  }

if (balance - amount < _minBalance){
    print('Minimum balance requirement of $_minBalance.toStringAsFixed(2) must be maintained.');
    return;
  }

  balance -= amount;
  _withdrawalCount++;
  addTransaction('Withdrew \$${amount}');
  print('Withdrew $amount.toStringAsFixed(2) from savings account.');
  }


@override
void calculateInterest(){
   double interest = balance * _interestRate;
  balance += interest;
  print('Interest of $interest.toStringAsFixed(2) added to savings account.');
}
}

//CheckingAccount:
// No minimum balance
// • $35 overdraft fee if balance goes below $0
// • No withdrawal limits
class CheckingAccount extends BankAccount{
double _overdraftFee = 35 ;

CheckingAccount({
    required super.accNo,
    required super.holderName,
    required super.balance,
  });

@override
void deposit(double amount){
  balance += amount;
  print('Deposited $amount.toStringAsFixed(2) to checking account.');
  }

@override
void withdraw(double amount){
  balance -= amount;
  if (balance < 0){
    balance -= _overdraftFee;
    print('Overdraft! A fee of $_overdraftFee applied.');
  }
  print('Withdrew $amount.toStringAsFixed(2) from checking account.');
}
}

//PremiumAccount
//  Minimum balance of $10,000
// • 5% interest calculation
// • Unlimited free withdrawals
class PremiumAccount extends BankAccount implements InterestBearing{
double _minbalance = 10000;
double _interestRate = 0.05;
PremiumAccount({
    required super.accNo,
    required super.holderName,
    required super.balance,
  });
@override
void deposit(double amount){
  balance += amount;
  print('Deposited $amount.toStringAsFixed(2) to premium account.');
}
@override
void withdraw(double amount){
if (balance - amount < _minbalance){
    print('Minimum balance requirement of $_minbalance required.');
    return;
}
  balance -= amount;
  print('Withdrew $amount.toStringAsFixed(2) from premium account.');
}
@override
void calculateInterest(){
   double interest = balance * _interestRate;
  balance += interest;
  print('Interest of $interest.toStringAsFixed(2) .');
  }
}
//InterestBearing Interface
abstract class InterestBearing {
  void calculateInterest();
}

class StudentAccount extends BankAccount implements InterestBearing {
  double maxBalance = 5000;
  StudentAccount({
    required super.accNo,
    required super.holderName,
    required super.balance,
  });
  @override
  void deposit(double amount){
    if (balance + amount > maxBalance){
      print('cannot deposit');
    }else{
      balance += amount;
      print('withdrew');
    }
  }
  }
@override
  void withdraw(double amount) {
    if (amount > balance) {
      print('Insufficient balance.');
    } else {
      balance -= amount;
      print('Withdrawn \$${amount.toStringAsFixed(2)} from Student Account.');
    }
  }
@override
  void calculateInterest(){
  print('student account does not have interest');
}
  