class AiMessage {
  final String id;
  final String sessionId;
  final String role; // user, assistant, system
  final String message;
  final DateTime createdAt;

  AiMessage({
    required this.id,
    required this.sessionId,
    required this.role,
    required this.message,
    required this.createdAt,
  });

  factory AiMessage.fromJson(Map<String, dynamic> json) {
    return AiMessage(
      id: json['id'],
      sessionId: json['session_id'],
      role: json['role'],
      message: json['message'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'session_id': sessionId,
    'role': role,
    'message': message,
    'created_at': createdAt.toIso8601String(),
  };
}
