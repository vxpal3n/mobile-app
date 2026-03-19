// ignore_for_file: avoid_print
import 'dart:io';

void main() {
  print('Input Data Karyawan (Single)');
  Map<String, dynamic> karyawanSingle = {};
  
  stdout.write('Masukkan ID: ');
  karyawanSingle['id'] = stdin.readLineSync();
  
  stdout.write('Masukkan Nama: ');
  karyawanSingle['nama'] = stdin.readLineSync();
  
  stdout.write('Masukkan Divisi: ');
  karyawanSingle['divisi'] = stdin.readLineSync();
  
  stdout.write('Masukkan Hari Bekerja: ');
  karyawanSingle['hari'] = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
  
  print('Data Karyawan: $karyawanSingle');


  print('\n----------------------------------------\n');


  print('Input Data Karyawan (Multiple)');
  List<Map<String, dynamic>> daftarKaryawan = [];
  
  stdout.write('Masukkan jumlah karyawan: ');
  int jumlah = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
  
  for (int i = 0; i < jumlah; i++) {
    print('\nKaryawan ke-${i + 1}');
    Map<String, dynamic> dataTemp = {};
    
    stdout.write('Masukkan ID: ');
    dataTemp['id'] = stdin.readLineSync();
    
    stdout.write('Masukkan Nama: ');
    dataTemp['nama'] = stdin.readLineSync();
    
    stdout.write('Masukkan Divisi: ');
    dataTemp['divisi'] = stdin.readLineSync();
    
    stdout.write('Masukkan Hari Bekerja: ');
    dataTemp['hari'] = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
    
    // Memasukkan Map ke dalam List
    daftarKaryawan.add(dataTemp);
  }
  
  print('\n=== HASIL AKHIR MULTIPLE DATA ===');
  for (int i = 0; i < daftarKaryawan.length; i++) {
    print('Data Karyawan ke-${i+1}: ${daftarKaryawan[i]}');
  }
}