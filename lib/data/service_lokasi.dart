import 'package:geolocator/geolocator.dart';

/// Antarmuka tipis pembungkus plugin lokasi. Tanpa state, tanpa keputusan.
/// Semua keputusan (urutan pemeriksaan, pemetaan hasil) ada di pilihLokasi.
abstract class ServiceLokasi {
  Future<bool> layananAktif();
  Future<LocationPermission> periksaIzin();
  Future<LocationPermission> mintaIzin();
  Future<({double lintang, double bujur})> posisi();
}
