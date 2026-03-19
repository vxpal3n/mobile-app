import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';

void main() {
  // Wajib dibungkus ProviderScope untuk Riverpod
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dashboard Mahasiswa D4TI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme, // Memanggil tema yang sudah kita buat
      home: const DashboardPage(),
    );
  }
}
