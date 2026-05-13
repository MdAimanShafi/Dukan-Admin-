import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/customer_provider.dart';
import '../models/customer.dart';
import '../models/transaction.dart';

class CustomerDetailsScreen extends StatefulWidget {
  final Customer customer;
  CustomerDetailsScreen({required this.customer});

  @override
  _CustomerDetailsScreenState createState() => _CustomerDetailsScreenState();
}

class _CustomerDetailsScreenState extends State<CustomerDetailsScreen> {
  List<Transaction> _transactions = [];

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    _transactions = await Provider.of<CustomerProvider>(context, listen: false).getCustomerTransactions(widget.customer.id!);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.customer.name)),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Mobile: ${widget.customer.mobile ?? 'N/A'}'),
            Text('Notes: ${widget.customer.notes ?? 'N/A'}'),
            Text('Balance: ₹${widget.customer.balance}'),
            SizedBox(height: 20),
            Text('Transactions:'),
            Expanded(
              child: ListView.builder(
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  Transaction t = _transactions[index];
                  return ListTile(
                    title: Text('${t.isBorrowed ? 'Borrowed' : 'Paid'}: ₹${t.amount}'),
                    subtitle: Text(t.date.toString()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}