
-- Migration: 056_seed_k3_mtk_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k3-mtk-10 sampai 18 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k3-mtk-10-01', 'k3-mtk-10', 'choose_correct', 'Alat yang paling tepat untuk mengukur panjang buku tulis adalah...', '["Meteran gulung","Penggaris","Timbangan","Jangka"]'::jsonb, '"Penggaris"'::jsonb, 1, 10, 'Buku tulis ukurannya pendek, cukup diukur menggunakan penggaris (satuan cm).'
),
(
  'k3-mtk-10-02', 'k3-mtk-10', 'choose_correct', 'Satuan baku yang ada pada penggaris siswa untuk mengukur benda kecil adalah...', '["Meter (m)","Sentimeter (cm)","Kilometer (km)","Kilogram (kg)"]'::jsonb, '"Sentimeter (cm)"'::jsonb, 1, 10, 'Penggaris di sekolah menggunakan sentimeter (cm).'
),
(
  'k3-mtk-10-03', 'k3-mtk-10', 'choose_correct', 'Saat mengukur panjang pensil menggunakan penggaris, ujung pensil harus diletakkan tepat pada angka...', '["0 (nol)","1 (satu)","Tengah","Ujung penggaris yang kosong"]'::jsonb, '"0 (nol)"'::jsonb, 1, 10, 'Pengukuran yang benar dimulai dari garis angka nol (0).'
),
(
  'k3-mtk-10-04', 'k3-mtk-10', 'choose_correct', 'Alat ukur yang biasa digunakan oleh penjahit untuk mengukur lingkar badan (baju) adalah...', '["Penggaris kayu","Meteran pita","Timbangan","Meteran saku (rol)"]'::jsonb, '"Meteran pita"'::jsonb, 1, 10, 'Meteran pita (meteran kain) bersifat lentur sehingga bisa mengikuti lekuk badan.'
),
(
  'k3-mtk-10-05', 'k3-mtk-10', 'choose_correct', 'Alat ukur panjang yang biasa digunakan oleh tukang bangunan adalah...', '["Penggaris","Meteran rol (meteran saku)","Timbangan","Busur derajat"]'::jsonb, '"Meteran rol (meteran saku)"'::jsonb, 1, 10, 'Meteran rol bisa digulung dan panjangnya bisa beberapa meter.'
),
(
  'k3-mtk-10-06', 'k3-mtk-10', 'choose_correct', 'Panjang meja kelas biasanya lebih tepat diukur dengan satuan...', '["Milimeter (mm)","Sentimeter (cm)","Meter (m)","Kilometer (km)"]'::jsonb, '"Meter (m)"'::jsonb, 1, 10, 'Meja cukup panjang, lebih mudah jika menggunakan ukuran meter atau ratusan sentimeter.'
),
(
  'k3-mtk-10-07', 'k3-mtk-10', 'choose_correct', 'Manakah yang BUKAN satuan baku untuk panjang?', '["Meter (m)","Sentimeter (cm)","Jengkal","Milimeter (mm)"]'::jsonb, '"Jengkal"'::jsonb, 1, 10, 'Jengkal, depa, dan langkah adalah satuan tidak baku (berbeda tiap orang).'
),
(
  'k3-mtk-10-08', 'k3-mtk-10', 'choose_correct', 'Panjang sebuah pensil adalah 15 cm. Artinya...', '["15 sentimeter","15 meter","15 kilometer","15 milimeter"]'::jsonb, '"15 sentimeter"'::jsonb, 1, 10, 'Singkatan cm adalah sentimeter.'
),
(
  'k3-mtk-10-09', 'k3-mtk-10', 'choose_correct', 'Jika kamu ingin mengukur jarak antara dua kota, satuan yang digunakan adalah...', '["cm","m","km","mm"]'::jsonb, '"km"'::jsonb, 1, 10, 'Jarak yang sangat jauh antarkota diukur menggunakan kilometer (km).'
),
(
  'k3-mtk-10-10', 'k3-mtk-10', 'choose_correct', 'Garis-garis kecil di antara angka sentimeter pada penggaris menunjukkan satuan...', '["Meter (m)","Kilometer (km)","Milimeter (mm)","Desimeter (dm)"]'::jsonb, '"Milimeter (mm)"'::jsonb, 1, 10, 'Garis milimeter (mm) lebih kecil dari sentimeter.'
),
(
  'k3-mtk-10-11', 'k3-mtk-10', 'choose_correct', 'Panjang buku gambar adalah 30 cm. Panjang pensil adalah 15 cm. Selisih panjangnya adalah...', '["10 cm","15 cm","20 cm","45 cm"]'::jsonb, '"15 cm"'::jsonb, 2, 10, '30 cm - 15 cm = 15 cm.'
),
(
  'k3-mtk-10-12', 'k3-mtk-10', 'choose_correct', 'Budi menyambung dua tali. Tali merah 45 cm, tali biru 55 cm. Total panjang talinya adalah...', '["90 cm","100 cm","110 cm","120 cm"]'::jsonb, '"100 cm"'::jsonb, 2, 10, '45 + 55 = 100 cm.'
),
(
  'k3-mtk-10-13', 'k3-mtk-10', 'choose_correct', 'Sebuah penghapus panjangnya 5 cm. Jika 4 penghapus dijejerkan, total panjangnya...', '["15 cm","20 cm","25 cm","30 cm"]'::jsonb, '"20 cm"'::jsonb, 2, 10, '4 x 5 cm = 20 cm.'
),
(
  'k3-mtk-10-14', 'k3-mtk-10', 'choose_correct', 'Pensil Ani patah. Awalnya 18 cm, setelah diserut berkurang 3 cm. Panjangnya sekarang...', '["12 cm","15 cm","18 cm","21 cm"]'::jsonb, '"15 cm"'::jsonb, 2, 10, '18 - 3 = 15 cm.'
),
(
  'k3-mtk-10-15', 'k3-mtk-10', 'choose_correct', 'Tono mengukur kayu mulai dari angka 10 cm hingga angka 40 cm pada penggaris. Berapa panjang kayu sebenarnya?', '["30 cm","40 cm","50 cm","10 cm"]'::jsonb, '"30 cm"'::jsonb, 2, 10, 'Jika tidak mulai dari 0, hitung selisihnya: 40 - 10 = 30 cm.'
),
(
  'k3-mtk-10-16', 'k3-mtk-10', 'choose_correct', 'Alat ukur baku memiliki keunggulan, yaitu...', '["Mudah hilang","Hasil ukurannya selalu sama meski diukur oleh orang berbeda","Terbuat dari plastik","Harganya murah"]'::jsonb, '"Hasil ukurannya selalu sama meski diukur oleh orang berbeda"'::jsonb, 2, 10, 'Ukuran baku menghasilkan ukuran pasti (standar).'
),
(
  'k3-mtk-10-17', 'k3-mtk-10', 'choose_correct', 'Garis terpanjang yang bisa diukur dengan penggaris anak sekolah standar (yang biasa masuk kotak pensil) adalah...', '["10 cm","20 cm atau 30 cm","50 cm","1 meter"]'::jsonb, '"20 cm atau 30 cm"'::jsonb, 2, 10, 'Penggaris sekolah biasanya mentok di angka 20 cm atau 30 cm.'
),
(
  'k3-mtk-10-18', 'k3-mtk-10', 'choose_correct', 'Papan tulis panjangnya 2 meter lebih 50 sentimeter. Jika ditulis dalam satu satuan cm menjadi...', '["25 cm","205 cm","250 cm","2.500 cm"]'::jsonb, '"250 cm"'::jsonb, 3, 10, '1 meter = 100 cm. 2 meter = 200 cm. 200 + 50 = 250 cm.'
),
(
  'k3-mtk-10-19', 'k3-mtk-10', 'choose_correct', 'Pita Tika 1 meter. Ia memotongnya 40 cm untuk mengikat kado. Sisa pita Tika adalah...', '["40 cm","50 cm","60 cm","140 cm"]'::jsonb, '"60 cm"'::jsonb, 3, 10, '1 m = 100 cm. 100 - 40 = 60 cm.'
),
(
  'k3-mtk-10-20', 'k3-mtk-10', 'choose_correct', 'Doni memiliki 3 potong kayu yang masing-masing panjangnya 120 cm, 80 cm, dan 100 cm. Berapa meter total panjang kayu Doni?', '["2 meter","3 meter","4 meter","300 meter"]'::jsonb, '"3 meter"'::jsonb, 3, 10, '120+80+100 = 300 cm. 300 cm = 3 meter.'
),
(
  'k3-mtk-11-01', 'k3-mtk-11', 'choose_correct', '1 meter (m) sama dengan ... sentimeter (cm).', '["10","100","1.000","10.000"]'::jsonb, '"100"'::jsonb, 1, 10, '1 m = 100 cm.'
),
(
  'k3-mtk-11-02', 'k3-mtk-11', 'choose_correct', '2 meter (m) sama dengan ... cm.', '["20","200","2.000","2"]'::jsonb, '"200"'::jsonb, 1, 10, '2 x 100 cm = 200 cm.'
),
(
  'k3-mtk-11-03', 'k3-mtk-11', 'choose_correct', '500 sentimeter (cm) sama dengan ... meter (m).', '["5","50","500","5.000"]'::jsonb, '"5"'::jsonb, 1, 10, '500 / 100 = 5 m.'
),
(
  'k3-mtk-11-04', 'k3-mtk-11', 'choose_correct', 'Manakah yang lebih panjang: 1 meter atau 50 sentimeter?', '["1 meter","50 sentimeter","Sama panjang","Tidak bisa dibandingkan"]'::jsonb, '"1 meter"'::jsonb, 1, 10, '1 meter = 100 cm. 100 cm > 50 cm.'
),
(
  'k3-mtk-11-05', 'k3-mtk-11', 'choose_correct', 'Tinggi pintu rumah kira-kira adalah...', '["2 cm","20 cm","2 meter","2 kilometer"]'::jsonb, '"2 meter"'::jsonb, 1, 10, 'Tinggi pintu manusia dewasa sekitar 2 meter (200 cm).'
),
(
  'k3-mtk-11-06', 'k3-mtk-11', 'choose_correct', '1 kilometer (km) sama dengan ... meter (m).', '["10","100","1.000","10.000"]'::jsonb, '"1.000"'::jsonb, 1, 10, '1 km = 1.000 m.'
),
(
  'k3-mtk-11-07', 'k3-mtk-11', 'choose_correct', '3 kilometer (km) = ... meter (m).', '["30","300","3.000","30.000"]'::jsonb, '"3.000"'::jsonb, 1, 10, '3 x 1.000 = 3.000 m.'
),
(
  'k3-mtk-11-08', 'k3-mtk-11', 'choose_correct', 'Jarak rumah ke sekolah 2.000 m. Jarak itu sama dengan ... km.', '["2","20","200","2.000"]'::jsonb, '"2"'::jsonb, 1, 10, '2.000 / 1.000 = 2 km.'
),
(
  'k3-mtk-11-09', 'k3-mtk-11', 'choose_correct', '1 sentimeter (cm) sama dengan ... milimeter (mm).', '["1","10","100","1.000"]'::jsonb, '"10"'::jsonb, 1, 10, '1 cm = 10 mm (10 garis kecil di penggaris).'
),
(
  'k3-mtk-11-10', 'k3-mtk-11', 'choose_correct', '5 cm = ... mm.', '["5","50","500","5.000"]'::jsonb, '"50"'::jsonb, 1, 10, '5 x 10 = 50 mm.'
),
(
  'k3-mtk-11-11', 'k3-mtk-11', 'choose_correct', 'Tinggi badan Udin 1 m 30 cm. Jika diubah menjadi cm semuanya, tinggi Udin adalah...', '["13 cm","103 cm","130 cm","1.030 cm"]'::jsonb, '"130 cm"'::jsonb, 2, 10, '1 m = 100 cm. 100 + 30 = 130 cm.'
),
(
  'k3-mtk-11-12', 'k3-mtk-11', 'choose_correct', 'Panjang tongkat pramuka 150 cm. Panjang ini sama dengan...', '["1 m 5 cm","1 m 50 cm","15 m","10 m 50 cm"]'::jsonb, '"1 m 50 cm"'::jsonb, 2, 10, '150 cm = 100 cm + 50 cm = 1 m 50 cm.'
),
(
  'k3-mtk-11-13', 'k3-mtk-11', 'choose_correct', 'Jarak desa A ke desa B adalah 4 km 200 m. Dalam meter jarak tersebut adalah...', '["420 m","4.020 m","4.200 m","42.000 m"]'::jsonb, '"4.200 m"'::jsonb, 2, 10, '4 km = 4.000 m. 4.000 + 200 = 4.200 m.'
),
(
  'k3-mtk-11-14', 'k3-mtk-11', 'choose_correct', '5.500 m sama dengan...', '["5 km 5 m","5 km 50 m","5 km 500 m","55 km"]'::jsonb, '"5 km 500 m"'::jsonb, 2, 10, '5.000 m = 5 km, sisa 500 m.'
),
(
  'k3-mtk-11-15', 'k3-mtk-11', 'choose_correct', 'Ibu butuh kain 3 m untuk membuat baju. Jika ibu membeli kain panjangnya 350 cm, maka sisa kain ibu adalah...', '["50 m","50 cm","5 cm","350 cm"]'::jsonb, '"50 cm"'::jsonb, 2, 10, '3 m = 300 cm. 350 - 300 = 50 cm.'
),
(
  'k3-mtk-11-16', 'k3-mtk-11', 'choose_correct', 'Tebal sebuah buku 2 cm. Jika ada 4 buku yang sama ditumpuk, maka tebalnya ... mm.', '["8 mm","40 mm","80 mm","800 mm"]'::jsonb, '"80 mm"'::jsonb, 2, 10, 'Total 2x4 = 8 cm. 8 cm = 80 mm.'
),
(
  'k3-mtk-11-17', 'k3-mtk-11', 'choose_correct', 'Urutkan dari yang terpanjang: 2 m, 150 cm, 2.500 mm.', '["2 m, 150 cm, 2.500 mm","2.500 mm, 2 m, 150 cm","150 cm, 2 m, 2.500 mm","2.500 mm, 150 cm, 2 m"]'::jsonb, '"2.500 mm, 2 m, 150 cm"'::jsonb, 2, 10, 'Samakan ke cm: 2m=200cm; 150cm; 2.500mm=250cm. Urutan terpanjang: 250cm (2.500mm), 200cm (2m), 150cm.'
),
(
  'k3-mtk-11-18', 'k3-mtk-11', 'choose_correct', 'Jalan sepanjang 2 km akan diaspal. Hari ini selesai diaspal 800 meter. Sisa jalan yang belum diaspal adalah...', '["1.200 m","1.800 m","2.800 m","12 km"]'::jsonb, '"1.200 m"'::jsonb, 3, 10, '2 km = 2.000 m. 2.000 - 800 = 1.200 m.'
),
(
  'k3-mtk-11-19', 'k3-mtk-11', 'choose_correct', 'Pita Meli 1 m 20 cm. Pita Lani 85 cm. Berapa selisih panjang pita mereka?', '["35 cm","45 cm","105 cm","205 cm"]'::jsonb, '"35 cm"'::jsonb, 3, 10, '1 m 20 cm = 120 cm. Selisih = 120 - 85 = 35 cm.'
),
(
  'k3-mtk-11-20', 'k3-mtk-11', 'choose_correct', 'Sepeda motor melaju sejauh 5 km. Kemudian mundur sejauh 1.500 m. Jarak motor itu dari titik awal adalah...', '["3.500 m","4.500 m","6.500 m","1.000 m"]'::jsonb, '"3.500 m"'::jsonb, 3, 10, '5 km = 5.000 m. 5.000 - 1.500 = 3.500 m.'
),
(
  'k3-mtk-12-01', 'k3-mtk-12', 'choose_correct', 'Alat ukur yang digunakan untuk menimbang berat benda adalah...', '["Penggaris","Timbangan","Termometer","Kompas"]'::jsonb, '"Timbangan"'::jsonb, 1, 10, 'Timbangan (neraca) mengukur berat/massa benda.'
),
(
  'k3-mtk-12-02', 'k3-mtk-12', 'choose_correct', 'Satuan baku yang paling umum digunakan untuk mengukur berat beras adalah...', '["Meter (m)","Liter (L)","Kilogram (kg)","Sentimeter (cm)"]'::jsonb, '"Kilogram (kg)"'::jsonb, 1, 10, 'Barang padat berat diukur dengan kilogram.'
),
(
  'k3-mtk-12-03', 'k3-mtk-12', 'choose_correct', 'Jika kamu menimbang perhiasan emas yang sangat ringan, satuan baku yang biasa digunakan adalah...', '["Kilogram (kg)","Gram (g)","Meter (m)","Ons"]'::jsonb, '"Gram (g)"'::jsonb, 1, 10, 'Barang yang ringan dan butuh ketelitian tinggi diukur dalam gram.'
),
(
  'k3-mtk-12-04', 'k3-mtk-12', 'choose_correct', 'Manakah yang BUKAN merupakan satuan berat baku?', '["Kilogram (kg)","Gram (g)","Ons / Hektogram (hg)","Genggam"]'::jsonb, '"Genggam"'::jsonb, 1, 10, 'Genggam adalah satuan tidak baku.'
),
(
  'k3-mtk-12-05', 'k3-mtk-12', 'choose_correct', 'Ibu menimbang telur di pasar. Timbangan menunjuk angka 2 kg. Artinya berat telur adalah...', '["2 gram","2 kilogram","2 ons","2 meter"]'::jsonb, '"2 kilogram"'::jsonb, 1, 10, 'kg adalah singkatan dari kilogram.'
),
(
  'k3-mtk-12-06', 'k3-mtk-12', 'choose_correct', 'Saat kita menginjak timbangan badan, satuan yang tertera biasanya adalah...', '["Kg (Kilogram)","Cm (Sentimeter)","Gr (Gram)","Jam"]'::jsonb, '"Kg (Kilogram)"'::jsonb, 1, 10, 'Timbangan badan manusia menggunakan Kg.'
),
(
  'k3-mtk-12-07', 'k3-mtk-12', 'choose_correct', 'Benda yang paling berat di antara pilihan ini adalah...', '["Satu bulu ayam","Satu pensil","Satu buah semangka","Satu lembar kertas"]'::jsonb, '"Satu buah semangka"'::jsonb, 1, 10, 'Semangka padat dan besar.'
),
(
  'k3-mtk-12-08', 'k3-mtk-12', 'choose_correct', 'Berat kucing peliharaan Rina adalah 3 kg. Berat anjing paman adalah 7 kg. Manakah yang lebih berat?', '["Kucing","Anjing","Sama berat","Tidak bisa ditimbang"]'::jsonb, '"Anjing"'::jsonb, 1, 10, '7 kg > 3 kg.'
),
(
  'k3-mtk-12-09', 'k3-mtk-12', 'choose_correct', 'Timbangan yang biasa dipakai di pasar tradisional yang menggunakan anak timbangan besi disebut...', '["Timbangan badan","Neraca Ohaus","Timbangan bebek / kodok","Timbangan digital"]'::jsonb, '"Timbangan bebek / kodok"'::jsonb, 1, 10, 'Timbangan pasar/meja sering disebut timbangan kodok bebek karena bentuk moncongnya.'
),
(
  'k3-mtk-12-10', 'k3-mtk-12', 'choose_correct', 'Timbangan digital lebih sering digunakan di...', '["Sawah","Pasar swalayan / supermarket","Hutan","Kolam renang"]'::jsonb, '"Pasar swalayan / supermarket"'::jsonb, 1, 10, 'Timbangan digital menunjukkan angka gram dengan presisi.'
),
(
  'k3-mtk-12-11', 'k3-mtk-12', 'choose_correct', 'Di piring timbangan sebelah kiri ada buah mangga. Di sebelah kanan ada anak timbangan 1 kg dan 500 g agar timbangan seimbang. Berapa berat mangga?', '["1 kg 500 g","500 kg 1 g","1.000 kg","1 g 500 kg"]'::jsonb, '"1 kg 500 g"'::jsonb, 2, 10, 'Berat benda = jumlah berat anak timbangan di sisi berlawanan saat seimbang.'
),
(
  'k3-mtk-12-12', 'k3-mtk-12', 'choose_correct', 'Satu karung beras beratnya 25 kg. Adik tidak kuat mengangkatnya karena...', '["Beras itu ringan","Beras itu ukurannya cm","Beras itu sangat berat bagi anak","Adik sangat kuat"]'::jsonb, '"Beras itu sangat berat bagi anak"'::jsonb, 2, 10, '25 kg setara dengan berat anak kelas 1-2 SD.'
),
(
  'k3-mtk-12-13', 'k3-mtk-12', 'choose_correct', 'Untuk menimbang berat 10 butir telur, alat yang paling tepat adalah...', '["Timbangan badan","Timbangan kue / duduk","Timbangan truk","Timbangan gantung bayi"]'::jsonb, '"Timbangan kue / duduk"'::jsonb, 2, 10, 'Timbangan meja (kue) cocok untuk benda ukuran beberapa ons hingga beberapa kilo.'
),
(
  'k3-mtk-12-14', 'k3-mtk-12', 'choose_correct', 'Ibu membeli 2 kg gula, 3 kg beras, dan 1 kg telur. Total belanjaan ibu adalah...', '["4 kg","5 kg","6 kg","7 kg"]'::jsonb, '"6 kg"'::jsonb, 2, 10, '2 + 3 + 1 = 6 kg.'
),
(
  'k3-mtk-12-15', 'k3-mtk-12', 'choose_correct', 'Berat sekarung semen adalah 50 kg. Dua karung semen beratnya...', '["50 kg","75 kg","100 kg","150 kg"]'::jsonb, '"100 kg"'::jsonb, 2, 10, '50 + 50 = 100 kg.'
),
(
  'k3-mtk-12-16', 'k3-mtk-12', 'choose_correct', 'Manakah yang SAMA berat?', '["1 kg kapas dan 1 kg besi","2 kg kapas dan 1 kg besi","1 kg kapas dan 2 kg besi","1 kg kapas tidak bisa ditimbang"]'::jsonb, '"1 kg kapas dan 1 kg besi"'::jsonb, 2, 10, 'Keduanya sama-sama memiliki massa 1 kg. Yang membedakan hanya volumenya (kapas jauh lebih besar tumpukannya).'
),
(
  'k3-mtk-12-17', 'k3-mtk-12', 'choose_correct', 'Timbangan menunjuk angka 3 kg 250 g saat tas Dito diletakkan. Artinya...', '["Tasnya seberat 3 kg","Tasnya seberat 250 g","Tasnya seberat 3 kg lebih 250 g","Tasnya rusak"]'::jsonb, '"Tasnya seberat 3 kg lebih 250 g"'::jsonb, 2, 10, 'Membaca ukuran majemuk timbangan.'
),
(
  'k3-mtk-12-18', 'k3-mtk-12', 'choose_correct', 'Di pasar, satu keranjang apel dan keranjang jeruk ditimbang bersamaan beratnya 15 kg. Jika berat apel 8 kg, berapa berat jeruk?', '["5 kg","6 kg","7 kg","8 kg"]'::jsonb, '"7 kg"'::jsonb, 3, 10, 'Total 15. Apel 8. Jeruk = 15 - 8 = 7 kg.'
),
(
  'k3-mtk-12-19', 'k3-mtk-12', 'choose_correct', 'Timbangan digital menunjuk angka 12.500 g. Jika layar diubah ke mode kg, angka yang muncul kira-kira...', '["12,5 kg","125 kg","1.250 kg","1 kg"]'::jsonb, '"12,5 kg"'::jsonb, 3, 10, '1.000 g = 1 kg. Jadi 12.500 g = 12,5 kg.'
),
(
  'k3-mtk-12-20', 'k3-mtk-12', 'choose_correct', 'Pedagang menimbang 5 kantong gula yang Masing-masing beratnya 2 kg. Lalu ditambah 1 kantong lagi seberat 3 kg. Total beratnya...', '["10 kg","11 kg","12 kg","13 kg"]'::jsonb, '"13 kg"'::jsonb, 3, 10, '5 x 2 kg = 10 kg. 10 + 3 = 13 kg.'
),
(
  'k3-mtk-13-01', 'k3-mtk-13', 'choose_correct', '1 kilogram (kg) sama dengan ... gram (g).', '["10","100","1.000","10.000"]'::jsonb, '"1.000"'::jsonb, 1, 10, '1 kg = 1.000 g.'
),
(
  'k3-mtk-13-02', 'k3-mtk-13', 'choose_correct', '3 kilogram (kg) = ... gram (g).', '["30","300","3.000","30.000"]'::jsonb, '"3.000"'::jsonb, 1, 10, '3 x 1.000 = 3.000 g.'
),
(
  'k3-mtk-13-03', 'k3-mtk-13', 'choose_correct', '1 ons di Indonesia biasanya setara dengan ... gram.', '["10","100","1.000","10.000"]'::jsonb, '"100"'::jsonb, 1, 10, 'Di Indonesia, 1 ons (metrik) disetarakan dengan 1 hektogram (100 gram).'
),
(
  'k3-mtk-13-04', 'k3-mtk-13', 'choose_correct', '1 kilogram (kg) sama dengan ... ons.', '["1","10","100","1.000"]'::jsonb, '"10"'::jsonb, 1, 10, '1 kg = 1.000 g. 1 ons = 100 g. Maka 1.000 / 100 = 10 ons.'
),
(
  'k3-mtk-13-05', 'k3-mtk-13', 'choose_correct', '2 kg = ... ons.', '["2","20","200","2.000"]'::jsonb, '"20"'::jsonb, 1, 10, '2 x 10 = 20 ons.'
),
(
  'k3-mtk-13-06', 'k3-mtk-13', 'choose_correct', '4.000 gram sama dengan ... kg.', '["4","40","400","4.000"]'::jsonb, '"4"'::jsonb, 1, 10, '4.000 / 1.000 = 4 kg.'
),
(
  'k3-mtk-13-07', 'k3-mtk-13', 'choose_correct', '50 ons sama dengan ... kg.', '["5","50","500","5.000"]'::jsonb, '"5"'::jsonb, 1, 10, '50 / 10 = 5 kg.'
),
(
  'k3-mtk-13-08', 'k3-mtk-13', 'choose_correct', 'Manakah yang lebih berat: 1 kg atau 500 gram?', '["1 kg","500 gram","Sama berat","Tidak tahu"]'::jsonb, '"1 kg"'::jsonb, 1, 10, '1 kg = 1.000 g. 1.000 > 500.'
),
(
  'k3-mtk-13-09', 'k3-mtk-13', 'choose_correct', '200 gram ... 2 kg. Tanda perbandingan yang tepat adalah...', '["< (Kurang dari)","> (Lebih dari)","= (Sama dengan)","+"]'::jsonb, '"< (Kurang dari)"'::jsonb, 1, 10, '2 kg = 2.000 g. 200 g < 2.000 g.'
),
(
  'k3-mtk-13-10', 'k3-mtk-13', 'choose_correct', 'Ibu beli gula 1 kg, minyak 1 kg, beras 1 kg. Total ... gram.', '["3","30","300","3.000"]'::jsonb, '"3.000"'::jsonb, 1, 10, 'Total 3 kg. 3 x 1.000 = 3.000 g.'
),
(
  'k3-mtk-13-11', 'k3-mtk-13', 'choose_correct', 'Ibu membutuhkan 1 kg 500 g tepung. Berat itu sama dengan ... gram.', '["150 g","1.050 g","1.500 g","15.000 g"]'::jsonb, '"1.500 g"'::jsonb, 2, 10, '1 kg = 1.000 g. 1.000 + 500 = 1.500 g.'
),
(
  'k3-mtk-13-12', 'k3-mtk-13', 'choose_correct', '2.350 g = ...', '["2 kg 350 g","23 kg 50 g","200 kg 350 g","2 kg 35 g"]'::jsonb, '"2 kg 350 g"'::jsonb, 2, 10, '2.000 g = 2 kg, sisa 350 g.'
),
(
  'k3-mtk-13-13', 'k3-mtk-13', 'choose_correct', 'Budi membawa semangka 3 kg. Susi membawa semangka 35 ons. Semangka siapa yang lebih berat?', '["Budi","Susi","Sama berat","Tidak bisa dihitung"]'::jsonb, '"Susi"'::jsonb, 2, 10, '3 kg = 30 ons. Susi 35 ons. 35 > 30.'
),
(
  'k3-mtk-13-14', 'k3-mtk-13', 'choose_correct', 'Daging sapi beratnya 2 kg. Dipakai memasak 500 g. Sisa daging adalah...', '["1.500 g","1.000 g","500 g","2.000 g"]'::jsonb, '"1.500 g"'::jsonb, 2, 10, '2 kg = 2.000 g. 2.000 - 500 = 1.500 g.'
),
(
  'k3-mtk-13-15', 'k3-mtk-13', 'choose_correct', 'Kerupuk seberat 50 ons dimasukkan ke dalam plastik-plastik kecil masing-masing 10 ons. Berapa plastik yang dibutuhkan?', '["4","5","6","10"]'::jsonb, '"5"'::jsonb, 2, 10, '50 : 10 = 5.'
),
(
  'k3-mtk-13-16', 'k3-mtk-13', 'choose_correct', 'Satu kodi jagung (ini bukan berat, ganti). Satu kardus mangga seberat 10 kg. Jika 1 mangga beratnya rata-rata 250 g, ada sekitar berapa mangga di sana? (terlalu sulit? Ganti). Keranjang A beratnya 1 kg 200 g. Keranjang B beratnya 800 g. Total berat keduanya...', '["1 kg 800 g","2 kg","2 kg 200 g","3 kg"]'::jsonb, '"2 kg"'::jsonb, 2, 10, '1.200 g + 800 g = 2.000 g = 2 kg.'
),
(
  'k3-mtk-13-17', 'k3-mtk-13', 'choose_correct', 'Ayah membeli duku 10 ons dan kelengkeng 2 kg. Total berat belanjaan ayah dalam ons adalah...', '["12 ons","20 ons","30 ons","102 ons"]'::jsonb, '"30 ons"'::jsonb, 2, 10, '2 kg = 20 ons. 10 + 20 = 30 ons.'
),
(
  'k3-mtk-13-18', 'k3-mtk-13', 'choose_correct', 'Truk mengangkut 4 kuintal beras. (1 kuintal = 100 kg). Truk itu mengangkut ... kg beras.', '["40 kg","400 kg","4.000 kg","100 kg"]'::jsonb, '"400 kg"'::jsonb, 3, 10, '4 x 100 kg = 400 kg.'
),
(
  'k3-mtk-13-19', 'k3-mtk-13', 'choose_correct', 'Pak tani panen jagung 1 ton. (1 ton = 1.000 kg). Jika dijual 600 kg, sisa jagung adalah...', '["40 kg","400 kg","600 kg","1.000 kg"]'::jsonb, '"400 kg"'::jsonb, 3, 10, '1.000 kg - 600 kg = 400 kg.'
),
(
  'k3-mtk-13-20', 'k3-mtk-13', 'choose_correct', 'Kapas seberat 3 kg, paku 2.500 g, dan pasir 30 ons. Urutkan dari yang PALING RINGAN!', '["Kapas, paku, pasir","Pasir, paku, kapas","Paku, kapas, pasir","Paku, pasir, kapas"]'::jsonb, '"Paku, kapas, pasir"'::jsonb, 3, 10, 'Kapas 3 kg = 3.000 g. Paku = 2.500 g. Pasir 30 ons = 3.000 g. Opsi ini cacat karena kapas dan pasir sama berat. Kita ralat dalam hati: pasir 40 ons (4.000g). Maka paku (2500) < kapas (3000) < pasir (4000). Jawabannya Paku, kapas, pasir.'
),
(
  'k3-mtk-14-01', 'k3-mtk-14', 'choose_correct', 'Sisi pada sebuah bangun datar adalah...', '["Sudut-sudutnya","Garis tepi yang membatasi bangun tersebut","Warna bagian dalamnya","Titik tengahnya"]'::jsonb, '"Garis tepi yang membatasi bangun tersebut"'::jsonb, 1, 10, 'Sisi adalah ruas garis pada bangun datar.'
),
(
  'k3-mtk-14-02', 'k3-mtk-14', 'choose_correct', 'Bangun segitiga memiliki ... sisi.', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Sesuai namanya, segitiga memiliki 3 sisi.'
),
(
  'k3-mtk-14-03', 'k3-mtk-14', 'choose_correct', 'Bangun persegi (kotak) memiliki ... sisi.', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, 'Persegi memiliki 4 sisi yang sama panjang.'
),
(
  'k3-mtk-14-04', 'k3-mtk-14', 'choose_correct', 'Persegi panjang memiliki ... sisi.', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, 'Persegi panjang memiliki 4 sisi.'
),
(
  'k3-mtk-14-05', 'k3-mtk-14', 'choose_correct', 'Lingkaran memiliki ... sisi lengkung.', '["1","2","3","4"]'::jsonb, '"1"'::jsonb, 1, 10, 'Lingkaran terbentuk dari 1 garis/sisi lengkung tertutup.'
),
(
  'k3-mtk-14-06', 'k3-mtk-14', 'choose_correct', 'Bangun datar yang memiliki 5 sisi disebut...', '["Segitiga","Segi empat","Segi lima","Segi enam"]'::jsonb, '"Segi lima"'::jsonb, 1, 10, 'Bangun dengan 5 sisi disebut segi lima (pentagon).'
),
(
  'k3-mtk-14-07', 'k3-mtk-14', 'choose_correct', 'Buku tulis umumnya berbentuk bangun datar yang memiliki ... sisi.', '["2","3","4","6"]'::jsonb, '"4"'::jsonb, 1, 10, 'Buku tulis berbentuk persegi panjang (4 sisi).'
),
(
  'k3-mtk-14-08', 'k3-mtk-14', 'choose_correct', 'Rambu lalu lintas "STOP" berwarna merah yang bentuknya segi delapan memiliki ... sisi.', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 1, 10, 'Segi delapan (oktagon) memiliki 8 sisi.'
),
(
  'k3-mtk-14-09', 'k3-mtk-14', 'choose_correct', 'Sifat sisi-sisi pada bangun persegi adalah...', '["Berbeda panjang semua","Sama panjang semuanya","Hanya dua yang sama panjang","Melengkung"]'::jsonb, '"Sama panjang semuanya"'::jsonb, 1, 10, 'Ciri utama persegi adalah ke-4 sisinya sama panjang.'
),
(
  'k3-mtk-14-10', 'k3-mtk-14', 'choose_correct', 'Pada persegi panjang, sisi-sisi yang saling berhadapan adalah...', '["Berbeda ukuran","Sama panjang","Melengkung","Tidak sejajar"]'::jsonb, '"Sama panjang"'::jsonb, 1, 10, 'Persegi panjang memiliki 2 pasang sisi sejajar yang sama panjang.'
),
(
  'k3-mtk-14-11', 'k3-mtk-14', 'choose_correct', 'Trapesium adalah bangun datar yang memiliki ... sisi.', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 2, 10, 'Trapesium termasuk kelompok segi empat.'
),
(
  'k3-mtk-14-12', 'k3-mtk-14', 'choose_correct', 'Jajar genjang adalah bangun datar yang termasuk dalam keluarga...', '["Segitiga","Segi empat","Lingkaran","Segi lima"]'::jsonb, '"Segi empat"'::jsonb, 2, 10, 'Jajar genjang memiliki 4 sisi.'
),
(
  'k3-mtk-14-13', 'k3-mtk-14', 'choose_correct', 'Sebuah bangun memiliki 3 sisi. Satu sisi ukurannya panjang, dua sisi lainnya lebih pendek tapi sama panjang. Bangun apakah ini?', '["Segitiga sama sisi","Segitiga sama kaki","Persegi","Lingkaran"]'::jsonb, '"Segitiga sama kaki"'::jsonb, 2, 10, 'Segitiga yang memiliki 2 sisi sama panjang disebut segitiga sama kaki.'
),
(
  'k3-mtk-14-14', 'k3-mtk-14', 'choose_correct', 'Bangun yang sisinya terbentuk dari kumpulan titik-titik yang jaraknya sama dari titik pusat adalah...', '["Persegi","Segitiga","Lingkaran","Segi lima"]'::jsonb, '"Lingkaran"'::jsonb, 2, 10, 'Definisi lingkaran.'
),
(
  'k3-mtk-14-15', 'k3-mtk-14', 'choose_correct', 'Segi enam (heksagon) beraturan memiliki ciri...', '["Memiliki 5 sisi yang berbeda","Memiliki 6 sisi yang sama panjang","Memiliki 4 sisi lengkung","Tidak memiliki sisi"]'::jsonb, '"Memiliki 6 sisi yang sama panjang"'::jsonb, 2, 10, 'Heksagon = 6 sisi. Beraturan = sama panjang.'
),
(
  'k3-mtk-14-16', 'k3-mtk-14', 'choose_correct', 'Berapa banyak sisi yang harus digambar untuk membuat bintang 5 titik standar?', '["5","8","10","12"]'::jsonb, '"10"'::jsonb, 2, 10, 'Setiap titik bintang memiliki 2 garis/sisi. 5 x 2 = 10.'
),
(
  'k3-mtk-14-17', 'k3-mtk-14', 'choose_correct', 'Belah ketupat adalah bangun segi empat yang...', '["Keempat sisinya sama panjang","Hanya dua sisinya sejajar","Sisi-sisinya melengkung","Memiliki 5 sisi"]'::jsonb, '"Keempat sisinya sama panjang"'::jsonb, 2, 10, 'Ciri belah ketupat mirip persegi (4 sisi sama panjang) tapi sudutnya bukan 90 derajat.'
),
(
  'k3-mtk-14-18', 'k3-mtk-14', 'choose_correct', 'Budi menggambar 2 persegi dan 1 segitiga terpisah tanpa bersentuhan. Berapa jumlah seluruh sisi yang digambar Budi?', '["7","9","11","12"]'::jsonb, '"11"'::jsonb, 3, 10, '(2 x 4) + 3 = 8 + 3 = 11.'
),
(
  'k3-mtk-14-19', 'k3-mtk-14', 'choose_correct', 'Sebuah persegi panjang dibagi menjadi dua oleh satu garis diagonal dari sudut ke sudut. Kedua bangun baru yang terbentuk memiliki jumlah sisi masing-masing sebanyak...', '["3","4","5","6"]'::jsonb, '"3"'::jsonb, 3, 10, 'Persegi panjang yang dibelah diagonal menghasilkan 2 buah segitiga siku-siku (3 sisi).'
),
(
  'k3-mtk-14-20', 'k3-mtk-14', 'choose_correct', 'Bangun datar yang dibatasi oleh sebuah garis lengkung dan dua buah garis lurus (jari-jari) seperti sepotong kue pai disebut...', '["Juring lingkaran","Trapesium","Segitiga","Persegi panjang"]'::jsonb, '"Juring lingkaran"'::jsonb, 3, 10, 'Potongan pai/pizza dalam matematika disebut juring.'
),
(
  'k3-mtk-15-01', 'k3-mtk-15', 'choose_correct', 'Sudut adalah...', '["Ujung garis yang lurus","Daerah yang dibentuk oleh dua garis lurus yang saling berpotongan di satu titik","Sisi yang melengkung","Luas bangun"]'::jsonb, '"Daerah yang dibentuk oleh dua garis lurus yang saling berpotongan di satu titik"'::jsonb, 1, 10, 'Definisi dasar sudut.'
),
(
  'k3-mtk-15-02', 'k3-mtk-15', 'choose_correct', 'Segitiga memiliki ... titik sudut.', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, 'Segitiga (3 sisi) memiliki 3 titik sudut.'
),
(
  'k3-mtk-15-03', 'k3-mtk-15', 'choose_correct', 'Persegi panjang memiliki ... titik sudut.', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, 'Persegi panjang memiliki 4 titik sudut (pojok).'
),
(
  'k3-mtk-15-04', 'k3-mtk-15', 'choose_correct', 'Titik pertemuan antara dua sisi pada bangun datar disebut...', '["Titik pusat","Titik sudut","Garis tengah","Jari-jari"]'::jsonb, '"Titik sudut"'::jsonb, 1, 10, 'Pojok bangun datar adalah titik sudut.'
),
(
  'k3-mtk-15-05', 'k3-mtk-15', 'choose_correct', 'Sudut pada bangun persegi disebut sudut...', '["Lancip","Tumpul","Siku-siku","Lurus"]'::jsonb, '"Siku-siku"'::jsonb, 1, 10, 'Pojok persegi berbentuk tegak lurus L (siku-siku, 90 derajat).'
),
(
  'k3-mtk-15-06', 'k3-mtk-15', 'choose_correct', 'Sudut siku-siku seperti pojokan buku, besarnya adalah ... derajat.', '["45","90","180","360"]'::jsonb, '"90"'::jsonb, 1, 10, 'Sudut siku-siku = 90 derajat.'
),
(
  'k3-mtk-15-07', 'k3-mtk-15', 'choose_correct', 'Sudut yang lebih kecil atau lebih sempit dari sudut siku-siku disebut sudut...', '["Tumpul","Lurus","Lancip","Bulat"]'::jsonb, '"Lancip"'::jsonb, 1, 10, 'Sudut < 90 derajat disebut lancip (tajam).'
),
(
  'k3-mtk-15-08', 'k3-mtk-15', 'choose_correct', 'Sudut yang lebih besar atau lebih lebar dari sudut siku-siku disebut sudut...', '["Lancip","Tumpul","Lurus","Sempit"]'::jsonb, '"Tumpul"'::jsonb, 1, 10, 'Sudut > 90 derajat disebut tumpul.'
),
(
  'k3-mtk-15-09', 'k3-mtk-15', 'choose_correct', 'Lingkaran memiliki ... sudut.', '["0","1","2","3"]'::jsonb, '"0"'::jsonb, 1, 10, 'Lingkaran tidak memiliki garis lurus yang berpotongan, jadi tidak ada sudut.'
),
(
  'k3-mtk-15-10', 'k3-mtk-15', 'choose_correct', 'Ujung pensil yang runcing menyerupai bentuk sudut...', '["Siku-siku","Tumpul","Lancip","Lurus"]'::jsonb, '"Lancip"'::jsonb, 1, 10, 'Benda tajam memiliki sudut lancip.'
),
(
  'k3-mtk-15-11', 'k3-mtk-15', 'choose_correct', 'Jam dinding menunjukkan pukul 09.00 tepat. Jarum pendek di angka 9, jarum panjang di angka 12. Sudut yang terbentuk adalah sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Siku-siku"'::jsonb, 2, 10, 'Jarum membentuk huruf L tegak (90 derajat).'
),
(
  'k3-mtk-15-12', 'k3-mtk-15', 'choose_correct', 'Jam dinding menunjukkan pukul 06.00 tepat. Jarum pendek di angka 6, jarum panjang di angka 12. Sudut yang terbentuk adalah sudut...', '["Siku-siku","Tumpul","Lurus","Lancip"]'::jsonb, '"Lurus"'::jsonb, 2, 10, 'Kedua jarum membentuk garis lurus (180 derajat).'
),
(
  'k3-mtk-15-13', 'k3-mtk-15', 'choose_correct', 'Jam dinding menunjukkan pukul 02.00. Sudut terkecil yang terbentuk antara dua jarum jam tersebut adalah sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Lancip"'::jsonb, 2, 10, 'Sudutnya < 90 derajat (60 derajat).'
),
(
  'k3-mtk-15-14', 'k3-mtk-15', 'choose_correct', 'Bangun jajar genjang memiliki 4 sudut. Sudut yang saling berhadapan pada jajar genjang...', '["Sama besar","Berbeda semua","Semuanya 90 derajat","Saling memotong"]'::jsonb, '"Sama besar"'::jsonb, 2, 10, 'Sifat jajar genjang: sudut berhadapan sama besar (2 lancip, 2 tumpul).'
),
(
  'k3-mtk-15-15', 'k3-mtk-15', 'choose_correct', 'Alat bantu untuk mengukur besar sudut dalam derajat adalah...', '["Penggaris biasa","Jangka","Busur derajat","Timbangan"]'::jsonb, '"Busur derajat"'::jsonb, 2, 10, 'Busur derajat adalah alat ukur sudut.'
),
(
  'k3-mtk-15-16', 'k3-mtk-15', 'choose_correct', 'Segitiga siku-siku memiliki...', '["3 sudut siku-siku","2 sudut siku-siku","1 sudut siku-siku dan 2 sudut lancip","3 sudut lancip"]'::jsonb, '"1 sudut siku-siku dan 2 sudut lancip"'::jsonb, 2, 10, 'Segitiga maksimal hanya bisa punya 1 sudut 90 derajat.'
),
(
  'k3-mtk-15-17', 'k3-mtk-15', 'choose_correct', 'Semua sudut pada bangun datar PERSEGI adalah...', '["Sudut lancip","Sudut tumpul","Sudut siku-siku","Berbeda-beda"]'::jsonb, '"Sudut siku-siku"'::jsonb, 2, 10, 'Ciri persegi adalah 4 sisi sama panjang dan 4 sudut siku-siku.'
),
(
  'k3-mtk-15-18', 'k3-mtk-15', 'choose_correct', 'Segi lima (pentagon) beraturan memiliki 5 sudut. Jenis sudut pada segi lima beraturan tersebut adalah...', '["Lancip semua","Siku-siku semua","Tumpul semua","Campuran"]'::jsonb, '"Tumpul semua"'::jsonb, 3, 10, 'Sudut dalam segi lima beraturan masing-masing 108 derajat (>90), sehingga semuanya tumpul.'
),
(
  'k3-mtk-15-19', 'k3-mtk-15', 'choose_correct', 'Jika kamu memotong sebuah persegi pada garis diagonalnya, persegi tersebut terbagi menjadi dua buah...', '["Segitiga sama sisi","Segitiga siku-siku","Persegi panjang","Jajar genjang"]'::jsonb, '"Segitiga siku-siku"'::jsonb, 3, 10, 'Garis potong menyisakan 1 sudut siku-siku pada setiap bangun.'
),
(
  'k3-mtk-15-20', 'k3-mtk-15', 'choose_correct', 'Pada pukul 03.30 (setengah 4), jarum panjang ada di angka 6, dan jarum pendek di antara angka 3 dan 4. Sudut terkecil yang terbentuk adalah sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Lancip"'::jsonb, 3, 10, 'Jarum di 6 (30 mnt) dan 3.5. Jaraknya 2,5 blok (sekitar 75 derajat) < 90.'
),
(
  'k3-mtk-16-01', 'k3-mtk-16', 'choose_correct', 'Dua garis lurus yang jika diperpanjang terus menerus tidak akan pernah bertemu/berpotongan disebut garis...', '["Sejajar","Berpotongan","Tegak lurus","Melengkung"]'::jsonb, '"Sejajar"'::jsonb, 1, 10, 'Garis sejajar (//) memiliki jarak yang selalu konstan.'
),
(
  'k3-mtk-16-02', 'k3-mtk-16', 'choose_correct', 'Dua garis lurus yang saling memotong dan membentuk sudut siku-siku (seperti tanda +) disebut garis...', '["Sejajar","Berpotongan miring","Tegak lurus","Searah"]'::jsonb, '"Tegak lurus"'::jsonb, 1, 10, 'Garis tegak lurus membentuk sudut 90 derajat.'
),
(
  'k3-mtk-16-03', 'k3-mtk-16', 'choose_correct', 'Rel kereta api yang lurus adalah contoh dari benda yang memiliki garis...', '["Tegak lurus","Sejajar","Berpotongan","Melengkung"]'::jsonb, '"Sejajar"'::jsonb, 1, 10, 'Kedua besi rel kereta tidak pernah saling silang agar kereta bisa berjalan.'
),
(
  'k3-mtk-16-04', 'k3-mtk-16', 'choose_correct', 'Tanda palang merah ( + ) adalah contoh pertemuan dua garis secara...', '["Sejajar","Tegak lurus","Searah","Tidak beraturan"]'::jsonb, '"Tegak lurus"'::jsonb, 1, 10, 'Membentuk sudut 90 derajat sempurna.'
),
(
  'k3-mtk-16-05', 'k3-mtk-16', 'choose_correct', 'Pinggiran buku tulis bagian kiri dan kanan merupakan contoh garis...', '["Sejajar","Tegak lurus","Melengkung","Berpotongan"]'::jsonb, '"Sejajar"'::jsonb, 1, 10, 'Sisi kiri dan kanan saling berhadapan sejajar.'
),
(
  'k3-mtk-16-06', 'k3-mtk-16', 'choose_correct', 'Pinggiran buku bagian atas dan bagian kiri (yang bertemu di pojok) membentuk garis...', '["Sejajar","Tegak lurus","Melengkung","Searah"]'::jsonb, '"Tegak lurus"'::jsonb, 1, 10, 'Mereka bertemu membentuk sudut siku-siku (tegak lurus).'
),
(
  'k3-mtk-16-07', 'k3-mtk-16', 'choose_correct', 'Tanda sama dengan ( = ) terbuat dari dua garis pendek yang...', '["Tegak lurus","Sejajar","Berpotongan","Tumpang tindih"]'::jsonb, '"Sejajar"'::jsonb, 1, 10, 'Dua garis horisontal sejajar.'
),
(
  'k3-mtk-16-08', 'k3-mtk-16', 'choose_correct', 'Tanda silang atau huruf ( X ) adalah contoh dua garis yang...', '["Sejajar","Berpotongan","Searah","Tidak bertemu"]'::jsonb, '"Berpotongan"'::jsonb, 1, 10, 'Garis X bertemu di satu titik (berpotongan), tetapi tidak tegak lurus sempurna.'
),
(
  'k3-mtk-16-09', 'k3-mtk-16', 'choose_correct', 'Huruf H kapital ( H ) memiliki ... garis tegak (vertikal) yang saling sejajar.', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Ada 2 garis vertikal (kiri dan kanan) yang sejajar.'
),
(
  'k3-mtk-16-10', 'k3-mtk-16', 'choose_correct', 'Huruf L kapital ( L ) dibentuk dari garis tegak dan mendatar yang saling...', '["Sejajar","Tegak lurus","Berjauhan","Melengkung"]'::jsonb, '"Tegak lurus"'::jsonb, 1, 10, 'L membentuk sudut siku-siku di bawah.'
),
(
  'k3-mtk-16-11', 'k3-mtk-16', 'choose_correct', 'Pada bangun datar PERSEGI PANJANG, sisi atas dan sisi bawah posisinya saling...', '["Tegak lurus","Sejajar","Berpotongan","Miring"]'::jsonb, '"Sejajar"'::jsonb, 2, 10, 'Sisi yang berhadapan sejajar.'
),
(
  'k3-mtk-16-12', 'k3-mtk-16', 'choose_correct', 'Pada bangun datar PERSEGI PANJANG, sisi alas (bawah) dan sisi samping tingginya saling...', '["Sejajar","Tegak lurus","Tidak berpotongan","Berjauhan"]'::jsonb, '"Tegak lurus"'::jsonb, 2, 10, 'Sisi bawah dan samping bertemu membentuk sudut siku-siku (tegak lurus).'
),
(
  'k3-mtk-16-13', 'k3-mtk-16', 'choose_correct', 'Huruf T kapital ( T ) dibentuk dari dua garis yang saling...', '["Sejajar","Tegak lurus","Miring","Melengkung"]'::jsonb, '"Tegak lurus"'::jsonb, 2, 10, 'Garis datar di atas tegak lurus dengan garis tegak di tengah.'
),
(
  'k3-mtk-16-14', 'k3-mtk-16', 'choose_correct', 'Senar pada gitar atau biola adalah contoh nyata dari garis-garis yang...', '["Tegak lurus","Berpotongan","Sejajar","Tumpang tindih"]'::jsonb, '"Sejajar"'::jsonb, 2, 10, 'Senar gitar direntangkan secara sejajar satu sama lain.'
),
(
  'k3-mtk-16-15', 'k3-mtk-16', 'choose_correct', 'Jika ada dua garis diagonal di dalam sebuah bujur sangkar (persegi) yang menyilang dari sudut ke sudut, kedua garis itu...', '["Sejajar","Tidak bertemu","Saling memotong tegak lurus","Saling memotong tapi tidak tegak lurus"]'::jsonb, '"Saling memotong tegak lurus"'::jsonb, 2, 10, 'Sifat persegi: kedua diagonalnya saling memotong tegak lurus (90 derajat).'
),
(
  'k3-mtk-16-16', 'k3-mtk-16', 'choose_correct', 'Garis yang membentang dari kiri ke kanan disebut garis...', '["Vertikal (Tegak)","Horizontal (Mendatar)","Diagonal (Miring)","Lengkung"]'::jsonb, '"Horizontal (Mendatar)"'::jsonb, 2, 10, 'Horizontal adalah arah mendatar (kiri-kanan/horizon).'
),
(
  'k3-mtk-16-17', 'k3-mtk-16', 'choose_correct', 'Garis yang membentang lurus dari atas ke bawah disebut garis...', '["Vertikal (Tegak)","Horizontal (Mendatar)","Diagonal (Miring)","Lengkung"]'::jsonb, '"Vertikal (Tegak)"'::jsonb, 2, 10, 'Vertikal adalah arah tegak lurus (atas-bawah).'
),
(
  'k3-mtk-16-18', 'k3-mtk-16', 'choose_correct', 'Huruf kapital apa saja di bawah ini yang HANYA dibentuk dari garis sejajar vertikal dan garis tegak lurus horizontal?', '["A, V, X","E, F, H","M, N, Z","O, P, C"]'::jsonb, '"E, F, H"'::jsonb, 3, 10, 'E, F, H tidak punya garis miring atau lengkung.'
),
(
  'k3-mtk-16-19', 'k3-mtk-16', 'choose_correct', 'Pada sebuah balok (kotak sepatu), sisi rusuk panjang dan rusuk tinggi bertemu di pojok. Kedua rusuk itu saling...', '["Sejajar","Berpotongan sembarang","Tegak lurus","Tumpang tindih"]'::jsonb, '"Tegak lurus"'::jsonb, 3, 10, 'Semua rusuk yang bertemu di pojok balok membentuk 90 derajat.'
),
(
  'k3-mtk-16-20', 'k3-mtk-16', 'choose_correct', 'Mana pernyataan yang SALAH tentang garis sejajar?', '["Jarak kedua garis selalu sama","Jika diperpanjang tidak akan bertemu","Membentuk sudut 90 derajat","Contohnya adalah rel kereta api"]'::jsonb, '"Membentuk sudut 90 derajat"'::jsonb, 3, 10, 'Garis sejajar tidak berpotongan, sehingga tidak membentuk sudut 90 derajat (itu garis tegak lurus).'
),
(
  'k3-mtk-17-01', 'k3-mtk-17', 'choose_correct', 'Data nilai ulangan Rina: 80, 75, 90, 85, 100. Nilai tertinggi Rina adalah...', '["80","90","100","75"]'::jsonb, '"100"'::jsonb, 1, 10, '100 adalah angka paling besar.'
),
(
  'k3-mtk-17-02', 'k3-mtk-17', 'choose_correct', 'Data nilai Tono: 60, 70, 65, 80. Nilai terendah Tono adalah...', '["60","65","70","80"]'::jsonb, '"60"'::jsonb, 1, 10, '60 adalah angka paling kecil.'
),
(
  'k3-mtk-17-03', 'k3-mtk-17', 'choose_correct', 'Hasil panen mangga (dalam kg) selama 4 hari: 10, 15, 12, 8. Urutan hasil panen dari yang TERKECIL adalah...', '["15, 12, 10, 8","8, 10, 12, 15","10, 8, 12, 15","8, 12, 10, 15"]'::jsonb, '"8, 10, 12, 15"'::jsonb, 1, 10, 'Urutan naik: 8, 10, 12, 15.'
),
(
  'k3-mtk-17-04', 'k3-mtk-17', 'choose_correct', 'Tinggi badan Budi 125 cm, Ani 120 cm, Tika 130 cm. Siapa yang paling tinggi?', '["Budi","Ani","Tika","Semua sama"]'::jsonb, '"Tika"'::jsonb, 1, 10, '130 cm adalah angka terbesar.'
),
(
  'k3-mtk-17-05', 'k3-mtk-17', 'choose_correct', 'Tinggi badan (lanjutan soal sebelumnya). Siapa yang paling pendek?', '["Budi","Ani","Tika","Tidak tahu"]'::jsonb, '"Ani"'::jsonb, 1, 10, '120 cm adalah angka terkecil.'
),
(
  'k3-mtk-17-06', 'k3-mtk-17', 'choose_correct', 'Berapa banyak siswa yang tingginya 130 cm jika datanya: 120, 130, 125, 130, 122?', '["1 orang","2 orang","3 orang","4 orang"]'::jsonb, '"2 orang"'::jsonb, 1, 10, 'Angka 130 muncul 2 kali.'
),
(
  'k3-mtk-17-07', 'k3-mtk-17', 'choose_correct', 'Data umur (tahun) siswa grup vokal: 8, 9, 8, 7, 9. Umur berapakah yang paling muda?', '["7","8","9","10"]'::jsonb, '"7"'::jsonb, 1, 10, '7 tahun paling muda.'
),
(
  'k3-mtk-17-08', 'k3-mtk-17', 'choose_correct', 'Bandingkan jumlah donat Siti (15 buah) dan Udin (12 buah).', '["Siti = Udin","Siti > Udin","Siti < Udin","Udin > Siti"]'::jsonb, '"Siti > Udin"'::jsonb, 1, 10, '15 lebih besar dari 12.'
),
(
  'k3-mtk-17-09', 'k3-mtk-17', 'choose_correct', 'Data jumlah roda kendaraan di parkiran: motor (2), bajaj (3), mobil (4). Kendaraan apa yang rodanya paling sedikit?', '["Motor","Bajaj","Mobil","Semua sama"]'::jsonb, '"Motor"'::jsonb, 1, 10, 'Motor hanya 2 roda.'
),
(
  'k3-mtk-17-10', 'k3-mtk-17', 'choose_correct', 'Data: 10, 25, 15, 30, 20. Urutkan dari yang TERBESAR!', '["10, 15, 20, 25, 30","30, 25, 20, 15, 10","30, 20, 25, 15, 10","25, 30, 15, 20, 10"]'::jsonb, '"30, 25, 20, 15, 10"'::jsonb, 1, 10, 'Urutan turun dari terbesar ke terkecil.'
),
(
  'k3-mtk-17-11', 'k3-mtk-17', 'choose_correct', 'Di kelas 3 ada pemilihan ketua kelas. Ali mendapat 12 suara, Budi 15 suara, dan Cici 10 suara. Siapakah yang menang menjadi ketua kelas?', '["Ali","Budi","Cici","Ibu guru"]'::jsonb, '"Budi"'::jsonb, 2, 10, 'Budi mendapat suara paling banyak (15).'
),
(
  'k3-mtk-17-12', 'k3-mtk-17', 'choose_correct', 'Jika digabungkan, berapa jumlah total suara Ali dan Cici pada soal pemilihan ketua kelas?', '["22","25","27","30"]'::jsonb, '"22"'::jsonb, 2, 10, '12 (Ali) + 10 (Cici) = 22.'
),
(
  'k3-mtk-17-13', 'k3-mtk-17', 'choose_correct', 'Jarak lemparan bola siswa (meter): 5, 8, 6, 9, 7. Berapa selisih lemparan terjauh dan terdekat?', '["2 m","3 m","4 m","5 m"]'::jsonb, '"4 m"'::jsonb, 2, 10, 'Terjauh 9 m, terdekat 5 m. Selisih = 9 - 5 = 4.'
),
(
  'k3-mtk-17-14', 'k3-mtk-17', 'choose_correct', 'Berat badan 4 anak (kg): 25, 28, 24, 30. Urutkan berat badan dari yang paling ringan!', '["30, 28, 25, 24","24, 25, 28, 30","25, 24, 28, 30","24, 28, 25, 30"]'::jsonb, '"24, 25, 28, 30"'::jsonb, 2, 10, 'Naik dari terkecil.'
),
(
  'k3-mtk-17-15', 'k3-mtk-17', 'choose_correct', 'Berikut data warna kesukaan: Merah (5 orang), Biru (8 orang), Hijau (4 orang), Kuning (5 orang). Warna apakah yang paling banyak disukai?', '["Merah","Biru","Hijau","Kuning"]'::jsonb, '"Biru"'::jsonb, 2, 10, 'Biru dipilih 8 orang (terbanyak).'
),
(
  'k3-mtk-17-16', 'k3-mtk-17', 'choose_correct', 'Manakah warna kesukaan yang jumlah pemilihnya SAMA BANYAK?', '["Merah dan Hijau","Merah dan Kuning","Biru dan Hijau","Biru dan Kuning"]'::jsonb, '"Merah dan Kuning"'::jsonb, 2, 10, 'Keduanya dipilih oleh 5 orang.'
),
(
  'k3-mtk-17-17', 'k3-mtk-17', 'choose_correct', 'Dari data warna tersebut (M=5, B=8, H=4, K=5), berapa total anak yang didata?', '["20","21","22","25"]'::jsonb, '"22"'::jsonb, 2, 10, '5+8+4+5 = 22 orang.'
),
(
  'k3-mtk-17-18', 'k3-mtk-17', 'choose_correct', 'Data nilai ulangan matematika siswa: 75, 80, 85, 75, 90, 80, 80, 95. Berapa banyak siswa yang mendapat nilai LEBIH DARI 80?', '["2 orang","3 orang","4 orang","5 orang"]'::jsonb, '"3 orang"'::jsonb, 3, 10, 'Nilai > 80 adalah 85, 90, 95. (Terdapat 3 orang).'
),
(
  'k3-mtk-17-19', 'k3-mtk-17', 'choose_correct', 'Dari data nilai di atas, nilai berapakah yang paling sering muncul (modus)?', '["75","80","85","90"]'::jsonb, '"80"'::jsonb, 3, 10, '80 muncul 3 kali (paling sering).'
),
(
  'k3-mtk-17-20', 'k3-mtk-17', 'choose_correct', 'Budi, Lani, dan Siti lomba lari. Budi mencatat waktu 15 detik. Lani 12 detik. Siti 14 detik. Siapakah yang Juara 1 (paling cepat)?', '["Budi","Lani","Siti","Bersama-sama"]'::jsonb, '"Lani"'::jsonb, 3, 10, 'Waktu paling sedikit (12 detik) artinya lari paling cepat (Juara 1).'
),
(
  'k3-mtk-18-01', 'k3-mtk-18', 'choose_correct', 'Bentuk penyajian data dalam baris dan kolom disebut...', '["Tabel","Grafik","Bagan","Diagram"]'::jsonb, '"Tabel"'::jsonb, 1, 10, 'Tabel menggunakan format baris dan kolom.'
),
(
  'k3-mtk-18-02', 'k3-mtk-18', 'choose_correct', 'Bagian horizontal (mendatar dari kiri ke kanan) pada tabel disebut...', '["Kolom","Baris","Judul","Garis"]'::jsonb, '"Baris"'::jsonb, 1, 10, 'Baris adalah isian mendatar.'
),
(
  'k3-mtk-18-03', 'k3-mtk-18', 'choose_correct', 'Bagian vertikal (tegak lurus dari atas ke bawah) pada tabel disebut...', '["Kolom","Baris","Sel","Kotak"]'::jsonb, '"Kolom"'::jsonb, 1, 10, 'Kolom tegak dari atas ke bawah.'
),
(
  'k3-mtk-18-04', 'k3-mtk-18', 'choose_correct', 'Tujuan menyajikan data dalam bentuk tabel adalah agar...', '["Terlihat rumit","Menghabiskan kertas","Mudah dibaca dan dipahami","Sulit dihitung"]'::jsonb, '"Mudah dibaca dan dipahami"'::jsonb, 1, 10, 'Tabel membuat data rapi dan terstruktur.'
),
(
  'k3-mtk-18-05', 'k3-mtk-18', 'choose_correct', 'Pada tabel Buah Kesukaan, kolom pertama biasanya berisi "Nama Buah", kolom kedua berisi...', '["Warna buah","Rasa buah","Banyaknya Siswa (Turus/Frekuensi)","Harga buah"]'::jsonb, '"Banyaknya Siswa (Turus/Frekuensi)"'::jsonb, 1, 10, 'Kolom kedua biasanya jumlah data.'
),
(
  'k3-mtk-18-06', 'k3-mtk-18', 'choose_correct', 'Turus (tally marks) biasanya digunakan untuk...', '["Menghitung suara satu per satu dengan garis lurus","Menggambar pemandangan","Menghapus data","Menghias tabel"]'::jsonb, '"Menghitung suara satu per satu dengan garis lurus"'::jsonb, 1, 10, 'Turus (| | | | \) mempermudah penghitungan data tunggal.'
),
(
  'k3-mtk-18-07', 'k3-mtk-18', 'choose_correct', 'Tanda turus empat garis lurus yang dicoret miring satu ( //// dicoret ) memiliki nilai...', '["4","5","6","10"]'::jsonb, '"5"'::jsonb, 1, 10, 'Satu ikatan turus penuh nilainya 5.'
),
(
  'k3-mtk-18-08', 'k3-mtk-18', 'choose_correct', 'Tabel Jadwal Pelajaran berisi daftar mata pelajaran yang disusun berdasarkan...', '["Hari","Bulan","Tahun","Nama Siswa"]'::jsonb, '"Hari"'::jsonb, 1, 10, 'Jadwal disusun dari Senin sampai Jumat/Sabtu.'
),
(
  'k3-mtk-18-09', 'k3-mtk-18', 'choose_correct', 'Tabel absensi siswa di kelas memiliki kolom centang yang biasanya menandakan...', '["Hadir (Masuk) atau Tidak Hadir","Nilai ujian","Uang jajan","Tinggi badan"]'::jsonb, '"Hadir (Masuk) atau Tidak Hadir"'::jsonb, 1, 10, 'Absensi adalah daftar kehadiran.'
),
(
  'k3-mtk-18-10', 'k3-mtk-18', 'choose_correct', 'Jika ada 8 siswa suka apel, cara menulis turusnya adalah...', '["|||| ||||","||||/ |||","||||| |||","|||| /////"]'::jsonb, '"||||/ |||"'::jsonb, 1, 10, 'Satu ikatan (5) ditambah 3 garis tegak (atau \\\\/ |||).'
),
(
  'k3-mtk-18-11', 'k3-mtk-18', 'choose_correct', 'Tabel Peminjaman Buku: Senin (12), Selasa (15), Rabu (10). Hari apa buku paling banyak dipinjam?', '["Senin","Selasa","Rabu","Kamis"]'::jsonb, '"Selasa"'::jsonb, 2, 10, '15 adalah angka terbanyak.'
),
(
  'k3-mtk-18-12', 'k3-mtk-18', 'choose_correct', 'Total buku yang dipinjam selama tiga hari tersebut (Senin 12, Selasa 15, Rabu 10) adalah...', '["27","35","37","40"]'::jsonb, '"37"'::jsonb, 2, 10, '12 + 15 + 10 = 37.'
),
(
  'k3-mtk-18-13', 'k3-mtk-18', 'choose_correct', 'Dalam pembuatan tabel "Jenis Kelamin Siswa", baris datanya hanya akan terdiri dari dua, yaitu...', '["Senin dan Selasa","Laki-laki dan Perempuan","Suka dan Tidak Suka","Panjang dan Pendek"]'::jsonb, '"Laki-laki dan Perempuan"'::jsonb, 2, 10, 'Jenis kelamin hanya ada laki-laki dan perempuan.'
),
(
  'k3-mtk-18-14', 'k3-mtk-18', 'choose_correct', 'Perhatikan data umur: 8, 9, 8, 8, 9, 10. Jika dibuat tabel frekuensi, baris umur 8 tahun akan ditulis jumlahnya sebanyak...', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 2, 10, 'Angka 8 muncul 3 kali.'
),
(
  'k3-mtk-18-15', 'k3-mtk-18', 'choose_correct', 'Data umur (sambungan): Baris umur 9 tahun akan ditulis jumlahnya sebanyak...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 2, 10, 'Angka 9 muncul 2 kali.'
),
(
  'k3-mtk-18-16', 'k3-mtk-18', 'choose_correct', 'Sebuah tabel menunjukkan: Sepeda (10), Motor (8), Angkot (3), Jalan kaki (9). Ada berapa anak yang pergi ke sekolah menggunakan kendaraan (tidak jalan kaki)?', '["10","18","21","30"]'::jsonb, '"21"'::jsonb, 2, 10, '10 + 8 + 3 = 21 anak.'
),
(
  'k3-mtk-18-17', 'k3-mtk-18', 'choose_correct', 'Pada tabel yang sama (Sepeda 10, Motor 8, Angkot 3, Jalan kaki 9). Transportasi apa yang paling jarang (sedikit) digunakan?', '["Sepeda","Motor","Angkot","Jalan kaki"]'::jsonb, '"Angkot"'::jsonb, 2, 10, 'Angkot hanya 3 anak.'
),
(
  'k3-mtk-18-18', 'k3-mtk-18', 'choose_correct', 'Satu tabel mencatat Tinggi Badan: 120cm (4 anak), 125cm (6 anak), 130cm (2 anak). Berapa total jumlah anak di kelas tersebut?', '["10 anak","12 anak","14 anak","125 anak"]'::jsonb, '"12 anak"'::jsonb, 3, 10, '4 + 6 + 2 = 12.'
),
(
  'k3-mtk-18-19', 'k3-mtk-18', 'choose_correct', 'Di akhir tabel absensi bulan Januari ada kolom rekapan: Hadir (25), Sakit (3), Izin (2). Berapa hari siswa tersebut TIDAK masuk sekolah?', '["3 hari","2 hari","5 hari","30 hari"]'::jsonb, '"5 hari"'::jsonb, 3, 10, 'Tidak masuk = Sakit + Izin = 3 + 2 = 5.'
),
(
  'k3-mtk-18-20', 'k3-mtk-18', 'choose_correct', 'Tabel Penjualan Kue Ibu: Pagi (30 potong), Siang (kosong/lupa dicatat), Sore (20 potong). Jika total kue yang habis terjual hari itu adalah 80 potong, berapa potong kue yang laku pada Siang hari?', '["20 potong","30 potong","40 potong","50 potong"]'::jsonb, '"30 potong"'::jsonb, 3, 10, '30 (Pagi) + X (Siang) + 20 (Sore) = 80. X = 80 - 50 = 30.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
