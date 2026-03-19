import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../providers/mahasiswa_provider.dart';
import '../widgets/mahasiswa_widget.dart';

class MahasiswaPage extends ConsumerWidget {
  const MahasiswaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final mahasiswaState = ref.watch(mahasiswaNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              ref.read(mahasiswaNotifierProvider.notifier).refresh();
            },
          ),
        ],
      ),

      body: mahasiswaState.when(
        loading: () => const LoadingWidget(),

        error: (error, stack) => CustomErrorWidget(
          message: "Gagal memuat data mahasiswa\n${error.toString()}",
          onRetry: () =>
              ref.read(mahasiswaNotifierProvider.notifier).refresh(),
        ),

        data: (mahasiswaList) {

          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(mahasiswaNotifierProvider.notifier).refresh();
            },

            child: ListView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              itemCount: mahasiswaList.length,

              itemBuilder: (context, index) {
                return ModernMahasiswaCard(
                  mahasiswa: mahasiswaList[index],

                  gradientColors:
                      AppConstants.dashboardGradients[
                          index % AppConstants.dashboardGradients.length],
                );
              },
            ),
          );
        },
      ),
    );
  }
}