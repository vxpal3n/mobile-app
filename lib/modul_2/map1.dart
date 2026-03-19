// ignore_for_file: avoid_print
import 'dart:io';

void main() {
  Map<String, String> dataKaryawan = {
    'K01': 'Andi',
    'K02': 'Sinta',
    'K03': 'Bima',
  };
  
  bool isRunning = true;

  while (isRunning) {
    print('\nMenu');
    print('1. Tampilkan semua data (Key, Value, Total)');
    print('2. Tampilkan data berdasarkan ID (Key)');
    print('3. Tambah data baru');
    print('4. Ubah data berdasarkan ID');
    print('5. Hapus data berdasarkan ID');
    print('6. Cek apakah ID tertentu ada');
    print('7. Keluar');
    stdout.write('Pilih aksi (1-7): ');
    
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      // Tampilkan semua key, semua value, dan jumlah data 
      print('\nSemua Data');
      print('Daftar ID (Keys): ${dataKaryawan.keys.toList()}');
      print('Daftar Nama (Values): ${dataKaryawan.values.toList()}');
      print('Total data: ${dataKaryawan.length}');
      print('Format Map Asli: $dataKaryawan');

    } else if (choice == '2') {
      // Tampilkan data tertentu berdasarkan key [cite: 143, 144]
      stdout.write('Masukkan ID Karyawan: ');
      String? id = stdin.readLineSync();
      if (dataKaryawan.containsKey(id)) {
        print('Nama Karyawan dengan ID $id adalah: ${dataKaryawan[id]}');
      } else {
        print('Data dengan ID "$id" tidak ditemukan!');
      }

    } else if (choice == '3') {
      // Tambah data [cite: 138, 139]
      stdout.write('Masukkan ID Baru (Key): ');
      String? id = stdin.readLineSync();
      stdout.write('Masukkan Nama (Value): ');
      String? nama = stdin.readLineSync();
      
      if (id != null && nama != null) {
        if (dataKaryawan.containsKey(id)) {
          print('Gagal! ID "$id" sudah dipakai oleh ${dataKaryawan[id]}.');
        } else {
          dataKaryawan[id] = nama; 
          print('Data berhasil ditambahkan!');
        }
      }

    } else if (choice == '4') {
      // Ubah data 
      stdout.write('Masukkan ID yang ingin diubah: ');
      String? id = stdin.readLineSync();
      
      if (dataKaryawan.containsKey(id)) {
        stdout.write('Masukkan Nama baru: ');
        String? namaBaru = stdin.readLineSync();
        dataKaryawan[id!] = namaBaru ?? '';
        print('Data ID "$id" berhasil diubah menjadi "$namaBaru"!');
      } else {
        print('Data dengan ID "$id" tidak ditemukan!');
      }

    } else if (choice == '5') {
      // Hapus data 
      stdout.write('Masukkan ID yang ingin dihapus: ');
      String? id = stdin.readLineSync();
      
      if (dataKaryawan.containsKey(id)) {
        String? namaDihapus = dataKaryawan.remove(id);
        print('Data "$namaDihapus" (ID: $id) berhasil dihapus!');
      } else {
        print('Data dengan ID "$id" tidak ditemukan!');
      }

    } else if (choice == '6') {
      // Cek data berdasarkan key 
      stdout.write('Masukkan ID yang ingin dicek: ');
      String? id = stdin.readLineSync();
      bool ada = dataKaryawan.containsKey(id);
      print('Apakah ID "$id" terdaftar? $ada');

    } else if (choice == '7') {
      print('Im outta Here...');
      isRunning = false;

    } else {
      print('Pilihan tidak valid!');
    }
  }
}