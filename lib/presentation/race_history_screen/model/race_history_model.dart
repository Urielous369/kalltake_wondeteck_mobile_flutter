class RaceHistoryModel {
  String id;
  dynamic user;
  double initialLongitude;
  double initialLatitude;
  DateTime initialDatetime;
  String reference;
  final double service_km;
  var distance_traveled;
  String qrcodeStart;
  String qrcodeEnd;
  dynamic distanceTraveled;
  String status;
  DateTime pendingAt;
  String createdAt;
  String updatedAt;
  var street;
  var country;
  var locality;
  var street_start;
  var country_start;
  var locality_start;
  var street_end;
  var country_end;
  var locality_end;
  var customer_bonus;
  var zem_bonus;


  RaceHistoryModel({
    required this.id,
    required this.user,
    required this.initialLongitude,
    required this.initialLatitude,
    required this.initialDatetime,
    required this.reference,
    required this.service_km,
    required this.qrcodeStart,
    required this.qrcodeEnd,
    this.distanceTraveled,
    required this.status,
    required this.pendingAt,
    required this.createdAt,
    required this.updatedAt,
     this.street,
     this.country,
     this.locality,
     this.street_start,
     this.country_start,
     this.locality_start,
     this.street_end,
     this.country_end,
     this.locality_end,
     this.customer_bonus,
     this.zem_bonus,

     this.distance_traveled,
  });

  factory RaceHistoryModel.fromJson(Map<String, dynamic> json) {
    return RaceHistoryModel(
      id: json['_id'] ?? '',
      user: json['user'] ?? '',
      initialLongitude: (json['initial_longitude'] ?? 0.0).toDouble(),
      initialLatitude: (json['initial_latitude'] ?? 0.0).toDouble(),
      initialDatetime: DateTime.tryParse(json['initial_datetime'] ?? '') ?? DateTime.now(),
      reference: json['reference'] ?? '',
      service_km: json['service_km'] != null
          ? (json['service_km'] as num).toDouble()
          : 0.0,
      qrcodeStart: json['qrcode_start'] ?? '',
      qrcodeEnd: json['qrcode_end'] ?? '',
      distanceTraveled: json['distance_traveled'],
      status: json['status'] ?? '',
      street: json['street'] ?? 'Inconnu',
      country: json['country'] ?? '',
      locality: json['locality'] ?? '',
      street_start: json['street_start'] ?? 'Inconnu',
      country_start: json['country_start'] ?? '',
      locality_start: json['locality_start'] ?? '',
      street_end: json['street_end'] ?? 'Inconnu',
      country_end: json['country_end'] ?? '',
      locality_end: json['locality_end'] ?? '',
      customer_bonus: json['customer_bonus'] ?? '',
      zem_bonus: json['zem_bonus'] ?? '',

      distance_traveled: json['distance_traveled'] ?? '',
      pendingAt: DateTime.tryParse(json['pending_at'] ?? '') ?? DateTime.now(),
      createdAt: json["created_at"] ?? DateTime.now().toIso8601String(),
      updatedAt: json["updated_at"] ?? DateTime.now().toIso8601String(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'initial_longitude': initialLongitude,
      'initial_latitude': initialLatitude,
      'initial_datetime': initialDatetime.toIso8601String(),
      'reference': reference,
      'service_km':service_km,
      'qrcode_start': qrcodeStart,
      'qrcode_end': qrcodeEnd,
      'distance_traveled': distanceTraveled,
      'status': status,
      'pending_at': pendingAt.toIso8601String(),
      'created_at': createdAt.toString(),
      'updated_at': updatedAt.toString(),
    };
  }

  // Ajoutez des getters pour correspondre à votre UI
  String get latitude => initialLatitude.toString();
  String get longitude => initialLongitude.toString();
}