class Berita {
  final int id;
  final String judul;
  final String link;
  final DateTime tanggal;

  Berita({
    required this.id,
    required this.judul,
    required this.link,
    required this.tanggal,
  });

  factory Berita.fromJson(Map<String, dynamic> json) {
    return Berita(
      id: json['id'],
      judul: json['judul'],
      link: json['link'],
      tanggal: DateTime.parse(json['tanggal']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'judul': judul,
    'link': link,
    'tanggal': tanggal.toIso8601String(),
  };
}
