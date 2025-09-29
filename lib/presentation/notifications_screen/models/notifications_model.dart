class NotificationsModel {
   String id;
  String user;
   String notif_type;
   String title;
   String color;
   String message;
   String? payment_url;
  bool is_read = false;

  NotificationsModel({
    required this.id,
    required this.user,
    required this.notif_type,
    required this.title,
    required this.color,
    required this.message,
    this.payment_url,
    required this.is_read,
  });

   NotificationsModel copyWith({
     String? id,
     String? user,
     String? notif_type,
     String? title,
     String? message,
     String? color,
     String? payment_url,
     bool? is_read,
   }) {
     return NotificationsModel(
       id: id ?? this.id,
       user: user ?? this.user,
       notif_type: notif_type ?? this.notif_type,
       title: title ?? this.title,
       message: message ?? this.message,
       color: color ?? this.color,
       payment_url: payment_url ?? this.payment_url,
       is_read: is_read ?? this.is_read,
     );
   }

  factory NotificationsModel.fromJson(Map<String, dynamic> json) {
    return NotificationsModel(
        id: json['_id'] ?? '',
        user: json['user'] ?? '',
        notif_type: json['notif_type'] ?? '',
        title: json['title'] ?? '',
        color: json['color'] ?? '',
        message: json['message'] ?? '',
        payment_url: json['payment_url'],
        is_read: json['is_read'] as bool);
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': user,
      'notif_type': notif_type,
      'title': title,
      'color': color,
      'message': message,
      'payment_url': payment_url,
      'is_read': is_read,
    };
  }
}
