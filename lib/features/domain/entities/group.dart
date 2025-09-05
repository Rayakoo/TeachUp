class Group {
  final String id;
  final String namaGrup;
  final String tipe; // lokasi / mapel
  final String? jenjang;
  final String? mapel;
  final String? provinsi;
  final DateTime createdAt;

  Group({
    required this.id,
    required this.namaGrup,
    required this.tipe,
    this.jenjang,
    this.mapel,
    this.provinsi,
    required this.createdAt,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    return Group(
      id: json['id'],
      namaGrup: json['nama_grup'],
      tipe: json['tipe'],
      jenjang: json['jenjang'],
      mapel: json['mapel'],
      provinsi: json['provinsi'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'nama_grup': namaGrup,
    'tipe': tipe,
    'jenjang': jenjang,
    'mapel': mapel,
    'provinsi': provinsi,
    'created_at': createdAt.toIso8601String(),
  };
}
