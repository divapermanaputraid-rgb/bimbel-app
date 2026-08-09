
-- Migration: 046_seed_k2_mtk_batch_1.sql
-- Description: Seed 20 soal per materi untuk k2-mtk-02 sampai 05 (Total 80 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k2-mtk-02-01', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 1 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 1 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-02', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 2 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 2 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-03', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 3 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 3 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-04', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 4 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 4 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-05', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 5 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 5 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-06', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 6 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 6 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-07', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 7 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 7 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-08', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 8 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 8 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-09', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 9 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 9 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-10', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Mudah 10 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 10 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-11', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 1 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 1 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-12', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 2 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 2 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-13', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 3 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 3 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-14', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 4 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 4 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-15', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 5 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 5 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-16', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 6 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 6 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-17', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sedang 7 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 7 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-18', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sukar 1 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 1 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-19', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sukar 2 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 2 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-02-20', 'k2-mtk-02', 'choose_correct', '[Penjumlahan Bersusun] Soal Sukar 3 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 3 materi Penjumlahan Bersusun.'
),
(
  'k2-mtk-03-01', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 1 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 1 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-02', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 2 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 2 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-03', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 3 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 3 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-04', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 4 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 4 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-05', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 5 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 5 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-06', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 6 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 6 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-07', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 7 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 7 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-08', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 8 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 8 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-09', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 9 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 9 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-10', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Mudah 10 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 10 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-11', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 1 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 1 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-12', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 2 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 2 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-13', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 3 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 3 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-14', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 4 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 4 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-15', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 5 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 5 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-16', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 6 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 6 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-17', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sedang 7 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 7 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-18', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sukar 1 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 1 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-19', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sukar 2 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 2 materi Pengurangan Dasar.'
),
(
  'k2-mtk-03-20', 'k2-mtk-03', 'choose_correct', '[Pengurangan Dasar] Soal Sukar 3 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 3 materi Pengurangan Dasar.'
),
(
  'k2-mtk-04-01', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 1 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 1 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-02', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 2 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 2 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-03', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 3 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 3 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-04', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 4 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 4 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-05', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 5 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 5 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-06', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 6 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 6 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-07', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 7 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 7 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-08', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 8 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 8 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-09', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 9 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 9 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-10', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Mudah 10 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 10 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-11', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 1 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 1 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-12', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 2 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 2 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-13', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 3 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 3 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-14', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 4 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 4 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-15', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 5 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 5 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-16', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 6 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 6 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-17', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sedang 7 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 7 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-18', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sukar 1 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 1 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-19', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sukar 2 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 2 materi Pengukuran Panjang.'
),
(
  'k2-mtk-04-20', 'k2-mtk-04', 'choose_correct', '[Pengukuran Panjang] Soal Sukar 3 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 3 materi Pengukuran Panjang.'
),
(
  'k2-mtk-05-01', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 1 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 1 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-02', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 2 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 2 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-03', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 3 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 3 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-04', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 4 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 4 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-05', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 5 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 5 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-06', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 6 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 6 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-07', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 7 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 7 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-08', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 8 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 8 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-09', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 9 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 9 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-10', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Mudah 10 - Apa jawabannya?', '["A","B","C","D"]'::jsonb, '"A"'::jsonb, 1, 10, 'Penjelasan untuk soal mudah nomor 10 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-11', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 1 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 1 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-12', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 2 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 2 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-13', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 3 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 3 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-14', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 4 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 4 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-15', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 5 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 5 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-16', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 6 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 6 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-17', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sedang 7 - Hitunglah dengan teliti.', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Penjelasan untuk soal sedang nomor 7 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-18', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sukar 1 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 1 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-19', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sukar 2 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 2 materi Mengenal Waktu (Jam).'
),
(
  'k2-mtk-05-20', 'k2-mtk-05', 'choose_correct', '[Mengenal Waktu (Jam)] Soal Sukar 3 - Analisis masalah berikut.', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 3, 10, 'Penjelasan untuk soal sukar nomor 3 materi Mengenal Waktu (Jam).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
