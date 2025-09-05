import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hackjam_raion/features/domain/usecases/update_user.dart';
import 'package:intl/date_symbol_data_file.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:hackjam_raion/features/presentation/provider/auth_provider.dart';
import 'package:hackjam_raion/features/presentation/provider/user_provider.dart';
import 'package:hackjam_raion/features/presentation/router/app_router.dart';
import 'package:hackjam_raion/features/domain/usecases/get_user.dart';
import 'di/injection_container.dart' as di;
import 'dart:io';

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();

  await Supabase.initialize(
    url: 'https://ducyqdrlwriqdhhhobum.supabase.co',
    anonKey: 'sb_publishable_NteA3m0pWw5zI9VfX9aoNg_U4CYsghH',
  );

  di.setupDependencyInjection();
  // await initializeDateFormatting('id_ID', null);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create:
              (_) => UserProvider(di.sl<GetUserData>(), di.sl<UpdateUser>()),
        ),
        ChangeNotifierProvider(
          create:
              (_) => AuthProvider(
                loginUser: di.sl(),
                registerUser: di.sl(),
                // forgotPassword: di.sl(), // Uncomment jika ada
                // accountExists: di.sl(),  // Uncomment jika ada
              ),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Informal Study Jam Eps.2',
      // theme: AppThemes.getTheme(),
      routeInformationProvider: AppRouter.router.routeInformationProvider,
      routeInformationParser: AppRouter.router.routeInformationParser,
      routerDelegate: AppRouter.router.routerDelegate,
    );
  }
}
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
      
