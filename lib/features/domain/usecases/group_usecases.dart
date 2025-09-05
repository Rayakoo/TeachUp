import '../repositories/group_repository.dart';

class CreateGroup {
  final GroupRepository repository;
  CreateGroup(this.repository);

  Future<void> call(Map<String, dynamic> data) async {
    await repository.createGroup(data);
  }
}

class GetGroups {
  final GroupRepository repository;
  GetGroups(this.repository);

  Future<List<Map<String, dynamic>>> call({String? filter}) async {
    return await repository.getGroups(filter: filter);
  }
}

class GetGroupDetail {
  final GroupRepository repository;
  GetGroupDetail(this.repository);

  Future<Map<String, dynamic>?> call(String groupId) async {
    return await repository.getGroupDetail(groupId);
  }
}
