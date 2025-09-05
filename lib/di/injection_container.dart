import 'package:hackjam_raion/features/domain/repositories/auth_repositories.dart';
import 'package:hackjam_raion/features/domain/usecases/login_user.dart';
import 'package:hackjam_raion/features/domain/usecases/register_user.dart';
import 'package:hackjam_raion/features/data/repositories/auth_repositories.dart';
import 'package:hackjam_raion/features/data/datasources/auth_services.dart';
import 'package:hackjam_raion/features/domain/repositories/profile_repository.dart';
import 'package:hackjam_raion/features/data/repositories/profile_repository_impl.dart';
import 'package:hackjam_raion/features/data/datasources/user_services.dart';
import 'package:hackjam_raion/features/domain/usecases/get_user.dart';
import 'package:hackjam_raion/features/domain/repositories/user_sekolah_repository.dart';
import 'package:hackjam_raion/features/data/repositories/user_sekolah_repository_impl.dart';
import 'package:hackjam_raion/features/domain/usecases/update_user.dart';
import 'package:hackjam_raion/features/domain/usecases/user_sekolah_usecases.dart';
import 'package:hackjam_raion/features/domain/repositories/user_sekolah_mapel_repository.dart';
import 'package:hackjam_raion/features/data/repositories/user_sekolah_mapel_repository_impl.dart';
import 'package:hackjam_raion/features/domain/usecases/user_sekolah_mapel_usecases.dart';
import 'package:hackjam_raion/features/domain/repositories/user_repositories.dart';
import 'package:hackjam_raion/features/domain/usecases/profile_usecases.dart';
import 'package:hackjam_raion/features/data/datasources/ai_chat_datasource.dart';

import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void setupDependencyInjection() {
  // Register data sources
  sl.registerLazySingleton<SupabaseAuthService>(() => SupabaseAuthService());
  sl.registerLazySingleton<UserDataService>(() => UserDataService());
  sl.registerLazySingleton<AiChatDatasource>(() => AiChatDatasource());

  // Register repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl()),
  );
  sl.registerLazySingleton<UserSekolahRepository>(
    () => UserSekolahRepositoryImpl(),
  );
  sl.registerLazySingleton<UserSekolahMapelRepository>(
    () => UserSekolahMapelRepositoryImpl(),
  );

  // Register usecases
  sl.registerLazySingleton<LoginUser>(() => LoginUser(sl()));
  sl.registerLazySingleton<RegisterUser>(() => RegisterUser(sl()));
  sl.registerLazySingleton<GetUserData>(() => GetUserData(sl()));
  sl.registerLazySingleton<UpdateUser>(() => UpdateUser(sl()));
  sl.registerLazySingleton<CreateUserSekolahRows>(
    () => CreateUserSekolahRows(sl()),
  );
  sl.registerLazySingleton<GetUserSekolahRows>(() => GetUserSekolahRows(sl()));
  sl.registerLazySingleton<UpdateUserSekolahRow>(
    () => UpdateUserSekolahRow(sl()),
  );
  sl.registerLazySingleton<CreateUserSekolahRow>(
    () => CreateUserSekolahRow(sl()),
  );
  sl.registerLazySingleton<CreateUserSekolahMapel>(
    () => CreateUserSekolahMapel(sl()),
  );
  sl.registerLazySingleton<GetUserSekolahMapel>(
    () => GetUserSekolahMapel(sl()),
  );
  sl.registerLazySingleton<DeleteUserSekolahMapel>(
    () => DeleteUserSekolahMapel(sl()),
  );
  sl.registerLazySingleton<CreateProfile>(() => CreateProfile(sl()));
  sl.registerLazySingleton<GetProfile>(() => GetProfile(sl()));
  sl.registerLazySingleton<UpdateProfile>(() => UpdateProfile(sl()));
}
