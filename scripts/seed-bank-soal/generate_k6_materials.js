const fs = require('fs');

let sql = `
-- Migration: 080_materials_k6.sql
-- Description: Seed subjects and materials for Kelas 6

INSERT INTO public.subjects (id, slug, nama, icon, kelas, urutan)
VALUES
  ('k6-mtk', 'mtk', 'Matematika', '🔢', 6, 1),
  ('k6-bind', 'bind', 'Bahasa Indonesia', '📖', 6, 2),
  ('k6-ipas', 'ipas', 'IPAS', '🔬', 6, 3),
  ('k6-bing', 'bing', 'Bahasa Inggris', '🇬🇧', 6, 4)
ON CONFLICT (id) DO UPDATE SET
  nama = EXCLUDED.nama,
  icon = EXCLUDED.icon,
  kelas = EXCLUDED.kelas,
  urutan = EXCLUDED.urutan;

INSERT INTO public.materials (id, kelas, subject_id, judul, bab, url_materi, urutan)
VALUES
  -- Matematika
  ('k6-mtk-01', 6, 'k6-mtk', 'Bilangan Bulat Negatif', 'Bab 1', '/buku/kelas6/matematika/k6-mtk-01.html', 1),
  ('k6-mtk-02', 6, 'k6-mtk', 'Operasi Hitung Campuran', 'Bab 2', '/buku/kelas6/matematika/k6-mtk-02.html', 2),
  ('k6-mtk-03', 6, 'k6-mtk', 'Unsur-unsur Lingkaran', 'Bab 3', '/buku/kelas6/matematika/k6-mtk-03.html', 3),
  ('k6-mtk-04', 6, 'k6-mtk', 'Luas dan Keliling Lingkaran', 'Bab 4', '/buku/kelas6/matematika/k6-mtk-04.html', 4),
  ('k6-mtk-05', 6, 'k6-mtk', 'Bangun Ruang Prisma dan Tabung', 'Bab 5', '/buku/kelas6/matematika/k6-mtk-05.html', 5),
  ('k6-mtk-06', 6, 'k6-mtk', 'Bangun Ruang Limas, Kerucut, Bola', 'Bab 6', '/buku/kelas6/matematika/k6-mtk-06.html', 6),
  ('k6-mtk-07', 6, 'k6-mtk', 'Luas Permukaan Bangun Ruang', 'Bab 7', '/buku/kelas6/matematika/k6-mtk-07.html', 7),
  ('k6-mtk-08', 6, 'k6-mtk', 'Volume Bangun Ruang', 'Bab 8', '/buku/kelas6/matematika/k6-mtk-08.html', 8),
  ('k6-mtk-09', 6, 'k6-mtk', 'Statistika (Mean, Median, Modus)', 'Bab 9', '/buku/kelas6/matematika/k6-mtk-09.html', 9),

  -- Bahasa Indonesia
  ('k6-bind-01', 6, 'k6-bind', 'Teks Laporan Hasil Pengamatan', 'Bab 1', '/buku/kelas6/bahasa-indonesia/k6-bind-01.html', 1),
  ('k6-bind-02', 6, 'k6-bind', 'Teks Eksplanasi', 'Bab 2', '/buku/kelas6/bahasa-indonesia/k6-bind-02.html', 2),
  ('k6-bind-03', 6, 'k6-bind', 'Teks Pidato', 'Bab 3', '/buku/kelas6/bahasa-indonesia/k6-bind-03.html', 3),
  ('k6-bind-04', 6, 'k6-bind', 'Teks Formulir dan Daftar Riwayat Hidup', 'Bab 4', '/buku/kelas6/bahasa-indonesia/k6-bind-04.html', 4),
  ('k6-bind-05', 6, 'k6-bind', 'Teks Cerita (Fiksi)', 'Bab 5', '/buku/kelas6/bahasa-indonesia/k6-bind-05.html', 5),
  ('k6-bind-06', 6, 'k6-bind', 'Surat Undangan', 'Bab 6', '/buku/kelas6/bahasa-indonesia/k6-bind-06.html', 6),
  ('k6-bind-07', 6, 'k6-bind', 'Unsur Intrinsik Cerita', 'Bab 7', '/buku/kelas6/bahasa-indonesia/k6-bind-07.html', 7),
  ('k6-bind-08', 6, 'k6-bind', 'Kata Baku dan Tidak Baku', 'Bab 8', '/buku/kelas6/bahasa-indonesia/k6-bind-08.html', 8),

  -- IPAS
  ('k6-ipas-01', 6, 'k6-ipas', 'Bagaimana Tubuh Kita Bergerak', 'Bab 1', '/buku/kelas6/ipas/k6-ipas-01.html', 1),
  ('k6-ipas-02', 6, 'k6-ipas', 'Cerita Tentang Indonesia Kita', 'Bab 2', '/buku/kelas6/ipas/k6-ipas-02.html', 2),
  ('k6-ipas-03', 6, 'k6-ipas', 'Pelesir Keliling Dunia', 'Bab 3', '/buku/kelas6/ipas/k6-ipas-03.html', 3),
  ('k6-ipas-04', 6, 'k6-ipas', 'Indonesia dan Masyarakat Dunia', 'Bab 4', '/buku/kelas6/ipas/k6-ipas-04.html', 4),
  ('k6-ipas-05', 6, 'k6-ipas', 'Menjelajahi Bumi dan Antariksa', 'Bab 5', '/buku/kelas6/ipas/k6-ipas-05.html', 5),
  ('k6-ipas-06', 6, 'k6-ipas', 'Gawat! Benarkah Energi di Bumi akan Habis?', 'Bab 6', '/buku/kelas6/ipas/k6-ipas-06.html', 6),
  ('k6-ipas-07', 6, 'k6-ipas', 'Bumi Kita Makin Mengancam', 'Bab 7', '/buku/kelas6/ipas/k6-ipas-07.html', 7),
  ('k6-ipas-08', 6, 'k6-ipas', 'Proyek Akhir IPAS', 'Bab 8', '/buku/kelas6/ipas/k6-ipas-08.html', 8),

  -- Bahasa Inggris
  ('k6-bing-01', 6, 'k6-bing', 'Arah dan Lokasi', 'Unit 1', '/buku/kelas6/bahasa-inggris/k6-bing-01.html', 1),
  ('k6-bing-02', 6, 'k6-bing', 'Aktivitas Hari Libur', 'Unit 2', '/buku/kelas6/bahasa-inggris/k6-bing-02.html', 2),
  ('k6-bing-03', 6, 'k6-bing', 'Transportasi', 'Unit 3', '/buku/kelas6/bahasa-inggris/k6-bing-03.html', 3),
  ('k6-bing-04', 6, 'k6-bing', 'Meminta Bantuan', 'Unit 4', '/buku/kelas6/bahasa-inggris/k6-bing-04.html', 4),
  ('k6-bing-05', 6, 'k6-bing', 'Pekerjaan', 'Unit 5', '/buku/kelas6/bahasa-inggris/k6-bing-05.html', 5),
  ('k6-bing-06', 6, 'k6-bing', 'Hobi', 'Unit 6', '/buku/kelas6/bahasa-inggris/k6-bing-06.html', 6),
  ('k6-bing-07', 6, 'k6-bing', 'Masa Lampau (Past Tense)', 'Unit 7', '/buku/kelas6/bahasa-inggris/k6-bing-07.html', 7),
  ('k6-bing-08', 6, 'k6-bing', 'Bagian Tubuh', 'Unit 8', '/buku/kelas6/bahasa-inggris/k6-bing-08.html', 8)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  bab = EXCLUDED.bab,
  url_materi = EXCLUDED.url_materi,
  urutan = EXCLUDED.urutan;
`;

fs.writeFileSync('supabase/migrations/080_materials_k6.sql', sql);
console.log('Generated: supabase/migrations/080_materials_k6.sql');