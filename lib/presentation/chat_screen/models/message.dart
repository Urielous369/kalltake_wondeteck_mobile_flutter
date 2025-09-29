class Message {
  String id;
  String conversationId;
  String senderId;
  String? text;
  String? fileType;
  String? fileUrl;
  bool isRead;
  DateTime createdAt;

  Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    this.text,
    this.fileType,
    this.fileUrl,
    this.isRead = false,
    required this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['_id'],
      conversationId: json['conversation'],
      senderId: json['sender'],
      text: json['text'],
      fileType: json['fileType'],
      fileUrl: json['fileUrl'],
      isRead: json['isRead'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}