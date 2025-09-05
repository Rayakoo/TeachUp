import '../repositories/user_sekolah_mapel_repository.dart';

class CreateUserSekolahMapel {
  final UserSekolahMapelRepository repository;
  CreateUserSekolahMapel(this.repository);

  Future<void> call(String userSekolahId, String mapel) async {
    await repository.createUserSekolahMapel(userSekolahId, mapel);
  }
}

class GetUserSekolahMapel {
  final UserSekolahMapelRepository repository;
  GetUserSekolahMapel(this.repository);

  Future<List<Map<String, dynamic>>> call(String userSekolahId) async {
    return await repository.getUserSekolahMapel(userSekolahId);
  }
}

class DeleteUserSekolahMapel {
  final UserSekolahMapelRepository repository;
  DeleteUserSekolahMapel(this.repository);

  Future<void> call(String id) async {
    await repository.deleteUserSekolahMapel(id);
  }
}
