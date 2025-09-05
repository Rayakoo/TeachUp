import '../repositories/group_membership_repository.dart';

class JoinGroup {
  final GroupMembershipRepository repository;
  JoinGroup(this.repository);

  Future<void> call(String userId, String groupId) async {
    await repository.joinGroup(userId, groupId);
  }
}

class LeaveGroup {
  final GroupMembershipRepository repository;
  LeaveGroup(this.repository);

  Future<void> call(String userId, String groupId) async {
    await repository.leaveGroup(userId, groupId);
  }
}

class GetUserGroups {
  final GroupMembershipRepository repository;
  GetUserGroups(this.repository);

  Future<List<Map<String, dynamic>>> call(String userId) async {
    return await repository.getUserGroups(userId);
  }
}

class GetGroupMembers {
  final GroupMembershipRepository repository;
  GetGroupMembers(this.repository);

  Future<List<Map<String, dynamic>>> call(String groupId) async {
    return await repository.getGroupMembers(groupId);
  }
}
