// ==========================================================
// Smart Expense Tracker
// File : expense_table.dart
// Module : Database
// Purpose : Expense Table
// ==========================================================

import 'package:drift/drift.dart';

class Expenses extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  RealColumn get amount => real()();

  TextColumn get category => text()();

  DateTimeColumn get date => dateTime()();

  TextColumn get note => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}