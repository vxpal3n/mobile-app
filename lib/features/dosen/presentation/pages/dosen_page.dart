import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/common_widgets.dart';
import '../providers/dosen_provider.dart';
import '../widgets/dosen_widget.dart';

class DosenPage extends ConsumerWidget {
  const DosenPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dosenState = ref.watch(dosenNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Dosen'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
            onPressed: () {
              ref.read(dosenNotifierProvider.notifier).refresh();
            },
          ),
        ],
      ),
      body: dosenState.when(
        loading: () => const LoadingWidget(),
        error: (error, stack) => CustomErrorWidget(
          message: 'Gagal memuat data dosen:\n${error.toString()}',
          onRetry: () => ref.read(dosenNotifierProvider.notifier).refresh(),
        ),
        data: (dosenList) {
          return RefreshIndicator(
            onRefresh: () async {
              await ref.read(dosenNotifierProvider.notifier).refresh();
            },
            child: ListView.builder(
              padding: const EdgeInsets.only(top: 16, bottom: 24),
              itemCount: dosenList.length,
              itemBuilder: (context, index) {
                return ModernDosenCard(
                  dosen: dosenList[index],
                  gradientColors: AppConstants.dashboardGradients[index % AppConstants.dashboardGradients.length],
                  onTap: () {
                    // Bisa ditambahkan navigasi ke detail dosen nanti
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