import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/customer_provider.dart';
import '../models/customer.dart';
import 'customer_details_screen.dart';

class CustomerListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Customers')),
      body: Consumer<CustomerProvider>(
        builder: (context, provider, _) {
          return ListView.builder(
            itemCount: provider.customers.length,
            itemBuilder: (context, index) {
              Customer customer = provider.customers[index];
              return ListTile(
                title: Text(customer.name),
                subtitle: Text('Balance: ₹${customer.balance}'),
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => CustomerDetailsScreen(customer: customer)));
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add customer dialog
          showDialog(
            context: context,
            builder: (context) {
              String name = '';
              String mobile = '';
              String notes = '';
              return AlertDialog(
                title: Text('Add Customer'),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      onChanged: (v) => name = v,
                      decoration: InputDecoration(labelText: 'Name'),
                    ),
                    TextField(
                      onChanged: (v) => mobile = v,
                      decoration: InputDecoration(labelText: 'Mobile'),
                    ),
                    TextField(
                      onChanged: (v) => notes = v,
                      decoration: InputDecoration(labelText: 'Notes'),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      if (name.isNotEmpty) {
                        provider.addCustomer(Customer(name: name, mobile: mobile, notes: notes));
                        Navigator.pop(context);
                      }
                    },
                    child: Text('Add'),
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}