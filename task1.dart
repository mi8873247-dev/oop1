
void main() {

  BankAccount account1 = BankAccount(101, 1000);

  account1.deposit(500);

  account1.withdraw(200);

  print(account1.balance);

}

class BankAccount {

  int accountID;
  double balance;

  BankAccount(this.accountID, this.balance);

  BankAccount.empty()
      : accountID = 0,
        balance = 0;

  void deposit(double amount) {
    balance = balance + amount;
  }

  void withdraw(double amount) {
    if (balance >= amount) {
      balance = balance - amount;
    } else {
      print("Not enough balance");
    }
  }

}
