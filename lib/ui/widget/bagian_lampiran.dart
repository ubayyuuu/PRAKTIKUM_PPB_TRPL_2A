import 'package:flutter/material.dart';

import '../../data/hasil_pilih.dart';

class BagianLampiran extends StatelessWidget {
  final String? lampiran;
  final HasilPilih? hasil;
  final Future<void> Function(SumberLampiran)? pilihLampiran;
  final VoidCallback? onBukaPengaturan;
  final bool memilih;

  const BagianLampiran({
    super.key,
    this.lampiran,
    this.hasil,
    this.pilihLampiran,
    this.onBukaPengaturan,
    this.memilih = false,
  });

  /// Switch ekspresi tanpa default sesuai modul — daftar subtipe HasilPilih
  /// dijaga oleh kompilator.
  String _pesan(HasilPilih h) {
    return switch (h) {
      Berhasil() => 'Lampiran dipilih.',
      Dibatalkan() => 'Pemilihan dibatalkan.',
      Ditolak() => 'Izin ditolak. Ketuk lagi untuk meminta izin.',
      DitolakPermanen() =>
        'Izin ditolak permanen. Ubah di pengaturan aplikasi.',
      LayananMati() => 'Layanan lokasi mati.',
      Galat() => 'Gagal membaca perangkat.',
    };
  }

  bool _perluPengaturan(HasilPilih? h) =>
      h is DitolakPermanen || h is LayananMati;

  @override
  Widget build(BuildContext context) {
    final bisaPilih = pilihLampiran != null;
    final h = hasil;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Lampiran', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        if (lampiran != null && lampiran!.trim().isNotEmpty)
          Text('Lampiran: ${lampiran!.trim()}')
        else
          const Text('Belum ada lampiran.'),

        if (bisaPilih) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: memilih
                    ? null
                    : () => pilihLampiran!(SumberLampiran.foto),
                icon: const Icon(Icons.photo),
                label: const Text('Pilih foto'),
              ),
              OutlinedButton.icon(
                onPressed: memilih
                    ? null
                    : () => pilihLampiran!(SumberLampiran.berkas),
                icon: const Icon(Icons.attach_file),
                label: const Text('Pilih berkas'),
              ),
              OutlinedButton.icon(
                onPressed: memilih
                    ? null
                    : () => pilihLampiran!(SumberLampiran.lokasi),
                icon: const Icon(Icons.location_on),
                label: const Text('Pilih lokasi'),
              ),
            ],
          ),
        ],

        if (h != null) ...[
          const SizedBox(height: 8),
          Text(_pesan(h)),
          if (_perluPengaturan(h))
            TextButton(
              onPressed: onBukaPengaturan,
              child: const Text('Buka pengaturan'),
            ),
        ],
      ],
    );
  }
}
