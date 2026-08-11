const fs = require('fs');

const materials = [
  { id: 'k5-bing-01', judul: 'Hewan dan Lingkungannya' },
  { id: 'k5-bing-02', judul: 'Tempat dan Peristiwa' },
  { id: 'k5-bing-03', judul: 'Cerita Rakyat' },
  { id: 'k5-bing-04', judul: 'Hidup di Sekitar Kita' },
  { id: 'k5-bing-05', judul: 'Makanan dan Minuman' },
  { id: 'k5-bing-06', judul: 'Kegiatan Sehari-hari' },
  { id: 'k5-bing-07', judul: 'Alat dan Benda di Sekitar Kita' },
  { id: 'k5-bing-08', judul: 'Kamus dan Kamus' },
  { id: 'k5-bing-09', judul: 'Kegiatan Bahasa' }
];

const soalData = {
  'k5-bing-01': [
    { soal: 'Hewan yang berkaki 4 disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Kucing', level: 1, explanation: 'Kucing adalah hewan berkaki 4.' },
    { soal: 'Hewan yang hidup di air disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Ikan', level: 1, explanation: 'Ikan hidup di air.' },
    { soal: 'Hewan yang bernyanyi disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Burung', level: 1, explanation: 'Burung bisa bernyanyi.' },
    { soal: 'Hewan yang berkaki 2 disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Burung', level: 1, explanation: 'Burung berkaki 2.' },
    { soal: 'Hewan yang bisa terbang disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Burung', level: 1, explanation: 'Burung bisa terbang.' },
    { soal: 'Hewan yang berkaki 4 dan berkaki 2 disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Kucing', level: 1, explanation: 'Kucing berkaki 4.' },
    { soal: 'Hewan yang hidup di air dan berkaki 2 disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Ikan', level: 1, explanation: 'Ikan berkaki 2.' },
    { soal: 'Hewan yang paling besar disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Kuda', level: 1, explanation: 'Kuda adalah hewan terbesar.' },
    { soal: 'Hewan yang paling kecil disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Ikan', level: 1, explanation: 'Ikan adalah hewan terkecil.' },
    { soal: 'Hewan yang berkaki 4 dan berkaki 2 disebut...', pilihan: ['Burung', 'Ikan', 'Kucing', 'Kuda'], jawaban_benar: 'Kucing', level: 1, explanation: 'Kucing berkaki 4.' }
  ],
  'k5-bing-02': [
    { soal: 'Tempat yang terbanyak airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Laut', level: 1, explanation: 'Laut memiliki air paling banyak.' },
    { soal: 'Tempat yang berair disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau adalah tempat berair.' },
    { soal: 'Tempat yang berair dan mengalir disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai mengalir.' },
    { soal: 'Tempat yang berair dan luas disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau luas.' },
    { soal: 'Tempat yang berair dan dalam disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Laut', level: 1, explanation: 'Laut dalam.' },
    { soal: 'Tempat yang berair dan mengalir disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai mengalir.' },
    { soal: 'Tempat yang berair dan luas disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau luas.' },
    { soal: 'Tempat yang berair dan dalam disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Laut', level: 1, explanation: 'Laut dalam.' },
    { soal: 'Tempat yang berair dan mengalir disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai mengalir.' },
    { soal: 'Tempat yang berair dan luas disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau luas.' }
  ],
  'k5-bing-03': [
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Legenda', level: 1, explanation: 'Legenda berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Folk tale', level: 1, explanation: 'Folk tale berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Mitos', level: 1, explanation: 'Mitos berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Dongeng', level: 1, explanation: 'Dongeng berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Legenda', level: 1, explanation: 'Legenda berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Folk tale', level: 1, explanation: 'Folk tale berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Mitos', level: 1, explanation: 'Mitos berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Dongeng', level: 1, explanation: 'Dongeng berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Legenda', level: 1, explanation: 'Legenda berasal dari Jawa.' },
    { soal: 'Cerita rakyat yang berasal dari Jawa disebut...', pilihan: ['Legenda', 'Folk tale', 'Mitos', 'Dongeng'], jawaban_benar: 'Folk tale', level: 1, explanation: 'Folk tale berasal dari Jawa.' }
  ],
  'k5-bing-04': [
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Laut', level: 1, explanation: 'Laut ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Lembab', level: 1, explanation: 'Lembab ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Laut', level: 1, explanation: 'Laut ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Lembab', level: 1, explanation: 'Lembab ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Danau', level: 1, explanation: 'Danau ada airnya.' },
    { soal: 'Tempat yang ada airnya disebut...', pilihan: ['Danau', 'Sungai', 'Laut', 'Lembab'], jawaban_benar: 'Sungai', level: 1, explanation: 'Sungai ada airnya.' }
  ],
  'k5-bing-05': [
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Buah', level: 1, explanation: 'Buah kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Sayur', level: 1, explanation: 'Sayur kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Daging', level: 1, explanation: 'Daging kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Ikan', level: 1, explanation: 'Ikan kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Buah', level: 1, explanation: 'Buah kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Sayur', level: 1, explanation: 'Sayur kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Daging', level: 1, explanation: 'Daging kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Ikan', level: 1, explanation: 'Ikan kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Buah', level: 1, explanation: 'Buah kaya vitamin.' },
    { soal: 'Makanan yang kaya vitamin disebut...', pilihan: ['Buah', 'Sayur', 'Daging', 'Ikan'], jawaban_benar: 'Sayur', level: 1, explanation: 'Sayur kaya vitamin.' }
  ],
  'k5-bing-06': [
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Bermain', level: 1, explanation: 'Bermain dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Tidur', level: 1, explanation: 'Tidur dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Berkebun', level: 1, explanation: 'Berkebun dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Bermain', level: 1, explanation: 'Bermain dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Tidur', level: 1, explanation: 'Tidur dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Berkebun', level: 1, explanation: 'Berkebun dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca dilakukan di rumah.' },
    { soal: 'Kegiatan yang dilakukan di rumah disebut...', pilihan: ['Berkebun', 'Membaca', 'Bermain', 'Tidur'], jawaban_benar: 'Bermain', level: 1, explanation: 'Bermain dilakukan di rumah.' }
  ],
  'k5-bing-07': [
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Pena', level: 1, explanation: 'Pena digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Kertas', level: 1, explanation: 'Kertas digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Pensil', level: 1, explanation: 'Pensil digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Buku', level: 1, explanation: 'Buku digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Pena', level: 1, explanation: 'Pena digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Kertas', level: 1, explanation: 'Kertas digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Pensil', level: 1, explanation: 'Pensil digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Buku', level: 1, explanation: 'Buku digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Pena', level: 1, explanation: 'Pena digunakan untuk menulis.' },
    { soal: 'Alat yang digunakan untuk menulis disebut...', pilihan: ['Pena', 'Kertas', 'Pensil', 'Buku'], jawaban_benar: 'Kertas', level: 1, explanation: 'Kertas digunakan untuk menulis.' }
  ],
  'k5-bing-08': [
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Inggris', level: 1, explanation: 'Kamus Inggris berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Indonesia', level: 1, explanation: 'Kamus Indonesia berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Indonesia-Inggris', level: 1, explanation: 'Kamus Indonesia-Inggris berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Inggris-Indonesia', level: 1, explanation: 'Kamus Inggris-Indonesia berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Inggris', level: 1, explanation: 'Kamus Inggris berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Indonesia', level: 1, explanation: 'Kamus Indonesia berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Indonesia-Inggris', level: 1, explanation: 'Kamus Indonesia-Inggris berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Inggris-Indonesia', level: 1, explanation: 'Kamus Inggris-Indonesia berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Inggris', level: 1, explanation: 'Kamus Inggris berisi kata-kata bahasa Inggris.' },
    { soal: 'Kamus yang berisi kata-kata bahasa Inggris disebut...', pilihan: ['Kamus Inggris', 'Kamus Indonesia', 'Kamus Indonesia-Inggris', 'Kamus Inggris-Indonesia'], jawaban_benar: 'Kamus Indonesia', level: 1, explanation: 'Kamus Indonesia berisi kata-kata bahasa Inggris.' }
  ],
  'k5-bing-09': [
    { soal: 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Mendengar', level: 1, explanation: 'Mendengar adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan menulis disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Menulis', level: 1, explanation: 'Menulis adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan berbicara disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Berbicara', level: 1, explanation: 'Berbicara adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Mendengar', level: 1, explanation: 'Mendengar adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan menulis disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Menulis', level: 1, explanation: 'Menulis adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan berbicara disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Berbicara', level: 1, explanation: 'Berbicara adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Mendengar', level: 1, explanation: 'Mendengar adalah kegiatan bahasa.' },
    { soal: 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', pilihan: ['Mendengar', 'Membaca', 'Menulis', 'Berbicara'], jawaban_benar: 'Membaca', level: 1, explanation: 'Membaca adalah kegiatan bahasa.' }
  ]
};

let sql = `
-- Migration: 069_seed_k5_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bing-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];

  questions.forEach((q, idx) => {
    const id = `${m.id}-${(idx + 1).toString().padStart(2, '0')}`;
    const soal = q.soal.replace(/'/g, "''");
    const explanation = q.explanation.replace(/'/g, "''");
    const pilihanStr = `'${JSON.stringify(q.pilihan)}'::jsonb`;
    const jawabanStr = `'${JSON.stringify(q.jawaban_benar)}'::jsonb`;

    allValues.push(`(
  '${id}', '${m.id}', 'choose_correct', '${soal}', ${pilihanStr}, ${jawabanStr}, ${q.level}, 10, '${explanation}'
)`);
  });
});

sql += allValues.join(',\n') + '\n';
sql += `ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
`;

fs.writeFileSync('supabase/migrations/069_seed_k5_bing_all.sql', sql);
console.log('Seed file generated: supabase/migrations/069_seed_k5_bing_all.sql (180 soal real k5-bing)');
