import 'package:material_ui/material_ui.dart';

import 'data/perangkat_nyata.dart';
import 'ui/daftar_tugas_layar.dart';

void main() {
  runApp(const AplikasiTugas());
}

class AplikasiTugas extends StatelessWidget {
  const AplikasiTugas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Tugas',
      debugShowCheckedModeBanner: false,
      home: const DaftarTugasLayar(perangkat: PerangkatNyata()),
    );
  }
}
