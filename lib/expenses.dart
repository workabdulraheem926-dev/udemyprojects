import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:expense_tracker/widgets/chart/chart.dart';

import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _registeredList = [
    Expense(
      amount: 9.00,
      date: DateTime.now(),
      title: "Flutter Course",
      category: Category.food,
    ),
    Expense(
      amount: 19.90,
      date: DateTime.now(),
      title: "Cinema",
      category: Category.leisure,
    ),
  ];

  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      builder: (context) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) {
    setState(() {
      _registeredList.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final expenseIndex = _registeredList.indexOf(expense);
    setState(() {
      _registeredList.remove(expense);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 1),
        content: Text('Expense deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _registeredList.insert(expenseIndex, expense);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = Center(
      child: Text('No expense found. Start adding some!'),
    );
    if (_registeredList.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _registeredList,
        onRemovedExpense: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Expense Tracker'),
        actions: [
          IconButton(
            onPressed: _openAddExpenseOverlay,
            icon: Icon(Icons.add_sharp),
          ),
        ],
      ),
      body: Column(
        children: [
Chart(expenses: _registeredList),
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
