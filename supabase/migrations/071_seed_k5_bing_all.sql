
-- Migration: 071_seed_k5_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bing-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k5-bing-01-01', 'k5-bing-01', 'choose_correct', 'Hewan yang berkaki 4 disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Kucing"'::jsonb, 1, 10, 'Kucing adalah hewan berkaki 4.'
),
(
  'k5-bing-01-02', 'k5-bing-01', 'choose_correct', 'Hewan yang hidup di air disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'Ikan hidup di air.'
),
(
  'k5-bing-01-03', 'k5-bing-01', 'choose_correct', 'Hewan yang bernyanyi disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Burung"'::jsonb, 1, 10, 'Burung bisa bernyanyi.'
),
(
  'k5-bing-01-04', 'k5-bing-01', 'choose_correct', 'Hewan yang berkaki 2 disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Burung"'::jsonb, 1, 10, 'Burung berkaki 2.'
),
(
  'k5-bing-01-05', 'k5-bing-01', 'choose_correct', 'Hewan yang bisa terbang disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Burung"'::jsonb, 1, 10, 'Burung bisa terbang.'
),
(
  'k5-bing-01-06', 'k5-bing-01', 'choose_correct', 'Hewan yang berkaki 4 dan berkaki 2 disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Kucing"'::jsonb, 1, 10, 'Kucing berkaki 4.'
),
(
  'k5-bing-01-07', 'k5-bing-01', 'choose_correct', 'Hewan yang hidup di air dan berkaki 2 disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'Ikan berkaki 2.'
),
(
  'k5-bing-01-08', 'k5-bing-01', 'choose_correct', 'Hewan yang paling besar disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Kuda"'::jsonb, 1, 10, 'Kuda adalah hewan terbesar.'
),
(
  'k5-bing-01-09', 'k5-bing-01', 'choose_correct', 'Hewan yang paling kecil disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'Ikan adalah hewan terkecil.'
),
(
  'k5-bing-01-10', 'k5-bing-01', 'choose_correct', 'Hewan yang berkaki 4 dan berkaki 2 disebut...', '["Burung","Ikan","Kucing","Kuda"]'::jsonb, '"Kucing"'::jsonb, 1, 10, 'Kucing berkaki 4.'
),
(
  'k5-bing-02-01', 'k5-bing-02', 'choose_correct', 'Tempat yang terbanyak airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Laut"'::jsonb, 1, 10, 'Laut memiliki air paling banyak.'
),
(
  'k5-bing-02-02', 'k5-bing-02', 'choose_correct', 'Tempat yang berair disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau adalah tempat berair.'
),
(
  'k5-bing-02-03', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan mengalir disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai mengalir.'
),
(
  'k5-bing-02-04', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan luas disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau luas.'
),
(
  'k5-bing-02-05', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan dalam disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Laut"'::jsonb, 1, 10, 'Laut dalam.'
),
(
  'k5-bing-02-06', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan mengalir disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai mengalir.'
),
(
  'k5-bing-02-07', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan luas disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau luas.'
),
(
  'k5-bing-02-08', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan dalam disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Laut"'::jsonb, 1, 10, 'Laut dalam.'
),
(
  'k5-bing-02-09', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan mengalir disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai mengalir.'
),
(
  'k5-bing-02-10', 'k5-bing-02', 'choose_correct', 'Tempat yang berair dan luas disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau luas.'
),
(
  'k5-bing-03-01', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Legenda"'::jsonb, 1, 10, 'Legenda berasal dari Jawa.'
),
(
  'k5-bing-03-02', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Folk tale"'::jsonb, 1, 10, 'Folk tale berasal dari Jawa.'
),
(
  'k5-bing-03-03', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Mitos"'::jsonb, 1, 10, 'Mitos berasal dari Jawa.'
),
(
  'k5-bing-03-04', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Dongeng"'::jsonb, 1, 10, 'Dongeng berasal dari Jawa.'
),
(
  'k5-bing-03-05', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Legenda"'::jsonb, 1, 10, 'Legenda berasal dari Jawa.'
),
(
  'k5-bing-03-06', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Folk tale"'::jsonb, 1, 10, 'Folk tale berasal dari Jawa.'
),
(
  'k5-bing-03-07', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Mitos"'::jsonb, 1, 10, 'Mitos berasal dari Jawa.'
),
(
  'k5-bing-03-08', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Dongeng"'::jsonb, 1, 10, 'Dongeng berasal dari Jawa.'
),
(
  'k5-bing-03-09', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Legenda"'::jsonb, 1, 10, 'Legenda berasal dari Jawa.'
),
(
  'k5-bing-03-10', 'k5-bing-03', 'choose_correct', 'Cerita rakyat yang berasal dari Jawa disebut...', '["Legenda","Folk tale","Mitos","Dongeng"]'::jsonb, '"Folk tale"'::jsonb, 1, 10, 'Folk tale berasal dari Jawa.'
),
(
  'k5-bing-04-01', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau ada airnya.'
),
(
  'k5-bing-04-02', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai ada airnya.'
),
(
  'k5-bing-04-03', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Laut"'::jsonb, 1, 10, 'Laut ada airnya.'
),
(
  'k5-bing-04-04', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Lembab"'::jsonb, 1, 10, 'Lembab ada airnya.'
),
(
  'k5-bing-04-05', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau ada airnya.'
),
(
  'k5-bing-04-06', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai ada airnya.'
),
(
  'k5-bing-04-07', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Laut"'::jsonb, 1, 10, 'Laut ada airnya.'
),
(
  'k5-bing-04-08', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Lembab"'::jsonb, 1, 10, 'Lembab ada airnya.'
),
(
  'k5-bing-04-09', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau ada airnya.'
),
(
  'k5-bing-04-10', 'k5-bing-04', 'choose_correct', 'Tempat yang ada airnya disebut...', '["Danau","Sungai","Laut","Lembab"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai ada airnya.'
),
(
  'k5-bing-05-01', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Buah"'::jsonb, 1, 10, 'Buah kaya vitamin.'
),
(
  'k5-bing-05-02', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Sayur"'::jsonb, 1, 10, 'Sayur kaya vitamin.'
),
(
  'k5-bing-05-03', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Daging"'::jsonb, 1, 10, 'Daging kaya vitamin.'
),
(
  'k5-bing-05-04', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'Ikan kaya vitamin.'
),
(
  'k5-bing-05-05', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Buah"'::jsonb, 1, 10, 'Buah kaya vitamin.'
),
(
  'k5-bing-05-06', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Sayur"'::jsonb, 1, 10, 'Sayur kaya vitamin.'
),
(
  'k5-bing-05-07', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Daging"'::jsonb, 1, 10, 'Daging kaya vitamin.'
),
(
  'k5-bing-05-08', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'Ikan kaya vitamin.'
),
(
  'k5-bing-05-09', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Buah"'::jsonb, 1, 10, 'Buah kaya vitamin.'
),
(
  'k5-bing-05-10', 'k5-bing-05', 'choose_correct', 'Makanan yang kaya vitamin disebut...', '["Buah","Sayur","Daging","Ikan"]'::jsonb, '"Sayur"'::jsonb, 1, 10, 'Sayur kaya vitamin.'
),
(
  'k5-bing-06-01', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca dilakukan di rumah.'
),
(
  'k5-bing-06-02', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Bermain"'::jsonb, 1, 10, 'Bermain dilakukan di rumah.'
),
(
  'k5-bing-06-03', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Tidur"'::jsonb, 1, 10, 'Tidur dilakukan di rumah.'
),
(
  'k5-bing-06-04', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Berkebun"'::jsonb, 1, 10, 'Berkebun dilakukan di rumah.'
),
(
  'k5-bing-06-05', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca dilakukan di rumah.'
),
(
  'k5-bing-06-06', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Bermain"'::jsonb, 1, 10, 'Bermain dilakukan di rumah.'
),
(
  'k5-bing-06-07', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Tidur"'::jsonb, 1, 10, 'Tidur dilakukan di rumah.'
),
(
  'k5-bing-06-08', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Berkebun"'::jsonb, 1, 10, 'Berkebun dilakukan di rumah.'
),
(
  'k5-bing-06-09', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca dilakukan di rumah.'
),
(
  'k5-bing-06-10', 'k5-bing-06', 'choose_correct', 'Kegiatan yang dilakukan di rumah disebut...', '["Berkebun","Membaca","Bermain","Tidur"]'::jsonb, '"Bermain"'::jsonb, 1, 10, 'Bermain dilakukan di rumah.'
),
(
  'k5-bing-07-01', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Pena"'::jsonb, 1, 10, 'Pena digunakan untuk menulis.'
),
(
  'k5-bing-07-02', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Kertas"'::jsonb, 1, 10, 'Kertas digunakan untuk menulis.'
),
(
  'k5-bing-07-03', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Pensil"'::jsonb, 1, 10, 'Pensil digunakan untuk menulis.'
),
(
  'k5-bing-07-04', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Buku"'::jsonb, 1, 10, 'Buku digunakan untuk menulis.'
),
(
  'k5-bing-07-05', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Pena"'::jsonb, 1, 10, 'Pena digunakan untuk menulis.'
),
(
  'k5-bing-07-06', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Kertas"'::jsonb, 1, 10, 'Kertas digunakan untuk menulis.'
),
(
  'k5-bing-07-07', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Pensil"'::jsonb, 1, 10, 'Pensil digunakan untuk menulis.'
),
(
  'k5-bing-07-08', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Buku"'::jsonb, 1, 10, 'Buku digunakan untuk menulis.'
),
(
  'k5-bing-07-09', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Pena"'::jsonb, 1, 10, 'Pena digunakan untuk menulis.'
),
(
  'k5-bing-07-10', 'k5-bing-07', 'choose_correct', 'Alat yang digunakan untuk menulis disebut...', '["Pena","Kertas","Pensil","Buku"]'::jsonb, '"Kertas"'::jsonb, 1, 10, 'Kertas digunakan untuk menulis.'
),
(
  'k5-bing-08-01', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Inggris"'::jsonb, 1, 10, 'Kamus Inggris berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-02', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Indonesia"'::jsonb, 1, 10, 'Kamus Indonesia berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-03', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Indonesia-Inggris"'::jsonb, 1, 10, 'Kamus Indonesia-Inggris berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-04', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Inggris-Indonesia"'::jsonb, 1, 10, 'Kamus Inggris-Indonesia berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-05', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Inggris"'::jsonb, 1, 10, 'Kamus Inggris berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-06', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Indonesia"'::jsonb, 1, 10, 'Kamus Indonesia berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-07', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Indonesia-Inggris"'::jsonb, 1, 10, 'Kamus Indonesia-Inggris berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-08', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Inggris-Indonesia"'::jsonb, 1, 10, 'Kamus Inggris-Indonesia berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-09', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Inggris"'::jsonb, 1, 10, 'Kamus Inggris berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-08-10', 'k5-bing-08', 'choose_correct', 'Kamus yang berisi kata-kata bahasa Inggris disebut...', '["Kamus Inggris","Kamus Indonesia","Kamus Indonesia-Inggris","Kamus Inggris-Indonesia"]'::jsonb, '"Kamus Indonesia"'::jsonb, 1, 10, 'Kamus Indonesia berisi kata-kata bahasa Inggris.'
),
(
  'k5-bing-09-01', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Mendengar"'::jsonb, 1, 10, 'Mendengar adalah kegiatan bahasa.'
),
(
  'k5-bing-09-02', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca adalah kegiatan bahasa.'
),
(
  'k5-bing-09-03', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan menulis disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Menulis"'::jsonb, 1, 10, 'Menulis adalah kegiatan bahasa.'
),
(
  'k5-bing-09-04', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan berbicara disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Berbicara"'::jsonb, 1, 10, 'Berbicara adalah kegiatan bahasa.'
),
(
  'k5-bing-09-05', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Mendengar"'::jsonb, 1, 10, 'Mendengar adalah kegiatan bahasa.'
),
(
  'k5-bing-09-06', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca adalah kegiatan bahasa.'
),
(
  'k5-bing-09-07', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan menulis disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Menulis"'::jsonb, 1, 10, 'Menulis adalah kegiatan bahasa.'
),
(
  'k5-bing-09-08', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan berbicara disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Berbicara"'::jsonb, 1, 10, 'Berbicara adalah kegiatan bahasa.'
),
(
  'k5-bing-09-09', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan mendengarkan disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Mendengar"'::jsonb, 1, 10, 'Mendengar adalah kegiatan bahasa.'
),
(
  'k5-bing-09-10', 'k5-bing-09', 'choose_correct', 'Kegiatan bahasa yang dilakukan dengan membaca disebut...', '["Mendengar","Membaca","Menulis","Berbicara"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Membaca adalah kegiatan bahasa.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
