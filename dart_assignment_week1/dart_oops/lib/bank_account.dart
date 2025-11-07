  abstract class BankAccount{
    // Private fields
    int _accNo;
    String _holderName;
    double _balance;

  //Constructor
  BankAccount({
  required int accNo,
  required String holderName,
  required double balance,
})  : _accNo = accNo,
      _holderName = holderName,
      _balance = balance;


  //Getter method
  int get accountNumber => _accNo;
  String get holderName => _holderName;
  double get balance => _balance;

  //Setter methods
set accountNumber(int number) => _accNo = number;
set holderName(String name) => _holderName = name;
set balance(double amount) => _balance = amount;


  //Abstract Methods
  void deposit(double amount);
  void withdraw(double amount);

  void displayInfo() {
  print('Account: $_accNo, Name: $_holderName, Balance: \$$_balance');
  }
  }


  //testing