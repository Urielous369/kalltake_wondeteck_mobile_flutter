class CounterModel {
  final String id;
  final int km_amount;
  final int price_per_km;
  final String transaction_id;
  final String payment_method;
  final String status;
  final String created_at;
  final String updated_at;

  CounterModel({
    required this.id,
    required this.km_amount,
    required this.price_per_km,
    required this.transaction_id,
    required this.payment_method,
    required this.status,
    required this.created_at,
    required this.updated_at,
  });

  factory CounterModel.fromJson(Map<String, dynamic> json) {
    return CounterModel(
      id: json['_id'] ?? '',
      km_amount: (json['km_amount'] as num).toInt(),
      price_per_km: (json['price_per_km'] as num).toInt(),
      transaction_id: json['transaction_id'] ?? '',
      payment_method: json['payment_method'] ?? '',
      status: json['status'] ?? '',
      created_at: json["created_at"] ?? DateTime.now().toIso8601String(),
      updated_at: json["updated_at"] ?? DateTime.now().toIso8601String(),
    );
  }
}

class RaceModel {
  final String id;
  final String reference;
  final double service_km;
  final String created_at;
  final String updated_at;

  RaceModel({
    required this.id,
    required this.reference,
    required this.service_km,
    required this.created_at,
    required this.updated_at,
  });

  factory RaceModel.fromJson(Map<String, dynamic> json) {
    return RaceModel(
      id: json['_id'] ?? '',
      reference: json['reference'] ?? '',
      service_km: (json['service_km'] as num).toDouble(),
      created_at: json["created_at"] ?? DateTime.now().toIso8601String(),
      updated_at: json["updated_at"] ?? DateTime.now().toIso8601String(),
    );
  }
}
