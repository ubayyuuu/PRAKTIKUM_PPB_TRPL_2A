import 'package:geolocator/geolocator.dart';

import 'hasil_pilih.dart';
import 'service_lokasi.dart';

/// Mengikuti urutan README geolocator:
///   1. layanan diperiksa dulu,
///   2. izin dibaca,
///   3. izin diminta hanya jika masih `denied`,
///   4. switch pada LocationPermission mencakup kelima nilainya tanpa default.
Future<HasilPilih> pilihLokasi(ServiceLokasi service) async {
  try {
    // 1. Layanan diperiksa lebih dulu — izin tidak berguna jika sakelarnya mati.
    if (!await service.layananAktif()) {
      return const LayananMati();
    }

    // 2. Izin dibaca.
    var izin = await service.periksaIzin();

    // 3. Minta hanya jika masih denied.
    if (izin == LocationPermission.denied) {
      izin = await service.mintaIzin();
    }

    // 4. Switch lengkap tanpa default.
    switch (izin) {
      case LocationPermission.whileInUse:
      case LocationPermission.always:
        final pos = await service.posisi();
        final teks =
            'Lokasi ${pos.lintang.toStringAsFixed(4)}, ${pos.bujur.toStringAsFixed(4)}';
        return Berhasil(teks);
      case LocationPermission.denied:
        return const Ditolak();
      case LocationPermission.deniedForever:
        return const DitolakPermanen();
      case LocationPermission.unableToDetermine:
        return const Ditolak();
    }
  } catch (e) {
    return Galat(e);
  }
}
