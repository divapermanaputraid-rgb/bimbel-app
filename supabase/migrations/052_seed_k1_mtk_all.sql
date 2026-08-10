
-- Migration: 052_seed_k1_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-mtk-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k1-mtk-01-01', 'k1-mtk-01', 'choose_correct', 'Berapa banyak mata yang kamu punya?', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Manusia memiliki 2 mata.'
),
(
  'k1-mtk-01-02', 'k1-mtk-01', 'choose_correct', 'Angka setelah 2 adalah...', '["1","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Urutannya adalah 1, 2, 3.'
),
(
  'k1-mtk-01-03', 'k1-mtk-01', 'choose_correct', 'Ada berapa jari di satu tanganmu?', '["2","3","4","5"]'::jsonb, '"5"'::jsonb, 1, 10, 'Satu tangan memiliki 5 jari.'
),
(
  'k1-mtk-01-04', 'k1-mtk-01', 'choose_correct', 'Gambar: 🍎 🍎. Ada berapa apel?', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Dihitung: satu, dua.'
),
(
  'k1-mtk-01-05', 'k1-mtk-01', 'choose_correct', 'Angka sebelum 4 adalah...', '["2","3","5","1"]'::jsonb, '"3"'::jsonb, 1, 10, 'Sebelum angka empat adalah tiga (3).'
),
(
  'k1-mtk-01-06', 'k1-mtk-01', 'choose_correct', 'Manakah lambang bilangan "Lima"?', '["3","4","5","2"]'::jsonb, '"5"'::jsonb, 1, 10, 'Lambang bilangan lima ditulis 5.'
),
(
  'k1-mtk-01-07', 'k1-mtk-01', 'choose_correct', 'Berapa hidung yang kamu punya?', '["1","2","3","4"]'::jsonb, '"1"'::jsonb, 1, 10, 'Setiap orang memiliki 1 hidung.'
),
(
  'k1-mtk-01-08', 'k1-mtk-01', 'choose_correct', 'Gambar: 🐱 🐱 🐱. Berapa jumlah kucing?', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 1, 10, 'Ada tiga kucing.'
),
(
  'k1-mtk-01-09', 'k1-mtk-01', 'choose_correct', 'Bilangan 4 dibaca...', '["Dua","Tiga","Empat","Lima"]'::jsonb, '"Empat"'::jsonb, 1, 10, 'Angka 4 dibaca Empat.'
),
(
  'k1-mtk-01-10', 'k1-mtk-01', 'choose_correct', 'Hitung jarimu: 1, 2, 3, 4, ...', '["5","6","7","8"]'::jsonb, '"5"'::jsonb, 1, 10, 'Setelah 4 adalah 5.'
),
(
  'k1-mtk-01-11', 'k1-mtk-01', 'choose_correct', 'Lengkapi urutan bilangan ini: 1, 2, ___, 4, 5.', '["1","2","3","5"]'::jsonb, '"3"'::jsonb, 2, 10, 'Antara 2 dan 4 adalah angka 3.'
),
(
  'k1-mtk-01-12', 'k1-mtk-01', 'choose_correct', 'Budi punya 2 pensil. Ani punya 3 pensil. Pensil siapa yang lebih banyak?', '["Budi","Ani","Sama banyak","Tidak tahu"]'::jsonb, '"Ani"'::jsonb, 2, 10, 'Tiga (3) lebih banyak dari Dua (2).'
),
(
  'k1-mtk-01-13', 'k1-mtk-01', 'choose_correct', 'Manakah kelompok benda yang jumlahnya 4?', '["⚽ ⚽","⚽ ⚽ ⚽","⚽ ⚽ ⚽ ⚽","⚽ ⚽ ⚽ ⚽ ⚽"]'::jsonb, '"⚽ ⚽ ⚽ ⚽"'::jsonb, 2, 10, 'Pilihan C memiliki tepat 4 bola.'
),
(
  'k1-mtk-01-14', 'k1-mtk-01', 'choose_correct', 'Aku adalah bilangan setelah 3 dan sebelum 5. Bilangan berapakah aku?', '["2","4","1","5"]'::jsonb, '"4"'::jsonb, 2, 10, 'Bilangan di antara 3 dan 5 adalah 4.'
),
(
  'k1-mtk-01-15', 'k1-mtk-01', 'choose_correct', 'Jika kamu memiliki 5 permen, dan memakan 1 permen, berapa sisanya?', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 2, 10, 'Lima dikurangi satu sisa empat.'
),
(
  'k1-mtk-01-16', 'k1-mtk-01', 'choose_correct', 'Ibu membeli 3 telur, lalu membeli 2 telur lagi. Apakah telur ibu lebih dari 4?', '["Ya","Tidak","Sama dengan 4","Lebih kecil dari 4"]'::jsonb, '"Ya"'::jsonb, 2, 10, '3 + 2 = 5. Lima lebih dari empat.'
),
(
  'k1-mtk-01-17', 'k1-mtk-01', 'choose_correct', 'Kata "Tiga" ditulis dengan angka...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 2, 10, 'Tiga dilambangkan dengan angka 3.'
),
(
  'k1-mtk-01-18', 'k1-mtk-01', 'choose_correct', 'Siti menyusun balok: merah, biru, merah, biru. Balok kelima berwarna...', '["Merah","Biru","Kuning","Hijau"]'::jsonb, '"Merah"'::jsonb, 3, 10, 'Polanya bergantian: merah, biru. Jadi urutan ke-1 merah, ke-2 biru, ke-3 merah, ke-4 biru, ke-5 merah.'
),
(
  'k1-mtk-01-19', 'k1-mtk-01', 'choose_correct', 'Dua orang temanmu masing-masing memiliki 2 tangan. Berapa jumlah semua tangan mereka berdua?', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 3, 10, 'Satu orang punya 2 tangan. Dua orang punya 2 + 2 = 4 tangan.'
),
(
  'k1-mtk-01-20', 'k1-mtk-01', 'choose_correct', 'Di keranjang ada 5 buah. Ada apel dan jeruk. Jika apelnya ada 2, berapa banyak jeruknya?', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 3, 10, 'Total 5. Jika apel 2, maka jeruk 5 - 2 = 3.'
),
(
  'k1-mtk-02-01', 'k1-mtk-02', 'choose_correct', 'Setelah angka 5 adalah...', '["4","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, 'Satu tingkat setelah lima adalah enam.'
),
(
  'k1-mtk-02-02', 'k1-mtk-02', 'choose_correct', 'Lambang bilangan "Sepuluh" adalah...', '["10","9","8","7"]'::jsonb, '"10"'::jsonb, 1, 10, 'Sepuluh ditulis dengan angka 10.'
),
(
  'k1-mtk-02-03', 'k1-mtk-02', 'choose_correct', 'Berapa banyak kaki yang dimiliki laba-laba?', '["4","6","8","10"]'::jsonb, '"8"'::jsonb, 1, 10, 'Laba-laba memiliki 8 kaki.'
),
(
  'k1-mtk-02-04', 'k1-mtk-02', 'choose_correct', 'Urutan bilangan: 6, 7, 8, ___, 10.', '["7","8","9","11"]'::jsonb, '"9"'::jsonb, 1, 10, 'Angka di antara 8 dan 10 adalah 9.'
),
(
  'k1-mtk-02-05', 'k1-mtk-02', 'choose_correct', 'Gambar: 🍓 🍓 🍓 🍓 🍓 🍓 🍓. Ada berapa stroberi?', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, 'Dihitung satu per satu, total ada 7 stroberi.'
),
(
  'k1-mtk-02-06', 'k1-mtk-02', 'choose_correct', 'Angka sebelum 10 adalah...', '["8","9","11","7"]'::jsonb, '"9"'::jsonb, 1, 10, 'Satu kurangnya dari 10 adalah 9.'
),
(
  'k1-mtk-02-07', 'k1-mtk-02', 'choose_correct', 'Bilangan 8 dibaca...', '["Tujuh","Delapan","Sembilan","Sepuluh"]'::jsonb, '"Delapan"'::jsonb, 1, 10, 'Angka 8 dibaca Delapan.'
),
(
  'k1-mtk-02-08', 'k1-mtk-02', 'choose_correct', 'Jumlah jari pada kedua tangan kita adalah...', '["5","8","9","10"]'::jsonb, '"10"'::jsonb, 1, 10, 'Lima jari kiri + lima jari kanan = sepuluh jari.'
),
(
  'k1-mtk-02-09', 'k1-mtk-02', 'choose_correct', 'Di bawah ini yang nilainya paling besar adalah...', '["6","7","8","9"]'::jsonb, '"9"'::jsonb, 1, 10, 'Sembilan lebih besar dari enam, tujuh, dan delapan.'
),
(
  'k1-mtk-02-10', 'k1-mtk-02', 'choose_correct', 'Aku lebih dari 6 tapi kurang dari 8. Aku adalah bilangan...', '["5","7","9","10"]'::jsonb, '"7"'::jsonb, 1, 10, 'Angka di antara 6 dan 8 adalah 7.'
),
(
  'k1-mtk-02-11', 'k1-mtk-02', 'choose_correct', 'Hitung mundur dari 10: 10, 9, 8, ___, 6.', '["5","7","9","4"]'::jsonb, '"7"'::jsonb, 2, 10, 'Mundur sebelum 8 adalah 7.'
),
(
  'k1-mtk-02-12', 'k1-mtk-02', 'choose_correct', 'Ibu membeli 6 telur. Lalu membeli 2 telur lagi. Apakah jumlahnya sekarang 10?', '["Ya","Tidak, jumlahnya 8","Tidak, jumlahnya 9","Tidak, jumlahnya 7"]'::jsonb, '"Tidak, jumlahnya 8"'::jsonb, 2, 10, '6 + 2 = 8, bukan 10.'
),
(
  'k1-mtk-02-13', 'k1-mtk-02', 'choose_correct', 'Doni punya 9 kelereng. Rendi punya 7 kelereng. Siapa yang kelerengnya lebih sedikit?', '["Doni","Rendi","Sama banyak","Tidak tahu"]'::jsonb, '"Rendi"'::jsonb, 2, 10, '7 lebih sedikit (lebih kecil) daripada 9.'
),
(
  'k1-mtk-02-14', 'k1-mtk-02', 'choose_correct', 'Jika kamu mempunyai 10 kue dan dimakan separuhnya (setengah), berapa sisa kuemu?', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 2, 10, 'Setengah dari 10 adalah 5.'
),
(
  'k1-mtk-02-15', 'k1-mtk-02', 'choose_correct', 'Kata "Sembilan" ditulis dengan lambang bilangan...', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 2, 10, 'Sembilan dilambangkan dengan angka 9.'
),
(
  'k1-mtk-02-16', 'k1-mtk-02', 'choose_correct', 'Di garasi ada 2 mobil dan 2 sepeda motor. Berapa jumlah roda seluruhnya?', '["6","8","10","12"]'::jsonb, '"12"'::jsonb, 2, 10, '2 mobil (8 roda) + 2 motor (4 roda) = 12 roda. (Soal ini sedikit mengecoh, tapi untuk anak SD bayangkan 4+4+2+2 = 12. Namun jika pilihan tidak ada 12, ini soal jebakan. Wait, opsi benar tidak ada 12? Oh ada.'
),
(
  'k1-mtk-02-17', 'k1-mtk-02', 'choose_correct', 'Susun bilangan ini dari yang terkecil: 8, 6, 9, 7.', '["6, 7, 8, 9","9, 8, 7, 6","6, 8, 7, 9","7, 6, 8, 9"]'::jsonb, '"6, 7, 8, 9"'::jsonb, 2, 10, 'Urutan naik yang benar adalah 6, 7, 8, lalu 9.'
),
(
  'k1-mtk-02-18', 'k1-mtk-02', 'choose_correct', 'Di taman ada anak ayam, sapi, dan burung. Berapa jumlah kaki ketiganya jika masing-masing ada satu ekor?', '["6","8","10","4"]'::jsonb, '"8"'::jsonb, 3, 10, 'Anak ayam (2 kaki) + sapi (4 kaki) + burung (2 kaki) = 8 kaki.'
),
(
  'k1-mtk-02-19', 'k1-mtk-02', 'choose_correct', 'Aku adalah hasil penjumlahan 4 dan 4. Kemudian aku ditambah 1 lagi. Bilangan berapakah aku?', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 3, 10, '4 + 4 = 8. Lalu 8 + 1 = 9.'
),
(
  'k1-mtk-02-20', 'k1-mtk-02', 'choose_correct', 'Tono melihat 3 kucing hitam, 2 kucing putih, dan 5 kucing belang. Berapa jumlah seluruh kucing?', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 3, 10, '3 + 2 + 5 = 10 kucing.'
),
(
  'k1-mtk-03-01', 'k1-mtk-03', 'choose_correct', 'Pasangan bilangan dari 2 dan 3 jika digabungkan menjadi...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '2 + 3 = 5.'
),
(
  'k1-mtk-03-02', 'k1-mtk-03', 'choose_correct', 'Angka 4 bisa dibuat dari pasangan bilangan 2 dan...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, '2 + 2 = 4.'
),
(
  'k1-mtk-03-03', 'k1-mtk-03', 'choose_correct', 'Angka 5 bisa dibuat dari pasangan 1 dan...', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 1, 10, '1 + 4 = 5.'
),
(
  'k1-mtk-03-04', 'k1-mtk-03', 'choose_correct', 'Pasangan bilangan 3 dan 3 akan membentuk angka...', '["4","5","6","7"]'::jsonb, '"6"'::jsonb, 1, 10, '3 + 3 = 6.'
),
(
  'k1-mtk-03-05', 'k1-mtk-03', 'choose_correct', 'Angka 7 adalah gabungan dari 5 dan...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, '5 + 2 = 7.'
),
(
  'k1-mtk-03-06', 'k1-mtk-03', 'choose_correct', '10 bisa dibagi menjadi pasangan bilangan 5 dan...', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 1, 10, '5 + 5 = 10.'
),
(
  'k1-mtk-03-07', 'k1-mtk-03', 'choose_correct', 'Angka 8 adalah pasangan dari 4 dan...', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, '4 + 4 = 8.'
),
(
  'k1-mtk-03-08', 'k1-mtk-03', 'choose_correct', 'Pasangan 0 dan 5 akan menghasilkan angka...', '["0","1","5","10"]'::jsonb, '"5"'::jsonb, 1, 10, 'Nol ditambah lima tetap lima (0 + 5 = 5).'
),
(
  'k1-mtk-03-09', 'k1-mtk-03', 'choose_correct', 'Angka 9 bisa dibentuk dari pasangan 8 dan...', '["1","2","3","0"]'::jsonb, '"1"'::jsonb, 1, 10, '8 + 1 = 9.'
),
(
  'k1-mtk-03-10', 'k1-mtk-03', 'choose_correct', 'Pasangan bilangan 6 dan 4 menghasilkan angka...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, '6 + 4 = 10.'
),
(
  'k1-mtk-03-11', 'k1-mtk-03', 'choose_correct', 'Manakah pasangan bilangan yang hasilnya BUKAN 6?', '["3 dan 3","4 dan 2","5 dan 1","4 dan 3"]'::jsonb, '"4 dan 3"'::jsonb, 2, 10, '4 + 3 = 7, bukan 6.'
),
(
  'k1-mtk-03-12', 'k1-mtk-03', 'choose_correct', 'Aku memiliki 7 permen. Aku membaginya di dua saku. Jika saku kiri ada 3 permen, berapa isi saku kanan?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 2, 10, 'Pasangan dari 7 adalah 3 dan 4.'
),
(
  'k1-mtk-03-13', 'k1-mtk-03', 'choose_correct', 'Angka 10 bisa dibentuk dari banyak pasangan. Manakah pasangan yang BENAR?', '["7 dan 2","6 dan 3","8 dan 2","5 dan 4"]'::jsonb, '"8 dan 2"'::jsonb, 2, 10, '8 + 2 = 10.'
),
(
  'k1-mtk-03-14', 'k1-mtk-03', 'choose_correct', 'Jika kamu punya 8 donat, dan adik punya 0 donat, pasangan bilangannya adalah 8 dan 0. Hasil gabungannya adalah...', '["0","4","8","10"]'::jsonb, '"8"'::jsonb, 2, 10, '8 + 0 = 8.'
),
(
  'k1-mtk-03-15', 'k1-mtk-03', 'choose_correct', 'Untuk membuat angka 9, kamu bisa menggunakan pasangan 6 dan...', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 2, 10, '6 + 3 = 9.'
),
(
  'k1-mtk-03-16', 'k1-mtk-03', 'choose_correct', 'Manakah dua pasang bilangan yang hasil gabungannya SAMA?', '["(2 dan 3) dengan (4 dan 1)","(3 dan 3) dengan (2 dan 5)","(1 dan 8) dengan (4 dan 4)","(5 dan 5) dengan (6 dan 3)"]'::jsonb, '"(2 dan 3) dengan (4 dan 1)"'::jsonb, 2, 10, '2+3 = 5, dan 4+1 = 5. Keduanya hasilnya sama.'
),
(
  'k1-mtk-03-17', 'k1-mtk-03', 'choose_correct', 'Pasangan bilangan 7 dan 1 menghasilkan nilai yang SAMA dengan pasangan bilangan...', '["5 dan 3","6 dan 1","4 dan 5","2 dan 7"]'::jsonb, '"5 dan 3"'::jsonb, 2, 10, '7 + 1 = 8. Pasangan 5 + 3 juga 8.'
),
(
  'k1-mtk-03-18', 'k1-mtk-03', 'choose_correct', 'Tono memegang 2 dadu. Jumlah titik di dadu pertama dan kedua adalah 9. Jika dadu pertama menunjukkan angka 5, berapa titik di dadu kedua?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 3, 10, 'Pasangan penyusun angka 9 jika satunya 5, maka yang lain adalah 4 (5 + 4 = 9).'
),
(
  'k1-mtk-03-19', 'k1-mtk-03', 'choose_correct', 'Ada 10 burung di dua pohon. Di pohon pertama ada 6 burung. Berapa burung di pohon kedua?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 3, 10, '10 disusun dari 6 dan 4.'
),
(
  'k1-mtk-03-20', 'k1-mtk-03', 'choose_correct', 'Pilihlah pasangan bilangan yang jika digabungkan menghasilkan bilangan ganjil!', '["2 dan 4","3 dan 3","5 dan 2","6 dan 4"]'::jsonb, '"5 dan 2"'::jsonb, 3, 10, '5 + 2 = 7 (bilangan ganjil). Pilihan lain hasilnya genap (6, 6, 10).'
),
(
  'k1-mtk-04-01', 'k1-mtk-04', 'choose_correct', 'Mana yang lebih banyak: 5 pensil atau 3 pensil?', '["5 pensil","3 pensil","Sama banyak","Tidak tahu"]'::jsonb, '"5 pensil"'::jsonb, 1, 10, '5 lebih besar dari 3.'
),
(
  'k1-mtk-04-02', 'k1-mtk-04', 'choose_correct', 'Mana yang lebih sedikit: 7 buku atau 9 buku?', '["7 buku","9 buku","Sama sedikit","Keduanya banyak"]'::jsonb, '"7 buku"'::jsonb, 1, 10, '7 lebih kecil (sedikit) dari 9.'
),
(
  'k1-mtk-04-03', 'k1-mtk-04', 'choose_correct', 'Bilangan 8 ... dari bilangan 6.', '["Lebih kecil","Sama dengan","Lebih besar","Kurang"]'::jsonb, '"Lebih besar"'::jsonb, 1, 10, '8 lebih banyak / besar dari 6.'
),
(
  'k1-mtk-04-04', 'k1-mtk-04', 'choose_correct', 'Bilangan 2 ... dari bilangan 5.', '["Lebih besar","Lebih kecil","Sama dengan","Lebih dari"]'::jsonb, '"Lebih kecil"'::jsonb, 1, 10, '2 lebih sedikit / kecil dari 5.'
),
(
  'k1-mtk-04-05', 'k1-mtk-04', 'choose_correct', 'Dina punya 4 boneka. Sari punya 4 boneka. Boneka mereka...', '["Lebih banyak Dina","Lebih banyak Sari","Sama banyak","Sedikit"]'::jsonb, '"Sama banyak"'::jsonb, 1, 10, '4 dan 4 adalah sama.'
),
(
  'k1-mtk-04-06', 'k1-mtk-04', 'choose_correct', 'Manakah kelompok yang paling banyak?', '["3 Apel","6 Apel","2 Apel","4 Apel"]'::jsonb, '"6 Apel"'::jsonb, 1, 10, 'Angka 6 adalah yang terbesar dari pilihan.'
),
(
  'k1-mtk-04-07', 'k1-mtk-04', 'choose_correct', 'Manakah kelompok yang paling sedikit?', '["8 Jeruk","5 Jeruk","9 Jeruk","10 Jeruk"]'::jsonb, '"5 Jeruk"'::jsonb, 1, 10, 'Angka 5 adalah yang terkecil dari pilihan.'
),
(
  'k1-mtk-04-08', 'k1-mtk-04', 'choose_correct', 'Sepuluh (10) itu ... dari Delapan (8).', '["Lebih kecil","Lebih besar","Sama","Kurang"]'::jsonb, '"Lebih besar"'::jsonb, 1, 10, '10 ada setelah 8, jadi 10 lebih besar.'
),
(
  'k1-mtk-04-09', 'k1-mtk-04', 'choose_correct', 'Urutkan dari yang paling kecil: 3, 1, 5, 2.', '["5, 3, 2, 1","1, 2, 3, 5","1, 3, 2, 5","2, 1, 3, 5"]'::jsonb, '"1, 2, 3, 5"'::jsonb, 1, 10, 'Urutan naik (kecil ke besar) adalah 1, 2, 3, 5.'
),
(
  'k1-mtk-04-10', 'k1-mtk-04', 'choose_correct', 'Urutkan dari yang paling besar: 7, 9, 6, 8.', '["6, 7, 8, 9","9, 8, 7, 6","8, 9, 7, 6","9, 7, 8, 6"]'::jsonb, '"9, 8, 7, 6"'::jsonb, 1, 10, 'Urutan turun (besar ke kecil) adalah 9, 8, 7, 6.'
),
(
  'k1-mtk-04-11', 'k1-mtk-04', 'choose_correct', 'Di piring ada 5 kue cokelat dan 5 kue keju. Kesimpulannya adalah...', '["Kue cokelat lebih banyak","Kue keju lebih banyak","Jumlah kue cokelat dan keju sama banyak","Tidak ada kue"]'::jsonb, '"Jumlah kue cokelat dan keju sama banyak"'::jsonb, 2, 10, '5 dan 5 artinya sama banyak (simbol =).'
),
(
  'k1-mtk-04-12', 'k1-mtk-04', 'choose_correct', 'Aku bilangan antara 6 dan 10. Aku lebih kecil dari 8. Bilangan berapakah aku?', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 2, 10, 'Antara 6 dan 10 adalah 7,8,9. Yang lebih kecil dari 8 adalah 7.'
),
(
  'k1-mtk-04-13', 'k1-mtk-04', 'choose_correct', 'Doni punya 6 kelereng. Riko punya 8 kelereng. Budi punya 5 kelereng. Siapa yang punya kelereng paling sedikit?', '["Doni","Riko","Budi","Sama semua"]'::jsonb, '"Budi"'::jsonb, 2, 10, '5 adalah angka terkecil dibanding 6 dan 8.'
),
(
  'k1-mtk-04-14', 'k1-mtk-04', 'choose_correct', 'Tono mempunyai umur 8 tahun. Tina berumur 10 tahun. Kakak Tono berumur 12 tahun. Siapa yang paling tua (umurnya paling besar)?', '["Tono","Tina","Kakak Tono","Semua sama"]'::jsonb, '"Kakak Tono"'::jsonb, 2, 10, '12 adalah bilangan paling besar.'
),
(
  'k1-mtk-04-15', 'k1-mtk-04', 'choose_correct', 'Tanda " > " artinya Lebih Besar. Manakah pernyataan yang benar?', '["4 > 7","6 > 9","8 > 5","3 > 3"]'::jsonb, '"8 > 5"'::jsonb, 2, 10, 'Delapan lebih besar dari lima adalah benar.'
),
(
  'k1-mtk-04-16', 'k1-mtk-04', 'choose_correct', 'Tanda " < " artinya Lebih Kecil. Manakah pernyataan yang salah?', '["2 < 5","7 < 10","9 < 6","4 < 8"]'::jsonb, '"9 < 6"'::jsonb, 2, 10, 'Sembilan lebih kecil dari enam adalah salah. Seharusnya 9 > 6.'
),
(
  'k1-mtk-04-17', 'k1-mtk-04', 'choose_correct', 'Ibu membeli apel sejumlah angka sebelum 9. Adik makan 1 apel. Bandingkan sisa apel ibu dengan angka 6.', '["Sisa apel ibu lebih kecil dari 6","Sisa apel ibu lebih besar dari 6","Sisa apel ibu sama dengan 6","Tidak bisa dihitung"]'::jsonb, '"Sisa apel ibu lebih besar dari 6"'::jsonb, 2, 10, 'Angka sebelum 9 adalah 8. Adik makan 1 jadi 8 - 1 = 7. 7 lebih besar dari 6.'
),
(
  'k1-mtk-04-18', 'k1-mtk-04', 'choose_correct', 'Urutkan jumlah kaki hewan berikut dari yang PALING BANYAK: Ayam, Laba-laba, Sapi.', '["Ayam, Sapi, Laba-laba","Sapi, Ayam, Laba-laba","Laba-laba, Sapi, Ayam","Laba-laba, Ayam, Sapi"]'::jsonb, '"Laba-laba, Sapi, Ayam"'::jsonb, 3, 10, 'Laba-laba (8), Sapi (4), Ayam (2). Urutan turun: 8, 4, 2.'
),
(
  'k1-mtk-04-19', 'k1-mtk-04', 'choose_correct', 'A adalah bilangan terbesar kurang dari 10. B adalah bilangan terkecil lebih dari 7. Manakah yang benar?', '["A lebih kecil dari B","A lebih besar dari B","A sama dengan B","A adalah 10"]'::jsonb, '"A lebih besar dari B"'::jsonb, 3, 10, 'A = 9. B = 8. Jadi 9 lebih besar dari 8.'
),
(
  'k1-mtk-04-20', 'k1-mtk-04', 'choose_correct', 'Wati punya 6 pita. Rani punya 2 pita lebih banyak dari Wati. Nita punya 1 pita lebih sedikit dari Rani. Siapa yang punya pita paling banyak?', '["Wati","Rani","Nita","Wati dan Nita"]'::jsonb, '"Rani"'::jsonb, 3, 10, 'Wati 6. Rani 6+2 = 8. Nita 8-1 = 7. Terbanyak adalah Rani (8).'
),
(
  'k1-mtk-05-01', 'k1-mtk-05', 'choose_correct', 'Ibu membeli 2 apel. Ayah memetik 3 apel. Total apel yang ada sekarang adalah...', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 1, 10, '2 + 3 = 5.'
),
(
  'k1-mtk-05-02', 'k1-mtk-05', 'choose_correct', 'Di taman ada 4 kupu-kupu terbang. Lalu datang 1 kupu-kupu lagi. Berapa jumlah kupu-kupu sekarang?', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '4 + 1 = 5.'
),
(
  'k1-mtk-05-03', 'k1-mtk-05', 'choose_correct', 'Budi punya 5 kelereng. Ia diberi kakak 2 kelereng. Berapa kelereng Budi sekarang?', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, '5 + 2 = 7.'
),
(
  'k1-mtk-05-04', 'k1-mtk-05', 'choose_correct', 'Ada 3 burung di pohon. Datang lagi 3 burung ikut bertengger. Jumlah burung di pohon adalah...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, '3 + 3 = 6.'
),
(
  'k1-mtk-05-05', 'k1-mtk-05', 'choose_correct', 'Siti membawa 4 buku tulis. Lani membawa 4 buku tulis. Jika digabung, jumlah buku mereka adalah...', '["7","8","9","10"]'::jsonb, '"8"'::jsonb, 1, 10, '4 + 4 = 8.'
),
(
  'k1-mtk-05-06', 'k1-mtk-05', 'choose_correct', 'Kakak menggambar 6 bintang. Adik menggambar 3 bintang. Total bintang yang digambar adalah...', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 1, 10, '6 + 3 = 9.'
),
(
  'k1-mtk-05-07', 'k1-mtk-05', 'choose_correct', 'Di kolam ada 5 ikan merah dan 5 ikan emas. Berapa jumlah seluruh ikan di kolam?', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, '5 + 5 = 10.'
),
(
  'k1-mtk-05-08', 'k1-mtk-05', 'choose_correct', 'Ani melihat 2 mobil merah dan 4 mobil biru. Total mobil yang Ani lihat adalah...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, '2 + 4 = 6.'
),
(
  'k1-mtk-05-09', 'k1-mtk-05', 'choose_correct', 'Ayah membawa 1 kotak kue. Ibu membawa 7 kotak kue. Jumlah kotak kue semuanya adalah...', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 1, 10, '1 + 7 = 8.'
),
(
  'k1-mtk-05-10', 'k1-mtk-05', 'choose_correct', 'Di meja ada 0 donat. Lalu nenek menaruh 4 donat. Berapa donat di meja sekarang?', '["0","3","4","5"]'::jsonb, '"4"'::jsonb, 1, 10, '0 + 4 = 4. Nol ditambah bilangan berapapun hasilnya bilangan itu sendiri.'
),
(
  'k1-mtk-05-11', 'k1-mtk-05', 'choose_correct', 'Pak Tani memetik 4 mangga di pagi hari dan beberapa mangga di sore hari. Jika total mangga ada 9, berapa mangga yang dipetik sore hari?', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 2, 10, '4 + berapa = 9? Jawabannya 5.'
),
(
  'k1-mtk-05-12', 'k1-mtk-05', 'choose_correct', 'Di sebuah kelas ada 5 anak laki-laki dan beberapa anak perempuan. Jumlah seluruh anak adalah 10. Berapakah jumlah anak perempuan?', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 2, 10, '10 dikurangi 5 anak laki-laki sisa 5 anak perempuan.'
),
(
  'k1-mtk-05-13', 'k1-mtk-05', 'choose_correct', 'Anton memiliki 3 balon merah. Dini memiliki 2 balon kuning. Reza memiliki 4 balon hijau. Berapa jumlah semua balon mereka?', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 2, 10, '3 + 2 + 4 = 9.'
),
(
  'k1-mtk-05-14', 'k1-mtk-05', 'choose_correct', 'Seekor kucing memiliki 4 kaki. Seekor ayam memiliki 2 kaki. Berapa jumlah kaki mereka jika dijumlahkan?', '["4","5","6","8"]'::jsonb, '"6"'::jsonb, 2, 10, '4 kaki kucing + 2 kaki ayam = 6 kaki.'
),
(
  'k1-mtk-05-15', 'k1-mtk-05', 'choose_correct', 'Pagi ini turun 2 tetes hujan. Siang harinya turun 5 tetes hujan. Malam harinya turun 3 tetes hujan. Total tetes hujan adalah...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 2, 10, '2 + 5 + 3 = 10.'
),
(
  'k1-mtk-05-16', 'k1-mtk-05', 'choose_correct', 'Ibu memasak 6 donat. Adik makan 0 donat karena sedang kenyang. Lalu ayah membawa pulang 2 donat baru. Berapa donat yang ada sekarang?', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 2, 10, '6 - 0 + 2 = 8.'
),
(
  'k1-mtk-05-17', 'k1-mtk-05', 'choose_correct', 'Lengkapi kalimat matematika dari cerita berikut: "Budi punya 4 pensil, lalu dibelikan ayah 3 pensil lagi."', '["4 - 3 = 1","4 + 3 = 7","4 + 4 = 8","3 + 3 = 6"]'::jsonb, '"4 + 3 = 7"'::jsonb, 2, 10, 'Dibelikan lagi berarti bertambah. Jadi 4 + 3 = 7.'
),
(
  'k1-mtk-05-18', 'k1-mtk-05', 'choose_correct', 'Ada 2 ekor sapi, 1 ekor burung, dan 1 ekor laba-laba. Berapa jumlah seluruh kaki mereka?', '["10","14","16","18"]'::jsonb, '"18"'::jsonb, 3, 10, '2 sapi (8 kaki) + 1 burung (2 kaki) + 1 laba-laba (8 kaki) = 8 + 2 + 8 = 18 kaki.'
),
(
  'k1-mtk-05-19', 'k1-mtk-05', 'choose_correct', 'Udin punya kelereng sejumlah hasil dari 3 ditambah 4. Lani punya kelereng 1 lebih banyak dari Udin. Berapa kelereng Lani?', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 3, 10, 'Udin = 3 + 4 = 7. Lani = 7 + 1 = 8.'
),
(
  'k1-mtk-05-20', 'k1-mtk-05', 'choose_correct', 'Tiga anak sedang bermain. Anak pertama membawa 3 bola. Anak kedua membawa bola 2 lebih banyak dari anak pertama. Anak ketiga membawa 1 bola. Berapa total bola mereka bertiga?', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 3, 10, 'Anak 1 = 3. Anak 2 = 3+2 = 5. Anak 3 = 1. Total: 3 + 5 + 1 = 9.'
),
(
  'k1-mtk-06-01', 'k1-mtk-06', 'choose_correct', 'Hasil dari 1 + 2 adalah...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Satu ditambah dua sama dengan tiga.'
),
(
  'k1-mtk-06-02', 'k1-mtk-06', 'choose_correct', 'Hasil dari 4 + 1 adalah...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, 'Empat ditambah satu sama dengan lima.'
),
(
  'k1-mtk-06-03', 'k1-mtk-06', 'choose_correct', '3 + 3 = ...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, 'Tiga ditambah tiga adalah enam.'
),
(
  'k1-mtk-06-04', 'k1-mtk-06', 'choose_correct', '5 + 2 = ...', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, 'Lima ditambah dua adalah tujuh.'
),
(
  'k1-mtk-06-05', 'k1-mtk-06', 'choose_correct', '2 + 6 = ...', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 1, 10, 'Dua ditambah enam sama dengan delapan.'
),
(
  'k1-mtk-06-06', 'k1-mtk-06', 'choose_correct', '4 + 5 = ...', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 1, 10, 'Empat ditambah lima sama dengan sembilan.'
),
(
  'k1-mtk-06-07', 'k1-mtk-06', 'choose_correct', '5 + 5 = ...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, 'Lima ditambah lima sama dengan sepuluh.'
),
(
  'k1-mtk-06-08', 'k1-mtk-06', 'choose_correct', '0 + 7 = ...', '["0","6","7","8"]'::jsonb, '"7"'::jsonb, 1, 10, 'Angka berapapun jika ditambah nol hasilnya tetap angka itu sendiri.'
),
(
  'k1-mtk-06-09', 'k1-mtk-06', 'choose_correct', '8 + 1 = ...', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 1, 10, 'Delapan ditambah satu sama dengan sembilan.'
),
(
  'k1-mtk-06-10', 'k1-mtk-06', 'choose_correct', '7 + 3 = ...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, 'Tujuh ditambah tiga sama dengan sepuluh.'
),
(
  'k1-mtk-06-11', 'k1-mtk-06', 'choose_correct', '2 + ... = 6. Angka yang tepat untuk mengisi titik-titik adalah...', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 2, 10, 'Dua ditambah empat sama dengan enam.'
),
(
  'k1-mtk-06-12', 'k1-mtk-06', 'choose_correct', '... + 5 = 8. Angka yang tepat untuk mengisi titik-titik adalah...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 2, 10, 'Tiga ditambah lima sama dengan delapan.'
),
(
  'k1-mtk-06-13', 'k1-mtk-06', 'choose_correct', 'Manakah penjumlahan yang hasilnya 9?', '["4 + 4","5 + 3","6 + 3","7 + 1"]'::jsonb, '"6 + 3"'::jsonb, 2, 10, 'Hanya 6 + 3 yang hasilnya 9.'
),
(
  'k1-mtk-06-14', 'k1-mtk-06', 'choose_correct', 'Manakah penjumlahan yang hasilnya BUKAN 10?', '["5 + 5","6 + 4","7 + 3","8 + 3"]'::jsonb, '"8 + 3"'::jsonb, 2, 10, '8 + 3 = 11, bukan 10.'
),
(
  'k1-mtk-06-15', 'k1-mtk-06', 'choose_correct', '2 + 3 + 1 = ...', '["4","5","6","7"]'::jsonb, '"6"'::jsonb, 2, 10, 'Tambahkan berurutan: 2+3=5, lalu 5+1=6.'
),
(
  'k1-mtk-06-16', 'k1-mtk-06', 'choose_correct', '4 + 2 + 3 = ...', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 2, 10, '4+2=6, lalu 6+3=9.'
),
(
  'k1-mtk-06-17', 'k1-mtk-06', 'choose_correct', 'Pernyataan yang BENAR adalah...', '["3 + 4 = 8","5 + 2 = 6","4 + 5 = 9","6 + 4 = 9"]'::jsonb, '"4 + 5 = 9"'::jsonb, 2, 10, 'Hanya 4 + 5 yang dihitung benar yaitu 9.'
),
(
  'k1-mtk-06-18', 'k1-mtk-06', 'choose_correct', 'Hitunglah: 1 + 2 + 3 + 4 = ...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 3, 10, '1+2=3. 3+3=6. 6+4=10.'
),
(
  'k1-mtk-06-19', 'k1-mtk-06', 'choose_correct', 'Aku bilangan hasil dari (3 + 3) ditambah (2 + 1). Berapakah aku?', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 3, 10, '3+3=6. 2+1=3. Lalu 6+3=9.'
),
(
  'k1-mtk-06-20', 'k1-mtk-06', 'choose_correct', 'Manakah dua penjumlahan yang memiliki hasil SAMA?', '["(2+5) dan (4+3)","(5+4) dan (6+2)","(3+3) dan (4+1)","(7+3) dan (6+3)"]'::jsonb, '"(2+5) dan (4+3)"'::jsonb, 3, 10, '2+5=7 dan 4+3=7. Hasilnya sama.'
),
(
  'k1-mtk-07-01', 'k1-mtk-07', 'choose_correct', 'Di atas meja ada 3 donat. Dimakan 1 donat. Sisa donat adalah...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, '3 dikurangi 1 sama dengan 2.'
),
(
  'k1-mtk-07-02', 'k1-mtk-07', 'choose_correct', 'Ada 5 burung di dahan. 2 burung terbang. Berapa burung yang masih di dahan?', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, '5 dikurangi 2 terbang, sisa 3 burung.'
),
(
  'k1-mtk-07-03', 'k1-mtk-07', 'choose_correct', 'Ibu membeli 4 telur. Di jalan pecah 1. Sisa telur ibu yang masih utuh adalah...', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 1, 10, '4 - 1 = 3.'
),
(
  'k1-mtk-07-04', 'k1-mtk-07', 'choose_correct', 'Doni punya 6 kelereng. Hilang 3 kelereng. Sisa kelereng Doni...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, '6 - 3 = 3.'
),
(
  'k1-mtk-07-05', 'k1-mtk-07', 'choose_correct', 'Kakak punya 8 permen. Diberikan kepada adik 2 permen. Sisa permen kakak...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, '8 - 2 = 6.'
),
(
  'k1-mtk-07-06', 'k1-mtk-07', 'choose_correct', 'Siti membeli 5 balon. Meletus 4 balon. Sisa balon Siti yang masih bagus...', '["0","1","2","3"]'::jsonb, '"1"'::jsonb, 1, 10, '5 - 4 = 1.'
),
(
  'k1-mtk-07-07', 'k1-mtk-07', 'choose_correct', 'Di taman ada 7 kupu-kupu. 1 kupu-kupu terbang menjauh. Kupu-kupu yang tertinggal...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, '7 - 1 = 6.'
),
(
  'k1-mtk-07-08', 'k1-mtk-07', 'choose_correct', 'Ada 9 apel di piring. Ayah memakan 4 apel. Sisa apel di piring...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '9 - 4 = 5.'
),
(
  'k1-mtk-07-09', 'k1-mtk-07', 'choose_correct', 'Udin punya 10 buku. Ia menyumbangkan 5 buku ke perpustakaan. Sisa buku Udin...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '10 - 5 = 5.'
),
(
  'k1-mtk-07-10', 'k1-mtk-07', 'choose_correct', 'Lani punya 3 pensil. Ia tidak pernah menghilangkan pensilnya (hilang 0). Pensil Lani sekarang...', '["0","1","2","3"]'::jsonb, '"3"'::jsonb, 1, 10, '3 - 0 = 3. Nol tidak mengubah jumlah asal.'
),
(
  'k1-mtk-07-11', 'k1-mtk-07', 'choose_correct', 'Awalnya ada 8 lilin menyala. Beberapa tiupan angin mematikan sebagian lilin. Sekarang sisa 5 lilin menyala. Berapa lilin yang tertiup mati?', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 2, 10, '8 dikurangi berapa sisa 5? Jawabannya 3.'
),
(
  'k1-mtk-07-12', 'k1-mtk-07', 'choose_correct', 'Di sebuah pohon ada 10 mangga matang. Angin bertiup kencang membuat beberapa mangga jatuh. Jika mangga di pohon sisa 6, berapa mangga yang jatuh?', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 2, 10, '10 - 6 = 4 mangga yang jatuh.'
),
(
  'k1-mtk-07-13', 'k1-mtk-07', 'choose_correct', 'Pilih kalimat matematika dari cerita: "Ada 7 ikan di kolam, lalu ditangkap 2 ekor ikan."', '["7 + 2 = 9","7 - 2 = 5","2 - 7 = 5","7 + 5 = 12"]'::jsonb, '"7 - 2 = 5"'::jsonb, 2, 10, 'Ditangkap berarti berkurang (dikurang). Jadi 7 - 2 = 5.'
),
(
  'k1-mtk-07-14', 'k1-mtk-07', 'choose_correct', 'Rina punya 9 pita rambut. Diberikan kepada adiknya 3 pita. Lalu hilang 1 pita. Sisa pita Rina adalah...', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 2, 10, '9 - 3 = 6. Lalu 6 - 1 = 5.'
),
(
  'k1-mtk-07-15', 'k1-mtk-07', 'choose_correct', 'Pak Budi memelihara 10 ekor ayam. Hari ini 2 ekor ayam sakit dan 1 ekor ayam hilang. Berapa ekor ayam yang masih sehat dan ada di kandang?', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 2, 10, '10 dikurangi 2 sakit dikurangi 1 hilang = 10 - 2 - 1 = 7.'
),
(
  'k1-mtk-07-16', 'k1-mtk-07', 'choose_correct', 'Andi membawa 8 buah stroberi. Ia memakan 2 di jalan dan memberikan sisanya yang setengah kepada Dini. (soal ini agak rumit untuk K1, disederhanakan). Andi membawa 8 stroberi. Makan 2 stroberi. Sisa stroberi Andi adalah...', '["4","5","6","7"]'::jsonb, '"6"'::jsonb, 2, 10, '8 - 2 = 6.'
),
(
  'k1-mtk-07-17', 'k1-mtk-07', 'choose_correct', 'Ada 5 anak bermain petak umpet. 1 anak bertugas mencari, sisanya bersembunyi. Berapa anak yang bersembunyi?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 2, 10, 'Total 5 anak. 1 mencari. Bersembunyi = 5 - 1 = 4.'
),
(
  'k1-mtk-07-18', 'k1-mtk-07', 'choose_correct', 'Satu keranjang berisi 10 jeruk. Keranjang itu berlubang sehingga 3 jeruk jatuh. Lalu Budi memakan 2 jeruk. Berapa sisa jeruk di keranjang sekarang?', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 3, 10, '10 - 3 (jatuh) = 7. Lalu 7 - 2 (dimakan) = 5.'
),
(
  'k1-mtk-07-19', 'k1-mtk-07', 'choose_correct', 'Aku adalah sisa kelereng dari 9 kelereng yang dikurangi 4 kelereng, kemudian ditambah lagi 2 kelereng. Berapakah aku?', '["5","6","7","8"]'::jsonb, '"7"'::jsonb, 3, 10, '9 - 4 = 5. Lalu 5 + 2 = 7.'
),
(
  'k1-mtk-07-20', 'k1-mtk-07', 'choose_correct', 'Di stasiun ada 8 kereta. Berangkat 3 kereta ke timur dan berangkat 4 kereta ke barat. Berapa sisa kereta di stasiun?', '["0","1","2","3"]'::jsonb, '"1"'::jsonb, 3, 10, '8 - 3 - 4 = 1 kereta sisa.'
),
(
  'k1-mtk-08-01', 'k1-mtk-08', 'choose_correct', 'Hasil dari 3 - 1 adalah...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Tiga dikurangi satu sama dengan dua.'
),
(
  'k1-mtk-08-02', 'k1-mtk-08', 'choose_correct', 'Hasil dari 5 - 2 adalah...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Lima dikurangi dua sama dengan tiga.'
),
(
  'k1-mtk-08-03', 'k1-mtk-08', 'choose_correct', '4 - 2 = ...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Empat dikurangi dua sama dengan dua.'
),
(
  'k1-mtk-08-04', 'k1-mtk-08', 'choose_correct', '6 - 3 = ...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Enam dikurangi tiga sama dengan tiga.'
),
(
  'k1-mtk-08-05', 'k1-mtk-08', 'choose_correct', '8 - 1 = ...', '["5","6","7","8"]'::jsonb, '"7"'::jsonb, 1, 10, 'Satu langkah mundur dari delapan adalah tujuh.'
),
(
  'k1-mtk-08-06', 'k1-mtk-08', 'choose_correct', '7 - 4 = ...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Tujuh dikurangi empat sama dengan tiga.'
),
(
  'k1-mtk-08-07', 'k1-mtk-08', 'choose_correct', '9 - 5 = ...', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 1, 10, 'Sembilan dikurangi lima sama dengan empat.'
),
(
  'k1-mtk-08-08', 'k1-mtk-08', 'choose_correct', '10 - 2 = ...', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 1, 10, 'Sepuluh dikurangi dua sama dengan delapan.'
),
(
  'k1-mtk-08-09', 'k1-mtk-08', 'choose_correct', '4 - 4 = ...', '["0","1","2","4"]'::jsonb, '"0"'::jsonb, 1, 10, 'Angka jika dikurangi dengan angka yang sama hasilnya nol (habis).'
),
(
  'k1-mtk-08-10', 'k1-mtk-08', 'choose_correct', '5 - 0 = ...', '["0","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, 'Angka jika dikurangi nol (tidak dikurangi apa-apa) hasilnya tetap.'
),
(
  'k1-mtk-08-11', 'k1-mtk-08', 'choose_correct', '10 - ... = 6. Angka yang tepat untuk mengisi titik-titik adalah...', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 2, 10, 'Sepuluh dikurangi empat sama dengan enam.'
),
(
  'k1-mtk-08-12', 'k1-mtk-08', 'choose_correct', '... - 3 = 5. Angka yang tepat untuk mengisi titik-titik adalah...', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 2, 10, 'Delapan dikurangi tiga sama dengan lima (atau 5+3=8).'
),
(
  'k1-mtk-08-13', 'k1-mtk-08', 'choose_correct', 'Manakah pengurangan yang hasilnya 4?', '["7 - 2","8 - 4","9 - 6","6 - 3"]'::jsonb, '"8 - 4"'::jsonb, 2, 10, '8 - 4 = 4. Yang lain hasilnya 5, 3, 3.'
),
(
  'k1-mtk-08-14', 'k1-mtk-08', 'choose_correct', 'Manakah pengurangan yang hasilnya BUKAN 2?', '["5 - 3","6 - 4","7 - 5","8 - 5"]'::jsonb, '"8 - 5"'::jsonb, 2, 10, '8 - 5 = 3, bukan 2.'
),
(
  'k1-mtk-08-15', 'k1-mtk-08', 'choose_correct', '9 - 2 - 1 = ...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 2, 10, 'Kurangi berurutan: 9 - 2 = 7, lalu 7 - 1 = 6.'
),
(
  'k1-mtk-08-16', 'k1-mtk-08', 'choose_correct', '10 - 5 - 3 = ...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 2, 10, '10 - 5 = 5. Lalu 5 - 3 = 2.'
),
(
  'k1-mtk-08-17', 'k1-mtk-08', 'choose_correct', 'Pernyataan yang BENAR adalah...', '["7 - 3 = 5","8 - 2 = 5","9 - 4 = 5","10 - 6 = 5"]'::jsonb, '"9 - 4 = 5"'::jsonb, 2, 10, '9 - 4 hasilnya benar 5.'
),
(
  'k1-mtk-08-18', 'k1-mtk-08', 'choose_correct', 'Hitunglah: 10 - 2 - 2 - 2 = ...', '["2","4","6","8"]'::jsonb, '"4"'::jsonb, 3, 10, '10-2=8. 8-2=6. 6-2=4.'
),
(
  'k1-mtk-08-19', 'k1-mtk-08', 'choose_correct', 'Aku bilangan hasil dari (8 - 3) dikurangi (4 - 2). Berapakah aku?', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 3, 10, '8-3=5. 4-2=2. Lalu 5 - 2 = 3.'
),
(
  'k1-mtk-08-20', 'k1-mtk-08', 'choose_correct', 'Manakah dua pengurangan yang memiliki hasil SAMA?', '["(9-4) dan (7-3)","(10-5) dan (8-3)","(8-2) dan (9-4)","(6-1) dan (10-4)"]'::jsonb, '"(10-5) dan (8-3)"'::jsonb, 3, 10, '10-5=5 dan 8-3=5. Keduanya hasilnya sama.'
),
(
  'k1-mtk-09-01', 'k1-mtk-09', 'choose_correct', 'Bangun datar yang memiliki 3 sisi dan 3 sudut tajam disebut...', '["Lingkaran","Persegi","Segitiga","Bintang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Segi-tiga memiliki 3 sisi dan 3 sudut.'
),
(
  'k1-mtk-09-02', 'k1-mtk-09', 'choose_correct', 'Bangun datar yang berbentuk bulat penuh seperti roda sepeda adalah...', '["Persegi","Lingkaran","Segitiga","Persegi Panjang"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Lingkaran berbentuk bulat penuh tanpa sudut.'
),
(
  'k1-mtk-09-03', 'k1-mtk-09', 'choose_correct', 'Bangun datar yang memiliki 4 sisi sama panjang seperti papan catur adalah...', '["Persegi","Persegi Panjang","Lingkaran","Segitiga"]'::jsonb, '"Persegi"'::jsonb, 1, 10, 'Persegi (segi empat) memiliki 4 sisi yang ukurannya sama panjang.'
),
(
  'k1-mtk-09-04', 'k1-mtk-09', 'choose_correct', 'Pintu rumah dan buku tulis umumnya berbentuk...', '["Lingkaran","Segitiga","Persegi","Persegi Panjang"]'::jsonb, '"Persegi Panjang"'::jsonb, 1, 10, 'Persegi panjang memiliki 4 sisi, namun ada sepasang sisi yang lebih panjang (panjang dan lebar berbeda).'
),
(
  'k1-mtk-09-05', 'k1-mtk-09', 'choose_correct', 'Uang logam atau uang koin berbentuk...', '["Segitiga","Persegi","Lingkaran","Bintang"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Uang logam berbentuk bulat (lingkaran).'
),
(
  'k1-mtk-09-06', 'k1-mtk-09', 'choose_correct', 'Roda mobil berbentuk...', '["Lingkaran","Persegi","Persegi Panjang","Segitiga"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Agar bisa menggelinding, roda harus berbentuk lingkaran.'
),
(
  'k1-mtk-09-07', 'k1-mtk-09', 'choose_correct', 'Berapa jumlah sudut pada bangun Persegi?', '["0","3","4","5"]'::jsonb, '"4"'::jsonb, 1, 10, 'Persegi memiliki 4 sudut siku-siku.'
),
(
  'k1-mtk-09-08', 'k1-mtk-09', 'choose_correct', 'Berapa jumlah sudut pada Lingkaran?', '["0","1","2","4"]'::jsonb, '"0"'::jsonb, 1, 10, 'Lingkaran terdiri dari garis lengkung dan tidak memiliki sudut.'
),
(
  'k1-mtk-09-09', 'k1-mtk-09', 'choose_correct', 'Potongan pizza (seiris) biasanya berbentuk menyerupai...', '["Lingkaran","Segitiga","Persegi","Persegi Panjang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Potongan pizza memusat ke ujung, membentuk sudut tajam mirip segitiga.'
),
(
  'k1-mtk-09-10', 'k1-mtk-09', 'choose_correct', 'Benda di sekitarmu yang berbentuk persegi panjang adalah...', '["Bola basket","Papan tulis","Koin seribu rupiah","Jam dinding bulat"]'::jsonb, '"Papan tulis"'::jsonb, 1, 10, 'Papan tulis memanjang ke samping, berbentuk persegi panjang.'
),
(
  'k1-mtk-09-11', 'k1-mtk-09', 'choose_correct', 'Sebuah bangun memiliki 4 sisi. Dua sisi saling berhadapan ukurannya lebih panjang daripada dua sisi lainnya. Bangun apakah itu?', '["Persegi","Persegi Panjang","Lingkaran","Segitiga"]'::jsonb, '"Persegi Panjang"'::jsonb, 2, 10, 'Ciri utama persegi panjang adalah sisi yang berhadapan sama panjang, tapi panjang tidak sama dengan lebar.'
),
(
  'k1-mtk-09-12', 'k1-mtk-09', 'choose_correct', 'Jika kamu memotong kertas berbentuk persegi dari sudut ke sudut yang berseberangan secara menyilang, kamu akan mendapatkan dua buah...', '["Lingkaran","Persegi","Segitiga","Bintang"]'::jsonb, '"Segitiga"'::jsonb, 2, 10, 'Persegi yang dipotong diagonalnya membelah dua akan menjadi 2 segitiga.'
),
(
  'k1-mtk-09-13', 'k1-mtk-09', 'choose_correct', 'Rambu lalu lintas "Hati-hati (Warning)" berwarna kuning yang sering ada di pinggir jalan biasanya berbentuk...', '["Lingkaran","Segitiga atau Belah Ketupat","Bintang","Segi lima"]'::jsonb, '"Segitiga atau Belah Ketupat"'::jsonb, 2, 10, 'Rambu peringatan banyak yang berbentuk segitiga tegak atau belah ketupat.'
),
(
  'k1-mtk-09-14', 'k1-mtk-09', 'choose_correct', 'Manakah kelompok benda yang SEMUANYA berbentuk lingkaran?', '["Bola, Papan tulis, Koin","Koin, Jam dinding bulat, Roda","Buku, Meja, Pintu","Penggaris segitiga, Atap rumah, Pizza"]'::jsonb, '"Koin, Jam dinding bulat, Roda"'::jsonb, 2, 10, 'Ketiga benda tersebut bentuk dasarnya bulat/lingkaran.'
),
(
  'k1-mtk-09-15', 'k1-mtk-09', 'choose_correct', 'Kertas origami (kertas lipat) biasanya dijual dengan bentuk dasar...', '["Persegi","Segitiga","Lingkaran","Persegi Panjang"]'::jsonb, '"Persegi"'::jsonb, 2, 10, 'Kertas lipat standar berbentuk bujur sangkar / persegi (keempat sisi sama).'
),
(
  'k1-mtk-09-16', 'k1-mtk-09', 'choose_correct', 'Layang-layang yang sering kamu mainkan bentuk dasarnya adalah gabungan dari...', '["Dua lingkaran","Dua persegi","Dua segitiga","Dua bintang"]'::jsonb, '"Dua segitiga"'::jsonb, 2, 10, 'Bentuk layang-layang terbangun dari dua segitiga (atas dan bawah) yang disatukan alasnya.'
),
(
  'k1-mtk-09-17', 'k1-mtk-09', 'choose_correct', 'Matahari saat kita gambar di atas kertas dengan krayon akan mengambil bentuk dasar...', '["Segitiga","Lingkaran","Persegi","Persegi Panjang"]'::jsonb, '"Lingkaran"'::jsonb, 2, 10, 'Matahari berbentuk bulat, jadi digambar sebagai lingkaran.'
),
(
  'k1-mtk-09-18', 'k1-mtk-09', 'choose_correct', 'Aku tidak memiliki sudut (pojokan). Jika kamu meletakkanku di lantai yang miring, aku akan menggelinding dengan mudah. Aku adalah...', '["Persegi","Persegi Panjang","Segitiga","Lingkaran"]'::jsonb, '"Lingkaran"'::jsonb, 3, 10, 'Tanpa sudut dan bisa menggelinding adalah sifat dari bangun lingkaran/bulat.'
),
(
  'k1-mtk-09-19', 'k1-mtk-09', 'choose_correct', 'Berapa banyak potongan segitiga yang dibutuhkan untuk menyusun sebuah bangun berbentuk persegi (membelah dari ujung ke ujung bersilangan)?', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 3, 10, 'Jika ditarik dua garis diagonal (silang X) pada persegi, akan terbentuk 4 segitiga.'
),
(
  'k1-mtk-09-20', 'k1-mtk-09', 'choose_correct', 'Dinding kamarmu dilapisi ubin keramik yang kotak-kotak berukuran sama. Bentuk satu ubin keramik itu adalah...', '["Lingkaran","Persegi","Segitiga","Persegi Panjang"]'::jsonb, '"Persegi"'::jsonb, 3, 10, 'Ubin keramik lantai/dinding standar berbentuk kotak dengan sisi sama panjang (persegi).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
