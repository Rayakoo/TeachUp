import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hackjam_raion/di/injection_container.dart';
import 'package:hackjam_raion/features/domain/usecases/user_sekolah_usecases.dart';
import 'package:hackjam_raion/features/presentation/screens/data_diri_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/presentation/router/app_routes.dart';
import 'package:hackjam_raion/features/presentation/screens/login_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/register_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/sekolah_form_screen.dart';
import 'package:provider/provider.dart';

import 'package:hackjam_raion/features/presentation/provider/user_sekolah_provider.dart';
import 'package:hackjam_raion/features/presentation/screens/homepage_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/navbar_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/ai_chat_list_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/ai_chat_screen.dart';
import 'package:hackjam_raion/features/presentation/provider/ai_chat_provider.dart';
import 'package:hackjam_raion/features/data/datasources/ai_chat_datasource.dart';
import 'package:hackjam_raion/features/presentation/screens/group_chat_screen.dart';
import 'package:hackjam_raion/features/presentation/provider/group_chat_provider.dart';
import 'package:hackjam_raion/features/data/datasources/group_datasource.dart';
import 'package:hackjam_raion/features/presentation/screens/acara_screen.dart';

// import 'package:hackjam_raion/features/presentation/screens/welcome_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/activity_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/notification_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/profile_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/home_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/forgot_pass_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/reset_password_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/navbar_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/laporek_bar.dart';
// import 'package:hackjam_raion/features/presentation/screens/admin_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/berita_admin_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/laporan_admin_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/detail_laporan_admin_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/detail_status_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/panggilan_option_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/pantau_malang_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/ketentuan_kebijakan_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/ganti_password_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/deskripsi_status_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/pop_up_ulasan_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/pop_up_alamat_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/pop_up_panggilan.dart';
// import 'package:hackjam_raion/features/presentation/screens/admin_pantau_malang_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/detail_berita_screen.dart';
// import 'package:hackjam_raion/features/presentation/screens/edit_profile_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.login,
    redirect: (BuildContext context, GoRouterState state) async {
      final user = Supabase.instance.client.auth.currentUser;
      final loggingIn =
          state.subloc == AppRoutes.login || state.subloc == AppRoutes.register;
      final isSplash = state.subloc == AppRoutes.splash;

      if (isSplash) {
        return null;
      }
      if (user == null && !loggingIn) {
        return AppRoutes.login;
      }
      if (user != null && loggingIn) {
        // Setelah register, arahkan ke sekolah form
        return AppRoutes.navbar;
      }
      return null;
    },
    routes: [
      // GoRoute(
      //   path: AppRoutes.splash,
      //   builder: (context, state) => const WelcomePage(),
      // ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.sekolahForm,
        builder: (context, state) {
          final user = Supabase.instance.client.auth.currentUser;
          return ChangeNotifierProvider(
            create:
                (_) => UserSekolahProvider(
                  createRowsUsecase: sl<CreateUserSekolahRows>(),
                  getRows: sl<GetUserSekolahRows>(),
                  updateRow: sl<UpdateUserSekolahRow>(),
                  createRowUsecase: sl<CreateUserSekolahRow>(),
                ),
            child: SekolahFormScreen(
              userId: user?.id ?? '',
              index: 0,
              total: 1,
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.homepage,
        builder: (context, state) => const HomepageScreen(),
      ),
      GoRoute(
        path: AppRoutes.navbar,
        builder: (context, state) => const NavbarScreen(),
      ),
      GoRoute(
        path: '/data-diri',
        builder: (context, state) {
          final biodata = state.extra as Map<String, dynamic>? ?? {};
          return DataDiriScreen(biodata: biodata);
        },
      ),
      GoRoute(
        path: '/sekolah-form/:index',
        builder: (context, state) {
          final user = Supabase.instance.client.auth.currentUser;
          // Ambil jumlahSekolah dari extra, jika tidak ada default 1
          int jumlahSekolah = 1;
          if (state.extra is Map<String, dynamic>) {
            jumlahSekolah =
                (state.extra as Map<String, dynamic>)['jumlahSekolah'] ?? 1;
          }
          final index = int.tryParse(state.params['index'] ?? '0') ?? 0;
          return SekolahFormScreen(
            index: index,
            total: jumlahSekolah,
            userId: user?.id ?? '',
          );
        },
      ),
      GoRoute(
        path: AppRoutes.aiChatList,
        builder: (context, state) {
          final user = Supabase.instance.client.auth.currentUser;
          return ChangeNotifierProvider(
            create:
                (_) => AiChatProvider(
                  datasource: AiChatDatasource(),
                  userId: user?.id ?? '',
                )..loadSessions(),
            child: AiChatListScreen(),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.aiChat,
        builder: (context, state) {
          final user = Supabase.instance.client.auth.currentUser;
          final sessionId = state.params['sessionId'] ?? '';
          // Ambil data user dan sekolah dari provider/datasource
          // Untuk contoh, gunakan dummy
          final userNama = user?.userMetadata?['nama'] ?? 'Guru';
          final List<Map<String, dynamic>> sekolah =
              []; // TODO: fetch sekolah dari datasource
          final jwt =
              Supabase.instance.client.auth.currentSession?.accessToken ?? '';
          return ChangeNotifierProvider.value(
            value: AiChatProvider(
              datasource: AiChatDatasource(),
              userId: user?.id ?? '',
            ),
            child: AiChatScreen(
              sessionId: sessionId,
              userNama: userNama,
              sekolah: sekolah,
              jwt: jwt,
            ),
          );
        },
      ),
      GoRoute(
        path: '/group-chat/:groupId',
        builder: (context, state) {
          final user = Supabase.instance.client.auth.currentUser;
          final groupId = state.params['groupId'] ?? '';
          final userId = user?.id ?? '';
          return ChangeNotifierProvider(
            create:
                (_) => GroupChatProvider(
                  datasource: GroupDatasource(),
                  groupId: groupId,
                  userId: userId,
                )..loadMessages(),
            child: GroupChatScreen(groupId: groupId, userId: userId),
          );
        },
      ),
      GoRoute(path: '/acara', builder: (context, state) => const AcaraScreen()),
      // GoRoute(
      //   path: AppRoutes.activity,
      //   builder: (BuildContext context, GoRouterState state) {
      //     return const ActivityScreen();
      //   },
      // ),
      //       GoRoute(
      //         path: AppRoutes.notification,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const NotificationScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.profile,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const ProfileScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.homepage,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const HomeScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.forgotPassword,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const ForgotPassScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.resetPassword,
      //         builder: (BuildContext context, GoRouterState state) {
      //           final email = state.extra as String;
      //           return ResetPasswordScreen(email: email);
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.laporekBar,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const LaporekBar();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.admin,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const AdminScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.beritaAdmin,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const BeritaAdminScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.laporanAdmin,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const LaporanAdminScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.detailLaporanAdmin,
      //         builder: (BuildContext context, GoRouterState state) {
      //           final laporan = state.extra as Laporan;
      //           return DetailLaporanAdminScreen(laporan: laporan);
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.detailStatus,
      //         builder: (BuildContext context, GoRouterState state) {
      //           final laporan = state.extra as Laporan;
      //           return DetailStatusScreen(laporan: laporan);
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.panggilanOption,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const PanggilanOptionScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.pantauMalang,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const PantauMalangScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.ketentuanKebijakan,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const KetentuanKebijakanScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.gantiPassword,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const GantiPasswordScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: '/deskripsiStatus',
      //         builder: (context, state) {
      //           final extra = state.extra as Map<String, dynamic>;
      //           return DeskripsiStatusScreen(
      //             imageUrl: extra['imageUrl'],
      //             date: extra['date'],
      //             description: extra['description'],
      //             status: extra['status'],
      //           );
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.popUpUlasan,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const PopUpUlasanScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.popUpAlamat,
      //         builder: (context, state) {
      //           return const PopUpAlamatScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.popUpPanggilan,
      //         builder: (BuildContext context, GoRouterState state) {
      //           final args = state.extra as Map<String, dynamic>;
      //           return PopUpPanggilan(
      //             imagePath: args['imagePath'],
      //             title: args['title'],
      //             phoneNumber: args['phoneNumber'],
      //           );
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.adminPantauMalang,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const AdminPantauMalangScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.detailBerita,
      //         builder: (context, state) {
      //           final berita = state.extra as Berita;
      //           return DetailBeritaScreen(berita: berita);
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.editProfile,
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const EditProfileScreen();
      //         },
      //       ),
    ],
    //     errorBuilder: (context, state) {
    //       print('Page not found: ${state.subloc}');
    //       return Scaffold(body: Center(child: Text('Page not found')));
    // },
  );
}
      //         path: AppRoutes.popUpPanggilan,
      //         name: 'popUpPanggilan',
      //         builder: (BuildContext context, GoRouterState state) {
      //           final args = state.extra as Map<String, dynamic>;
      //           return PopUpPanggilan(
      //             imagePath: args['imagePath'],
      //             title: args['title'],
      //             phoneNumber: args['phoneNumber'],
      //           );
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.adminPantauMalang,
      //         name: 'adminPantauMalang',
      //         builder: (BuildContext context, GoRouterState state) {
      //           print('Navigating to AdminPantauMalangScreen');
      //           return const AdminPantauMalangScreen();
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.detailBerita,
      //         builder: (context, state) {
      //           final berita = state.extra as Berita;
      //           return DetailBeritaScreen(berita: berita);
      //         },
      //       ),
      //       GoRoute(
      //         path: AppRoutes.editProfile,
      //         name: 'editProfile',
      //         builder: (BuildContext context, GoRouterState state) {
      //           return const EditProfileScreen();
      //         },
      //       ),

    //     errorBuilder: (context, state) {
    //       print('Page not found: ${state.subloc}');
    //       return Scaffold(body: Center(child: Text('Page not found')));
    // },

