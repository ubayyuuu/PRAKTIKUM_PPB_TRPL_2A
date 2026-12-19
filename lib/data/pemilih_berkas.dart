import 'package:file_picker/file_picker.dart';

import 'hasil_pilih.dart';

Future<HasilPilih> pilihBerkas() async {
  try {
    final hasil = await FilePicker.pickFile();
    if (hasil == null) return const Dibatalkan();
    return Berhasil(hasil.name);
  } catch (e) {
    return Galat(e);
  }
}
