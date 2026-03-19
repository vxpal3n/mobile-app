class MahasiswaModel {
  final String nama;
  final String nim;
  final String email;
  final String jurusan;

  MahasiswaModel({
    required this.nama,
    required this.nim,
    required this.email,
    required this.jurusan,
  });

  factory MahasiswaModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaModel(
      nama: json['name'] ?? '', // Dari API API comments pakai 'name'
      nim: json['id']?.toString() ?? '', // ID kita jadikan NIM
      email: json['email'] ?? '',
      // Body dari API sering ada enter (\n), kita hilangkan agar rapi di UI sebagai jurusan
      jurusan: json['body']?.toString().replaceAll('\n', ' ') ?? '', 
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': nama,
      'id': nim,
      'email': email,
      'body': jurusan,
    };
  }
}