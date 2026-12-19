import 'package:material_ui/material_ui.dart';

import '../data/hasil_pilih.dart';
import '../model/tugas.dart';
import '../validasi.dart';
import 'widget/bagian_lampiran.dart';

class FormTugasLayar extends StatefulWidget {
  final PerangkatLampiran perangkat;

  const FormTugasLayar({super.key, required this.perangkat});

  @override
  State<FormTugasLayar> createState() => _FormTugasLayarState();
}

class _FormTugasLayarState extends State<FormTugasLayar> {
  final _formKey = GlobalKey<FormState>();
  final _judul = TextEditingController();
  final _catatan = TextEditingController();

  String? _lampiran;
  HasilPilih? _hasil;
  bool _memilih = false;

  @override
  void dispose() {
    _judul.dispose();
    _catatan.dispose();
    super.dispose();
  }

  Future<void> _pilih(SumberLampiran sumber) async {
    setState(() => _memilih = true);

    HasilPilih hasil;
    try {
      hasil = await widget.perangkat.pilih(sumber);
    } catch (e) {
      hasil = Galat(e);
    }

    if (!mounted) return;

    setState(() {
      _hasil = hasil;
      if (hasil is Berhasil) {
        _lampiran = hasil.teks;
      }
      _memilih = false;
    });
  }

  Future<void> _bukaPengaturan() async {
    final hasil = _hasil;
    if (hasil == null) return;
    await widget.perangkat.bukaPengaturan(hasil);
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop(
      context,
      Tugas(
        judul: _judul.text.trim(),
        catatan: _catatan.text.trim(),
        lampiran: _lampiran,
      ),
    );
  }

  void _batal() => Navigator.pop(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _judul,
                  decoration: const InputDecoration(labelText: 'Judul'),
                  validator: galatJudul,
                  textInputAction: TextInputAction.next,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _catatan,
                  decoration: const InputDecoration(
                    labelText: 'Catatan (opsional)',
                  ),
                  maxLines: 3,
                ),
                const SizedBox(height: 16),
                BagianLampiran(
                  lampiran: _lampiran,
                  hasil: _hasil,
                  pilihLampiran: _pilih,
                  onBukaPengaturan: _bukaPengaturan,
                  memilih: _memilih,
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _batal,
                        child: const Text('Batal'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: _simpan,
                        child: const Text('Simpan'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
