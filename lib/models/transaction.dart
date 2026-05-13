class Transaction {
  int? id;
  int customerId;
  double amount;
  bool isBorrowed; // true for borrowed, false for paid
  DateTime date;
  String? notes;

  Transaction({this.id, required this.customerId, required this.amount, required this.isBorrowed, required this.date, this.notes});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customerId': customerId,
      'amount': amount,
      'isBorrowed': isBorrowed ? 1 : 0,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  factory Transaction.fromMap(Map<String, dynamic> map) {
    return Transaction(
      id: map['id'],
      customerId: map['customerId'],
      amount: map['amount'],
      isBorrowed: map['isBorrowed'] == 1,
      date: DateTime.parse(map['date']),
      notes: map['notes'],
    );
  }
}