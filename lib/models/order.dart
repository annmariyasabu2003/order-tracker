class Order {
  final String id;
  final String customer;
  final double amount;
  final String status;
  final DateTime placedAt;
  final List<String> items;

  Order({
    required this.id,
    required this.customer,
    required this.amount,
    required this.status,
    required this.placedAt,
    required this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id']?.toString() ?? '',
      customer: json['customer'] ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? '',
      placedAt: DateTime.tryParse(json['placed_at'] ?? '') ?? DateTime.now(),
      items: List<String>.from(json['items'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer': customer,
      'amount': amount,
      'status': status,
      'placed_at': placedAt.toIso8601String(),
      'items': items,
    };
  }

  Order copyWith({
    String? id,
    String? customer,
    double? amount,
    String? status,
    DateTime? placedAt,
    List<String>? items,
  }) {
    return Order(
      id: id ?? this.id,
      customer: customer ?? this.customer,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      placedAt: placedAt ?? this.placedAt,
      items: items ?? this.items,
    );
  }
}