class Customer {
  int? id;
  String name;
  String? mobile;
  String? notes;
  double balance;

  Customer({this.id, required this.name, this.mobile, this.notes, this.balance = 0.0});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'mobile': mobile,
      'notes': notes,
      'balance': balance,
    };
  }

  factory Customer.fromMap(Map<String, dynamic> map) {
    return Customer(
      id: map['id'],
      name: map['name'],
      mobile: map['mobile'],
      notes: map['notes'],
      balance: map['balance'],
    );
  }
}