abstract class UserSekolahMapelRepository {
  Future<void> createUserSekolahMapel(String userSekolahId, String mapel);
  Future<List<Map<String, dynamic>>> getUserSekolahMapel(String userSekolahId);
  Future<void> deleteUserSekolahMapel(String id);
}
