import 'package:flutter/material.dart';
import 'package:nusa_kuis/domain/models/soal.dart';

class KategoriKuis {
  const KategoriKuis({
    required this.id,
    required this.nama,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
    required this.pertanyaan,
  });

  final String id;
  final String nama;
  final String deskripsi;
  final IconData ikon;
  final Color warna;
  final List<Soal> pertanyaan;
}

class SoalRepository {
  static const List<KategoriKuis> kategori = [
    KategoriKuis(
      id: 'fakultas',
      nama: 'Fakultas',
      deskripsi: 'Kenali program studi dan kehidupan akademik',
      ikon: Icons.school_rounded,
      warna: Color(0xFF6C0029),
      pertanyaan: [
        Soal(
          id: 'fakultas-1',
          kategori: 'Fakultas',
          pertanyaan: 'Apa nama perguruan tinggi tempat kuis ini dibuat?',
          pilihan: [
            'Universitas Nusa Putra',
            'Universitas Nusa Bangsa',
            'Institut Sukabumi',
            'Politeknik Nusantara',
          ],
          jawabanBenar: 'Universitas Nusa Putra',
        ),
        Soal(
          id: 'fakultas-2',
          kategori: 'Fakultas',
          pertanyaan: 'Apa sebutan untuk program pendidikan setelah sarjana?',
          pilihan: ['Diploma', 'Pascasarjana', 'Sertifikasi', 'Kursus umum'],
          jawabanBenar: 'Pascasarjana',
        ),
        Soal(
          id: 'fakultas-3',
          kategori: 'Fakultas',
          pertanyaan:
              'Program studi yang berfokus pada pembuatan perangkat '
              'lunak adalah ...',
          pilihan: [
            'Sistem Informasi',
            'Ilmu Komunikasi',
            'Akuntansi',
            'Pendidikan',
          ],
          jawabanBenar: 'Sistem Informasi',
        ),
      ],
    ),
    KategoriKuis(
      id: 'fasilitas',
      nama: 'Fasilitas',
      deskripsi: 'Jelajahi ruang dan layanan di lingkungan kampus',
      ikon: Icons.account_balance_rounded,
      warna: Color(0xFF0369A1),
      pertanyaan: [
        Soal(
          id: 'fasilitas-1',
          kategori: 'Fasilitas',
          pertanyaan: 'Di mana mahasiswa dapat membaca dan meminjam buku?',
          pilihan: ['Kantin', 'Perpustakaan', 'Aula', 'Lapangan'],
          jawabanBenar: 'Perpustakaan',
        ),
        Soal(
          id: 'fasilitas-2',
          kategori: 'Fasilitas',
          pertanyaan:
              'Ruang yang biasanya digunakan untuk praktikum komputer '
              'disebut ...',
          pilihan: ['Laboratorium', 'Ruang makan', 'Sekretariat', 'Auditorium'],
          jawabanBenar: 'Laboratorium',
        ),
        Soal(
          id: 'fasilitas-3',
          kategori: 'Fasilitas',
          pertanyaan: 'Tempat mahasiswa membeli makanan di kampus adalah ...',
          pilihan: ['Perpustakaan', 'Kantin', 'Laboratorium', 'Ruang dosen'],
          jawabanBenar: 'Kantin',
        ),
      ],
    ),
    KategoriKuis(
      id: 'sejarah',
      nama: 'Sejarah',
      deskripsi: 'Cari tahu tentang kampus dan kota tempatnya berdiri',
      ikon: Icons.history_edu_rounded,
      warna: Color(0xFF15803D),
      pertanyaan: [
        Soal(
          id: 'sejarah-1',
          kategori: 'Sejarah',
          pertanyaan: 'Universitas Nusa Putra berada di kota ...',
          pilihan: ['Bogor', 'Sukabumi', 'Bandung', 'Cianjur'],
          jawabanBenar: 'Sukabumi',
        ),
        Soal(
          id: 'sejarah-2',
          kategori: 'Sejarah',
          pertanyaan:
              'Apa yang menjadi sumber informasi sejarah kampus yang '
              'paling dapat dipercaya?',
          pilihan: [
            'Arsip dan dokumen resmi',
            'Tebakan teman',
            'Cerita tanpa sumber',
            'Pesan anonim',
          ],
          jawabanBenar: 'Arsip dan dokumen resmi',
        ),
        Soal(
          id: 'sejarah-3',
          kategori: 'Sejarah',
          pertanyaan:
              'Hari jadi sebuah universitas biasanya diperingati '
              'setiap ...',
          pilihan: [
            'Hari pendiriannya',
            'Hari libur nasional',
            'Hari ujian akhir',
            'Hari penerimaan rapor',
          ],
          jawabanBenar: 'Hari pendiriannya',
        ),
      ],
    ),
  ];
}
