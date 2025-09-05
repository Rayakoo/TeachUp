import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hackjam_raion/features/domain/entities/user.dart';
import 'package:hackjam_raion/features/domain/usecases/login_user.dart';
import 'package:hackjam_raion/features/domain/usecases/register_user.dart';
import 'package:hackjam_raion/features/presentation/router/app_routes.dart';

class AuthProvider with ChangeNotifier {
  final LoginUser loginUser;
  final RegisterUser registerUser;

  String? _id;
  String? _nama;
  String? _profilePicture;
  DateTime? _createdAt;

  AuthProvider({required this.loginUser, required this.registerUser});

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String? get id => _id;
  String? get nama => _nama;
  String? get profilePicture => _profilePicture;
  DateTime? get createdAt => _createdAt;

  Future<UserEntity> login(
    String email,
    String password,
    BuildContext context,
  ) async {
    _setLoading(true);
    _clearError();
    try {
      final user = await loginUser(
        LoginParams(email: email, password: password),
      );
      _id = user.id;
      _nama = user.nama;
      _profilePicture = user.profilePicture;
      _createdAt = user.createdAt;
      context.go(AppRoutes.navbar); // arahkan ke homepage
      return user;
    } catch (e) {
      _setError(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_errorMessage ?? 'An error occurred')),
      );
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> register(
    String name,
    String email,
    String password,
    BuildContext context,
  ) async {
    _setLoading(true);
    _clearError();
    try {
      final user = await registerUser(
        RegisterParams(name: name, email: email, password: password),
      );
      _id = user.id;
      _nama = user.nama;
      _profilePicture = user.profilePicture;
      _createdAt = user.createdAt;
      // Otomatis login setelah register
      await login(email, password, context);
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}
  //     // Send password reset email
  //     await forgotPassword(ForgotPasswordParams(email: email));
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Password reset email sent! ')),
  //     );
  //   } catch (e) {
  //     _setError(e.toString());
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text(_errorMessage ?? 'An error occurred')),
  //     );
  //   } finally {
  //     _setLoading(false);
  //   }
  // }


