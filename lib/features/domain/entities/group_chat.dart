class GroupChat {
  final String id;
  final String groupId;
  final String userId;
  final String message;
  final DateTime createdAt;
  final String nama; // <-- tambahkan field nama

  GroupChat({
    required this.id,
    required this.groupId,
    required this.userId,
    required this.message,
    required this.createdAt,
    required this.nama,
  });

  factory GroupChat.fromJson(Map<String, dynamic> json) {
    return GroupChat(
      id: json['id'],
      groupId: json['group_id'],
      userId: json['user_id'],
      message: json['message'],
      createdAt: DateTime.parse(json['created_at']),
      nama: json['nama'] ?? '-', // <-- parsing nama
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'group_id': groupId,
    'user_id': userId,
    'message': message,
    'created_at': createdAt.toIso8601String(),
    'nama': nama, // <-- simpan nama
  };
}
