import 'package:geolocator/geolocator.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:PRAKTIKUM_PPB_TRPL_2A/data/hasil_pilih.dart';
import 'package:PRAKTIKUM_PPB_TRPL_2A/data/pemilih_lokasi.dart';
import 'package:PRAKTIKUM_PPB_TRPL_2A/data/service_lokasi.dart';
import 'package:PRAKTIKUM_PPB_TRPL_2A/ui/form_tugas_layar.dart';

/// Fake ServiceLokasi — jawaban sistem digantikan dari test.
class ServiceLokasiPalsu implements ServiceLokasi {
  bool layanan = true;
  LocationPermission izinAwal = LocationPermission.whileInUse;
  LocationPermission izinSetelahMinta = LocationPermission.whileInUse;
  ({double lintang, double bujur}) posisiHasil = (lintang: -6.2, bujur: 106.8);

  // Untuk tugas mandiri tingkat 1 (jalur Galat).
  Object? galatPosisi;

  int hitungPeriksa = 0;
  int hitungMinta = 0;
  int hitungPosisi = 0;

  @override
  Future<bool> layananAktif() async => layanan;

  @override
  Future<LocationPermission> periksaIzin() async {
    hitungPeriksa++;
    return izinAwal;
  }

  @override
  Future<LocationPermission> mintaIzin() async {
    hitungMinta++;
    return izinSetelahMinta;
  }

  @override
  Future<({double lintang, double bujur})> posisi() async {
    hitungPosisi++;
    if (galatPosisi != null) throw galatPosisi!;
    return posisiHasil;
  }
}

/// Fake PerangkatLampiran — mengembalikan satu hasil yang dikendalikan test.
class PerangkatPalsu implements PerangkatLampiran {
  final HasilPilih hasil;
  PerangkatPalsu(this.hasil);

  @override
  Future<HasilPilih> pilih(SumberLampiran sumber) async => hasil;

  @override
  Future<void> bukaPengaturan(HasilPilih hasil) async {}
}

void main() {
  group('pilihLokasi', () {
    test('1. layanan mati -> LayananMati tanpa minta izin', () async {
      final s = ServiceLokasiPalsu()..layanan = false;
      final hasil = await pilihLokasi(s);

      expect(hasil, isA<LayananMati>());
      expect(s.hitungPeriksa, 0);
      expect(s.hitungMinta, 0);
      expect(s.hitungPosisi, 0);
    });

    test('2. izin sudah ada -> Berhasil tanpa minta izin', () async {
      final s = ServiceLokasiPalsu()..izinAwal = LocationPermission.whileInUse;
      final hasil = await pilihLokasi(s);

      expect(hasil, isA<Berhasil>());
      expect(s.hitungMinta, 0);
      expect((hasil as Berhasil).teks, 'Lokasi -6.2000, 106.8000');
    });

    test('3. izin ditolak, boleh diminta lagi -> Ditolak', () async {
      final s = ServiceLokasiPalsu()
        ..izinAwal = LocationPermission.denied
        ..izinSetelahMinta = LocationPermission.denied;
      final hasil = await pilihLokasi(s);

      expect(hasil, isA<Ditolak>());
      expect(s.hitungMinta, 1);
    });

    test('4. ditolak permanen -> DitolakPermanen', () async {
      final s = ServiceLokasiPalsu()
        ..izinAwal = LocationPermission.denied
        ..izinSetelahMinta = LocationPermission.deniedForever;
      final hasil = await pilihLokasi(s);

      expect(hasil, isA<DitolakPermanen>());
    });

    // Tugas mandiri tingkat 1:
    test('5. plugin melempar pengecualian -> Galat', () async {
      final s = ServiceLokasiPalsu()
        ..galatPosisi = Exception('gagal membaca posisi');
      final hasil = await pilihLokasi(s);

      expect(hasil, isA<Galat>());
    });
  });

  group('form dengan PerangkatPalsu', () {
    Future<void> bukaForm(WidgetTester tester, PerangkatLampiran p) async {
      await tester.pumpWidget(MaterialApp(home: FormTugasLayar(perangkat: p)));
    }

    testWidgets(
      '6. Dibatalkan -> pesan, judul tetap, tanpa tombol pengaturan',
      (tester) async {
        await bukaForm(tester, PerangkatPalsu(const Dibatalkan()));

        await tester.enterText(find.byType(TextFormField).first, 'Judul A');
        await tester.tap(find.text('Pilih lokasi'));
        await tester.pumpAndSettle();

        expect(find.text('Pemilihan dibatalkan.'), findsOneWidget);
        expect(find.text('Judul A'), findsOneWidget);
        expect(find.text('Buka pengaturan'), findsNothing);
      },
    );

    testWidgets('7. DitolakPermanen -> pesan + tombol Buka pengaturan', (
      tester,
    ) async {
      await bukaForm(tester, PerangkatPalsu(const DitolakPermanen()));

      await tester.tap(find.text('Pilih lokasi'));
      await tester.pumpAndSettle();

      expect(
        find.text('Izin ditolak permanen. Ubah di pengaturan aplikasi.'),
        findsOneWidget,
      );
      expect(find.text('Buka pengaturan'), findsOneWidget);
    });

    testWidgets('8. LayananMati -> pesan + tombol Buka pengaturan', (
      tester,
    ) async {
      await bukaForm(tester, PerangkatPalsu(const LayananMati()));

      await tester.tap(find.text('Pilih lokasi'));
      await tester.pumpAndSettle();

      expect(find.text('Layanan lokasi mati.'), findsOneWidget);
      expect(find.text('Buka pengaturan'), findsOneWidget);
    });

    testWidgets('9. Berhasil -> teks lampiran tampil', (tester) async {
      await bukaForm(
        tester,
        PerangkatPalsu(const Berhasil('Lokasi -6.2000, 106.8000')),
      );

      await tester.tap(find.text('Pilih lokasi'));
      await tester.pumpAndSettle();

      expect(find.text('Lampiran dipilih.'), findsOneWidget);
      expect(find.text('Lampiran: Lokasi -6.2000, 106.8000'), findsOneWidget);
      expect(find.text('Buka pengaturan'), findsNothing);
    });
  });
}
