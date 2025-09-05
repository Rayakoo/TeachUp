abstract class BeritaRepository {
  Future<List<Map<String, dynamic>>> getBerita();
  Future<Map<String, dynamic>?> getBeritaDetail(int id);
}
