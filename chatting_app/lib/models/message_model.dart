class MessageModel {
  final String id;
  final String userId;
  final String senderEmail;
  final String text;
  final DateTime createdAt;

  MessageModel({
    required this.id,
    required this.userId,
    required this.senderEmail,
    required this.text,
    required this.createdAt,
  });

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      id: map['\$id'] ?? map['id'] ?? '',
      userId: map['userId'] ?? '',
      senderEmail: map['senderEmail'] ?? 'Unknown User',
      text: map['text'] ?? '',
      createdAt: DateTime.parse(map['createdAt'] ?? DateTime.now().toIso8601String()).toLocal(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'senderEmail': senderEmail,
      'text': text,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  // Used for debugging
  @override
  String toString() {
    return 'MessageModel(id: \$id, userId: \$userId, text: \$text, createdAt: \$createdAt)';
  }
}
