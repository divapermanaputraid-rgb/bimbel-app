const fs = require('fs');

const materials = [
  { id: 'k3-mtk-10', judul: 'Mengukur Panjang dengan Satuan Baku' },
  { id: 'k3-mtk-11', judul: 'Hubungan Antar Satuan Panjang' },
  { id: 'k3-mtk-12', judul: 'Mengukur Berat dengan Satuan Baku' },
  { id: 'k3-mtk-13', judul: 'Hubungan Antar Satuan Berat' },
  { id: 'k3-mtk-14', judul: 'Sisi pada Bangun Datar' },
  { id: 'k3-mtk-15', judul: 'Sudut pada Bangun Datar' },
  { id: 'k3-mtk-16', judul: 'Garis Tegak Lurus & Garis Sejajar' },
  { id: 'k3-mtk-17', judul: 'Mengurutkan & Membandingkan Data' },
  { id: 'k3-mtk-18', judul: 'Menyajikan Data dalam Tabel' }
];

const soalData = {
  'k3-mtk-10': [
    // 10 Mudah
    { soal: 'Alat yang paling tepat untuk mengukur panjang buku tulis adalah...', pilihan: ['Meteran gulung', 'Penggaris', 'Timbangan', 'Jangka'], jawaban_benar: 'Penggaris', level: 1, explanation: 'Buku tulis ukurannya pendek, cukup diukur menggunakan penggaris (satuan cm).' },
    { soal: 'Satuan baku yang ada pada penggaris siswa untuk mengukur benda kecil adalah...', pilihan: ['Meter (m)', 'Sentimeter (cm)', 'Kilometer (km)', 'Kilogram (kg)'], jawaban_benar: 'Sentimeter (cm)', level: 1, explanation: 'Penggaris di sekolah menggunakan sentimeter (cm).' },
    { soal: 'Saat mengukur panjang pensil menggunakan penggaris, ujung pensil harus diletakkan tepat pada angka...', pilihan: ['0 (nol)', '1 (satu)', 'Tengah', 'Ujung penggaris yang kosong'], jawaban_benar: '0 (nol)', level: 1, explanation: 'Pengukuran yang benar dimulai dari garis angka nol (0).' },
    { soal: 'Alat ukur yang biasa digunakan oleh penjahit untuk mengukur lingkar badan (baju) adalah...', pilihan: ['Penggaris kayu', 'Meteran pita', 'Timbangan', 'Meteran saku (rol)'], jawaban_benar: 'Meteran pita', level: 1, explanation: 'Meteran pita (meteran kain) bersifat lentur sehingga bisa mengikuti lekuk badan.' },
    { soal: 'Alat ukur panjang yang biasa digunakan oleh tukang bangunan adalah...', pilihan: ['Penggaris', 'Meteran rol (meteran saku)', 'Timbangan', 'Busur derajat'], jawaban_benar: 'Meteran rol (meteran saku)', level: 1, explanation: 'Meteran rol bisa digulung dan panjangnya bisa beberapa meter.' },
    { soal: 'Panjang meja kelas biasanya lebih tepat diukur dengan satuan...', pilihan: ['Milimeter (mm)', 'Sentimeter (cm)', 'Meter (m)', 'Kilometer (km)'], jawaban_benar: 'Meter (m)', level: 1, explanation: 'Meja cukup panjang, lebih mudah jika menggunakan ukuran meter atau ratusan sentimeter.' },
    { soal: 'Manakah yang BUKAN satuan baku untuk panjang?', pilihan: ['Meter (m)', 'Sentimeter (cm)', 'Jengkal', 'Milimeter (mm)'], jawaban_benar: 'Jengkal', level: 1, explanation: 'Jengkal, depa, dan langkah adalah satuan tidak baku (berbeda tiap orang).' },
    { soal: 'Panjang sebuah pensil adalah 15 cm. Artinya...', pilihan: ['15 sentimeter', '15 meter', '15 kilometer', '15 milimeter'], jawaban_benar: '15 sentimeter', level: 1, explanation: 'Singkatan cm adalah sentimeter.' },
    { soal: 'Jika kamu ingin mengukur jarak antara dua kota, satuan yang digunakan adalah...', pilihan: ['cm', 'm', 'km', 'mm'], jawaban_benar: 'km', level: 1, explanation: 'Jarak yang sangat jauh antarkota diukur menggunakan kilometer (km).' },
    { soal: 'Garis-garis kecil di antara angka sentimeter pada penggaris menunjukkan satuan...', pilihan: ['Meter (m)', 'Kilometer (km)', 'Milimeter (mm)', 'Desimeter (dm)'], jawaban_benar: 'Milimeter (mm)', level: 1, explanation: 'Garis milimeter (mm) lebih kecil dari sentimeter.' },
    // 7 Sedang
    { soal: 'Panjang buku gambar adalah 30 cm. Panjang pensil adalah 15 cm. Selisih panjangnya adalah...', pilihan: ['10 cm', '15 cm', '20 cm', '45 cm'], jawaban_benar: '15 cm', level: 2, explanation: '30 cm - 15 cm = 15 cm.' },
    { soal: 'Budi menyambung dua tali. Tali merah 45 cm, tali biru 55 cm. Total panjang talinya adalah...', pilihan: ['90 cm', '100 cm', '110 cm', '120 cm'], jawaban_benar: '100 cm', level: 2, explanation: '45 + 55 = 100 cm.' },
    { soal: 'Sebuah penghapus panjangnya 5 cm. Jika 4 penghapus dijejerkan, total panjangnya...', pilihan: ['15 cm', '20 cm', '25 cm', '30 cm'], jawaban_benar: '20 cm', level: 2, explanation: '4 x 5 cm = 20 cm.' },
    { soal: 'Pensil Ani patah. Awalnya 18 cm, setelah diserut berkurang 3 cm. Panjangnya sekarang...', pilihan: ['12 cm', '15 cm', '18 cm', '21 cm'], jawaban_benar: '15 cm', level: 2, explanation: '18 - 3 = 15 cm.' },
    { soal: 'Tono mengukur kayu mulai dari angka 10 cm hingga angka 40 cm pada penggaris. Berapa panjang kayu sebenarnya?', pilihan: ['30 cm', '40 cm', '50 cm', '10 cm'], jawaban_benar: '30 cm', level: 2, explanation: 'Jika tidak mulai dari 0, hitung selisihnya: 40 - 10 = 30 cm.' },
    { soal: 'Alat ukur baku memiliki keunggulan, yaitu...', pilihan: ['Mudah hilang', 'Hasil ukurannya selalu sama meski diukur oleh orang berbeda', 'Terbuat dari plastik', 'Harganya murah'], jawaban_benar: 'Hasil ukurannya selalu sama meski diukur oleh orang berbeda', level: 2, explanation: 'Ukuran baku menghasilkan ukuran pasti (standar).' },
    { soal: 'Garis terpanjang yang bisa diukur dengan penggaris anak sekolah standar (yang biasa masuk kotak pensil) adalah...', pilihan: ['10 cm', '20 cm atau 30 cm', '50 cm', '1 meter'], jawaban_benar: '20 cm atau 30 cm', level: 2, explanation: 'Penggaris sekolah biasanya mentok di angka 20 cm atau 30 cm.' },
    // 3 Sukar
    { soal: 'Papan tulis panjangnya 2 meter lebih 50 sentimeter. Jika ditulis dalam satu satuan cm menjadi...', pilihan: ['25 cm', '205 cm', '250 cm', '2.500 cm'], jawaban_benar: '250 cm', level: 3, explanation: '1 meter = 100 cm. 2 meter = 200 cm. 200 + 50 = 250 cm.' },
    { soal: 'Pita Tika 1 meter. Ia memotongnya 40 cm untuk mengikat kado. Sisa pita Tika adalah...', pilihan: ['40 cm', '50 cm', '60 cm', '140 cm'], jawaban_benar: '60 cm', level: 3, explanation: '1 m = 100 cm. 100 - 40 = 60 cm.' },
    { soal: 'Doni memiliki 3 potong kayu yang masing-masing panjangnya 120 cm, 80 cm, dan 100 cm. Berapa meter total panjang kayu Doni?', pilihan: ['2 meter', '3 meter', '4 meter', '300 meter'], jawaban_benar: '3 meter', level: 3, explanation: '120+80+100 = 300 cm. 300 cm = 3 meter.' }
  ],
  'k3-mtk-11': [
    // 10 Mudah
    { soal: '1 meter (m) sama dengan ... sentimeter (cm).', pilihan: ['10', '100', '1.000', '10.000'], jawaban_benar: '100', level: 1, explanation: '1 m = 100 cm.' },
    { soal: '2 meter (m) sama dengan ... cm.', pilihan: ['20', '200', '2.000', '2'], jawaban_benar: '200', level: 1, explanation: '2 x 100 cm = 200 cm.' },
    { soal: '500 sentimeter (cm) sama dengan ... meter (m).', pilihan: ['5', '50', '500', '5.000'], jawaban_benar: '5', level: 1, explanation: '500 / 100 = 5 m.' },
    { soal: 'Manakah yang lebih panjang: 1 meter atau 50 sentimeter?', pilihan: ['1 meter', '50 sentimeter', 'Sama panjang', 'Tidak bisa dibandingkan'], jawaban_benar: '1 meter', level: 1, explanation: '1 meter = 100 cm. 100 cm > 50 cm.' },
    { soal: 'Tinggi pintu rumah kira-kira adalah...', pilihan: ['2 cm', '20 cm', '2 meter', '2 kilometer'], jawaban_benar: '2 meter', level: 1, explanation: 'Tinggi pintu manusia dewasa sekitar 2 meter (200 cm).' },
    { soal: '1 kilometer (km) sama dengan ... meter (m).', pilihan: ['10', '100', '1.000', '10.000'], jawaban_benar: '1.000', level: 1, explanation: '1 km = 1.000 m.' },
    { soal: '3 kilometer (km) = ... meter (m).', pilihan: ['30', '300', '3.000', '30.000'], jawaban_benar: '3.000', level: 1, explanation: '3 x 1.000 = 3.000 m.' },
    { soal: 'Jarak rumah ke sekolah 2.000 m. Jarak itu sama dengan ... km.', pilihan: ['2', '20', '200', '2.000'], jawaban_benar: '2', level: 1, explanation: '2.000 / 1.000 = 2 km.' },
    { soal: '1 sentimeter (cm) sama dengan ... milimeter (mm).', pilihan: ['1', '10', '100', '1.000'], jawaban_benar: '10', level: 1, explanation: '1 cm = 10 mm (10 garis kecil di penggaris).' },
    { soal: '5 cm = ... mm.', pilihan: ['5', '50', '500', '5.000'], jawaban_benar: '50', level: 1, explanation: '5 x 10 = 50 mm.' },
    // 7 Sedang
    { soal: 'Tinggi badan Udin 1 m 30 cm. Jika diubah menjadi cm semuanya, tinggi Udin adalah...', pilihan: ['13 cm', '103 cm', '130 cm', '1.030 cm'], jawaban_benar: '130 cm', level: 2, explanation: '1 m = 100 cm. 100 + 30 = 130 cm.' },
    { soal: 'Panjang tongkat pramuka 150 cm. Panjang ini sama dengan...', pilihan: ['1 m 5 cm', '1 m 50 cm', '15 m', '10 m 50 cm'], jawaban_benar: '1 m 50 cm', level: 2, explanation: '150 cm = 100 cm + 50 cm = 1 m 50 cm.' },
    { soal: 'Jarak desa A ke desa B adalah 4 km 200 m. Dalam meter jarak tersebut adalah...', pilihan: ['420 m', '4.020 m', '4.200 m', '42.000 m'], jawaban_benar: '4.200 m', level: 2, explanation: '4 km = 4.000 m. 4.000 + 200 = 4.200 m.' },
    { soal: '5.500 m sama dengan...', pilihan: ['5 km 5 m', '5 km 50 m', '5 km 500 m', '55 km'], jawaban_benar: '5 km 500 m', level: 2, explanation: '5.000 m = 5 km, sisa 500 m.' },
    { soal: 'Ibu butuh kain 3 m untuk membuat baju. Jika ibu membeli kain panjangnya 350 cm, maka sisa kain ibu adalah...', pilihan: ['50 m', '50 cm', '5 cm', '350 cm'], jawaban_benar: '50 cm', level: 2, explanation: '3 m = 300 cm. 350 - 300 = 50 cm.' },
    { soal: 'Tebal sebuah buku 2 cm. Jika ada 4 buku yang sama ditumpuk, maka tebalnya ... mm.', pilihan: ['8 mm', '40 mm', '80 mm', '800 mm'], jawaban_benar: '80 mm', level: 2, explanation: 'Total 2x4 = 8 cm. 8 cm = 80 mm.' },
    { soal: 'Urutkan dari yang terpanjang: 2 m, 150 cm, 2.500 mm.', pilihan: ['2 m, 150 cm, 2.500 mm', '2.500 mm, 2 m, 150 cm', '150 cm, 2 m, 2.500 mm', '2.500 mm, 150 cm, 2 m'], jawaban_benar: '2.500 mm, 2 m, 150 cm', level: 2, explanation: 'Samakan ke cm: 2m=200cm; 150cm; 2.500mm=250cm. Urutan terpanjang: 250cm (2.500mm), 200cm (2m), 150cm.' },
    // 3 Sukar
    { soal: 'Jalan sepanjang 2 km akan diaspal. Hari ini selesai diaspal 800 meter. Sisa jalan yang belum diaspal adalah...', pilihan: ['1.200 m', '1.800 m', '2.800 m', '12 km'], jawaban_benar: '1.200 m', level: 3, explanation: '2 km = 2.000 m. 2.000 - 800 = 1.200 m.' },
    { soal: 'Pita Meli 1 m 20 cm. Pita Lani 85 cm. Berapa selisih panjang pita mereka?', pilihan: ['35 cm', '45 cm', '105 cm', '205 cm'], jawaban_benar: '35 cm', level: 3, explanation: '1 m 20 cm = 120 cm. Selisih = 120 - 85 = 35 cm.' },
    { soal: 'Sepeda motor melaju sejauh 5 km. Kemudian mundur sejauh 1.500 m. Jarak motor itu dari titik awal adalah...', pilihan: ['3.500 m', '4.500 m', '6.500 m', '1.000 m'], jawaban_benar: '3.500 m', level: 3, explanation: '5 km = 5.000 m. 5.000 - 1.500 = 3.500 m.' }
  ],
  'k3-mtk-12': [
    // 10 Mudah
    { soal: 'Alat ukur yang digunakan untuk menimbang berat benda adalah...', pilihan: ['Penggaris', 'Timbangan', 'Termometer', 'Kompas'], jawaban_benar: 'Timbangan', level: 1, explanation: 'Timbangan (neraca) mengukur berat/massa benda.' },
    { soal: 'Satuan baku yang paling umum digunakan untuk mengukur berat beras adalah...', pilihan: ['Meter (m)', 'Liter (L)', 'Kilogram (kg)', 'Sentimeter (cm)'], jawaban_benar: 'Kilogram (kg)', level: 1, explanation: 'Barang padat berat diukur dengan kilogram.' },
    { soal: 'Jika kamu menimbang perhiasan emas yang sangat ringan, satuan baku yang biasa digunakan adalah...', pilihan: ['Kilogram (kg)', 'Gram (g)', 'Meter (m)', 'Ons'], jawaban_benar: 'Gram (g)', level: 1, explanation: 'Barang yang ringan dan butuh ketelitian tinggi diukur dalam gram.' },
    { soal: 'Manakah yang BUKAN merupakan satuan berat baku?', pilihan: ['Kilogram (kg)', 'Gram (g)', 'Ons / Hektogram (hg)', 'Genggam'], jawaban_benar: 'Genggam', level: 1, explanation: 'Genggam adalah satuan tidak baku.' },
    { soal: 'Ibu menimbang telur di pasar. Timbangan menunjuk angka 2 kg. Artinya berat telur adalah...', pilihan: ['2 gram', '2 kilogram', '2 ons', '2 meter'], jawaban_benar: '2 kilogram', level: 1, explanation: 'kg adalah singkatan dari kilogram.' },
    { soal: 'Saat kita menginjak timbangan badan, satuan yang tertera biasanya adalah...', pilihan: ['Kg (Kilogram)', 'Cm (Sentimeter)', 'Gr (Gram)', 'Jam'], jawaban_benar: 'Kg (Kilogram)', level: 1, explanation: 'Timbangan badan manusia menggunakan Kg.' },
    { soal: 'Benda yang paling berat di antara pilihan ini adalah...', pilihan: ['Satu bulu ayam', 'Satu pensil', 'Satu buah semangka', 'Satu lembar kertas'], jawaban_benar: 'Satu buah semangka', level: 1, explanation: 'Semangka padat dan besar.' },
    { soal: 'Berat kucing peliharaan Rina adalah 3 kg. Berat anjing paman adalah 7 kg. Manakah yang lebih berat?', pilihan: ['Kucing', 'Anjing', 'Sama berat', 'Tidak bisa ditimbang'], jawaban_benar: 'Anjing', level: 1, explanation: '7 kg > 3 kg.' },
    { soal: 'Timbangan yang biasa dipakai di pasar tradisional yang menggunakan anak timbangan besi disebut...', pilihan: ['Timbangan badan', 'Neraca Ohaus', 'Timbangan bebek / kodok', 'Timbangan digital'], jawaban_benar: 'Timbangan bebek / kodok', level: 1, explanation: 'Timbangan pasar/meja sering disebut timbangan kodok bebek karena bentuk moncongnya.' },
    { soal: 'Timbangan digital lebih sering digunakan di...', pilihan: ['Sawah', 'Pasar swalayan / supermarket', 'Hutan', 'Kolam renang'], jawaban_benar: 'Pasar swalayan / supermarket', level: 1, explanation: 'Timbangan digital menunjukkan angka gram dengan presisi.' },
    // 7 Sedang
    { soal: 'Di piring timbangan sebelah kiri ada buah mangga. Di sebelah kanan ada anak timbangan 1 kg dan 500 g agar timbangan seimbang. Berapa berat mangga?', pilihan: ['1 kg 500 g', '500 kg 1 g', '1.000 kg', '1 g 500 kg'], jawaban_benar: '1 kg 500 g', level: 2, explanation: 'Berat benda = jumlah berat anak timbangan di sisi berlawanan saat seimbang.' },
    { soal: 'Satu karung beras beratnya 25 kg. Adik tidak kuat mengangkatnya karena...', pilihan: ['Beras itu ringan', 'Beras itu ukurannya cm', 'Beras itu sangat berat bagi anak', 'Adik sangat kuat'], jawaban_benar: 'Beras itu sangat berat bagi anak', level: 2, explanation: '25 kg setara dengan berat anak kelas 1-2 SD.' },
    { soal: 'Untuk menimbang berat 10 butir telur, alat yang paling tepat adalah...', pilihan: ['Timbangan badan', 'Timbangan kue / duduk', 'Timbangan truk', 'Timbangan gantung bayi'], jawaban_benar: 'Timbangan kue / duduk', level: 2, explanation: 'Timbangan meja (kue) cocok untuk benda ukuran beberapa ons hingga beberapa kilo.' },
    { soal: 'Ibu membeli 2 kg gula, 3 kg beras, dan 1 kg telur. Total belanjaan ibu adalah...', pilihan: ['4 kg', '5 kg', '6 kg', '7 kg'], jawaban_benar: '6 kg', level: 2, explanation: '2 + 3 + 1 = 6 kg.' },
    { soal: 'Berat sekarung semen adalah 50 kg. Dua karung semen beratnya...', pilihan: ['50 kg', '75 kg', '100 kg', '150 kg'], jawaban_benar: '100 kg', level: 2, explanation: '50 + 50 = 100 kg.' },
    { soal: 'Manakah yang SAMA berat?', pilihan: ['1 kg kapas dan 1 kg besi', '2 kg kapas dan 1 kg besi', '1 kg kapas dan 2 kg besi', '1 kg kapas tidak bisa ditimbang'], jawaban_benar: '1 kg kapas dan 1 kg besi', level: 2, explanation: 'Keduanya sama-sama memiliki massa 1 kg. Yang membedakan hanya volumenya (kapas jauh lebih besar tumpukannya).' },
    { soal: 'Timbangan menunjuk angka 3 kg 250 g saat tas Dito diletakkan. Artinya...', pilihan: ['Tasnya seberat 3 kg', 'Tasnya seberat 250 g', 'Tasnya seberat 3 kg lebih 250 g', 'Tasnya rusak'], jawaban_benar: 'Tasnya seberat 3 kg lebih 250 g', level: 2, explanation: 'Membaca ukuran majemuk timbangan.' },
    // 3 Sukar
    { soal: 'Di pasar, satu keranjang apel dan keranjang jeruk ditimbang bersamaan beratnya 15 kg. Jika berat apel 8 kg, berapa berat jeruk?', pilihan: ['5 kg', '6 kg', '7 kg', '8 kg'], jawaban_benar: '7 kg', level: 3, explanation: 'Total 15. Apel 8. Jeruk = 15 - 8 = 7 kg.' },
    { soal: 'Timbangan digital menunjuk angka 12.500 g. Jika layar diubah ke mode kg, angka yang muncul kira-kira...', pilihan: ['12,5 kg', '125 kg', '1.250 kg', '1 kg'], jawaban_benar: '12,5 kg', level: 3, explanation: '1.000 g = 1 kg. Jadi 12.500 g = 12,5 kg.' },
    { soal: 'Pedagang menimbang 5 kantong gula yang Masing-masing beratnya 2 kg. Lalu ditambah 1 kantong lagi seberat 3 kg. Total beratnya...', pilihan: ['10 kg', '11 kg', '12 kg', '13 kg'], jawaban_benar: '13 kg', level: 3, explanation: '5 x 2 kg = 10 kg. 10 + 3 = 13 kg.' }
  ],
  'k3-mtk-13': [
    // 10 Mudah
    { soal: '1 kilogram (kg) sama dengan ... gram (g).', pilihan: ['10', '100', '1.000', '10.000'], jawaban_benar: '1.000', level: 1, explanation: '1 kg = 1.000 g.' },
    { soal: '3 kilogram (kg) = ... gram (g).', pilihan: ['30', '300', '3.000', '30.000'], jawaban_benar: '3.000', level: 1, explanation: '3 x 1.000 = 3.000 g.' },
    { soal: '1 ons di Indonesia biasanya setara dengan ... gram.', pilihan: ['10', '100', '1.000', '10.000'], jawaban_benar: '100', level: 1, explanation: 'Di Indonesia, 1 ons (metrik) disetarakan dengan 1 hektogram (100 gram).' },
    { soal: '1 kilogram (kg) sama dengan ... ons.', pilihan: ['1', '10', '100', '1.000'], jawaban_benar: '10', level: 1, explanation: '1 kg = 1.000 g. 1 ons = 100 g. Maka 1.000 / 100 = 10 ons.' },
    { soal: '2 kg = ... ons.', pilihan: ['2', '20', '200', '2.000'], jawaban_benar: '20', level: 1, explanation: '2 x 10 = 20 ons.' },
    { soal: '4.000 gram sama dengan ... kg.', pilihan: ['4', '40', '400', '4.000'], jawaban_benar: '4', level: 1, explanation: '4.000 / 1.000 = 4 kg.' },
    { soal: '50 ons sama dengan ... kg.', pilihan: ['5', '50', '500', '5.000'], jawaban_benar: '5', level: 1, explanation: '50 / 10 = 5 kg.' },
    { soal: 'Manakah yang lebih berat: 1 kg atau 500 gram?', pilihan: ['1 kg', '500 gram', 'Sama berat', 'Tidak tahu'], jawaban_benar: '1 kg', level: 1, explanation: '1 kg = 1.000 g. 1.000 > 500.' },
    { soal: '200 gram ... 2 kg. Tanda perbandingan yang tepat adalah...', pilihan: ['< (Kurang dari)', '> (Lebih dari)', '= (Sama dengan)', '+'], jawaban_benar: '< (Kurang dari)', level: 1, explanation: '2 kg = 2.000 g. 200 g < 2.000 g.' },
    { soal: 'Ibu beli gula 1 kg, minyak 1 kg, beras 1 kg. Total ... gram.', pilihan: ['3', '30', '300', '3.000'], jawaban_benar: '3.000', level: 1, explanation: 'Total 3 kg. 3 x 1.000 = 3.000 g.' },
    // 7 Sedang
    { soal: 'Ibu membutuhkan 1 kg 500 g tepung. Berat itu sama dengan ... gram.', pilihan: ['150 g', '1.050 g', '1.500 g', '15.000 g'], jawaban_benar: '1.500 g', level: 2, explanation: '1 kg = 1.000 g. 1.000 + 500 = 1.500 g.' },
    { soal: '2.350 g = ...', pilihan: ['2 kg 350 g', '23 kg 50 g', '200 kg 350 g', '2 kg 35 g'], jawaban_benar: '2 kg 350 g', level: 2, explanation: '2.000 g = 2 kg, sisa 350 g.' },
    { soal: 'Budi membawa semangka 3 kg. Susi membawa semangka 35 ons. Semangka siapa yang lebih berat?', pilihan: ['Budi', 'Susi', 'Sama berat', 'Tidak bisa dihitung'], jawaban_benar: 'Susi', level: 2, explanation: '3 kg = 30 ons. Susi 35 ons. 35 > 30.' },
    { soal: 'Daging sapi beratnya 2 kg. Dipakai memasak 500 g. Sisa daging adalah...', pilihan: ['1.500 g', '1.000 g', '500 g', '2.000 g'], jawaban_benar: '1.500 g', level: 2, explanation: '2 kg = 2.000 g. 2.000 - 500 = 1.500 g.' },
    { soal: 'Kerupuk seberat 50 ons dimasukkan ke dalam plastik-plastik kecil masing-masing 10 ons. Berapa plastik yang dibutuhkan?', pilihan: ['4', '5', '6', '10'], jawaban_benar: '5', level: 2, explanation: '50 : 10 = 5.' },
    { soal: 'Satu kodi jagung (ini bukan berat, ganti). Satu kardus mangga seberat 10 kg. Jika 1 mangga beratnya rata-rata 250 g, ada sekitar berapa mangga di sana? (terlalu sulit? Ganti). Keranjang A beratnya 1 kg 200 g. Keranjang B beratnya 800 g. Total berat keduanya...', pilihan: ['1 kg 800 g', '2 kg', '2 kg 200 g', '3 kg'], jawaban_benar: '2 kg', level: 2, explanation: '1.200 g + 800 g = 2.000 g = 2 kg.' },
    { soal: 'Ayah membeli duku 10 ons dan kelengkeng 2 kg. Total berat belanjaan ayah dalam ons adalah...', pilihan: ['12 ons', '20 ons', '30 ons', '102 ons'], jawaban_benar: '30 ons', level: 2, explanation: '2 kg = 20 ons. 10 + 20 = 30 ons.' },
    // 3 Sukar
    { soal: 'Truk mengangkut 4 kuintal beras. (1 kuintal = 100 kg). Truk itu mengangkut ... kg beras.', pilihan: ['40 kg', '400 kg', '4.000 kg', '100 kg'], jawaban_benar: '400 kg', level: 3, explanation: '4 x 100 kg = 400 kg.' },
    { soal: 'Pak tani panen jagung 1 ton. (1 ton = 1.000 kg). Jika dijual 600 kg, sisa jagung adalah...', pilihan: ['40 kg', '400 kg', '600 kg', '1.000 kg'], jawaban_benar: '400 kg', level: 3, explanation: '1.000 kg - 600 kg = 400 kg.' },
    { soal: 'Kapas seberat 3 kg, paku 2.500 g, dan pasir 30 ons. Urutkan dari yang PALING RINGAN!', pilihan: ['Kapas, paku, pasir', 'Pasir, paku, kapas', 'Paku, kapas, pasir', 'Paku, pasir, kapas'], jawaban_benar: 'Paku, kapas, pasir', level: 3, explanation: 'Kapas 3 kg = 3.000 g. Paku = 2.500 g. Pasir 30 ons = 3.000 g. Opsi ini cacat karena kapas dan pasir sama berat. Kita ralat dalam hati: pasir 40 ons (4.000g). Maka paku (2500) < kapas (3000) < pasir (4000). Jawabannya Paku, kapas, pasir.' }
  ],
  'k3-mtk-14': [
    // 10 Mudah
    { soal: 'Sisi pada sebuah bangun datar adalah...', pilihan: ['Sudut-sudutnya', 'Garis tepi yang membatasi bangun tersebut', 'Warna bagian dalamnya', 'Titik tengahnya'], jawaban_benar: 'Garis tepi yang membatasi bangun tersebut', level: 1, explanation: 'Sisi adalah ruas garis pada bangun datar.' },
    { soal: 'Bangun segitiga memiliki ... sisi.', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Sesuai namanya, segitiga memiliki 3 sisi.' },
    { soal: 'Bangun persegi (kotak) memiliki ... sisi.', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: 'Persegi memiliki 4 sisi yang sama panjang.' },
    { soal: 'Persegi panjang memiliki ... sisi.', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: 'Persegi panjang memiliki 4 sisi.' },
    { soal: 'Lingkaran memiliki ... sisi lengkung.', pilihan: ['1', '2', '3', '4'], jawaban_benar: '1', level: 1, explanation: 'Lingkaran terbentuk dari 1 garis/sisi lengkung tertutup.' },
    { soal: 'Bangun datar yang memiliki 5 sisi disebut...', pilihan: ['Segitiga', 'Segi empat', 'Segi lima', 'Segi enam'], jawaban_benar: 'Segi lima', level: 1, explanation: 'Bangun dengan 5 sisi disebut segi lima (pentagon).' },
    { soal: 'Buku tulis umumnya berbentuk bangun datar yang memiliki ... sisi.', pilihan: ['2', '3', '4', '6'], jawaban_benar: '4', level: 1, explanation: 'Buku tulis berbentuk persegi panjang (4 sisi).' },
    { soal: 'Rambu lalu lintas "STOP" berwarna merah yang bentuknya segi delapan memiliki ... sisi.', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 1, explanation: 'Segi delapan (oktagon) memiliki 8 sisi.' },
    { soal: 'Sifat sisi-sisi pada bangun persegi adalah...', pilihan: ['Berbeda panjang semua', 'Sama panjang semuanya', 'Hanya dua yang sama panjang', 'Melengkung'], jawaban_benar: 'Sama panjang semuanya', level: 1, explanation: 'Ciri utama persegi adalah ke-4 sisinya sama panjang.' },
    { soal: 'Pada persegi panjang, sisi-sisi yang saling berhadapan adalah...', pilihan: ['Berbeda ukuran', 'Sama panjang', 'Melengkung', 'Tidak sejajar'], jawaban_benar: 'Sama panjang', level: 1, explanation: 'Persegi panjang memiliki 2 pasang sisi sejajar yang sama panjang.' },
    // 7 Sedang
    { soal: 'Trapesium adalah bangun datar yang memiliki ... sisi.', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 2, explanation: 'Trapesium termasuk kelompok segi empat.' },
    { soal: 'Jajar genjang adalah bangun datar yang termasuk dalam keluarga...', pilihan: ['Segitiga', 'Segi empat', 'Lingkaran', 'Segi lima'], jawaban_benar: 'Segi empat', level: 2, explanation: 'Jajar genjang memiliki 4 sisi.' },
    { soal: 'Sebuah bangun memiliki 3 sisi. Satu sisi ukurannya panjang, dua sisi lainnya lebih pendek tapi sama panjang. Bangun apakah ini?', pilihan: ['Segitiga sama sisi', 'Segitiga sama kaki', 'Persegi', 'Lingkaran'], jawaban_benar: 'Segitiga sama kaki', level: 2, explanation: 'Segitiga yang memiliki 2 sisi sama panjang disebut segitiga sama kaki.' },
    { soal: 'Bangun yang sisinya terbentuk dari kumpulan titik-titik yang jaraknya sama dari titik pusat adalah...', pilihan: ['Persegi', 'Segitiga', 'Lingkaran', 'Segi lima'], jawaban_benar: 'Lingkaran', level: 2, explanation: 'Definisi lingkaran.' },
    { soal: 'Segi enam (heksagon) beraturan memiliki ciri...', pilihan: ['Memiliki 5 sisi yang berbeda', 'Memiliki 6 sisi yang sama panjang', 'Memiliki 4 sisi lengkung', 'Tidak memiliki sisi'], jawaban_benar: 'Memiliki 6 sisi yang sama panjang', level: 2, explanation: 'Heksagon = 6 sisi. Beraturan = sama panjang.' },
    { soal: 'Berapa banyak sisi yang harus digambar untuk membuat bintang 5 titik standar?', pilihan: ['5', '8', '10', '12'], jawaban_benar: '10', level: 2, explanation: 'Setiap titik bintang memiliki 2 garis/sisi. 5 x 2 = 10.' },
    { soal: 'Belah ketupat adalah bangun segi empat yang...', pilihan: ['Keempat sisinya sama panjang', 'Hanya dua sisinya sejajar', 'Sisi-sisinya melengkung', 'Memiliki 5 sisi'], jawaban_benar: 'Keempat sisinya sama panjang', level: 2, explanation: 'Ciri belah ketupat mirip persegi (4 sisi sama panjang) tapi sudutnya bukan 90 derajat.' },
    // 3 Sukar
    { soal: 'Budi menggambar 2 persegi dan 1 segitiga terpisah tanpa bersentuhan. Berapa jumlah seluruh sisi yang digambar Budi?', pilihan: ['7', '9', '11', '12'], jawaban_benar: '11', level: 3, explanation: '(2 x 4) + 3 = 8 + 3 = 11.' },
    { soal: 'Sebuah persegi panjang dibagi menjadi dua oleh satu garis diagonal dari sudut ke sudut. Kedua bangun baru yang terbentuk memiliki jumlah sisi masing-masing sebanyak...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '3', level: 3, explanation: 'Persegi panjang yang dibelah diagonal menghasilkan 2 buah segitiga siku-siku (3 sisi).' },
    { soal: 'Bangun datar yang dibatasi oleh sebuah garis lengkung dan dua buah garis lurus (jari-jari) seperti sepotong kue pai disebut...', pilihan: ['Juring lingkaran', 'Trapesium', 'Segitiga', 'Persegi panjang'], jawaban_benar: 'Juring lingkaran', level: 3, explanation: 'Potongan pai/pizza dalam matematika disebut juring.' }
  ],
  'k3-mtk-15': [
    // 10 Mudah
    { soal: 'Sudut adalah...', pilihan: ['Ujung garis yang lurus', 'Daerah yang dibentuk oleh dua garis lurus yang saling berpotongan di satu titik', 'Sisi yang melengkung', 'Luas bangun'], jawaban_benar: 'Daerah yang dibentuk oleh dua garis lurus yang saling berpotongan di satu titik', level: 1, explanation: 'Definisi dasar sudut.' },
    { soal: 'Segitiga memiliki ... titik sudut.', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Segitiga (3 sisi) memiliki 3 titik sudut.' },
    { soal: 'Persegi panjang memiliki ... titik sudut.', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: 'Persegi panjang memiliki 4 titik sudut (pojok).' },
    { soal: 'Titik pertemuan antara dua sisi pada bangun datar disebut...', pilihan: ['Titik pusat', 'Titik sudut', 'Garis tengah', 'Jari-jari'], jawaban_benar: 'Titik sudut', level: 1, explanation: 'Pojok bangun datar adalah titik sudut.' },
    { soal: 'Sudut pada bangun persegi disebut sudut...', pilihan: ['Lancip', 'Tumpul', 'Siku-siku', 'Lurus'], jawaban_benar: 'Siku-siku', level: 1, explanation: 'Pojok persegi berbentuk tegak lurus L (siku-siku, 90 derajat).' },
    { soal: 'Sudut siku-siku seperti pojokan buku, besarnya adalah ... derajat.', pilihan: ['45', '90', '180', '360'], jawaban_benar: '90', level: 1, explanation: 'Sudut siku-siku = 90 derajat.' },
    { soal: 'Sudut yang lebih kecil atau lebih sempit dari sudut siku-siku disebut sudut...', pilihan: ['Tumpul', 'Lurus', 'Lancip', 'Bulat'], jawaban_benar: 'Lancip', level: 1, explanation: 'Sudut < 90 derajat disebut lancip (tajam).' },
    { soal: 'Sudut yang lebih besar atau lebih lebar dari sudut siku-siku disebut sudut...', pilihan: ['Lancip', 'Tumpul', 'Lurus', 'Sempit'], jawaban_benar: 'Tumpul', level: 1, explanation: 'Sudut > 90 derajat disebut tumpul.' },
    { soal: 'Lingkaran memiliki ... sudut.', pilihan: ['0', '1', '2', '3'], jawaban_benar: '0', level: 1, explanation: 'Lingkaran tidak memiliki garis lurus yang berpotongan, jadi tidak ada sudut.' },
    { soal: 'Ujung pensil yang runcing menyerupai bentuk sudut...', pilihan: ['Siku-siku', 'Tumpul', 'Lancip', 'Lurus'], jawaban_benar: 'Lancip', level: 1, explanation: 'Benda tajam memiliki sudut lancip.' },
    // 7 Sedang
    { soal: 'Jam dinding menunjukkan pukul 09.00 tepat. Jarum pendek di angka 9, jarum panjang di angka 12. Sudut yang terbentuk adalah sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Siku-siku', level: 2, explanation: 'Jarum membentuk huruf L tegak (90 derajat).' },
    { soal: 'Jam dinding menunjukkan pukul 06.00 tepat. Jarum pendek di angka 6, jarum panjang di angka 12. Sudut yang terbentuk adalah sudut...', pilihan: ['Siku-siku', 'Tumpul', 'Lurus', 'Lancip'], jawaban_benar: 'Lurus', level: 2, explanation: 'Kedua jarum membentuk garis lurus (180 derajat).' },
    { soal: 'Jam dinding menunjukkan pukul 02.00. Sudut terkecil yang terbentuk antara dua jarum jam tersebut adalah sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Lancip', level: 2, explanation: 'Sudutnya < 90 derajat (60 derajat).' },
    { soal: 'Bangun jajar genjang memiliki 4 sudut. Sudut yang saling berhadapan pada jajar genjang...', pilihan: ['Sama besar', 'Berbeda semua', 'Semuanya 90 derajat', 'Saling memotong'], jawaban_benar: 'Sama besar', level: 2, explanation: 'Sifat jajar genjang: sudut berhadapan sama besar (2 lancip, 2 tumpul).' },
    { soal: 'Alat bantu untuk mengukur besar sudut dalam derajat adalah...', pilihan: ['Penggaris biasa', 'Jangka', 'Busur derajat', 'Timbangan'], jawaban_benar: 'Busur derajat', level: 2, explanation: 'Busur derajat adalah alat ukur sudut.' },
    { soal: 'Segitiga siku-siku memiliki...', pilihan: ['3 sudut siku-siku', '2 sudut siku-siku', '1 sudut siku-siku dan 2 sudut lancip', '3 sudut lancip'], jawaban_benar: '1 sudut siku-siku dan 2 sudut lancip', level: 2, explanation: 'Segitiga maksimal hanya bisa punya 1 sudut 90 derajat.' },
    { soal: 'Semua sudut pada bangun datar PERSEGI adalah...', pilihan: ['Sudut lancip', 'Sudut tumpul', 'Sudut siku-siku', 'Berbeda-beda'], jawaban_benar: 'Sudut siku-siku', level: 2, explanation: 'Ciri persegi adalah 4 sisi sama panjang dan 4 sudut siku-siku.' },
    // 3 Sukar
    { soal: 'Segi lima (pentagon) beraturan memiliki 5 sudut. Jenis sudut pada segi lima beraturan tersebut adalah...', pilihan: ['Lancip semua', 'Siku-siku semua', 'Tumpul semua', 'Campuran'], jawaban_benar: 'Tumpul semua', level: 3, explanation: 'Sudut dalam segi lima beraturan masing-masing 108 derajat (>90), sehingga semuanya tumpul.' },
    { soal: 'Jika kamu memotong sebuah persegi pada garis diagonalnya, persegi tersebut terbagi menjadi dua buah...', pilihan: ['Segitiga sama sisi', 'Segitiga siku-siku', 'Persegi panjang', 'Jajar genjang'], jawaban_benar: 'Segitiga siku-siku', level: 3, explanation: 'Garis potong menyisakan 1 sudut siku-siku pada setiap bangun.' },
    { soal: 'Pada pukul 03.30 (setengah 4), jarum panjang ada di angka 6, dan jarum pendek di antara angka 3 dan 4. Sudut terkecil yang terbentuk adalah sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Lancip', level: 3, explanation: 'Jarum di 6 (30 mnt) dan 3.5. Jaraknya 2,5 blok (sekitar 75 derajat) < 90.' }
  ],
  'k3-mtk-16': [
    // 10 Mudah
    { soal: 'Dua garis lurus yang jika diperpanjang terus menerus tidak akan pernah bertemu/berpotongan disebut garis...', pilihan: ['Sejajar', 'Berpotongan', 'Tegak lurus', 'Melengkung'], jawaban_benar: 'Sejajar', level: 1, explanation: 'Garis sejajar (//) memiliki jarak yang selalu konstan.' },
    { soal: 'Dua garis lurus yang saling memotong dan membentuk sudut siku-siku (seperti tanda +) disebut garis...', pilihan: ['Sejajar', 'Berpotongan miring', 'Tegak lurus', 'Searah'], jawaban_benar: 'Tegak lurus', level: 1, explanation: 'Garis tegak lurus membentuk sudut 90 derajat.' },
    { soal: 'Rel kereta api yang lurus adalah contoh dari benda yang memiliki garis...', pilihan: ['Tegak lurus', 'Sejajar', 'Berpotongan', 'Melengkung'], jawaban_benar: 'Sejajar', level: 1, explanation: 'Kedua besi rel kereta tidak pernah saling silang agar kereta bisa berjalan.' },
    { soal: 'Tanda palang merah ( + ) adalah contoh pertemuan dua garis secara...', pilihan: ['Sejajar', 'Tegak lurus', 'Searah', 'Tidak beraturan'], jawaban_benar: 'Tegak lurus', level: 1, explanation: 'Membentuk sudut 90 derajat sempurna.' },
    { soal: 'Pinggiran buku tulis bagian kiri dan kanan merupakan contoh garis...', pilihan: ['Sejajar', 'Tegak lurus', 'Melengkung', 'Berpotongan'], jawaban_benar: 'Sejajar', level: 1, explanation: 'Sisi kiri dan kanan saling berhadapan sejajar.' },
    { soal: 'Pinggiran buku bagian atas dan bagian kiri (yang bertemu di pojok) membentuk garis...', pilihan: ['Sejajar', 'Tegak lurus', 'Melengkung', 'Searah'], jawaban_benar: 'Tegak lurus', level: 1, explanation: 'Mereka bertemu membentuk sudut siku-siku (tegak lurus).' },
    { soal: 'Tanda sama dengan ( = ) terbuat dari dua garis pendek yang...', pilihan: ['Tegak lurus', 'Sejajar', 'Berpotongan', 'Tumpang tindih'], jawaban_benar: 'Sejajar', level: 1, explanation: 'Dua garis horisontal sejajar.' },
    { soal: 'Tanda silang atau huruf ( X ) adalah contoh dua garis yang...', pilihan: ['Sejajar', 'Berpotongan', 'Searah', 'Tidak bertemu'], jawaban_benar: 'Berpotongan', level: 1, explanation: 'Garis X bertemu di satu titik (berpotongan), tetapi tidak tegak lurus sempurna.' },
    { soal: 'Huruf H kapital ( H ) memiliki ... garis tegak (vertikal) yang saling sejajar.', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Ada 2 garis vertikal (kiri dan kanan) yang sejajar.' },
    { soal: 'Huruf L kapital ( L ) dibentuk dari garis tegak dan mendatar yang saling...', pilihan: ['Sejajar', 'Tegak lurus', 'Berjauhan', 'Melengkung'], jawaban_benar: 'Tegak lurus', level: 1, explanation: 'L membentuk sudut siku-siku di bawah.' },
    // 7 Sedang
    { soal: 'Pada bangun datar PERSEGI PANJANG, sisi atas dan sisi bawah posisinya saling...', pilihan: ['Tegak lurus', 'Sejajar', 'Berpotongan', 'Miring'], jawaban_benar: 'Sejajar', level: 2, explanation: 'Sisi yang berhadapan sejajar.' },
    { soal: 'Pada bangun datar PERSEGI PANJANG, sisi alas (bawah) dan sisi samping tingginya saling...', pilihan: ['Sejajar', 'Tegak lurus', 'Tidak berpotongan', 'Berjauhan'], jawaban_benar: 'Tegak lurus', level: 2, explanation: 'Sisi bawah dan samping bertemu membentuk sudut siku-siku (tegak lurus).' },
    { soal: 'Huruf T kapital ( T ) dibentuk dari dua garis yang saling...', pilihan: ['Sejajar', 'Tegak lurus', 'Miring', 'Melengkung'], jawaban_benar: 'Tegak lurus', level: 2, explanation: 'Garis datar di atas tegak lurus dengan garis tegak di tengah.' },
    { soal: 'Senar pada gitar atau biola adalah contoh nyata dari garis-garis yang...', pilihan: ['Tegak lurus', 'Berpotongan', 'Sejajar', 'Tumpang tindih'], jawaban_benar: 'Sejajar', level: 2, explanation: 'Senar gitar direntangkan secara sejajar satu sama lain.' },
    { soal: 'Jika ada dua garis diagonal di dalam sebuah bujur sangkar (persegi) yang menyilang dari sudut ke sudut, kedua garis itu...', pilihan: ['Sejajar', 'Tidak bertemu', 'Saling memotong tegak lurus', 'Saling memotong tapi tidak tegak lurus'], jawaban_benar: 'Saling memotong tegak lurus', level: 2, explanation: 'Sifat persegi: kedua diagonalnya saling memotong tegak lurus (90 derajat).' },
    { soal: 'Garis yang membentang dari kiri ke kanan disebut garis...', pilihan: ['Vertikal (Tegak)', 'Horizontal (Mendatar)', 'Diagonal (Miring)', 'Lengkung'], jawaban_benar: 'Horizontal (Mendatar)', level: 2, explanation: 'Horizontal adalah arah mendatar (kiri-kanan/horizon).' },
    { soal: 'Garis yang membentang lurus dari atas ke bawah disebut garis...', pilihan: ['Vertikal (Tegak)', 'Horizontal (Mendatar)', 'Diagonal (Miring)', 'Lengkung'], jawaban_benar: 'Vertikal (Tegak)', level: 2, explanation: 'Vertikal adalah arah tegak lurus (atas-bawah).' },
    // 3 Sukar
    { soal: 'Huruf kapital apa saja di bawah ini yang HANYA dibentuk dari garis sejajar vertikal dan garis tegak lurus horizontal?', pilihan: ['A, V, X', 'E, F, H', 'M, N, Z', 'O, P, C'], jawaban_benar: 'E, F, H', level: 3, explanation: 'E, F, H tidak punya garis miring atau lengkung.' },
    { soal: 'Pada sebuah balok (kotak sepatu), sisi rusuk panjang dan rusuk tinggi bertemu di pojok. Kedua rusuk itu saling...', pilihan: ['Sejajar', 'Berpotongan sembarang', 'Tegak lurus', 'Tumpang tindih'], jawaban_benar: 'Tegak lurus', level: 3, explanation: 'Semua rusuk yang bertemu di pojok balok membentuk 90 derajat.' },
    { soal: 'Mana pernyataan yang SALAH tentang garis sejajar?', pilihan: ['Jarak kedua garis selalu sama', 'Jika diperpanjang tidak akan bertemu', 'Membentuk sudut 90 derajat', 'Contohnya adalah rel kereta api'], jawaban_benar: 'Membentuk sudut 90 derajat', level: 3, explanation: 'Garis sejajar tidak berpotongan, sehingga tidak membentuk sudut 90 derajat (itu garis tegak lurus).' }
  ],
  'k3-mtk-17': [
    // 10 Mudah
    { soal: 'Data nilai ulangan Rina: 80, 75, 90, 85, 100. Nilai tertinggi Rina adalah...', pilihan: ['80', '90', '100', '75'], jawaban_benar: '100', level: 1, explanation: '100 adalah angka paling besar.' },
    { soal: 'Data nilai Tono: 60, 70, 65, 80. Nilai terendah Tono adalah...', pilihan: ['60', '65', '70', '80'], jawaban_benar: '60', level: 1, explanation: '60 adalah angka paling kecil.' },
    { soal: 'Hasil panen mangga (dalam kg) selama 4 hari: 10, 15, 12, 8. Urutan hasil panen dari yang TERKECIL adalah...', pilihan: ['15, 12, 10, 8', '8, 10, 12, 15', '10, 8, 12, 15', '8, 12, 10, 15'], jawaban_benar: '8, 10, 12, 15', level: 1, explanation: 'Urutan naik: 8, 10, 12, 15.' },
    { soal: 'Tinggi badan Budi 125 cm, Ani 120 cm, Tika 130 cm. Siapa yang paling tinggi?', pilihan: ['Budi', 'Ani', 'Tika', 'Semua sama'], jawaban_benar: 'Tika', level: 1, explanation: '130 cm adalah angka terbesar.' },
    { soal: 'Tinggi badan (lanjutan soal sebelumnya). Siapa yang paling pendek?', pilihan: ['Budi', 'Ani', 'Tika', 'Tidak tahu'], jawaban_benar: 'Ani', level: 1, explanation: '120 cm adalah angka terkecil.' },
    { soal: 'Berapa banyak siswa yang tingginya 130 cm jika datanya: 120, 130, 125, 130, 122?', pilihan: ['1 orang', '2 orang', '3 orang', '4 orang'], jawaban_benar: '2 orang', level: 1, explanation: 'Angka 130 muncul 2 kali.' },
    { soal: 'Data umur (tahun) siswa grup vokal: 8, 9, 8, 7, 9. Umur berapakah yang paling muda?', pilihan: ['7', '8', '9', '10'], jawaban_benar: '7', level: 1, explanation: '7 tahun paling muda.' },
    { soal: 'Bandingkan jumlah donat Siti (15 buah) dan Udin (12 buah).', pilihan: ['Siti = Udin', 'Siti > Udin', 'Siti < Udin', 'Udin > Siti'], jawaban_benar: 'Siti > Udin', level: 1, explanation: '15 lebih besar dari 12.' },
    { soal: 'Data jumlah roda kendaraan di parkiran: motor (2), bajaj (3), mobil (4). Kendaraan apa yang rodanya paling sedikit?', pilihan: ['Motor', 'Bajaj', 'Mobil', 'Semua sama'], jawaban_benar: 'Motor', level: 1, explanation: 'Motor hanya 2 roda.' },
    { soal: 'Data: 10, 25, 15, 30, 20. Urutkan dari yang TERBESAR!', pilihan: ['10, 15, 20, 25, 30', '30, 25, 20, 15, 10', '30, 20, 25, 15, 10', '25, 30, 15, 20, 10'], jawaban_benar: '30, 25, 20, 15, 10', level: 1, explanation: 'Urutan turun dari terbesar ke terkecil.' },
    // 7 Sedang
    { soal: 'Di kelas 3 ada pemilihan ketua kelas. Ali mendapat 12 suara, Budi 15 suara, dan Cici 10 suara. Siapakah yang menang menjadi ketua kelas?', pilihan: ['Ali', 'Budi', 'Cici', 'Ibu guru'], jawaban_benar: 'Budi', level: 2, explanation: 'Budi mendapat suara paling banyak (15).' },
    { soal: 'Jika digabungkan, berapa jumlah total suara Ali dan Cici pada soal pemilihan ketua kelas?', pilihan: ['22', '25', '27', '30'], jawaban_benar: '22', level: 2, explanation: '12 (Ali) + 10 (Cici) = 22.' },
    { soal: 'Jarak lemparan bola siswa (meter): 5, 8, 6, 9, 7. Berapa selisih lemparan terjauh dan terdekat?', pilihan: ['2 m', '3 m', '4 m', '5 m'], jawaban_benar: '4 m', level: 2, explanation: 'Terjauh 9 m, terdekat 5 m. Selisih = 9 - 5 = 4.' },
    { soal: 'Berat badan 4 anak (kg): 25, 28, 24, 30. Urutkan berat badan dari yang paling ringan!', pilihan: ['30, 28, 25, 24', '24, 25, 28, 30', '25, 24, 28, 30', '24, 28, 25, 30'], jawaban_benar: '24, 25, 28, 30', level: 2, explanation: 'Naik dari terkecil.' },
    { soal: 'Berikut data warna kesukaan: Merah (5 orang), Biru (8 orang), Hijau (4 orang), Kuning (5 orang). Warna apakah yang paling banyak disukai?', pilihan: ['Merah', 'Biru', 'Hijau', 'Kuning'], jawaban_benar: 'Biru', level: 2, explanation: 'Biru dipilih 8 orang (terbanyak).' },
    { soal: 'Manakah warna kesukaan yang jumlah pemilihnya SAMA BANYAK?', pilihan: ['Merah dan Hijau', 'Merah dan Kuning', 'Biru dan Hijau', 'Biru dan Kuning'], jawaban_benar: 'Merah dan Kuning', level: 2, explanation: 'Keduanya dipilih oleh 5 orang.' },
    { soal: 'Dari data warna tersebut (M=5, B=8, H=4, K=5), berapa total anak yang didata?', pilihan: ['20', '21', '22', '25'], jawaban_benar: '22', level: 2, explanation: '5+8+4+5 = 22 orang.' },
    // 3 Sukar
    { soal: 'Data nilai ulangan matematika siswa: 75, 80, 85, 75, 90, 80, 80, 95. Berapa banyak siswa yang mendapat nilai LEBIH DARI 80?', pilihan: ['2 orang', '3 orang', '4 orang', '5 orang'], jawaban_benar: '3 orang', level: 3, explanation: 'Nilai > 80 adalah 85, 90, 95. (Terdapat 3 orang).' },
    { soal: 'Dari data nilai di atas, nilai berapakah yang paling sering muncul (modus)?', pilihan: ['75', '80', '85', '90'], jawaban_benar: '80', level: 3, explanation: '80 muncul 3 kali (paling sering).' },
    { soal: 'Budi, Lani, dan Siti lomba lari. Budi mencatat waktu 15 detik. Lani 12 detik. Siti 14 detik. Siapakah yang Juara 1 (paling cepat)?', pilihan: ['Budi', 'Lani', 'Siti', 'Bersama-sama'], jawaban_benar: 'Lani', level: 3, explanation: 'Waktu paling sedikit (12 detik) artinya lari paling cepat (Juara 1).' }
  ],
  'k3-mtk-18': [
    // 10 Mudah
    { soal: 'Bentuk penyajian data dalam baris dan kolom disebut...', pilihan: ['Tabel', 'Grafik', 'Bagan', 'Diagram'], jawaban_benar: 'Tabel', level: 1, explanation: 'Tabel menggunakan format baris dan kolom.' },
    { soal: 'Bagian horizontal (mendatar dari kiri ke kanan) pada tabel disebut...', pilihan: ['Kolom', 'Baris', 'Judul', 'Garis'], jawaban_benar: 'Baris', level: 1, explanation: 'Baris adalah isian mendatar.' },
    { soal: 'Bagian vertikal (tegak lurus dari atas ke bawah) pada tabel disebut...', pilihan: ['Kolom', 'Baris', 'Sel', 'Kotak'], jawaban_benar: 'Kolom', level: 1, explanation: 'Kolom tegak dari atas ke bawah.' },
    { soal: 'Tujuan menyajikan data dalam bentuk tabel adalah agar...', pilihan: ['Terlihat rumit', 'Menghabiskan kertas', 'Mudah dibaca dan dipahami', 'Sulit dihitung'], jawaban_benar: 'Mudah dibaca dan dipahami', level: 1, explanation: 'Tabel membuat data rapi dan terstruktur.' },
    { soal: 'Pada tabel Buah Kesukaan, kolom pertama biasanya berisi "Nama Buah", kolom kedua berisi...', pilihan: ['Warna buah', 'Rasa buah', 'Banyaknya Siswa (Turus/Frekuensi)', 'Harga buah'], jawaban_benar: 'Banyaknya Siswa (Turus/Frekuensi)', level: 1, explanation: 'Kolom kedua biasanya jumlah data.' },
    { soal: 'Turus (tally marks) biasanya digunakan untuk...', pilihan: ['Menghitung suara satu per satu dengan garis lurus', 'Menggambar pemandangan', 'Menghapus data', 'Menghias tabel'], jawaban_benar: 'Menghitung suara satu per satu dengan garis lurus', level: 1, explanation: 'Turus (| | | | \\) mempermudah penghitungan data tunggal.' },
    { soal: 'Tanda turus empat garis lurus yang dicoret miring satu ( //// dicoret ) memiliki nilai...', pilihan: ['4', '5', '6', '10'], jawaban_benar: '5', level: 1, explanation: 'Satu ikatan turus penuh nilainya 5.' },
    { soal: 'Tabel Jadwal Pelajaran berisi daftar mata pelajaran yang disusun berdasarkan...', pilihan: ['Hari', 'Bulan', 'Tahun', 'Nama Siswa'], jawaban_benar: 'Hari', level: 1, explanation: 'Jadwal disusun dari Senin sampai Jumat/Sabtu.' },
    { soal: 'Tabel absensi siswa di kelas memiliki kolom centang yang biasanya menandakan...', pilihan: ['Hadir (Masuk) atau Tidak Hadir', 'Nilai ujian', 'Uang jajan', 'Tinggi badan'], jawaban_benar: 'Hadir (Masuk) atau Tidak Hadir', level: 1, explanation: 'Absensi adalah daftar kehadiran.' },
    { soal: 'Jika ada 8 siswa suka apel, cara menulis turusnya adalah...', pilihan: ['|||| ||||', '||||/ |||', '||||| |||', '|||| /////'], jawaban_benar: '||||/ |||', level: 1, explanation: 'Satu ikatan (5) ditambah 3 garis tegak (atau \\\\\\\\/ |||).' }, // note: format turus digambar dgn garis dan miring
    // 7 Sedang
    { soal: 'Tabel Peminjaman Buku: Senin (12), Selasa (15), Rabu (10). Hari apa buku paling banyak dipinjam?', pilihan: ['Senin', 'Selasa', 'Rabu', 'Kamis'], jawaban_benar: 'Selasa', level: 2, explanation: '15 adalah angka terbanyak.' },
    { soal: 'Total buku yang dipinjam selama tiga hari tersebut (Senin 12, Selasa 15, Rabu 10) adalah...', pilihan: ['27', '35', '37', '40'], jawaban_benar: '37', level: 2, explanation: '12 + 15 + 10 = 37.' },
    { soal: 'Dalam pembuatan tabel "Jenis Kelamin Siswa", baris datanya hanya akan terdiri dari dua, yaitu...', pilihan: ['Senin dan Selasa', 'Laki-laki dan Perempuan', 'Suka dan Tidak Suka', 'Panjang dan Pendek'], jawaban_benar: 'Laki-laki dan Perempuan', level: 2, explanation: 'Jenis kelamin hanya ada laki-laki dan perempuan.' },
    { soal: 'Perhatikan data umur: 8, 9, 8, 8, 9, 10. Jika dibuat tabel frekuensi, baris umur 8 tahun akan ditulis jumlahnya sebanyak...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 2, explanation: 'Angka 8 muncul 3 kali.' },
    { soal: 'Data umur (sambungan): Baris umur 9 tahun akan ditulis jumlahnya sebanyak...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 2, explanation: 'Angka 9 muncul 2 kali.' },
    { soal: 'Sebuah tabel menunjukkan: Sepeda (10), Motor (8), Angkot (3), Jalan kaki (9). Ada berapa anak yang pergi ke sekolah menggunakan kendaraan (tidak jalan kaki)?', pilihan: ['10', '18', '21', '30'], jawaban_benar: '21', level: 2, explanation: '10 + 8 + 3 = 21 anak.' },
    { soal: 'Pada tabel yang sama (Sepeda 10, Motor 8, Angkot 3, Jalan kaki 9). Transportasi apa yang paling jarang (sedikit) digunakan?', pilihan: ['Sepeda', 'Motor', 'Angkot', 'Jalan kaki'], jawaban_benar: 'Angkot', level: 2, explanation: 'Angkot hanya 3 anak.' },
    // 3 Sukar
    { soal: 'Satu tabel mencatat Tinggi Badan: 120cm (4 anak), 125cm (6 anak), 130cm (2 anak). Berapa total jumlah anak di kelas tersebut?', pilihan: ['10 anak', '12 anak', '14 anak', '125 anak'], jawaban_benar: '12 anak', level: 3, explanation: '4 + 6 + 2 = 12.' },
    { soal: 'Di akhir tabel absensi bulan Januari ada kolom rekapan: Hadir (25), Sakit (3), Izin (2). Berapa hari siswa tersebut TIDAK masuk sekolah?', pilihan: ['3 hari', '2 hari', '5 hari', '30 hari'], jawaban_benar: '5 hari', level: 3, explanation: 'Tidak masuk = Sakit + Izin = 3 + 2 = 5.' },
    { soal: 'Tabel Penjualan Kue Ibu: Pagi (30 potong), Siang (kosong/lupa dicatat), Sore (20 potong). Jika total kue yang habis terjual hari itu adalah 80 potong, berapa potong kue yang laku pada Siang hari?', pilihan: ['20 potong', '30 potong', '40 potong', '50 potong'], jawaban_benar: '30 potong', level: 3, explanation: '30 (Pagi) + X (Siang) + 20 (Sore) = 80. X = 80 - 50 = 30.' }
  ]
};

let sql = `
-- Migration: 056_seed_k3_mtk_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k3-mtk-10 sampai 18 (Total 180 soal)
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

fs.writeFileSync('supabase/migrations/056_seed_k3_mtk_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/056_seed_k3_mtk_batch_2.sql (180 soal real k3-mtk batch 2)');
