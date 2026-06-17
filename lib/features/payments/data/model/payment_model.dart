class PaymentModel {
  final String id;
  final String rideId;
  final String userId;
  final double amount;
  final String paymentMethod;
  final String status;
  final DateTime? createdAt;

  PaymentModel({
    required this.id,
    required this.rideId,
    required this.userId,
    required this.amount,
    required this.paymentMethod,
    this.status = "pending",
    this.createdAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'],
      rideId: json['ride_id'],
      userId: json['user_id'],
      amount: (json['amount'] ?? 0).toDouble(),
      paymentMethod: json['payment_method'],
      status: json['status'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ride_id': rideId,
      'user_id': userId,
      'amount': amount,
      'payment_method': paymentMethod,
      'status': status,
    };
  }
}
