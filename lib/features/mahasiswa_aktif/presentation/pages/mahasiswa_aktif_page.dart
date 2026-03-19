import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../providers/mahasiswa_aktif_provider.dart';
import '../widgets/mahasiswa_aktif_widget.dart';

class MahasiswaAktifPage extends ConsumerWidget {
  const MahasiswaAktifPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final mahasiswaState = ref.watch(mahasiswaAktifProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mahasiswa Aktif"),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              ref.read(mahasiswaAktifProvider.notifier).refresh();
            },
          ),
        ],
      ),

      body: mahasiswaState.when(
        loading: () => const LoadingWidget(),

        error: (error, stack) => CustomErrorWidget(
          message: "Gagal memuat data mahasiswa aktif\n${error.toString()}",
          onRetry: () =>
              ref.read(mahasiswaAktifProvider.notifier).refresh(),
        ),

        data: (mahasiswaList) {

          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(mahasiswaAktifProvider.notifier).refresh();
            },

            child: ListView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              itemCount: mahasiswaList.length,

              itemBuilder: (context, index) {

                return ModernMahasiswaAktifCard(
                  mahasiswa: mahasiswaList[index],

                  gradientColors:
                      AppConstants.dashboardGradients[
                          index % AppConstants.dashboardGradients.length],

                  onTap: () {
                    // nanti bisa ke detail mahasiswa
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}