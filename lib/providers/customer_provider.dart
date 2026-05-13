import 'package:flutter/material.dart';
import '../models/customer.dart';
import '../models/transaction.dart';
import '../database/database_helper.dart';

class CustomerProvider with ChangeNotifier {
  List<Customer> _customers = [];
  List<Customer> get customers => _customers;

  Future<void> loadCustomers() async {
    _customers = await DatabaseHelper().getCustomers();
    notifyListeners();
  }

  Future<void> addCustomer(Customer customer) async {
    await DatabaseHelper().insertCustomer(customer);
    await loadCustomers();
  }

  Future<void> updateCustomer(Customer customer) async {
    await DatabaseHelper().updateCustomer(customer);
    await loadCustomers();
  }

  Future<void> deleteCustomer(int id) async {
    await DatabaseHelper().deleteCustomer(id);
    await loadCustomers();
  }

  Future<void> addTransaction(int customerId, double amount, bool isBorrowed, String? notes) async {
    Transaction transaction = Transaction(
      customerId: customerId,
      amount: amount,
      isBorrowed: isBorrowed,
      date: DateTime.now(),
      notes: notes,
    );
    await DatabaseHelper().insertTransaction(transaction);
    // Update balance
    Customer customer = _customers.firstWhere((c) => c.id == customerId);
    if (isBorrowed) {
      customer.balance += amount;
    } else {
      customer.balance -= amount;
    }
    await updateCustomer(customer);
  }

  Future<List<Transaction>> getCustomerTransactions(int customerId) async {
    return await DatabaseHelper().getTransactions(customerId);
  }

  Future<List<Transaction>> getAllTransactions() async {
    return await DatabaseHelper().getAllTransactions();
  }

  // For dashboard
  double get totalUdhar => _customers.fold(0, (sum, c) => sum + c.balance);
  int get totalCustomers => _customers.length;

  List<Transaction> _todayTransactions = [];
  Future<void> loadTodayTransactions() async {
    List<Transaction> all = await getAllTransactions();
    DateTime today = DateTime.now();
    _todayTransactions = all.where((t) => t.date.year == today.year && t.date.month == today.month && t.date.day == today.day).toList();
    notifyListeners();
  }
  List<Transaction> get todayTransactions => _todayTransactions;
}