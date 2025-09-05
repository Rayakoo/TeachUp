class Course {
  final int id;
  final String? category;
  final String judul;
  final String link;
  final String? deskripsi;
  final DateTime tanggal;

  Course({
    required this.id,
    this.category,
    required this.judul,
    required this.link,
    this.deskripsi,
    required this.tanggal,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      category: json['category'],
      judul: json['judul'],
      link: json['link'],
      deskripsi: json['deskripsi'],
      tanggal: DateTime.parse(json['tanggal']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category,
    'judul': judul,
    'link': link,
    'deskripsi': deskripsi,
    'tanggal': tanggal.toIso8601String(),
  };
}
