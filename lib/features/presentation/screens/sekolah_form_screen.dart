import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hackjam_raion/features/data/datasources/user_services.dart';
import 'package:hackjam_raion/features/presentation/style/color.dart';

class SekolahFormScreen extends StatefulWidget {
  final int index;
  final int total;
  final String userId;
  const SekolahFormScreen({
    super.key,
    required this.index,
    required this.total,
    required this.userId,
  });

  @override
  State<SekolahFormScreen> createState() => _SekolahFormScreenState();
}

class _SekolahFormScreenState extends State<SekolahFormScreen> {
  String? jenjang;
  final namaController = TextEditingController();
  final kotaController = TextEditingController();
  final List<String> mapelList = [
    'Matematika',
    'IPA',
    'IPS',
    'Bahasa Indonesia',
    'Bahasa Inggris',
    'Seni',
    'Agama',
    'Penjas',
    'TIK',
  ];
  final List<String> selectedMapel = [];

  final List<String> provinsiList = [
    'Aceh',
    'Sumatera Utara',
    'Sumatera Barat',
    'Riau',
    'Kepulauan Riau',
    'Jambi',
    'Sumatera Selatan',
    'Bangka Belitung',
    'Bengkulu',
    'Lampung',
    'DKI Jakarta',
    'Jawa Barat',
    'Banten',
    'Jawa Tengah',
    'DI Yogyakarta',
    'Jawa Timur',
    'Bali',
    'Nusa Tenggara Barat',
    'Nusa Tenggara Timur',
    'Kalimantan Barat',
    'Kalimantan Tengah',
    'Kalimantan Selatan',
    'Kalimantan Timur',
    'Kalimantan Utara',
    'Sulawesi Utara',
    'Sulawesi Tengah',
    'Sulawesi Selatan',
    'Sulawesi Tenggara',
    'Gorontalo',
    'Sulawesi Barat',
    'Maluku',
    'Maluku Utara',
    'Papua',
    'Papua Barat',
    'Papua Tengah',
    'Papua Pegunungan',
    'Papua Selatan',
    'Papua Barat Daya',
  ];
  String? selectedProvinsi;

  final UserDataService _userDataService = UserDataService();

  Future<void> _submitForm() async {
    if (jenjang == null ||
        namaController.text.isEmpty ||
        selectedProvinsi == null ||
        kotaController.text.isEmpty ||
        selectedMapel.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lengkapi semua data terlebih dahulu')),
      );
      return;
    }
    // Insert sekolah row
    final sekolahId = await _userDataService.insertUserSekolahRow(
      userId: widget.userId,
      jenjang: jenjang!,
      namaSekolah: namaController.text,
      kota: kotaController.text,
      provinsi: selectedProvinsi!,
      mapel: selectedMapel,
    );
    if (sekolahId != null) {
      await _userDataService.insertUserSekolahMapelRows(
        userSekolahId: sekolahId,
        mapel: selectedMapel,
      );
      // Join grup provinsi/kota yang sudah ada
      await _userDataService.autoJoinGroupsOnRegister(
        userId: widget.userId,
        provinsi: selectedProvinsi!,
        kota: kotaController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blu50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Center(
                child: Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.blu200,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 40,
                    color: AppColors.blu700,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Text(
                  'Lengkapi data Sekolah anda',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 4),
              Center(
                child: Text(
                  'lengkapi sebelum masuk',
                  style: TextStyle(fontSize: 14, color: AppColors.blu700),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Sekolah ${widget.index + 1}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text('Jenjang Sekolah', style: TextStyle(fontSize: 14)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    ['SD', 'SMP', 'SMA'].map((e) {
                      final selected = jenjang == e;
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor:
                                  selected
                                      ? AppColors.blu500
                                      : AppColors.blu100,
                              foregroundColor:
                                  selected ? Colors.white : AppColors.blu700,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () => setState(() => jenjang = e),
                            child: Text(e),
                          ),
                        ),
                      );
                    }).toList(),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Sekolah',
                  filled: true,
                  fillColor: AppColors.blu100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedProvinsi,
                decoration: InputDecoration(
                  labelText: 'Provinsi Sekolah',
                  filled: true,
                  fillColor: AppColors.blu100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                isExpanded: true,
                items:
                    provinsiList
                        .map(
                          (prov) =>
                              DropdownMenuItem(value: prov, child: Text(prov)),
                        )
                        .toList(),
                onChanged: (val) => setState(() => selectedProvinsi = val),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: kotaController,
                decoration: InputDecoration(
                  labelText: 'Kota Sekolah',
                  filled: true,
                  fillColor: AppColors.blu100,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Mata Pelajaran Utama (Maksimal memilih tiga)',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                    mapelList.map((mapel) {
                      final selected = selectedMapel.contains(mapel);
                      return ChoiceChip(
                        label: Text(mapel),
                        selected: selected,
                        selectedColor: AppColors.blu500,
                        backgroundColor: AppColors.blu100,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : AppColors.blu700,
                        ),
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              if (selectedMapel.length < 3)
                                selectedMapel.add(mapel);
                            } else {
                              selectedMapel.remove(mapel);
                            }
                          });
                        },
                      );
                    }).toList(),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blu100,
                        foregroundColor: AppColors.blu700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () {
                        if (widget.index > 0) {
                          context.go(
                            '/sekolah-form/${widget.index - 1}',
                            extra: {'jumlahSekolah': widget.total},
                          );
                        }
                      },
                      child: const Text('Kembali'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            jenjang == null ||
                                    namaController.text.isEmpty ||
                                    selectedProvinsi == null ||
                                    kotaController.text.isEmpty ||
                                    selectedMapel.isEmpty
                                ? AppColors.blu100
                                : AppColors.blu500,
                        foregroundColor:
                            jenjang == null ||
                                    namaController.text.isEmpty ||
                                    selectedProvinsi == null ||
                                    kotaController.text.isEmpty ||
                                    selectedMapel.isEmpty
                                ? AppColors.blu700
                                : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed:
                          jenjang == null ||
                                  namaController.text.isEmpty ||
                                  selectedProvinsi == null ||
                                  kotaController.text.isEmpty ||
                                  selectedMapel.isEmpty
                              ? null
                              : () async {
                                await _submitForm();
                                // Clear form setelah submit
                                setState(() {
                                  jenjang = null;
                                  namaController.clear();
                                  selectedProvinsi = null;
                                  kotaController.clear();
                                  selectedMapel.clear();
                                });
                                if (widget.index < widget.total - 1) {
                                  context.go(
                                    '/sekolah-form/${widget.index + 1}',
                                    extra: {'jumlahSekolah': widget.total},
                                  );
                                } else {
                                  context.go('/navbar');
                                }
                              },
                      child: const Text('Berikutnya'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
