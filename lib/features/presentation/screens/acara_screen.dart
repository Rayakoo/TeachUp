import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';

class AcaraScreen extends StatefulWidget {
  const AcaraScreen({super.key});

  @override
  State<AcaraScreen> createState() => _AcaraScreenState();
}

class _AcaraScreenState extends State<AcaraScreen> {
  List<Map<String, dynamic>> courses = [];
  List<Map<String, dynamic>> filteredCourses = [];
  bool isLoading = true;
  String searchText = '';
  String filterTanggal = 'Semua';
  String filterKategori = 'Semua';

  final List<String> kategoriOptions = [
    'Semua',
    'Pendidikan',
    'Teknik',
    'Ekonomi',
    'MIPA',
    'IPS',
    'Kesehatan',
    'Seni',
    'Agama',
  ];

  final Map<String, List<String>> kategoriMap = {
    'Pendidikan': ['710'],
    'Teknik': ['410'],
    'Ekonomi': ['550'],
    'MIPA': ['100', '140', '200'],
    'IPS': ['580', '610', '720'],
    'Kesehatan': ['340', '260'],
    'Seni': ['660'],
    'Agama': ['630'],
  };

  final List<String> tanggalOptions = [
    'Semua',
    'Hari Ini',
    'Minggu Ini',
    'Bulan Ini',
    'Tahun Ini',
  ];

  final List<String> _imageAssets = [
    'assets/images/news1.png',
    'assets/images/news2.png',
    'assets/images/news3.png',
    'assets/images/news4.png',
    'assets/images/news5.png',
  ];

  String getRandomImage(int idx) {
    return _imageAssets[idx % _imageAssets.length];
  }

  @override
  void initState() {
    super.initState();
    fetchCourses();
  }

  Future<void> fetchCourses() async {
    final client = Supabase.instance.client;
    final coursesData = await client
        .from('courses')
        .select()
        .order('tanggal', ascending: false);
    setState(() {
      courses = List<Map<String, dynamic>>.from(coursesData);
      filteredCourses = courses;
      isLoading = false;
    });
  }

  void filterCourses() {
    List<Map<String, dynamic>> result = courses;
    if (searchText.isNotEmpty) {
      result = result
          .where((c) =>
              (c['judul'] ?? '').toLowerCase().contains(searchText.toLowerCase()))
          .toList();
    }
    if (filterKategori != 'Semua') {
      final codes = kategoriMap[filterKategori] ?? [];
      result = result.where((c) => codes.contains(c['category']?.toString())).toList();
    }
    if (filterTanggal != 'Semua') {
      result = result.take(3).toList();
    }
    setState(() {
      filteredCourses = result;
    });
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
      '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return bulan[m];
  }

  String _pad(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blu50,
      appBar: AppBar(
        title: const Text('Acara'),
        backgroundColor: AppColors.blu500,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning400,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              onPressed: () {},
              child: Row(
                children: [
                  const Text('Arsip Acara'),
                  const SizedBox(width: 4),
                  Icon(Icons.archive, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.blu500))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.blu100,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Cari acara atau pelatihan',
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(color: AppColors.blu700),
                                ),
                                onChanged: (val) {
                                  searchText = val;
                                  filterCourses();
                                },
                              ),
                            ),
                            Icon(Icons.search, color: AppColors.blu500),
                            const SizedBox(width: 12),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: filterTanggal,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.blu100,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              items: tanggalOptions
                                  .map((e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e),
                                      ))
                                  .toList(),
                              onChanged: (val) {
                                filterTanggal = val ?? 'Semua';
                                filterCourses();
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: filterKategori,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.blu100,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              items: kategoriOptions
                                  .map((e) => DropdownMenuItem(
                                        value: e,
                                        child: Text(e),
                                      ))
                                  .toList(),
                              onChanged: (val) {
                                filterKategori = val ?? 'Semua';
                                filterCourses();
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredCourses.length,
                    itemBuilder: (context, idx) {
                      final course = filteredCourses[idx];
                      final imgPath = getRandomImage(idx);
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        color: Colors.white,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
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
                                        Icon(Icons.calendar_today,
                                            size: 16, color: AppColors.blu400),
                                        const SizedBox(width: 4),
                                        Text(
                                          formatTanggal(course['created_at']),
                                          style: TextStyle(
                                              color: AppColors.blu700,
                                              fontSize: 13),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(Icons.access_time,
                                            size: 16, color: AppColors.blu400),
                                        const SizedBox(width: 4),
                                        Text(
                                          formatJam(course['created_at']),
                                          style: TextStyle(
                                              color: AppColors.blu700,
                                              fontSize: 13),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on,
                                            size: 16, color: AppColors.blu400),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Daring',
                                          style: TextStyle(
                                              color: AppColors.blu700,
                                              fontSize: 13),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      children: [
                                        Icon(Icons.money_off,
                                            size: 16, color: AppColors.blu400),
                                        const SizedBox(width: 4),
                                        Text(
                                          'Gratis',
                                          style: TextStyle(
                                              color: AppColors.blu700,
                                              fontSize: 13),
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
                                      horizontal: 18, vertical: 8),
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
                                              'Tidak bisa membuka link: $url'),
                                        ),
                                      );
                                    }
                                  }
                                },
                                child: Row(
                                  children: [
                                    const Text('Daftar'),
                                    const SizedBox(width: 4),
                                    Icon(Icons.arrow_forward,
                                        color: Colors.white, size: 18),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          // ignore: dead_code
          );
  }
}
