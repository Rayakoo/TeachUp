class ProfileModel {
  final String id;
  final String nama;
  final String? profilePicture;
  final DateTime createdAt;
  final int? lamaPengalaman;
  final int? jumlahSekolah;

  ProfileModel({
    required this.id,
    required this.nama,
    this.profilePicture,
    required this.createdAt,
    this.lamaPengalaman,
    this.jumlahSekolah,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      nama: json['nama'],
      profilePicture: json['profile_picture'],
      createdAt: DateTime.parse(json['created_at']),
      lamaPengalaman: json['lama_pengalaman'],
      jumlahSekolah:
          json['jumlah_sekolah'] is int
              ? json['jumlah_sekolah']
              : int.tryParse(json['jumlah_sekolah']?.toString() ?? '0'),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama': nama,
    'profile_picture': profilePicture,
    'created_at': createdAt.toIso8601String(),
    'lama_pengalaman': lamaPengalaman,
    'jumlah_sekolah': jumlahSekolah,
  };
}
