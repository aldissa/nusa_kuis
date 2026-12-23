class Soal {
  const Soal({
    required this.id,
    required this.kategori,
    required this.pertanyaan,
    required this.pilihan,
    required this.jawabanBenar,
  });

  final String id;
  final String kategori;
  final String pertanyaan;
  final List<String> pilihan;
  final String jawabanBenar;
}
