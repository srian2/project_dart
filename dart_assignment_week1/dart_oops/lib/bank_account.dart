  abstract class BankAccount{
    // Private fields
    int _accountNumber;
    String _holderName;
    double _balance;

  //Constructor
    BankAccount(
    this._accountNumber,
    this._holderName,
    this._balance
    );

  //Getter method
  int get accountNumber => _accountNumber;
  String get holderName => _holderName;
  double get balance => _balance;

  //Setter methods
  set setaccountNumber(int number) => _accountNumber = number;
  set setholderName(String name) => _holderName = name;
  set setbalance(double amount) => _balance = amount;

  //Abstract Methods
  void deposit(double amount);
  void withdraw(double amount);

  void displayInfo() {
  print('Account: $_accountNumber, Name: $_holderName, Balance: \$$_balance');
  }
  }