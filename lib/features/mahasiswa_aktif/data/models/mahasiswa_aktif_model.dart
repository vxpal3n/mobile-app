class MahasiswaAktifModel {
  final String nama;
  final String nim;
  final String jurusan;
  final String semester;

  MahasiswaAktifModel({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.semester,
  });

  factory MahasiswaAktifModel.fromJson(Map<String, dynamic> json) {
    return MahasiswaAktifModel(
      nama: json['title'] ?? '', // API posts pakai 'title' kita anggap sebagai nama
      nim: json['id']?.toString() ?? '', 
      jurusan: json['body']?.toString().replaceAll('\n', ' ') ?? '', // API 'body' sebagai jurusan
      semester: json['userId']?.toString() ?? '', // API 'userId' sebagai semester
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': nama,
      'id': nim,
      'body': jurusan,
      'userId': semester,
    };
  }
}