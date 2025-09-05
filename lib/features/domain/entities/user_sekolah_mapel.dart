class UserSekolahMapel {
  final String id;
  final String userSekolahId;
  final String mapel;
  final DateTime createdAt;

  UserSekolahMapel({
    required this.id,
    required this.userSekolahId,
    required this.mapel,
    required this.createdAt,
  });

  factory UserSekolahMapel.fromJson(Map<String, dynamic> json) {
    return UserSekolahMapel(
      id: json['id'],
      userSekolahId: json['user_sekolah_id'],
      mapel: json['mapel'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_sekolah_id': userSekolahId,
    'mapel': mapel,
    'created_at': createdAt.toIso8601String(),
  };
}
