import 'package:hackjam_raion/features/domain/entities/user.dart';
import 'package:hackjam_raion/features/domain/repositories/auth_repositories.dart';
import 'package:hackjam_raion/features/data/datasources/auth_services.dart';
import 'package:hackjam_raion/features/data/models/profile_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final SupabaseAuthService supabaseAuthService;

  AuthRepositoryImpl(this.supabaseAuthService);

  @override
  Future<UserEntity> register(
    String email,
    String password,
    String name,
    String unused, // NIK tidak digunakan
  ) async {
    final profile = await supabaseAuthService.register(email, password, name);
    return UserEntity(
      id: profile.id,
      nama: profile.nama,
      profilePicture: profile.profilePicture,
      createdAt: profile.createdAt,
    );
  }

  @override
  Future<UserEntity> login(String email, String password) async {
    final profile = await supabaseAuthService.login(email, password);
    return UserEntity(
      id: profile.id,
      nama: profile.nama,
      profilePicture: profile.profilePicture,
      createdAt: profile.createdAt,
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await supabaseAuthService.sendPasswordResetEmail(email);
  }

  @override
  Future<bool> accountExists(String email) async {
    return await supabaseAuthService.accountExists(email);
  }
}
