import 'package:flutter/material.dart';
import 'package:hackjam_raion/features/domain/usecases/user_sekolah_usecases.dart';

class UserSekolahProvider with ChangeNotifier {
  final CreateUserSekolahRows createRowsUsecase;
  final GetUserSekolahRows getRows;
  final UpdateUserSekolahRow updateRow;
  final CreateUserSekolahRow createRowUsecase;

  List<Map<String, dynamic>> _rows = [];
  List<Map<String, dynamic>> get rows => _rows;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserSekolahProvider({
    required this.createRowsUsecase,
    required this.getRows,
    required this.updateRow,
    required this.createRowUsecase,
  });

  Future<void> createEmptyRows(String userId, int jumlah) async {
    _isLoading = true;
    notifyListeners();
    await createRowsUsecase(userId, jumlah);
    await fetchRows(userId);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchRows(String userId) async {
    _isLoading = true;
    notifyListeners();
    _rows = await getRows(userId);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateRowData(
    String rowId,
    Map<String, dynamic> sekolahData,
  ) async {
    _isLoading = true;
    notifyListeners();
    await updateRow(rowId, sekolahData);
    _isLoading = false;
    notifyListeners();
  }

  Future<void> createRows(
    String userId,
    String jenjang,
    String mapel,
    String namaSekolah,
    String kota,
    String provinsi,
  ) async {
    await createRowUsecase(userId, jenjang, mapel, namaSekolah, kota, provinsi);
    notifyListeners();
  }
}
