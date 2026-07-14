// ==========================================================
// Smart Expense Tracker
// File : expense_category.dart
// Module : Expense
// Purpose : Expense Categories
// ==========================================================

enum ExpenseCategory {
  food,
  travel,
  shopping,
  grocery,
  bills,
  education,
  health,
  entertainment,
  fuel,
  salary,
  investment,
  emi,
  insurance,
  tax,
  rent,
  other,
}

extension ExpenseCategoryExtension on ExpenseCategory {
  String get displayName {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.travel:
        return 'Travel';
      case ExpenseCategory.shopping:
        return 'Shopping';
      case ExpenseCategory.grocery:
        return 'Grocery';
      case ExpenseCategory.bills:
        return 'Bills';
      case ExpenseCategory.education:
        return 'Education';
      case ExpenseCategory.health:
        return 'Health';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.fuel:
        return 'Fuel';
      case ExpenseCategory.salary:
        return 'Salary';
      case ExpenseCategory.investment:
        return 'Investment';
      case ExpenseCategory.emi:
        return 'EMI';
      case ExpenseCategory.insurance:
        return 'Insurance';
      case ExpenseCategory.tax:
        return 'Tax';
      case ExpenseCategory.rent:
        return 'Rent';
      case ExpenseCategory.other:
        return 'Other';
    }
  }
}