import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/mahasiswa_aktif_model.dart';
import '../../data/repositories/mahasiswa_aktif_repository.dart';

final mahasiswaAktifRepositoryProvider =
    Provider<MahasiswaAktifRepository>((ref) {
  return MahasiswaAktifRepository();
});

class MahasiswaAktifNotifier extends AsyncNotifier<List<MahasiswaAktifModel>> {

  @override
  Future<List<MahasiswaAktifModel>> build() async {
    final repo = ref.watch(mahasiswaAktifRepositoryProvider);
    return repo.getMahasiswaAktif();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();

    try {
      final repo = ref.read(mahasiswaAktifRepositoryProvider);
      final data = await repo.getMahasiswaAktif();

      state = AsyncData(data);
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }
}

final mahasiswaAktifProvider =
AsyncNotifierProvider.autoDispose<
MahasiswaAktifNotifier,
List<MahasiswaAktifModel>>(
  () => MahasiswaAktifNotifier(),
);