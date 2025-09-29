class ConversationModel {
  final String id;
  final String user;
  final String admin;
  final bool isActive;
  final bool isResolved;
  final DateTime createdAt;

  ConversationModel({
    required this.id,
    required this.user,
    required this.admin,
    this.isActive = true,
    this.isResolved = false,
    required this.createdAt,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    return ConversationModel(
      id: json['_id']?.toString() ?? '',
      user: json['user']?.toString() ?? '',
      admin: json['admin']?.toString() ?? '',
      isActive: json['isActive'] ?? true,
      isResolved: json['isResolved'] ?? false,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'].toString())
          : DateTime.now(),
    );
  }

  // Optionnel : Méthode pour vérifier si le modèle est valide
  bool isValid() {
    return id.isNotEmpty && user.isNotEmpty && admin.isNotEmpty;
  }
}