import 'package:material_ui/material_ui.dart';

import '../model/tugas.dart'; // sesuaikan path
import 'widget/bagian_lampiran.dart';

class DetailTugasLayar extends StatelessWidget {
  final Tugas tugas;

  const DetailTugasLayar({super.key, required this.tugas});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(tugas.judul, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text(tugas.catatan.isEmpty ? 'Tanpa catatan.' : tugas.catatan),
            const SizedBox(height: 24),
            BagianLampiran(lampiran: tugas.lampiran),
          ],
        ),
      ),
    );
  }
}
