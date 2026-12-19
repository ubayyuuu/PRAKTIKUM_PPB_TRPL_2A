import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../data/tugas_contoh.dart';
import '../model/tugas.dart';
import 'detail_tugas_layar.dart';
import 'form_tugas_layar.dart';
import 'widget/kartu_tugas.dart';
import 'widget/kisi_kartu.dart';

/// Layar daftar tugas yang menyesuaikan jumlah kolom dengan lebar layar.
class DaftarTugasLayar extends StatefulWidget {
  final PerangkatLampiran perangkat;

  const DaftarTugasLayar({super.key, required this.perangkat});

  @override
  State<DaftarTugasLayar> createState() => _DaftarTugasLayarState();
}

class _DaftarTugasLayarState extends State<DaftarTugasLayar> {
  late List<Tugas> _daftarTugas;

  @override
  void initState() {
    super.initState();
    // Salin daftar agar bisa diubah statusnya lewat setState.
    _daftarTugas = List<Tugas>.from(daftarTugasContoh);
  }

  void _ubahStatus(int index) {
    setState(() {
      _daftarTugas[index] = _daftarTugas[index].copyWith(
        selesai: !_daftarTugas[index].selesai,
      );
    });
  }

  Future<void> _tambahTugas() async {
    final hasil = await Navigator.push<Tugas>(
      context,
      MaterialPageRoute(
        builder: (_) => FormTugasLayar(perangkat: widget.perangkat),
      ),
    );

    // Wajib: cek mounted sebelum setState setelah await.
    if (!mounted) return;

    if (hasil != null) {
      setState(() {
        _daftarTugas.add(hasil);
      });
    }
    // hasil == null (Batal) -> daftar tidak berubah.
  }

  Future<void> _bukaDetail(Tugas tugas) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(builder: (_) => DetailTugasLayar(tugas: tugas)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: KisiKartu(
          kartu: [
            for (var i = 0; i < _daftarTugas.length; i++)
              KartuTugas(
                tugas: _daftarTugas[i],
                onUbah: () => _ubahStatus(i),
                onTap: () => _bukaDetail(_daftarTugas[i]),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _tambahTugas,
        child: const Icon(Icons.add),
      ),
    );
  }
}
