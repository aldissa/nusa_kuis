import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/ui/kuis/kuis_screen.dart';

Future<void> bukaKuis(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(home: KuisScreen(kategori: SoalRepository.kategori.first)),
  );
  await tester.pump();
}

void main() {
  testWidgets('warna jawaban bertransisi di tengah animasi', (tester) async {
    await bukaKuis(tester);

    final pilihan = find.byKey(const ValueKey('answer-Universitas Nusa Putra'));
    expect(pilihan, findsOneWidget);
    await tester.tap(pilihan);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 120));

    final decoratedBox = find.descendant(
      of: pilihan,
      matching: find.byType(DecoratedBox),
    );
    final renderBox = tester.renderObject<RenderDecoratedBox>(
      decoratedBox.first,
    );
    final warnaSaatIni = (renderBox.decoration as BoxDecoration).color;
    expect(warnaSaatIni, isNot(const Color(0xFFDCFCE7)));
    expect(warnaSaatIni, isNot(const Color(0xFFFFFFFF)));
  });

  testWidgets('skor dan bar waktu diperbarui selama kuis', (tester) async {
    await bukaKuis(tester);

    final progress = tester.widget<LinearProgressIndicator>(
      find.byKey(const ValueKey('time-progress')),
    );
    expect(progress.value, 1);
    await tester.pump(const Duration(milliseconds: 2500));
    final progressBerjalan = tester.widget<LinearProgressIndicator>(
      find.byKey(const ValueKey('time-progress')),
    );
    expect(progressBerjalan.value, inInclusiveRange(0.7, 0.9));

    await tester.tap(
      find.byKey(const ValueKey('answer-Universitas Nusa Putra')),
    );
    await tester.pump();
    expect(find.text('Tepat sekali! Jawabanmu benar.'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });
}
