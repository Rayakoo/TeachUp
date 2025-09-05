class UserSekolahModel {
  final String id;
  final String userId;
  final String jenjang;
  final String mapel;
  final String namaSekolah;
  final String kota;
  final String provinsi;
  final DateTime createdAt;

  UserSekolahModel({
    required this.id,
    required this.userId,
    required this.jenjang,
    required this.mapel,
    required this.namaSekolah,
    required this.kota,
    required this.provinsi,
    required this.createdAt,
  });

  factory UserSekolahModel.fromJson(Map<String, dynamic> json) {
    return UserSekolahModel(
      id: json['id'],
      userId: json['user_id'],
      jenjang: json['jenjang'],
      mapel: json['mapel'],
      namaSekolah: json['nama_sekolah'],
      kota: json['kota'],
      provinsi: json['provinsi'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'jenjang': jenjang,
    'mapel': mapel,
    'nama_sekolah': namaSekolah,
    'kota': kota,
    'provinsi': provinsi,
    'created_at': createdAt.toIso8601String(),
  };
}
