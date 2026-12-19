import 'package:material_ui/material_ui.dart';

import '../../model/tugas.dart';

/// Kartu satu tugas dengan checkbox status.
class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;
  final VoidCallback? onTap;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onUbah,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Expanded membuat judul panjang turun baris, bukan meluap.
              Expanded(child: Text(tugas.judul)),
              Checkbox(
                value: tugas.selesai,
                onChanged: (_) => onUbah(),
                semanticLabel: 'Status ${tugas.judul}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
