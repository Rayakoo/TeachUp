import 'package:flutter/material.dart';
import 'package:hackjam_raion/features/data/datasources/user_services.dart';
import 'package:hackjam_raion/features/data/repositories/profile_repository_impl.dart';
import 'package:hackjam_raion/features/domain/repositories/profile_repository.dart';
import 'package:hackjam_raion/features/domain/usecases/get_user.dart';
import 'package:hackjam_raion/features/domain/usecases/update_user.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserProvider with ChangeNotifier {
  final GetUserData _getUserData;
  final UpdateUser _updateUser;
  final ProfileRepository _userRepository;

  UserProvider(
    this._getUserData,
    this._updateUser,
  ) : _userRepository = ProfileRepositoryImpl(UserDataService());

  Map<String, dynamic>? _userData;
  Map<String, dynamic>? get userData => _userData;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchUserData() async {
    _isLoading = true;
    notifyListeners();
    print('Fetching user data...');

    final user = Supabase.instance.client.auth.currentUser;
    if (user != null) {
      _userData = await _getUserData.call(user.id);
      print('Fetched user data: $_userData');
      if (_userData != null) {
        _userData!['id'] = user.id;
        print('User ID set to: ${_userData!['id']}');
      }
    } else {
      print('No user logged in.');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateUser(String id, Map<String, dynamic> userData) async {
    _isLoading = true;
    notifyListeners();
    print('Updating user with ID: $id and data: $userData');
    await _updateUser.call(id, userData);
    print('User data updated');
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updatePhotoProfile(String userId, String newPhotoUrl) async {
    if (newPhotoUrl.isEmpty) {
      throw Exception("Photo URL tidak boleh kosong!");
    }
    await updateUser(userId, {'profilePicture': newPhotoUrl});
  }
}
