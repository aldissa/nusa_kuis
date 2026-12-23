import 'package:flutter/material.dart';
import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/ui/core/motion.dart';
import 'package:nusa_kuis/ui/kategori/kategori_screen.dart';
import 'package:nusa_kuis/ui/kuis/kuis_screen.dart';

class HasilScreen extends StatelessWidget {
  const HasilScreen({
    required this.kategori,
    required this.skor,
    required this.totalSoal,
    super.key,
  });

  final KategoriKuis kategori;
  final int skor;
  final int totalSoal;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final persentase = skor / totalSoal;
    final pesan = persentase == 1
        ? 'Luar biasa!'
        : persentase >= 0.5
        ? 'Kerja bagus!'
        : 'Terus berlatih!';

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(26),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF0F1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(
                    persentase >= 0.5
                        ? Icons.emoji_events_rounded
                        : Icons.auto_awesome_rounded,
                    color: tema.colorScheme.primary,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Kuis selesai!',
                  style: tema.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  pesan,
                  style: tema.textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF715E61),
                  ),
                ),
                const SizedBox(height: 30),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [
                      TweenAnimationBuilder<int>(
                        tween: IntTween(begin: 0, end: skor),
                        duration: motionDuration(
                          context,
                          const Duration(milliseconds: 1100),
                        ),
                        curve: motionCurve,
                        builder: (context, nilai, child) {
                          return Text(
                            '$nilai',
                            style: tema.textTheme.displayLarge?.copyWith(
                              color: tema.colorScheme.primary,
                              fontWeight: FontWeight.w800,
                            ),
                          );
                        },
                      ),
                      Text(
                        'dari $totalSoal poin',
                        style: tema.textTheme.bodyLarge?.copyWith(
                          color: const Color(0xFF715E61),
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Kategori ${kategori.nama}',
                        style: tema.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => KuisScreen(kategori: kategori),
                        ),
                      );
                    },
                    icon: const Icon(Icons.replay_rounded),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 13),
                      child: Text('Ulangi kuis'),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute<void>(
                        builder: (_) => const KategoriScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  child: const Text('Pilih kategori lain'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
