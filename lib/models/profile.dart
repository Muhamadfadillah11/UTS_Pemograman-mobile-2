enum StatusMahasiswa { aktif, cuti, lulus }

extension StatusInfo on StatusMahasiswa {
  String get label => switch (this) {
        StatusMahasiswa.aktif => 'Mahasiswa Aktif',
        StatusMahasiswa.cuti => 'Sedang Cuti',
        StatusMahasiswa.lulus => 'Lulus',
      };
}

class Skill {
  final String nama;
  final double level; // 0.0 - 1.0
  const Skill(this.nama, this.level);
}

class Profile {
  final String nama, nim, jurusan, email, telepon, foto, bio, band;
  final List<String> hobi;
  final List<Skill> skill;
  final List<String> lagu;
  StatusMahasiswa status;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.foto,
    required this.bio,
    required this.band,
    required this.lagu,
    required this.hobi,
    required this.skill,
    this.status = StatusMahasiswa.aktif,
  });

  /// Inisial nama, dipakai jika foto gagal dimuat.
  String get inisial => nama
      .trim()
      .split(' ')
      .where((e) => e.isNotEmpty)
      .take(2)
      .map((e) => e[0].toUpperCase())
      .join();

  double get rataRataSkill => skill.isEmpty
      ? 0
      : skill.map((s) => s.level).reduce((a, b) => a + b) / skill.length;

  /// Ganti status ke berikutnya (aktif -> cuti -> lulus -> aktif).
  void rotasiStatus() {
    status = StatusMahasiswa.values[(status.index + 1) % StatusMahasiswa.values.length];
  }
}
