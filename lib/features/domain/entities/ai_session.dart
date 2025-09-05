class AiSession {
  final String id;
  final String userId;
  final String title;
  final DateTime createdAt;

  AiSession({
    required this.id,
    required this.userId,
    required this.title,
    required this.createdAt,
  });

  factory AiSession.fromJson(Map<String, dynamic> json) {
    return AiSession(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'] ?? 'New Chat',
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'title': title,
    'created_at': createdAt.toIso8601String(),
  };
}
