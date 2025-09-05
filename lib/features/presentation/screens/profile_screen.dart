import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:hackjam_raion/features/data/datasources/user_services.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';

class ProfileScreen extends StatefulWidget {
  final String userId;
  const ProfileScreen({Key? key, required this.userId}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  final UserDataService _userDataService = UserDataService();

  Map<String, dynamic>? profile;
  List<Map<String, dynamic>> sekolahList = [];
  Set<String> mapelSet = {};
  bool loading = true;
  int tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final userProfile = await _userDataService.getUserData(widget.userId);
    final sekolahRows = await _userDataService.getUserSekolahRows(
      widget.userId,
    );

    // Get all sekolah IDs
    final sekolahIds = sekolahRows.map((e) => e['id'] as String).toList();

    // Fetch all mapel for each sekolah
    Set<String> allMapel = {};
    for (final sekolahId in sekolahIds) {
      final mapelRows = await Supabase.instance.client
          .from('user_sekolah_mapel')
          .select()
          .eq('user_sekolah_id', sekolahId);
      for (final m in mapelRows) {
        allMapel.add(m['mapel'] as String);
      }
    }

    setState(() {
      profile = userProfile;
      sekolahList = sekolahRows;
      mapelSet = allMapel;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(
        backgroundColor: AppColors.blu50,
        body: Center(child: CircularProgressIndicator(color: AppColors.blu500)),
      );
    }

    // Dummy statistik
    final kelasDiajar = 8;
    final materiDibuat = 124;
    final siswaDiampu = 342;

    // Ambil sekolah utama (pertama)
    final sekolahUtama =
        sekolahList.isNotEmpty ? sekolahList[0]['nama_sekolah'] ?? '-' : '-';

    // Ambil jenjang dari sekolah utama
    final kelasTingkatan =
        sekolahList.isNotEmpty ? sekolahList[0]['jenjang'] ?? '-' : '-';

    // Pengalaman mengajar dari profile
    final pengalamanMengajar = profile?['lama_pengalaman'] ?? '-';

    // Ambil semua jenjang unik dari sekolah user
    final kelasTingkatanSet =
        sekolahList
            .map((s) => s['jenjang'] as String?)
            .where((j) => j != null && j.isNotEmpty)
            .toSet();

    return Scaffold(
      backgroundColor: AppColors.blu50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.only(top: 32, bottom: 16),
                decoration: BoxDecoration(
                  color: AppColors.blu500,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 38,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            size: 48,
                            color: AppColors.blu500,
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right:
                              MediaQuery.of(context).size.width / 2 - 38 - 12,
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.success500,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            padding: const EdgeInsets.all(4),
                            child: const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile?['nama'] ?? '-',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      mapelSet.isNotEmpty ? mapelSet.first : '-',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                    Text(
                      sekolahUtama,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.85),
                      ),
                    ),
                  ],
                ),
              ),
              // Statistik
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 18,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _statCard(
                      '$kelasDiajar',
                      'Kelas Diajar',
                      AppColors.info500,
                    ),
                    _statCard(
                      '$materiDibuat',
                      'Materi Dibuat',
                      AppColors.success200,
                    ),
                    _statCard(
                      '$siswaDiampu',
                      'Siswa Diampu',
                      AppColors.warning400,
                    ),
                  ],
                ),
              ),
              // Tab Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _tabButton('Profesional', 0),
                    _tabButton('Aktivitas', 1),
                    _tabButton('Preferensi', 2),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // Tab Content
              if (tabIndex == 0)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      _sectionTitle('Mata Pelajaran'),
                      Wrap(
                        spacing: 8,
                        children:
                            mapelSet.map((m) {
                              return Chip(
                                label: Text(m),
                                backgroundColor: AppColors.blu100,
                                labelStyle: TextStyle(color: AppColors.blu700),
                              );
                            }).toList(),
                      ),
                      const SizedBox(height: 16),
                      _sectionTitle('Kelas/Tingkatan'),
                      Wrap(
                        spacing: 8,
                        children:
                            kelasTingkatanSet
                                .map(
                                  (j) => Chip(
                                    label: Text(j ?? '-'),
                                    backgroundColor: AppColors.blu100,
                                    labelStyle: TextStyle(
                                      color: AppColors.blu700,
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                      const SizedBox(height: 16),
                      _sectionTitle('Pengalaman Mengajar'),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Chip(
                          label: Text(
                            pengalamanMengajar != null &&
                                    pengalamanMengajar != '-'
                                ? pengalamanMengajar
                                : '-',
                          ),
                          backgroundColor: AppColors.blu100,
                          labelStyle: TextStyle(color: AppColors.blu700),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _sectionTitle('Akses Cepat'),
                      ListTile(
                        leading: Icon(Icons.edit, color: AppColors.blu400),
                        title: Text('Edit Profil'),
                        trailing: Icon(
                          Icons.chevron_right,
                          color: AppColors.blu400,
                        ),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: Icon(Icons.settings, color: AppColors.blu400),
                        title: Text('Pengaturan Akun'),
                        trailing: Icon(
                          Icons.chevron_right,
                          color: AppColors.blu400,
                        ),
                        onTap: () {},
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.notifications,
                          color: AppColors.blu400,
                        ),
                        title: Text('Notifikasi'),
                        trailing: Icon(
                          Icons.chevron_right,
                          color: AppColors.blu400,
                        ),
                        onTap: () {},
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.error500,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(48),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        icon: const Icon(Icons.logout),
                        label: const Text('Logout'),
                        onPressed: () async {
                          await Supabase.instance.client.auth.signOut();
                          if (context.mounted) {
                            // Ganti Navigator dengan go_router
                            context.go('/');
                          }
                        },
                      ),
                    ],
                  ),
                ),
              if (tabIndex == 1)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      'Aktivitas belum tersedia',
                      style: TextStyle(color: AppColors.blu700),
                    ),
                  ),
                ),
              if (tabIndex == 2)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      'Preferensi belum tersedia',
                      style: TextStyle(color: AppColors.blu700),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statCard(String value, String label, Color color) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 13, color: AppColors.blu700)),
        ],
      ),
    );
  }

  Widget _tabButton(String label, int idx) {
    final isActive = tabIndex == idx;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => tabIndex = idx),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isActive ? AppColors.blu500 : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isActive ? AppColors.blu500 : AppColors.blu700,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4, top: 12),
      child: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.blu700,
          fontSize: 15,
        ),
      ),
    );
  }
}
