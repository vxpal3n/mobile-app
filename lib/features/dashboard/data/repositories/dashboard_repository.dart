import '../models/dashboard_model.dart';

class DashboardRepository {
  // Mendapatkan data dashboard dengan simulasi delay jaringan
  Future<DashboardData> getDashboardData() async {
    await Future.delayed(const Duration(seconds: 1)); 

    return DashboardData(
      userName: 'Admin D4TI',
      lastUpdate: DateTime.now(),
      stats: [
        DashboardStats(
          title: 'Total Mahasiswa',
          value: '1,200',
          subtitle: 'Mahasiswa terdaftar',
          percentage: 8.5,
          isIncrease: true,
        ),
        DashboardStats(
          title: 'Mahasiswa Aktif',
          value: '550',
          subtitle: 'Sedang kuliah',
          percentage: 5.2,
          isIncrease: true,
        ),
        DashboardStats(
          title: 'Dosen',
          value: '650',
          subtitle: 'Pengajar aktif',
          percentage: 2.1,
          isIncrease: false,
        ),
        DashboardStats(
          title: 'Profile', // Di modul pakai 'Profile', tapi di navigasi ngeceknya 'Mahasiswa Lulus'
          value: '',
          subtitle: '',
          percentage: 3.5,
          isIncrease: true,
        ),
      ],
    );
  }

  Future<DashboardData> refreshDashboard() async {
    return getDashboardData();
  }
}