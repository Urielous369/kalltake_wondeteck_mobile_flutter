class ZemRaceHistoryModel {
  final String id;
  final String reference;
  final double service_km;
  final String status;
  final double initialLatitude;
  final double initialLongitude;
  final String created_at;
  final String updated_at;

  ZemRaceHistoryModel({
    required this.id,
    required this.reference,
    required this.service_km,
    required this.status,
    required this.initialLatitude,
    required this.initialLongitude,
    required this.created_at,
    required this.updated_at,
  });

  factory ZemRaceHistoryModel.fromJson(Map<String, dynamic> json) {
    return ZemRaceHistoryModel(
      id: json['_id'] ?? '',
      reference: json['reference'] ?? '',
      service_km: json['service_km'] != null
          ? (json['service_km'] as num).toDouble()
          : 0.0,
      status: json['status'] ?? '',
      initialLatitude: (json['initial_latitude'] as num).toDouble(),
      initialLongitude: (json['initial_longitude'] as num).toDouble(),
      created_at: json["created_at"] ?? DateTime.now().toIso8601String(),
      updated_at: json["updated_at"] ?? DateTime.now().toIso8601String(),
    );
  }
}
