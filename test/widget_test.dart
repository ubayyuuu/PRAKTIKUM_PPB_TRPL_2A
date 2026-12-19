import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:PRAKTIKUM_PPB_TRPL_2A/data/perangkat_nyata.dart';
import 'package:PRAKTIKUM_PPB_TRPL_2A/ui/daftar_tugas_layar.dart';

void main() {
  testWidgets('DaftarTugasLayar tampil', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: DaftarTugasLayar(perangkat: PerangkatNyata())),
    );
    expect(find.text('Daftar Tugas'), findsOneWidget);
  });
}
