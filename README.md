# NusaKuis

Aplikasi kuis Flutter sederhana untuk menguji pengetahuan tentang Universitas
Nusa Putra. Pilih kategori Fakultas, Fasilitas, atau Sejarah dan jawab tiga
pertanyaan dengan batas waktu 15 detik per soal.

## Menjalankan aplikasi

```sh
flutter pub get
flutter run
```

## Menjalankan tes

```sh
flutter test
```

Widget test di `test/widget/animasi_test.dart` memeriksa transisi warna jawaban
di tengah animasi menggunakan `tester.pump(Duration)` serta kemajuan bar waktu.

## Struktur

- `lib/domain/models/soal.dart`: model soal kuis.
- `lib/data/repositories/soal_repository.dart`: kategori dan kumpulan soal.
- `lib/ui/core/motion.dart`: durasi dan kurva animasi, dengan hormat terhadap
  pengaturan pengurangan animasi perangkat.
- `lib/ui/kategori/`: pemilihan kategori dengan transisi Hero.
- `lib/ui/kuis/`: alur kuis, skor, umpan balik, dan hitung mundur.
- `lib/ui/hasil/`: hasil skor animatif dan aksi mengulang kuis.

## Screenshot

| Kategori | Kuis dan umpan balik | Hasil |
| --- | --- | --- |
| ![Halaman kategori](screenshots/kategori.png) | ![Halaman kuis dengan umpan balik jawaban](screenshots/kuis.png) | ![Halaman hasil](screenshots/hasil.png) |

Rekaman layar animasi selama 18 detik disertakan terpisah sebagai
`nusa-kuis-demo.webm`, beserta skrip Playwright yang menghasilkannya.
