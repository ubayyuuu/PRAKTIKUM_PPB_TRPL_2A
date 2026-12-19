class Tugas {
  final String judul;
  final String catatan;
  final String? lampiran;
  final bool selesai;

  const Tugas({
    required this.judul,
    this.catatan = '',
    this.lampiran,
    this.selesai = false,
  });

  Tugas copyWith({
    String? judul,
    String? catatan,
    String? lampiran,
    bool? selesai,
  }) {
    return Tugas(
      judul: judul ?? this.judul,
      catatan: catatan ?? this.catatan,
      lampiran: lampiran ?? this.lampiran,
      selesai: selesai ?? this.selesai,
    );
  }
}
