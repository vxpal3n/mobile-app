// ignore_for_file: avoid_print
import 'dart:io';

void main() {
  List<String> items = ['Asus', 'Lenovo', 'HP', 'Dell', 'Acer'];
  bool isRunning = true;

  print('\nData Awal ');
  print(items);

  while (isRunning) {
    print('\nMenu ');
    print('1. Tampil berdasarkan index tertentu');
    print('2. Ubah berdasarkan index tertentu');
    print('3. Hapus berdasarkan index tertentu');
    print('4. Tampilkan hasil akhir & Keluar');
    stdout.write('Silahkan Pilih (1-4): ');
    
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      // Tampil berdasarkan index
      stdout.write('Masukkan index yang ingin ditampilkan (0 - ${items.length - 1}): ');
      int? idx = int.tryParse(stdin.readLineSync() ?? '-1');
      if (idx != null && idx >= 0 && idx < items.length) {
        print('Data pada index $idx adalah: ${items[idx]}');
      } else {
        print('Index tidak valid!');
      }

    } else if (choice == '2') {
      // Ubah berdasarkan index
      stdout.write('Masukkan index yang ingin diubah (0 - ${items.length - 1}): ');
      int? idx = int.tryParse(stdin.readLineSync() ?? '-1');
      if (idx != null && idx >= 0 && idx < items.length) {
        stdout.write('Masukkan data baru: ');
        String? newData = stdin.readLineSync();
        items[idx] = newData ?? '';
        print('Data pada index $idx berhasil diubah!');
      } else {
        print('Index tidak valid!');
      }

    } else if (choice == '3') {
      // Hapus berdasarkan index
      stdout.write('Masukkan index yang ingin dihapus (0 - ${items.length - 1}): ');
      int? idx = int.tryParse(stdin.readLineSync() ?? '-1');
      if (idx != null && idx >= 0 && idx < items.length) {
        String removedItem = items.removeAt(idx);
        print('Data "$removedItem" pada index $idx berhasil dihapus!');
      } else {
        print('Index tidak valid!');
      }

    } else if (choice == '4') {
      // Tampilkan hasil akhir dan keluar dari perulangan [cite: 83]
      print('\nSemua Data '); // Sesuai format contoh di modul [cite: 85]
      for (int i = 0; i < items.length; i++) {
        print('Index $i: ${items[i]}'); // [cite: 86, 87, 88, 89]
      }
      isRunning = false; // Menghentikan perulangan

    } else {
      print('Pilihan tidak dikenali, silakan coba lagi.');
    }
  }
}