abstract class UserSekolahRepository {
  Future<void> createUserSekolahRows(String userId, int jumlah);
  Future<List<Map<String, dynamic>>> getUserSekolahRows(String userId);
  Future<void> updateUserSekolahRow(
    String rowId,
    Map<String, dynamic> sekolahData,
  );
  Future<void> createUserSekolahRow(
    String userId,
    String jenjang,
    String mapel,
    String namaSekolah,
    String kota,
    String provinsi,
  );
}
