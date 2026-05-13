import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../providers/customer_provider.dart';
import '../models/customer.dart';

class AddTransactionScreen extends StatefulWidget {
  @override
  _AddTransactionScreenState createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen> {
  stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  String _text = '';
  List<Customer> _customers = [];
  Customer? _selectedCustomer;
  double _amount = 0.0;
  bool _isBorrowed = true;
  String _notes = '';

  @override
  void initState() {
    super.initState();
    _customers = Provider.of<CustomerProvider>(context, listen: false).customers;
  }

  void _listen() async {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _text = val.recognizedWords;
            _parseText(_text);
          }),
          localeId: 'en-IN', // or 'hi-IN'
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  void _parseText(String text) {
    // Simple parsing
    RegExp reg = RegExp(r'(\w+) ne (\d+) rupees (udhar liya|wapas kiye)', caseSensitive: false);
    Match? match = reg.firstMatch(text);
    if (match != null) {
      String name = match.group(1)!;
      _amount = double.tryParse(match.group(2)!) ?? 0.0;
      _isBorrowed = match.group(3) == 'udhar liya';
      _selectedCustomer = _customers.firstWhere((c) => c.name.toLowerCase() == name.toLowerCase(), orElse: () => Customer(name: name));
      if (_selectedCustomer!.id == null) {
        // New customer
        Provider.of<CustomerProvider>(context, listen: false).addCustomer(_selectedCustomer!);
        _customers = Provider.of<CustomerProvider>(context, listen: false).customers;
      }
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Transaction')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: _listen,
              child: Text(_isListening ? 'Stop Listening' : 'Start Voice Input'),
            ),
            Text(_text),
            DropdownButton<Customer>(
              value: _selectedCustomer,
              hint: Text('Select Customer'),
              onChanged: (val) => setState(() => _selectedCustomer = val),
              items: _customers.map((c) => DropdownMenuItem(value: c, child: Text(c.name))).toList(),
            ),
            TextField(
              onChanged: (v) => _amount = double.tryParse(v) ?? 0.0,
              decoration: InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            Row(
              children: [
                Text('Borrowed'),
                Switch(
                  value: _isBorrowed,
                  onChanged: (v) => setState(() => _isBorrowed = v),
                ),
                Text('Paid'),
              ],
            ),
            TextField(
              onChanged: (v) => _notes = v,
              decoration: InputDecoration(labelText: 'Notes'),
            ),
            ElevatedButton(
              onPressed: () {
                if (_selectedCustomer != null && _amount > 0) {
                  Provider.of<CustomerProvider>(context, listen: false).addTransaction(
                    _selectedCustomer!.id!,
                    _amount,
                    _isBorrowed,
                    _notes,
                  );
                  Navigator.pop(context);
                }
              },
              child: Text('Add Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}