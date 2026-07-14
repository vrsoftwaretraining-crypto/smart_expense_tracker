// ==========================================================
// Smart Expense Tracker
// File : app_database.dart
// Module : Database
// Purpose : Drift Database
// ==========================================================

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'expense_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Expenses,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(
      p.join(
        directory.path,
        'smart_expense_tracker.sqlite',
      ),
    );

    return NativeDatabase(file);
  });
}