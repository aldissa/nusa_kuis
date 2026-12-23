import 'package:flutter/material.dart';
import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/ui/core/motion.dart';
import 'package:nusa_kuis/ui/hasil/hasil_screen.dart';
import 'package:nusa_kuis/ui/kuis/kuis_view_model.dart';
import 'package:nusa_kuis/ui/kuis/widgets/bar_waktu.dart';
import 'package:nusa_kuis/ui/kuis/widgets/pilihan_jawaban.dart';

class KuisScreen extends StatefulWidget {
  const KuisScreen({required this.kategori, super.key});

  final KategoriKuis kategori;

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen>
    with SingleTickerProviderStateMixin {
  static const _durasiSoal = Duration(seconds: 15);

  late final AnimationController _timerController;
  late final KuisViewModel _viewModel;
  bool _waktuHabis = false;

  @override
  void initState() {
    super.initState();
    _viewModel = KuisViewModel(widget.kategori.pertanyaan)
      ..addListener(_perbaruiTampilan);
    _timerController = AnimationController(vsync: this, duration: _durasiSoal)
      ..addStatusListener(_statusTimerBerubah);
    _timerController.forward();
  }

  void _perbaruiTampilan() {
    if (mounted) setState(() {});
  }

  void _statusTimerBerubah(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_viewModel.sudahMenjawab) {
      setState(() => _waktuHabis = true);
      _viewModel.jawab(null);
    }
  }

  void _pilihJawaban(String jawaban) {
    if (_viewModel.sudahMenjawab) return;
    _timerController.stop();
    _viewModel.jawab(jawaban);
  }

  void _lanjut() {
    if (_viewModel.selesai) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => HasilScreen(
            kategori: widget.kategori,
            skor: _viewModel.skor,
            totalSoal: _viewModel.jumlahSoal,
          ),
        ),
      );
      return;
    }
    _viewModel.lanjut();
    setState(() => _waktuHabis = false);
    _timerController
      ..reset()
      ..forward();
  }

  @override
  void dispose() {
    _timerController
      ..removeStatusListener(_statusTimerBerubah)
      ..dispose();
    _viewModel
      ..removeListener(_perbaruiTampilan)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final soal = _viewModel.soalSaatIni;
    final tema = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Kembali ke kategori',
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Row(
          children: [
            Hero(
              tag: 'kategori-${widget.kategori.id}',
              child: Icon(
                widget.kategori.ikon,
                color: widget.kategori.warna,
                size: 26,
              ),
            ),
            const SizedBox(width: 10),
            Text(widget.kategori.nama),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Row(
              children: [
                Icon(Icons.stars_rounded, color: tema.colorScheme.primary),
                const SizedBox(width: 5),
                AnimatedSwitcher(
                  duration: motionDuration(
                    context,
                    const Duration(milliseconds: 300),
                  ),
                  switchInCurve: motionCurve,
                  switchOutCurve: motionCurve,
                  child: Text(
                    '${_viewModel.skor}',
                    key: ValueKey(_viewModel.skor),
                    style: tema.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    'SOAL ${_viewModel.indeksSoal + 1}',
                    style: tema.textTheme.labelLarge?.copyWith(
                      color: tema.colorScheme.primary,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_viewModel.indeksSoal + 1} / ${_viewModel.jumlahSoal}',
                    style: tema.textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF715E61),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              AnimatedBuilder(
                animation: _timerController,
                builder: (context, child) {
                  final progress = 1 - _timerController.value;
                  return BarWaktu(
                    progress: progress,
                    detikTersisa: (_durasiSoal.inSeconds * progress)
                        .ceil()
                        .clamp(0, 15),
                  );
                },
              ),
              const SizedBox(height: 22),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0F1),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text(
                          soal.pertanyaan,
                          style: tema.textTheme.headlineSmall?.copyWith(
                            height: 1.25,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'PILIH JAWABANMU',
                        style: tema.textTheme.labelMedium?.copyWith(
                          color: const Color(0xFF715E61),
                          letterSpacing: 1,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      for (final (index, pilihan) in soal.pilihan.indexed)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: PilihanJawaban(
                            teks: pilihan,
                            indeks: index,
                            dipilih: _viewModel.jawabanDipilih == pilihan,
                            benar: _viewModel.jawabanBenar(pilihan),
                            terkunci: _viewModel.sudahMenjawab,
                            onTap: () => _pilihJawaban(pilihan),
                          ),
                        ),
                      if (_viewModel.sudahMenjawab) ...[
                        const SizedBox(height: 4),
                        Text(
                          _waktuHabis
                              ? 'Waktu habis! Jawaban yang benar: '
                                    '${soal.jawabanBenar}'
                              : _viewModel.jawabanBenar(
                                  _viewModel.jawabanDipilih ?? '',
                                )
                              ? 'Tepat sekali! Jawabanmu benar.'
                              : 'Belum tepat. Jawaban yang benar: '
                                    '${soal.jawabanBenar}',
                          style: tema.textTheme.bodyMedium?.copyWith(
                            color:
                                _waktuHabis ||
                                    !_viewModel.jawabanBenar(
                                      _viewModel.jawabanDipilih ?? '',
                                    )
                                ? const Color(0xFF93000A)
                                : const Color(0xFF14532D),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              if (_viewModel.sudahMenjawab) ...[
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _lanjut,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    child: Text(
                      _viewModel.selesai ? 'Lihat hasil' : 'Soal berikutnya',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
