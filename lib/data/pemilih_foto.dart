import 'package:image_picker/image_picker.dart';

import 'hasil_pilih.dart';

Future<HasilPilih> pilihFoto() async {
  try {
    final xfile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (xfile == null) return const Dibatalkan();
    return Berhasil(xfile.name);
  } catch (e) {
    return Galat(e);
  }
}
