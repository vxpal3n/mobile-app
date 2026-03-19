import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/mahasiswa_model.dart';
import '../../data/repositories/mahasiswa_repository.dart';

final mahasiswaRepositoryProvider =
    Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

class MahasiswaNotifier extends AsyncNotifier<List<MahasiswaModel>> {

  @override
  Future<List<MahasiswaModel>> build() async {
    final repository = ref.watch(mahasiswaRepositoryProvider);
    return repository.getMahasiswaList();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();

    try {
      final repository = ref.read(mahasiswaRepositoryProvider);
      final data = await repository.getMahasiswaList();

      state = AsyncData(data);

    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final mahasiswaNotifierProvider =
AsyncNotifierProvider.autoDispose<MahasiswaNotifier, List<MahasiswaModel>>(
  () => MahasiswaNotifier(),
);