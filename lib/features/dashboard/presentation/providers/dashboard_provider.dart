import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/dashboard_model.dart';
import '../../data/repositories/dashboard_repository.dart';

// Provider untuk Repository (Tetap)
final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository();
});

// 1. Menggunakan AsyncNotifier sebagai pengganti StateNotifier
class DashboardNotifier extends AsyncNotifier<DashboardData> {
  @override
  Future<DashboardData> build() async {
    // Fungsi build() ini otomatis berjalan saat pertama kali dipanggil.
    // Menggantikan fungsi loadDashboard() yang lama.
    final repository = ref.watch(dashboardRepositoryProvider);
    return await repository.getDashboardData();
  }

  // Fungsi untuk refresh data
  Future<void> refresh() async {
    state = const AsyncLoading(); // Paksa state jadi loading
    try {
      final repository = ref.read(dashboardRepositoryProvider);
      final data = await repository.refreshDashboard();
      state = AsyncData(data); // Masukkan data jika berhasil
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace); // Lempar error jika gagal
    }
  }
}

// Gunakan AsyncNotifierProvider
final dashboardNotifierProvider = AsyncNotifierProvider<DashboardNotifier, DashboardData>(() {
  return DashboardNotifier();
});


// 2. Menggunakan Notifier biasa sebagai pengganti StateProvider
class SelectedStatNotifier extends Notifier<int> {
  @override
  int build() => 0; // Nilai default awal index

  // Fungsi untuk mengubah index
  void updateIndex(int index) {
    state = index;
  }
}

// Gunakan NotifierProvider
final selectedStatIndexProvider = NotifierProvider<SelectedStatNotifier, int>(() {
  return SelectedStatNotifier();
});