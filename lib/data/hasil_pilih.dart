/// Enam keadaan hasil pemilihan perangkat.
sealed class HasilPilih {
  const HasilPilih();
}

class Berhasil extends HasilPilih {
  final String teks;
  const Berhasil(this.teks);
}

class Dibatalkan extends HasilPilih {
  const Dibatalkan();
}

class Ditolak extends HasilPilih {
  const Ditolak();
}

class DitolakPermanen extends HasilPilih {
  const DitolakPermanen();
}

class LayananMati extends HasilPilih {
  const LayananMati();
}

class Galat extends HasilPilih {
  final Object? penyebab;
  const Galat([this.penyebab]);
}

/// Sumber lampiran yang dapat dipilih pengguna.
enum SumberLampiran { foto, berkas, lokasi }

/// Antarmuka yang dikenal form. Implementasi nyata atau palsu disuntikkan
/// dari main.dart atau test.
abstract class PerangkatLampiran {
  Future<HasilPilih> pilih(SumberLampiran sumber);
  Future<void> bukaPengaturan(HasilPilih hasil);
}
