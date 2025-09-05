import '../repositories/berita_repository.dart';

class GetBerita {
  final BeritaRepository repository;
  GetBerita(this.repository);

  Future<List<Map<String, dynamic>>> call() async {
    return await repository.getBerita();
  }
}

class GetBeritaDetail {
  final BeritaRepository repository;
  GetBeritaDetail(this.repository);

  Future<Map<String, dynamic>?> call(int id) async {
    return await repository.getBeritaDetail(id);
  }
}
