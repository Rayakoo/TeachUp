import '../repositories/user_sekolah_repository.dart';

class CreateUserSekolahRows {
  final UserSekolahRepository repository;
  CreateUserSekolahRows(this.repository);

  Future<void> call(String userId, int jumlah) async {
    await repository.createUserSekolahRows(userId, jumlah);
  }
}

class GetUserSekolahRows {
  final UserSekolahRepository repository;
  GetUserSekolahRows(this.repository);

  Future<List<Map<String, dynamic>>> call(String userId) async {
    return await repository.getUserSekolahRows(userId);
  }
}

class UpdateUserSekolahRow {
  final UserSekolahRepository repository;
  UpdateUserSekolahRow(this.repository);

  Future<void> call(String rowId, Map<String, dynamic> sekolahData) async {
    await repository.updateUserSekolahRow(rowId, sekolahData);
  }
}

class CreateUserSekolahRow {
  final UserSekolahRepository repository;
  CreateUserSekolahRow(this.repository);

  Future<void> call(
    String userId,
    String jenjang,
    String mapel,
    String namaSekolah,
    String kota,
    String provinsi,
  ) async {
    await repository.createUserSekolahRow(
      userId,
      jenjang,
      mapel,
      namaSekolah,
      kota,
      provinsi,
    );
  }
}
