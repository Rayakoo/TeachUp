class UserSekolahMapelModel {
  final String id;
  final String userSekolahId;
  final String mapel;
  final DateTime createdAt;

  UserSekolahMapelModel({
    required this.id,
    required this.userSekolahId,
    required this.mapel,
    required this.createdAt,
  });

  factory UserSekolahMapelModel.fromJson(Map<String, dynamic> json) {
    return UserSekolahMapelModel(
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
