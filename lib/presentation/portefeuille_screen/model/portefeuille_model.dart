class WalletModel {
  final int amount;
  final String phone_number;
  final String type;
  final String transaction_type;
  final String created_at;

  WalletModel({
    required this.amount,
    required this.phone_number,
    required this.type,
    required this.transaction_type,
    required this.created_at,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      amount: (json['amount'] as num).toInt(),
      phone_number: json['phone_number'] ?? '',
      type: json['type'] ?? '',
      transaction_type: json['transaction_type'] ?? '',
      created_at: json["created_at"] ?? DateTime.now().toIso8601String(),
    );
  }
}
