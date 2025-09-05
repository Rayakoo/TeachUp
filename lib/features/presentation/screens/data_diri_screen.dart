import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';
import 'package:provider/provider.dart' as provider;
import 'package:hackjam_raion/features/presentation/provider/user_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DataDiriScreen extends StatefulWidget {
  const DataDiriScreen({super.key, required Map<String, dynamic> biodata});

  @override
  State<DataDiriScreen> createState() => _DataDiriScreenState();
}

class _DataDiriScreenState extends State<DataDiriScreen> {
  final nameController = TextEditingController();
  String? gender;
  String? pengalaman;
  int? jumlahSekolah = 1;

  @override
  Widget build(BuildContext context) {
    final userProvider = provider.Provider.of<UserProvider>(
      context,
      listen: false,
    );

    return Scaffold(
      backgroundColor: AppColors.blu50,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.blu200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 40,
                    color: AppColors.blu700,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Lengkapi Data Diri Anda',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Isi data untuk melanjutkan',
                  style: TextStyle(fontSize: 14, color: AppColors.blu700),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Panjang',
                    prefixIcon: const Icon(Icons.person_outline),
                    filled: true,
                    fillColor: AppColors.blu100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: gender,
                  decoration: InputDecoration(
                    labelText: 'Jenis Kelamin',
                    prefixIcon: const Icon(Icons.wc),
                    filled: true,
                    fillColor: AppColors.blu100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items:
                      ['Laki-laki', 'Perempuan']
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                  onChanged: (val) => setState(() => gender = val),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: pengalaman,
                  decoration: InputDecoration(
                    labelText: 'Lama Pengalaman Mengajar',
                    prefixIcon: const Icon(Icons.school_outlined),
                    filled: true,
                    fillColor: AppColors.blu100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items:
                      ['1–3 tahun', '4–6 tahun', '7–9 tahun', '>9 tahun']
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                  onChanged: (val) => setState(() => pengalaman = val),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<int>(
                  value: jumlahSekolah,
                  decoration: InputDecoration(
                    labelText: 'Jumlah Sekolah yang Diajar Saat Ini',
                    prefixIcon: const Icon(Icons.apartment_outlined),
                    filled: true,
                    fillColor: AppColors.blu100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  items:
                      List.generate(10, (i) => i + 1)
                          .map(
                            (e) => DropdownMenuItem(
                              value: e,
                              child: Text('$e sekolah'),
                            ),
                          )
                          .toList(),
                  onChanged: (val) => setState(() => jumlahSekolah = val ?? 1),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blu500,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed:
                        nameController.text.isEmpty ||
                                gender == null ||
                                pengalaman == null ||
                                jumlahSekolah == null
                            ? null
                            : () async {
                              // Ambil userId dari Supabase Auth
                              final userId =
                                  Supabase.instance.client.auth.currentUser?.id;
                              if (userId == null || userId.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('User belum login!'),
                                  ),
                                );
                                return;
                              }
                              // Simpan ke tabel profile
                              await userProvider.updateUser(userId, {
                                'nama': nameController.text,
                                'gender': gender,
                                'lama_pengalaman': pengalaman,
                                'jumlah_sekolah':
                                    jumlahSekolah, // <-- pastikan ini int, bukan '$jumlahSekolah sekolah'
                              });
                              // Arahkan ke sekolah form sesuai jumlah sekolah
                              context.go(
                                '/sekolah-form/0',
                                extra: {'jumlahSekolah': jumlahSekolah},
                              );
                            },
                    child: const Text(
                      'Berikutnya',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
