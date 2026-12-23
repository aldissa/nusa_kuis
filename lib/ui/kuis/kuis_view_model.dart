import 'package:flutter/foundation.dart';
import 'package:nusa_kuis/domain/models/soal.dart';

class KuisViewModel extends ChangeNotifier {
  KuisViewModel(this.soal) : assert(soal.isNotEmpty);

  final List<Soal> soal;
  int _indeksSoal = 0;
  int _skor = 0;
  String? _jawabanDipilih;
  bool _sudahMenjawab = false;

  int get indeksSoal => _indeksSoal;
  int get skor => _skor;
  int get jumlahSoal => soal.length;
  Soal get soalSaatIni => soal[_indeksSoal];
  String? get jawabanDipilih => _jawabanDipilih;
  bool get sudahMenjawab => _sudahMenjawab;
  bool get selesai => _indeksSoal == soal.length - 1 && _sudahMenjawab;

  bool jawabanBenar(String pilihan) {
    return pilihan == soalSaatIni.jawabanBenar;
  }

  void jawab(String? pilihan) {
    if (_sudahMenjawab) return;
    _jawabanDipilih = pilihan;
    _sudahMenjawab = true;
    if (pilihan != null && jawabanBenar(pilihan)) _skor++;
    notifyListeners();
  }

  void lanjut() {
    if (!_sudahMenjawab || selesai) return;
    _indeksSoal++;
    _jawabanDipilih = null;
    _sudahMenjawab = false;
    notifyListeners();
  }
}
