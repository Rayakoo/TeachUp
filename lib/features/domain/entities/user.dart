class UserEntity {
  final String id; // sama dengan auth.users.id
  final String nama;
  final String? profilePicture;
  final DateTime createdAt;

  UserEntity({
    required this.id,
    required this.nama,
    this.profilePicture,
    required this.createdAt,
  });
}
