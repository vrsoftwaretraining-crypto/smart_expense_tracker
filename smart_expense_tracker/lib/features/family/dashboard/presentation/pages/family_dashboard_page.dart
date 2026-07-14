// ==========================================================
// Smart Expense Tracker
// File : family_dashboard_page.dart
// Module : Family Dashboard
// Purpose : Family Dashboard Home Screen
// ==========================================================

import 'package:flutter/material.dart';
import 'package:smart_expense_tracker/features/expense/presentation/pages/add_expense_page.dart';



class FamilyDashboardPage extends StatelessWidget {
  const FamilyDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Family Dashboard'),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddExpensePage(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Expense'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [

          _SummaryCard(
            title: 'Available Balance',
            amount: '₹ 0.00',
            color: Colors.blue,
          ),

          SizedBox(height: 16),

          _SummaryCard(
            title: 'Total Income',
            amount: '₹ 0.00',
            color: Colors.green,
          ),

          SizedBox(height: 16),

          _SummaryCard(
            title: 'Total Expense',
            amount: '₹ 0.00',
            color: Colors.red,
          ),

        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final String title;
  final String amount;
  final Color color;

  const _SummaryCard({
    required this.title,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              amount,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}