// ==========================================================
// Smart Expense Tracker
// File : expense_repository.dart
// Module : Expense
// Purpose : Expense Repository
// ==========================================================

import 'package:smart_expense_tracker/features/expense/domain/model/expense_model.dart';

class ExpenseRepository {
  ExpenseRepository();

  final List<ExpenseModel> _expenses = [];

  Future<void> addExpense(ExpenseModel expense) async {
    _expenses.add(expense);
  }

  Future<List<ExpenseModel>> getExpenses() async {
    return List.unmodifiable(_expenses);
  }

  Future<void> deleteExpense(String id) async {
    _expenses.removeWhere((expense) => expense.id == id);
  }

  Future<void> updateExpense(ExpenseModel updatedExpense) async {
    final index = _expenses.indexWhere(
          (expense) => expense.id == updatedExpense.id,
    );

    if (index != -1) {
      _expenses[index] = updatedExpense;
    }
  }
}