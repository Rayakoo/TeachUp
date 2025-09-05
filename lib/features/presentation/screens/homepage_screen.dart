import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:go_router/go_router.dart';

class HomepageScreen extends StatefulWidget {
  const HomepageScreen({super.key});

  @override
  State<HomepageScreen> createState() => _HomepageScreenState();
}

class _HomepageScreenState extends State<HomepageScreen> {
  List<Map<String, dynamic>> berita = [];
  List<Map<String, dynamic>> courses = [];
  bool isLoading = true;
  int _sliderIndex = 0;

  final List<String> _imageAssets = [
    'assets/images/news1.png',
    'assets/images/news2.png',
    'assets/images/news3.png',
    'assets/images/news4.png',
    'assets/images/news5.png',
  ];

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final client = Supabase.instance.client;
    final beritaData = await client
        .from('berita')
        .select()
        .order('tanggal', ascending: false);
    final coursesData = await client
        .from('courses')
        .select()
        .order('tanggal', ascending: false);
    setState(() {
      berita = List<Map<String, dynamic>>.from(beritaData);
      courses = List<Map<String, dynamic>>.from(coursesData);
      isLoading = false;
    });
  }

  String getRandomImage(int idx) {
    return _imageAssets[idx % _imageAssets.length];
  }

  String formatTanggal(String? iso) {
    if (iso == null) return '-';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return '-';
    return "${dt.day} ${_bulan(dt.month)} ${dt.year}";
  }

  String formatJam(String? iso) {
    if (iso == null) return '-';
    final dt = DateTime.tryParse(iso);
    if (dt == null) return '-';
    final end = dt.add(const Duration(hours: 1, minutes: 30));
    return "${_pad(dt.hour)}:${_pad(dt.minute)}—${_pad(end.hour)}:${_pad(end.minute)}";
  }

  String _bulan(int m) {
    const bulan = [
      '',
      'Januari',
      'Februari',
      'Maret',
      'April',
      'Mei',
      'Juni',
      'Juli',
      'Agustus',
      'September',
      'Oktober',
      'November',
      'Desember',
    ];
    return bulan[m];
  }

  String _pad(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final nama = user?.userMetadata?['nama'] ?? 'Guru';

    if (isLoading) {
      return const Scaffold(
        backgroundColor: AppColors.blu50,
        body: Center(child: CircularProgressIndicator(color: AppColors.blu500)),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.blu50,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                color: AppColors.blu500,
                padding: const EdgeInsets.only(bottom: 16, top: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const SizedBox(width: 20),
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            color: AppColors.blu500,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Pagi,',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              nama,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Icon(Icons.notifications, color: Colors.white),
                        const SizedBox(width: 20),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.blu100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                enabled: false,
                                decoration: InputDecoration(
                                  hintText: 'Cari acara atau pelatihan',
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(color: AppColors.blu700),
                                ),
                              ),
                            ),
                            Icon(Icons.search, color: AppColors.blu500),
                            const SizedBox(width: 12),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Slider Berita
              const SizedBox(height: 18),
              SizedBox(
                height: 180,
                child: Stack(
                  children: [
                    PageView.builder(
                      itemCount: berita.length,
                      onPageChanged: (i) => setState(() => _sliderIndex = i),
                      itemBuilder: (context, idx) {
                        final item = berita[idx];
                        final imgPath = getRandomImage(idx);
                        return Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          color: AppColors.blu100,
                          margin: const EdgeInsets.symmetric(horizontal: 24),
                          elevation: 4,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Image.asset(
                              imgPath,
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      bottom: 10,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          berita.length,
                          (i) => Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  i == _sliderIndex
                                      ? AppColors.blu500
                                      : AppColors.blu200,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Section Acara
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ada acara apa hari ini?',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.blu700,
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.go('/acara'),
                      child: Text(
                        'Lihat semua',
                        style: TextStyle(
                          color: AppColors.blu500,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Card Acara (3 terbaru)
              Column(
                children: List.generate(courses.take(3).length, (idx) {
                  final course = courses[idx];
                  final imgPath = getRandomImage(idx);
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    color: Colors.white,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    elevation: 2,
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 12,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  course['judul'] ?? '',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.blu700,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today,
                                      size: 16,
                                      color: AppColors.blu400,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      formatTanggal(course['created_at']),
                                      style: TextStyle(
                                        color: AppColors.blu700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.access_time,
                                      size: 16,
                                      color: AppColors.blu400,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      formatJam(course['created_at']),
                                      style: TextStyle(
                                        color: AppColors.blu700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 16,
                                      color: AppColors.blu400,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Daring',
                                      style: TextStyle(
                                        color: AppColors.blu700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.money_off,
                                      size: 16,
                                      color: AppColors.blu400,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Gratis',
                                      style: TextStyle(
                                        color: AppColors.blu700,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(16),
                            bottomRight: Radius.circular(16),
                          ),
                          child: Image.asset(
                            imgPath,
                            height: 90,
                            width: 90,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.warning400,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 8,
                              ),
                            ),
                            onPressed: () async {
                              final url = course['link'];
                              if (url != null &&
                                  url is String &&
                                  url.isNotEmpty) {
                                final uri = Uri.parse(url);
                                final success = await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                                if (!success && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Tidak bisa membuka link: $url',
                                      ),
                                    ),
                                  );
                                }
                              }
                            },
                            child: Row(
                              children: [
                                const Text('Daftar'),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
