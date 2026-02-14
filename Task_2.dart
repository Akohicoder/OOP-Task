class BankAccount {
  double _balance;

  
  BankAccount(this._balance);

  void deposit(double amount) {
    if (amount <= 0) {
      print("Invalid deposit amount");
      return;
    }
    _balance += amount;
    print("Deposited: $amount");
  }

  void withdraw(double amount) {
    if (amount > _balance) {
      print("Insufficient balance");
      return;
    }
    _balance -= amount;
    print("Withdrawn: $amount");
  }

  double getBalance() {
    return _balance;
  }
}

void main() {
  BankAccount account = BankAccount(1000);

  account.deposit(500);
  account.withdraw(200);
  account.withdraw(2000);

  print("Balance: ${account.getBalance()}");
}
