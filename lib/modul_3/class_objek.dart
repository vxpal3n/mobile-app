// ignore_for_file: avoid_print, use_super_parameters

import 'dart:io';

// d. Mixin
mixin Organisasi {
  void ikutOrganisasi(String namaOrganisasi) {
    print("Aktif berorganisasi di: $namaOrganisasi");
  }
}

mixin Penelitian {
  void buatJurnal(String judul) {
    print("Sedang meneliti/membuat jurnal: $judul");
  }
}

mixin Pengabdian {
  void ikutKepanitiaan(String namaAcara) {
    print("Menjadi panitia di acara: $namaAcara");
  }
}

// a. Class
class Mahasiswa {
  String? nama;
  int? nim;
  String? jurusan;

  Mahasiswa({this.nama, this.nim, this.jurusan});

  void tampilkanData() {
    print("\n--- Data Mahasiswa ---");
    print("Nama    : ${nama ?? 'Belum diisi'}");
    print("NIM     : ${nim ?? 'Belum diisi'}");
    print("Jurusan : ${jurusan ?? 'Belum diisi'}");
  }
}

// c. Extends
class MahasiswaAktif extends Mahasiswa with Organisasi, Penelitian {
  int? semester;

  MahasiswaAktif({String? nama, int? nim, String? jurusan, this.semester})
      : super(nama: nama, nim: nim, jurusan: jurusan);

  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Status  : Mahasiswa Aktif (Semester ${semester ?? '-'})");
  }
}

class MahasiswaAlumni extends Mahasiswa {
  int? tahunLulus;
  String? pekerjaan;

  MahasiswaAlumni({String? nama, int? nim, String? jurusan, this.tahunLulus, this.pekerjaan})
      : super(nama: nama, nim: nim, jurusan: jurusan);

  @override
  void tampilkanData() {
    super.tampilkanData();
    print("Status    : Alumni (Lulus tahun ${tahunLulus ?? '-'})");
    print("Pekerjaan : ${pekerjaan ?? 'Belum bekerja'}");
  }
}

// b. Object & Main Function
void main() {
  print("=== Sistem Input Data Mahasiswa ===");

  var mhsAktif = MahasiswaAktif();

  stdout.write("Masukkan Nama Mahasiswa Aktif: ");
  mhsAktif.nama = stdin.readLineSync();

  stdout.write("Masukkan NIM: ");
  mhsAktif.nim = int.tryParse(stdin.readLineSync() ?? '');

  stdout.write("Masukkan Jurusan: ");
  mhsAktif.jurusan = stdin.readLineSync();

  stdout.write("Semester berapa sekarang?: ");
  mhsAktif.semester = int.tryParse(stdin.readLineSync() ?? '');

  mhsAktif.tampilkanData();
  mhsAktif.ikutOrganisasi("BEM Fakultas");
  mhsAktif.buatJurnal("Sistem Keamanan Jaringan");

  print("\n-----------------------------------\n");

  print("=== Data Alumni (Hardcoded) ===");
  var mhsAlumni = MahasiswaAlumni(
    nama: "Anang Prasetyo",
    nim: 4342110001,
    jurusan: "Teknik Informatika",
    tahunLulus: 2023,
    pekerjaan: "Backend Developer",
  );

  mhsAlumni.tampilkanData();
}