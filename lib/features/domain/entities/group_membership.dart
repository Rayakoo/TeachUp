class GroupMembership {
  final String id;
  final String userId;
  final String groupId;
  final DateTime joinedAt;

  GroupMembership({
    required this.id,
    required this.userId,
    required this.groupId,
    required this.joinedAt,
  });

  factory GroupMembership.fromJson(Map<String, dynamic> json) {
    return GroupMembership(
      id: json['id'],
      userId: json['user_id'],
      groupId: json['group_id'],
      joinedAt: DateTime.parse(json['joined_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'group_id': groupId,
    'joined_at': joinedAt.toIso8601String(),
  };
}
