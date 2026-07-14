// ==========================================================
// Smart Expense Tracker
// File : expense_provider.dart
// Module : Expense
// Purpose : Expense State Management
// ==========================================================

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:smart_expense_tracker/features/expense/data/repositories/expense_repository.dart';
import 'package:smart_expense_tracker/features/expense/domain/model/expense_model.dart';

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});

final expenseListProvider =
StateNotifierProvider<ExpenseNotifier, List<ExpenseModel>>(
      (ref) {
    return ExpenseNotifier(
      ref.read(expenseRepositoryProvider),
    );
  },
);

class ExpenseNotifier extends StateNotifier<List<ExpenseModel>> {
  ExpenseNotifier(this._repository) : super([]);

  final ExpenseRepository _repository;

  Future<void> loadExpenses() async {
    state = await _repository.getExpenses();
  }

  Future<void> addExpense(ExpenseModel expense) async {
    await _repository.addExpense(expense);
    await loadExpenses();
  }

  Future<void> deleteExpense(String id) async {
    await _repository.deleteExpense(id);
    await loadExpenses();
  }

  Future<void> updateExpense(ExpenseModel expense) async {
    await _repository.updateExpense(expense);
    await loadExpenses();
  }
}