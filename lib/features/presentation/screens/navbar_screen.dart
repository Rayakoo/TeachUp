import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:hackjam_raion/features/presentation/screens/acara_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/ai_chat_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/homepage_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/komunitas_screen.dart';
import 'package:hackjam_raion/features/presentation/screens/profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';
import 'package:hackjam_raion/features/data/datasources/ai_chat_datasource.dart';
import 'package:hackjam_raion/features/presentation/provider/ai_chat_provider.dart';
import 'package:hackjam_raion/features/data/datasources/group_datasource.dart';
import 'package:hackjam_raion/features/presentation/provider/group_provider.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _page = 0;
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  late final AiChatDatasource _aiChatDatasource;
  late final String userId;
  late final String userNama;
  late final String jwt;
  List<Map<String, dynamic>> sekolah = [];
  String? lastSessionId;

  @override
  void initState() {
    super.initState();
    final user = Supabase.instance.client.auth.currentUser;
    userId = user?.id ?? '';
    userNama = user?.userMetadata?['nama'] ?? 'Guru';
    jwt = Supabase.instance.client.auth.currentSession?.accessToken ?? '';
    // TODO: fetch sekolah dari datasource jika ingin data asli
    sekolah = [];
    _aiChatDatasource = AiChatDatasource();
    _loadLastSession();
  }

  Future<void> _loadLastSession() async {
    final sessions = await _aiChatDatasource.listSessions(userId);
    if (sessions.isNotEmpty) {
      lastSessionId = sessions.first['id'];
    } else {
      lastSessionId = null;
    }
    setState(() {});
  }

  Widget get aiMentorTab {
    return Center(
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.blu500,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: Icon(Icons.smart_toy),
        label: Text('Mulai Chat AI Mentor'),
        onPressed: () async {
          // Cek session
          final sessions = await _aiChatDatasource.listSessions(userId);
          if (sessions.isEmpty) {
            // Buat session baru
            final newSessionId = await _aiChatDatasource.createSession(userId);
            if (newSessionId != null) {
              context.push('/ai-chat/$newSessionId');
            }
          } else {
            // Langsung ke session terakhir
            final lastId = sessions.first['id'];
            context.push('/ai-chat/$lastId');
          }
        },
      ),
    );
  }

  List<Widget> get _pages => [
    HomepageScreen(),
    AcaraScreen(),
    aiMentorTab,
    ChangeNotifierProvider(
      create:
          (_) =>
              GroupProvider(datasource: GroupDatasource(), userId: userId)
                ..loadGroups(),
      child: KomunitasScreen(),
    ),
    ProfileScreen(userId: userId),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blu50,
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: _page,
        height: 64.0,
        items: <Widget>[
          // Beranda
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.home,
                size: 30,
                color: _page == 0 ? Colors.white : AppColors.blu700,
              ),
              Text(
                'Beranda',
                style: TextStyle(
                  fontSize: 12,
                  color: _page == 0 ? AppColors.blu500 : AppColors.blu700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // Acara
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_month,
                size: 30,
                color: _page == 1 ? Colors.white : AppColors.blu700,
              ),
              Text(
                'Acara',
                style: TextStyle(
                  fontSize: 12,
                  color: _page == 1 ? AppColors.blu500 : AppColors.blu700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // AI Mentor
          _page == 2
              ? Container(
                decoration: BoxDecoration(
                  color: AppColors.blu500,
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.all(8),
                child: Icon(Icons.smart_toy, size: 48, color: Colors.white),
              )
              : Transform.translate(
                offset: const Offset(0, -18),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.blu500,
                    shape: BoxShape.circle,
                  ),
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.smart_toy, size: 48, color: Colors.white),
                ),
              ),
          // Komunitas
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.groups,
                size: 30,
                color: _page == 3 ? Colors.white : AppColors.blu700,
              ),
              Text(
                'Komunitas',
                style: TextStyle(
                  fontSize: 12,
                  color: _page == 3 ? AppColors.blu500 : AppColors.blu700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          // Profil
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person,
                size: 30,
                color: _page == 4 ? Colors.white : AppColors.blu700,
              ),
              Text(
                'Profil',
                style: TextStyle(
                  fontSize: 12,
                  color: _page == 4 ? AppColors.blu500 : AppColors.blu700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
        color: Colors.white,
        buttonBackgroundColor: AppColors.blu500,
        backgroundColor: AppColors.blu50,
        animationCurve: Curves.easeOutCubic,
        animationDuration: Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) => true,
      ),
      body: _pages[_page],
    );
  }
}
