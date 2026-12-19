import 'package:geolocator/geolocator.dart';

import 'hasil_pilih.dart';
import 'pemilih_berkas.dart';
import 'pemilih_foto.dart';
import 'pemilih_lokasi.dart';
import 'service_lokasi.dart';

/// Implementasi ServiceLokasi yang memanggil Geolocator.
class ServiceLokasiNyata implements ServiceLokasi {
  const ServiceLokasiNyata();

  @override
  Future<bool> layananAktif() => Geolocator.isLocationServiceEnabled();

  @override
  Future<LocationPermission> periksaIzin() => Geolocator.checkPermission();

  @override
  Future<LocationPermission> mintaIzin() => Geolocator.requestPermission();

  @override
  Future<({double lintang, double bujur})> posisi() async {
    final p = await Geolocator.getCurrentPosition();
    return (lintang: p.latitude, bujur: p.longitude);
  }
}

/// Implementasi PerangkatLampiran yang memilih fungsi sesuai sumber.
class PerangkatNyata implements PerangkatLampiran {
  final ServiceLokasi _lokasi;

  const PerangkatNyata({ServiceLokasi lokasi = const ServiceLokasiNyata()})
    : _lokasi = lokasi;

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) {
    return switch (sumber) {
      SumberLampiran.foto => pilihFoto(),
      SumberLampiran.berkas => pilihBerkas(),
      SumberLampiran.lokasi => pilihLokasi(_lokasi),
    };
  }

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) async {
    switch (hasil) {
      case DitolakPermanen():
        await Geolocator.openAppSettings();
      case LayananMati():
        await Geolocator.openLocationSettings();
      default:
        // tidak ada pengaturan yang perlu dibuka
        break;
    }
  }
}
