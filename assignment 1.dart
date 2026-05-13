import 'dart:io';

void main() {
  print("Personal Finance Tracker");

  stdout.write("Enter your income : ");
  double income = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter food expense : ");
  double food = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter rent expense: ");
  double rent = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  stdout.write("Enter transport expense: ");
  double transport = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  Map<String, double> expenses = {
    "Food": food,
    "Rent": rent,
    "Transport": transport,
  };

  double totalExpenses = food + rent + transport;
  double remainingBalance = income - totalExpenses;

  double savingsPercentage = 0;

  if (income > 0) {
    savingsPercentage = (remainingBalance / income) * 100;
  }

  print("");
  print("Finance Summary");
  print("Income: ${income.toStringAsFixed(2)}");

  print("");
  print("Expense List:");
  print("Food: ${expenses["Food"]!.toStringAsFixed(2)}");
  print("Rent: ${expenses["Rent"]!.toStringAsFixed(2)}");
  print("Transport: ${expenses["Transport"]!.toStringAsFixed(2)}");

  print("");
  print("Total Expenses: ${totalExpenses.toStringAsFixed(2)}");
  print("Remaining Balance: ${remainingBalance.toStringAsFixed(2)}");
  print("Savings Percentage: ${savingsPercentage.toStringAsFixed(2)}%");

  if (remainingBalance > 0) {
    print("Status: You saved money.");
  } else if (remainingBalance == 0) {
    print("Status: No savings.");
  } else {
    print("Status: Over budget.");
  }
}
