// ignore_for_file: avoid_print
import 'dart:io';

void main() {
  Set<String> techStack = {'HTML', 'CSS', 'SQL', 'React', 'Vue'};
  bool isRunning = true;

  while (isRunning) {
    print('\nMenu ');
    print('1. Tampilkan semua data');
    print('2. Tambah data baru');
    print('3. Hapus data tertentu');
    print('4. Cek keberadaan data');
    print('5. Keluar');
    stdout.write('Pilih aksi (1-5): ');
    
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      // Menampilkan semua data beserta totalnya
      print('\nSemua Data ');
      int urutan = 1;
      for (String item in techStack) {
        print('$urutan. $item');
        urutan++;
      }
      print('Total data: ${techStack.length}');

    } else if (choice == '2') {
      // Tambah data (sekaligus mendemonstrasikan penolakan duplikat)
      stdout.write('Masukkan data baru: ');
      String? newData = stdin.readLineSync();
      
      if (newData != null && newData.isNotEmpty) {
        // method .add() pada Set akan me-return true jika sukses, 
        // dan false jika gagal (karena data sudah ada/duplikat)
        bool isAdded = techStack.add(newData); 
        if (isAdded) {
          print('Data "$newData" berhasil ditambahkan!');
        } else {
          print('Gagal! Data "$newData" sudah ada di dalam Set (Duplikat ditolak).');
        }
      }

    } else if (choice == '3') {
      // Hapus data berdasarkan nilainya
      stdout.write('Masukkan data yang ingin dihapus: ');
      String? delData = stdin.readLineSync();
      
      if (delData != null && delData.isNotEmpty) {
        // method .remove() me-return true jika data ditemukan dan dihapus
        if (techStack.remove(delData)) {
          print('Data "$delData" berhasil dihapus!');
        } else {
          print('Data "$delData" tidak ditemukan!');
        }
      }

    } else if (choice == '4') {
      // Cek apakah data tertentu ada di dalam Set
      stdout.write('Masukkan data yang ingin dicek: ');
      String? checkData = stdin.readLineSync();
      
      if (checkData != null && checkData.isNotEmpty) {
        if (techStack.contains(checkData)) {
          print('Data "$checkData" ada di Set!');
        } else {
          print('Data "$checkData" tidak ada di Set!');
        }
      }

    } else if (choice == '5') {
      print('Im Outta Here...');
      isRunning = false;

    } else {
      print('Pilihan tidak valid, silakan coba lagi!');
    }
  }
}