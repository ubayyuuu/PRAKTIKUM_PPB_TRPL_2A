import 'package:material_ui/material_ui.dart';

/// Membagi daftar kartu ke dalam 1 atau 2 kolom secara responsif.
class KisiKartu extends StatelessWidget {
  final List<Widget> kartu;

  const KisiKartu({super.key, required this.kartu});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final jumlahKolom = constraints.maxWidth >= 600 ? 2 : 1;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: kartu.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: jumlahKolom,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 4,
          ),
          itemBuilder: (context, index) => kartu[index],
        );
      },
    );
  }
}
