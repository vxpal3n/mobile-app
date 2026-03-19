import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/dosen_model.dart';
import '../../data/repositories/dosen_repository.dart';

final dosenRepositoryProvider = Provider<DosenRepository>((ref) {
  return DosenRepository();
});

// Menggunakan AsyncNotifier dengan autoDispose agar memory bersih saat pindah halaman
class DosenNotifier extends AsyncNotifier<List<DosenModel>> {
  @override
  Future<List<DosenModel>> build() async {
    final repository = ref.watch(dosenRepositoryProvider);
    return await repository.getDosenList();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    try {
      final repository = ref.read(dosenRepositoryProvider);
      final data = await repository.getDosenList();
      state = AsyncData(data);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final dosenNotifierProvider = AsyncNotifierProvider.autoDispose<DosenNotifier, List<DosenModel>>(() {
  return DosenNotifier();
});