class Profile {
  final String id; // sama dengan auth.users.id
  final String nama;
  final String? profilePicture;
  final DateTime createdAt;

  Profile({
    required this.id,
    required this.nama,
    this.profilePicture,
    required this.createdAt,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'],
      nama: json['nama'],
      profilePicture: json['profile_picture'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'profile_picture': profilePicture,
    'created_at': createdAt.toIso8601String(),
  };
}
