
-- Migration: 071_seed_k6_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-mtk-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-mtk-01-01', 'k6-mtk-01', 'choose_correct', 'Bilangan bulat terdiri dari...', '["Bilangan positif, nol, dan negatif","Bilangan ganjil dan genap","Bilangan pecahan dan desimal","Bilangan prima dan komposit"]'::jsonb, '"Bilangan positif, nol, dan negatif"'::jsonb, 1, 10, 'Bilangan bulat mencakup positif, nol, dan negatif.'
  ),
(
    'k6-mtk-01-02', 'k6-mtk-01', 'choose_correct', 'Lawan dari bilangan 15 adalah...', '["-15","0","1/15","-51"]'::jsonb, '"-15"'::jsonb, 1, 10, 'Lawan bilangan positif adalah negatif.'
  ),
(
    'k6-mtk-01-03', 'k6-mtk-01', 'choose_correct', 'Tanda yang tepat untuk -8 ... -12 adalah...', '["<",">","=","+"]'::jsonb, '">"'::jsonb, 1, 10, 'Semakin kecil angka negatif, semakin besar nilainya (-8 lebih besar dari -12).'
  ),
(
    'k6-mtk-01-04', 'k6-mtk-01', 'choose_correct', 'Urutan dari terkecil ke terbesar: -3, 2, -1, 0, 1 adalah...', '["-3, -1, 0, 1, 2","2, 1, 0, -1, -3","-1, -3, 0, 1, 2","0, 1, 2, -1, -3"]'::jsonb, '"-3, -1, 0, 1, 2"'::jsonb, 1, 10, 'Diurutkan dari nilai paling negatif.'
  ),
(
    'k6-mtk-01-05', 'k6-mtk-01', 'choose_correct', 'Hasil dari -5 + 8 adalah...', '["-13","3","-3","13"]'::jsonb, '"3"'::jsonb, 1, 10, '-5 + 8 sama dengan 8 - 5 = 3.'
  ),
(
    'k6-mtk-01-06', 'k6-mtk-01', 'choose_correct', 'Hasil dari 4 - 9 adalah...', '["-5","5","13","-13"]'::jsonb, '"-5"'::jsonb, 1, 10, 'Punya 4 dikurang 9 sisa kurang 5 (-5).'
  ),
(
    'k6-mtk-01-07', 'k6-mtk-01', 'choose_correct', 'Suhu ruangan pendingin mencapai 5 derajat di bawah nol. Ditulis...', '["5°C","-5°C","0°C","50°C"]'::jsonb, '"-5°C"'::jsonb, 1, 10, 'Di bawah nol ditulis negatif.'
  ),
(
    'k6-mtk-01-08', 'k6-mtk-01', 'choose_correct', 'Suhu mula-mula -2°C, kemudian naik 6°C. Suhu sekarang adalah...', '["4°C","-8°C","8°C","-4°C"]'::jsonb, '"4°C"'::jsonb, 1, 10, '-2 + 6 = 4.'
  ),
(
    'k6-mtk-01-09', 'k6-mtk-01', 'choose_correct', 'Penyelam berada di kedalaman 10 meter di bawah permukaan laut. Ditulis...', '["10 m","-10 m","0 m","100 m"]'::jsonb, '"-10 m"'::jsonb, 1, 10, 'Di bawah permukaan laut = negatif.'
  ),
(
    'k6-mtk-01-10', 'k6-mtk-01', 'choose_correct', 'Lawan dari -20 adalah...', '["-20","0","20","-10"]'::jsonb, '"20"'::jsonb, 1, 10, 'Lawan negatif adalah positif.'
  ),
(
    'k6-mtk-01-11', 'k6-mtk-01', 'choose_correct', 'Hasil dari -12 - (-7) adalah...', '["-19","5","-5","19"]'::jsonb, '"-5"'::jsonb, 2, 10, '-12 - (-7) = -12 + 7 = -5.'
  ),
(
    'k6-mtk-01-12', 'k6-mtk-01', 'choose_correct', 'Hasil dari (-8) x (-4) adalah...', '["-32","32","-12","12"]'::jsonb, '"32"'::jsonb, 2, 10, 'Negatif dikali negatif hasilnya positif.'
  ),
(
    'k6-mtk-01-13', 'k6-mtk-01', 'choose_correct', 'Hasil dari 24 : (-6) adalah...', '["-4","4","18","-18"]'::jsonb, '"-4"'::jsonb, 2, 10, 'Positif dibagi negatif hasilnya negatif.'
  ),
(
    'k6-mtk-01-14', 'k6-mtk-01', 'choose_correct', 'Suhu di kota Tokyo -4°C. Suhu di kota Jakarta 32°C. Selisih suhu kedua kota tersebut adalah...', '["28°C","36°C","-36°C","-28°C"]'::jsonb, '"36°C"'::jsonb, 2, 10, '32 - (-4) = 32 + 4 = 36.'
  ),
(
    'k6-mtk-01-15', 'k6-mtk-01', 'choose_correct', 'Sebuah kapal selam berada di kedalaman 25 meter di bawah laut. Kapal selam itu naik 10 meter. Posisi kapal sekarang di...', '["-35 m","-15 m","15 m","35 m"]'::jsonb, '"-15 m"'::jsonb, 2, 10, '-25 + 10 = -15.'
  ),
(
    'k6-mtk-01-16', 'k6-mtk-01', 'choose_correct', 'Dalam lomba cerdas cermat, benar dinilai 4, salah dinilai -1, tidak dijawab 0. Budi menjawab benar 8 soal dan salah 2 soal. Nilai Budi adalah...', '["30","32","34","36"]'::jsonb, '"30"'::jsonb, 2, 10, '(8 x 4) + (2 x -1) = 32 - 2 = 30.'
  ),
(
    'k6-mtk-01-17', 'k6-mtk-01', 'choose_correct', 'Hasil dari -15 + 20 - 10 = ...', '["-5","5","15","-15"]'::jsonb, '"-5"'::jsonb, 2, 10, '-15 + 20 = 5. 5 - 10 = -5.'
  ),
(
    'k6-mtk-01-18', 'k6-mtk-01', 'choose_correct', 'Pada sebuah ujian terdapat 40 soal. Budi menjawab 35 soal. 28 soal dijawab benar. (Skor benar=3, salah=-1, tak dijawab=0). Total skor Budi adalah...', '["84","77","91","105"]'::jsonb, '"77"'::jsonb, 3, 10, 'Benar: 28x3=84. Salah: 7x(-1)=-7. Total = 84 - 7 = 77.'
  ),
(
    'k6-mtk-01-19', 'k6-mtk-01', 'choose_correct', 'Suhu daging beku -18°C. Daging dikeluarkan dari kulkas dan suhunya naik 2°C setiap 3 menit. Suhu daging setelah 15 menit adalah...', '["-8°C","-28°C","-13°C","-16°C"]'::jsonb, '"-8°C"'::jsonb, 3, 10, 'Naik selama 15/3 = 5 kali. Total naik = 5 x 2 = 10°C. Suhu akhir = -18 + 10 = -8°C.'
  ),
(
    'k6-mtk-01-20', 'k6-mtk-01', 'choose_correct', 'Hasil dari (-12 + 17) x 8 + 12 = ...', '["52","42","60","72"]'::jsonb, '"52"'::jsonb, 3, 10, 'Dalam kurung dulu: 5. Lalu 5 x 8 = 40. Lalu 40 + 12 = 52.'
  ),
(
    'k6-mtk-02-01', 'k6-mtk-02', 'choose_correct', 'Urutan pengerjaan operasi hitung campuran yang benar adalah...', '["Kali/Bagi - Tambah/Kurang - Kurung","Kurung - Kali/Bagi - Tambah/Kurang","Tambah/Kurang - Kurung - Kali/Bagi","Dari kiri ke kanan saja"]'::jsonb, '"Kurung - Kali/Bagi - Tambah/Kurang"'::jsonb, 1, 10, 'Aturan KUKABATAKU: Kurung, Kali/Bagi, Tambah/Kurang.'
  ),
(
    'k6-mtk-02-02', 'k6-mtk-02', 'choose_correct', 'Hasil dari 12 + 4 x 3 adalah...', '["48","24","36","19"]'::jsonb, '"24"'::jsonb, 1, 10, 'Perkalian dulu: 4 x 3 = 12. Lalu 12 + 12 = 24.'
  ),
(
    'k6-mtk-02-03', 'k6-mtk-02', 'choose_correct', 'Hasil dari (15 + 5) x 2 adalah...', '["25","40","35","30"]'::jsonb, '"40"'::jsonb, 1, 10, 'Dalam kurung dulu: 20. Lalu 20 x 2 = 40.'
  ),
(
    'k6-mtk-02-04', 'k6-mtk-02', 'choose_correct', '20 - 10 : 2 = ...', '["5","15","10","0"]'::jsonb, '"15"'::jsonb, 1, 10, 'Pembagian dulu: 10 : 2 = 5. Lalu 20 - 5 = 15.'
  ),
(
    'k6-mtk-02-05', 'k6-mtk-02', 'choose_correct', '25 + 15 - 10 = ...', '["30","40","20","10"]'::jsonb, '"30"'::jsonb, 1, 10, 'Kiri ke kanan: 40 - 10 = 30.'
  ),
(
    'k6-mtk-02-06', 'k6-mtk-02', 'choose_correct', '40 : 5 x 2 = ...', '["4","16","10","20"]'::jsonb, '"16"'::jsonb, 1, 10, 'Kiri ke kanan: 8 x 2 = 16.'
  ),
(
    'k6-mtk-02-07', 'k6-mtk-02', 'choose_correct', '100 - (20 + 30) = ...', '["50","110","150","90"]'::jsonb, '"50"'::jsonb, 1, 10, 'Dalam kurung: 50. 100 - 50 = 50.'
  ),
(
    'k6-mtk-02-08', 'k6-mtk-02', 'choose_correct', '50 + 50 x 0 = ...', '["0","100","50","500"]'::jsonb, '"50"'::jsonb, 1, 10, 'Perkalian dulu: 50 x 0 = 0. Lalu 50 + 0 = 50.'
  ),
(
    'k6-mtk-02-09', 'k6-mtk-02', 'choose_correct', 'Berapakah 3/4 + 1/4 ?', '["2/4","1","1 1/4","4/8"]'::jsonb, '"1"'::jsonb, 1, 10, '3/4 + 1/4 = 4/4 = 1.'
  ),
(
    'k6-mtk-02-10', 'k6-mtk-02', 'choose_correct', '0,5 + 0,2 = ...', '["0,3","0,7","0,10","0,07"]'::jsonb, '"0,7"'::jsonb, 1, 10, 'Penjumlahan desimal sejajar.'
  ),
(
    'k6-mtk-02-11', 'k6-mtk-02', 'choose_correct', 'Hasil dari 125 : 25 + 4 x 5 adalah...', '["45","25","125","5"]'::jsonb, '"25"'::jsonb, 2, 10, '(125:25) + (4x5) = 5 + 20 = 25.'
  ),
(
    'k6-mtk-02-12', 'k6-mtk-02', 'choose_correct', '3/4 x 8/9 = ...', '["2/3","11/13","24/36","2/4"]'::jsonb, '"2/3"'::jsonb, 2, 10, '24/36 disederhanakan dibagi 12 = 2/3.'
  ),
(
    'k6-mtk-02-13', 'k6-mtk-02', 'choose_correct', 'Berapakah 1 1/2 + 2/3 x 3/4 ?', '["2","2 1/4","1 3/4","13/8"]'::jsonb, '"2"'::jsonb, 2, 10, 'Kali dulu: 2/3 x 3/4 = 6/12 = 1/2. Lalu 1 1/2 + 1/2 = 2.'
  ),
(
    'k6-mtk-02-14', 'k6-mtk-02', 'choose_correct', '2,5 x 0,4 - 0,2 = ...', '["0,8","1,0","0,9","2,1"]'::jsonb, '"0,8"'::jsonb, 2, 10, 'Kali dulu: 2,5 x 0,4 = 1,0. Lalu 1,0 - 0,2 = 0,8.'
  ),
(
    'k6-mtk-02-15', 'k6-mtk-02', 'choose_correct', 'Ibu membeli 3 kg gula pasir dan 2 botol sirup. Harga gula Rp15.000/kg dan sirup Rp25.000/botol. Uang yang harus dibayar adalah...', '["Rp40.000","Rp95.000","Rp85.000","Rp105.000"]'::jsonb, '"Rp95.000"'::jsonb, 2, 10, '(3x15.000) + (2x25.000) = 45.000 + 50.000 = 95.000.'
  ),
(
    'k6-mtk-02-16', 'k6-mtk-02', 'choose_correct', 'Terdapat pita 4 meter. Dipotong 1 1/2 m, lalu sisa dibagi 2 sama rata. Berapa meter panjang masing-masing potongan?', '["1 1/4 m","1 1/2 m","2 m","2 1/4 m"]'::jsonb, '"1 1/4 m"'::jsonb, 2, 10, '4 - 1,5 = 2,5 m. 2,5 : 2 = 1,25 m atau 1 1/4 m.'
  ),
(
    'k6-mtk-02-17', 'k6-mtk-02', 'choose_correct', 'Hasil dari 15% dari Rp200.000 adalah...', '["Rp15.000","Rp30.000","Rp20.000","Rp35.000"]'::jsonb, '"Rp30.000"'::jsonb, 2, 10, '15/100 x 200.000 = 30.000.'
  ),
(
    'k6-mtk-02-18', 'k6-mtk-02', 'choose_correct', 'Hasil dari [120 : ( -15 )] x (-2) + 24 = ...', '["40","8","32","-8"]'::jsonb, '"40"'::jsonb, 3, 10, '(120 : -15) = -8. -8 x -2 = 16. 16 + 24 = 40.'
  ),
(
    'k6-mtk-02-19', 'k6-mtk-02', 'choose_correct', 'Pak Ali memiliki beras 2,5 ton. Dijual ke toko A 3/4 kuintal dan ke toko B 500 kg. Sisa beras Pak Ali adalah... (dalam kg)', '["1.925 kg","1.250 kg","2.425 kg","1.925 kg"]'::jsonb, '"1.925 kg"'::jsonb, 3, 10, '2,5 ton = 2500 kg. 3/4 kuintal = 75 kg. 500 kg. Sisa = 2500 - (75+500) = 1925 kg.'
  ),
(
    'k6-mtk-02-20', 'k6-mtk-02', 'choose_correct', 'Hasil dari 4/5 : 0,2 x 1 1/2 adalah...', '["3","6","4","8"]'::jsonb, '"6"'::jsonb, 3, 10, '4/5 : 1/5 = 4. 4 x 3/2 = 6.'
  ),
(
    'k6-mtk-03-01', 'k6-mtk-03', 'choose_correct', 'Titik yang berada tepat di tengah-tengah lingkaran disebut...', '["Titik sudut","Titik pusat","Tali busur","Jari-jari"]'::jsonb, '"Titik pusat"'::jsonb, 1, 10, 'Titik pusat adalah titik potong tengah lingkaran.'
  ),
(
    'k6-mtk-03-02', 'k6-mtk-03', 'choose_correct', 'Garis lurus dari titik pusat ke lengkungan lingkaran disebut...', '["Diameter","Tali busur","Jari-jari","Apotema"]'::jsonb, '"Jari-jari"'::jsonb, 1, 10, 'Jari-jari (r) jarak dari pusat ke tepi.'
  ),
(
    'k6-mtk-03-03', 'k6-mtk-03', 'choose_correct', 'Garis lurus yang menghubungkan dua titik pada lingkaran dan melalui titik pusat disebut...', '["Jari-jari","Diameter","Tali busur","Busur"]'::jsonb, '"Diameter"'::jsonb, 1, 10, 'Diameter adalah tali busur terpanjang melalui pusat.'
  ),
(
    'k6-mtk-03-04', 'k6-mtk-03', 'choose_correct', 'Garis lengkung pada tepi lingkaran disebut...', '["Tali busur","Apotema","Juring","Busur"]'::jsonb, '"Busur"'::jsonb, 1, 10, 'Busur berupa garis lengkung.'
  ),
(
    'k6-mtk-03-05', 'k6-mtk-03', 'choose_correct', 'Garis lurus yang menghubungkan dua titik pada lingkaran (tanpa harus melalui pusat) disebut...', '["Jari-jari","Tali busur","Diameter","Apotema"]'::jsonb, '"Tali busur"'::jsonb, 1, 10, 'Definisi tali busur.'
  ),
(
    'k6-mtk-03-06', 'k6-mtk-03', 'choose_correct', 'Daerah di dalam lingkaran yang dibatasi oleh dua jari-jari dan satu busur disebut...', '["Tembereng","Juring","Apotema","Segitiga"]'::jsonb, '"Juring"'::jsonb, 1, 10, 'Seperti potongan pizza.'
  ),
(
    'k6-mtk-03-07', 'k6-mtk-03', 'choose_correct', 'Daerah di dalam lingkaran yang dibatasi oleh tali busur dan busur disebut...', '["Juring","Tembereng","Apotema","Jari-jari"]'::jsonb, '"Tembereng"'::jsonb, 1, 10, 'Daerah yang dibatasi tali busur.'
  ),
(
    'k6-mtk-03-08', 'k6-mtk-03', 'choose_correct', 'Garis terpendek (tegak lurus) dari titik pusat ke tali busur disebut...', '["Jari-jari","Diameter","Apotema","Juring"]'::jsonb, '"Apotema"'::jsonb, 1, 10, 'Apotema tegak lurus tali busur.'
  ),
(
    'k6-mtk-03-09', 'k6-mtk-03', 'choose_correct', 'Jika panjang jari-jari 5 cm, maka panjang diameternya...', '["2,5 cm","5 cm","10 cm","15 cm"]'::jsonb, '"10 cm"'::jsonb, 1, 10, 'd = 2 x r = 10.'
  ),
(
    'k6-mtk-03-10', 'k6-mtk-03', 'choose_correct', 'Hubungan jari-jari (r) dan diameter (d) adalah...', '["r = 2 x d","d = 1/2 x r","d = 2 x r","r = d"]'::jsonb, '"d = 2 x r"'::jsonb, 1, 10, 'Diameter adalah dua kali jari-jari.'
  ),
(
    'k6-mtk-03-11', 'k6-mtk-03', 'choose_correct', 'Juring terbesar dalam sebuah lingkaran adalah setengah lingkaran. Sudut pusatnya adalah...', '["90 derajat","180 derajat","270 derajat","360 derajat"]'::jsonb, '"180 derajat"'::jsonb, 2, 10, 'Setengah dari 360 derajat.'
  ),
(
    'k6-mtk-03-12', 'k6-mtk-03', 'choose_correct', 'Sebuah lingkaran dipotong menjadi 4 bagian sama besar (seperti kuadran). Bentuk potongannya disebut...', '["Tembereng","Apotema","Juring","Tali busur"]'::jsonb, '"Juring"'::jsonb, 2, 10, 'Dibatasi 2 jari-jari (membentuk siku-siku) dan 1 busur.'
  ),
(
    'k6-mtk-03-13', 'k6-mtk-03', 'choose_correct', 'Jika sebuah tali busur melalui titik pusat lingkaran, tali busur itu juga disebut...', '["Jari-jari","Diameter","Busur besar","Apotema"]'::jsonb, '"Diameter"'::jsonb, 2, 10, 'Tali busur terpanjang yang lewat pusat.'
  ),
(
    'k6-mtk-03-14', 'k6-mtk-03', 'choose_correct', 'Busur yang panjangnya lebih dari setengah keliling lingkaran disebut...', '["Busur minor","Busur mayor","Tali busur","Diameter"]'::jsonb, '"Busur mayor"'::jsonb, 2, 10, 'Mayor artinya besar.'
  ),
(
    'k6-mtk-03-15', 'k6-mtk-03', 'choose_correct', 'Perhatikan ciri: "Daerah yang dibatasi oleh busur dan tali busur." Itu adalah pengertian...', '["Juring","Apotema","Tembereng","Sudut pusat"]'::jsonb, '"Tembereng"'::jsonb, 2, 10, 'Ciri-ciri tembereng.'
  ),
(
    'k6-mtk-03-16', 'k6-mtk-03', 'choose_correct', 'Sudut yang dibentuk oleh dua jari-jari disebut...', '["Sudut keliling","Sudut pusat","Sudut tumpul","Sudut berpelurus"]'::jsonb, '"Sudut pusat"'::jsonb, 2, 10, 'Titik sudutnya ada di pusat.'
  ),
(
    'k6-mtk-03-17', 'k6-mtk-03', 'choose_correct', 'Jika diameter lingkaran 28 cm, maka apotema maksimum ke tepi lingkaran adalah... (tali busur menempel di tepi/panjang 0)', '["14 cm","28 cm","7 cm","0 cm"]'::jsonb, '"14 cm"'::jsonb, 2, 10, 'Tergantung tali busur. Jika limit ke tali busur nol di tepi, apotema = jari-jari = 14 cm.'
  ),
(
    'k6-mtk-03-18', 'k6-mtk-03', 'choose_correct', 'Hubungan panjang tali busur dan apotema adalah: Semakin panjang tali busur, maka ukuran apotemanya...', '["Semakin panjang","Semakin pendek (mendekati nol)","Tetap (sama dengan jari-jari)","Tidak berhubungan"]'::jsonb, '"Semakin pendek (mendekati nol)"'::jsonb, 3, 10, 'Jika tali busur terpanjang (diameter), apotemanya nol karena tepat di titik pusat.'
  ),
(
    'k6-mtk-03-19', 'k6-mtk-03', 'choose_correct', 'Luas tembereng dapat dihitung dengan cara...', '["Luas juring dikurangi luas segitiga di dalamnya","Luas lingkaran dikurangi luas juring","Luas lingkaran dibagi dua","Luas persegi dikali pi"]'::jsonb, '"Luas juring dikurangi luas segitiga di dalamnya"'::jsonb, 3, 10, 'Rumus dasar luas tembereng.'
  ),
(
    'k6-mtk-03-20', 'k6-mtk-03', 'choose_correct', 'Garis lengkung AB panjangnya 1/4 keliling lingkaran. Sudut pusat busur tersebut adalah...', '["45 derajat","90 derajat","180 derajat","360 derajat"]'::jsonb, '"90 derajat"'::jsonb, 3, 10, '1/4 x 360 = 90 derajat.'
  ),
(
    'k6-mtk-04-01', 'k6-mtk-04', 'choose_correct', 'Rumus keliling lingkaran adalah...', '["π x r","2 x π x r","π x r x r","d x r"]'::jsonb, '"2 x π x r"'::jsonb, 1, 10, 'Atau π x d.'
  ),
(
    'k6-mtk-04-02', 'k6-mtk-04', 'choose_correct', 'Rumus luas lingkaran adalah...', '["2 x π x r","π x d","π x r x r","π x r x 2"]'::jsonb, '"π x r x r"'::jsonb, 1, 10, 'L = π x r².'
  ),
(
    'k6-mtk-04-03', 'k6-mtk-04', 'choose_correct', 'Nilai pendekatan pi (π) yang sering digunakan adalah...', '["3,14 atau 22/7","3,41 atau 22/7","3,14 atau 7/22","31,4 atau 22/7"]'::jsonb, '"3,14 atau 22/7"'::jsonb, 1, 10, 'Konstanta pi.'
  ),
(
    'k6-mtk-04-04', 'k6-mtk-04', 'choose_correct', 'Keliling lingkaran dengan diameter 14 cm adalah... (π = 22/7)', '["22 cm","44 cm","88 cm","154 cm"]'::jsonb, '"44 cm"'::jsonb, 1, 10, 'K = 22/7 x 14 = 44.'
  ),
(
    'k6-mtk-04-05', 'k6-mtk-04', 'choose_correct', 'Luas lingkaran dengan jari-jari 7 cm adalah... (π = 22/7)', '["44 cm²","154 cm²","314 cm²","616 cm²"]'::jsonb, '"154 cm²"'::jsonb, 1, 10, 'L = 22/7 x 7 x 7 = 154.'
  ),
(
    'k6-mtk-04-06', 'k6-mtk-04', 'choose_correct', 'Jika keliling lingkaran menggunakan rumus π x d, maka d artinya...', '["Derajat","Diameter","Dua kali lipat","Diagonal"]'::jsonb, '"Diameter"'::jsonb, 1, 10, 'd = diameter.'
  ),
(
    'k6-mtk-04-07', 'k6-mtk-04', 'choose_correct', 'Luas lingkaran berjari-jari 10 cm adalah... (π = 3,14)', '["31,4 cm²","62,8 cm²","314 cm²","125,6 cm²"]'::jsonb, '"314 cm²"'::jsonb, 1, 10, '3,14 x 10 x 10 = 314.'
  ),
(
    'k6-mtk-04-08', 'k6-mtk-04', 'choose_correct', 'Keliling lingkaran dengan jari-jari 10 cm adalah... (π = 3,14)', '["31,4 cm","62,8 cm","314 cm","628 cm"]'::jsonb, '"62,8 cm"'::jsonb, 1, 10, '2 x 3,14 x 10 = 62,8.'
  ),
(
    'k6-mtk-04-09', 'k6-mtk-04', 'choose_correct', 'Lingkaran memiliki jari-jari 21 cm. Kelilingnya adalah... (π = 22/7)', '["66 cm","132 cm","154 cm","1386 cm"]'::jsonb, '"132 cm"'::jsonb, 1, 10, '2 x 22/7 x 21 = 2 x 66 = 132.'
  ),
(
    'k6-mtk-04-10', 'k6-mtk-04', 'choose_correct', 'Luas setengah lingkaran dengan jari-jari 7 cm adalah...', '["154 cm²","77 cm²","44 cm²","22 cm²"]'::jsonb, '"77 cm²"'::jsonb, 1, 10, 'Luas utuh 154. Setengahnya 154/2 = 77.'
  ),
(
    'k6-mtk-04-11', 'k6-mtk-04', 'choose_correct', 'Keliling sebuah lingkaran 88 cm. Berapa diameternya? (π = 22/7)', '["14 cm","21 cm","28 cm","44 cm"]'::jsonb, '"28 cm"'::jsonb, 2, 10, '88 = 22/7 x d -> d = 88 x 7/22 = 28.'
  ),
(
    'k6-mtk-04-12', 'k6-mtk-04', 'choose_correct', 'Luas bangun 3/4 lingkaran dengan jari-jari 14 cm adalah...', '["616 cm²","462 cm²","308 cm²","154 cm²"]'::jsonb, '"462 cm²"'::jsonb, 2, 10, 'L = 3/4 x (22/7 x 14 x 14) = 3/4 x 616 = 462.'
  ),
(
    'k6-mtk-04-13', 'k6-mtk-04', 'choose_correct', 'Keliling bangun SETENGAH lingkaran dengan jari-jari 14 cm adalah...', '["44 cm","72 cm","88 cm","58 cm"]'::jsonb, '"72 cm"'::jsonb, 2, 10, 'Busur = 1/2 x (22/7 x 28) = 44. Keliling total = busur + diameter = 44 + 28 = 72.'
  ),
(
    'k6-mtk-04-14', 'k6-mtk-04', 'choose_correct', 'Sebuah taman berbentuk lingkaran dengan diameter 56 meter. Taman itu akan ditanami rumput. Luas rumput adalah...', '["2.464 m²","1.232 m²","8.800 m²","176 m²"]'::jsonb, '"2.464 m²"'::jsonb, 2, 10, 'r = 28. L = 22/7 x 28 x 28 = 2464.'
  ),
(
    'k6-mtk-04-15', 'k6-mtk-04', 'choose_correct', 'Roda sepeda jari-jarinya 35 cm. Berapa jarak tempuh jika roda berputar 100 kali?', '["22.000 cm (220 m)","44.000 cm (440 m)","11.000 cm (110 m)","2.200 cm (22 m)"]'::jsonb, '"22.000 cm (220 m)"'::jsonb, 2, 10, 'Keliling = 2 x 22/7 x 35 = 220 cm. 220 x 100 = 22.000 cm.'
  ),
(
    'k6-mtk-04-16', 'k6-mtk-04', 'choose_correct', 'Sebuah lingkaran luasnya 1.256 cm². Berapa jari-jarinya? (π = 3,14)', '["10 cm","20 cm","30 cm","40 cm"]'::jsonb, '"20 cm"'::jsonb, 2, 10, '1256 = 3,14 x r². r² = 400. r = 20.'
  ),
(
    'k6-mtk-04-17', 'k6-mtk-04', 'choose_correct', 'Keliling lingkaran 314 cm. Luasnya adalah... (π = 3,14)', '["3.140 cm²","7.850 cm²","1.256 cm²","314 cm²"]'::jsonb, '"7.850 cm²"'::jsonb, 2, 10, 'K = 314 -> d=100 -> r=50. L = 3,14 x 50 x 50 = 3,14 x 2500 = 7850.'
  ),
(
    'k6-mtk-04-18', 'k6-mtk-04', 'choose_correct', 'Ada dua lingkaran. Jari-jari lingkaran A adalah 7 cm, lingkaran B adalah 14 cm. Perbandingan LUAS lingkaran A dan B adalah...', '["1 : 2","1 : 4","2 : 4","1 : 8"]'::jsonb, '"1 : 4"'::jsonb, 3, 10, 'r meningkat 2x, luas meningkat r² = 4x. Luas A=154, Luas B=616. 154:616 = 1:4.'
  ),
(
    'k6-mtk-04-19', 'k6-mtk-04', 'choose_correct', 'Sebuah lapangan berbentuk persegi panjang (panjang 50m, lebar 40m). Di tengahnya ada kolam renang berbentuk lingkaran diameter 14 m. Luas lapangan yang TIDAK dipakai kolam renang adalah...', '["2.000 m²","1.846 m²","1.384 m²","1.956 m²"]'::jsonb, '"1.846 m²"'::jsonb, 3, 10, 'L lapangan = 2000. L kolam = 22/7 x 7 x 7 = 154. Sisa = 2000 - 154 = 1846.'
  ),
(
    'k6-mtk-04-20', 'k6-mtk-04', 'choose_correct', 'Keliling 3/4 lingkaran berjari-jari 21 cm adalah...', '["99 cm","141 cm","132 cm","42 cm"]'::jsonb, '"141 cm"'::jsonb, 3, 10, 'Busur 3/4 = 3/4 x (2x22/7x21) = 99. Keliling = 99 + r + r = 99 + 21 + 21 = 141.'
  ),
(
    'k6-mtk-05-01', 'k6-mtk-05', 'choose_correct', 'Bangun ruang yang dibatasi oleh alas dan tutup berbentuk segi-n yang sejajar dan kongruen, serta sisi tegak berbentuk persegi panjang disebut...', '["Limas","Prisma tegak","Tabung","Kerucut"]'::jsonb, '"Prisma tegak"'::jsonb, 1, 10, 'Ciri prisma.'
  ),
(
    'k6-mtk-05-02', 'k6-mtk-05', 'choose_correct', 'Prisma tegak yang alasnya berbentuk segitiga disebut...', '["Prisma segitiga","Prisma segiempat","Limas segitiga","Kerucut"]'::jsonb, '"Prisma segitiga"'::jsonb, 1, 10, 'Nama mengikuti bentuk alas.'
  ),
(
    'k6-mtk-05-03', 'k6-mtk-05', 'choose_correct', 'Prisma tegak yang alasnya berbentuk lingkaran dinamakan...', '["Bola","Kerucut","Tabung","Prisma bundar"]'::jsonb, '"Tabung"'::jsonb, 1, 10, 'Tabung adalah prisma alas lingkaran.'
  ),
(
    'k6-mtk-05-04', 'k6-mtk-05', 'choose_correct', 'Jumlah sisi pada kubus (yang merupakan contoh prisma segiempat) adalah...', '["4","6","8","12"]'::jsonb, '"6"'::jsonb, 1, 10, 'Kubus punya 6 sisi.'
  ),
(
    'k6-mtk-05-05', 'k6-mtk-05', 'choose_correct', 'Banyak rusuk pada bangun balok adalah...', '["6","8","12","16"]'::jsonb, '"12"'::jsonb, 1, 10, 'Balok punya 12 rusuk.'
  ),
(
    'k6-mtk-05-06', 'k6-mtk-05', 'choose_correct', 'Tabung memiliki tutup dan alas berbentuk...', '["Persegi","Segitiga","Lingkaran","Elips"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Alas dan tutup tabung berupa lingkaran.'
  ),
(
    'k6-mtk-05-07', 'k6-mtk-05', 'choose_correct', 'Selimut tabung jika dibuka / dibentangkan akan berbentuk...', '["Segitiga","Persegi panjang","Jajar genjang","Lingkaran"]'::jsonb, '"Persegi panjang"'::jsonb, 1, 10, 'Jaring-jaring selimut tabung.'
  ),
(
    'k6-mtk-05-08', 'k6-mtk-05', 'choose_correct', 'Berapa banyak titik sudut yang dimiliki oleh sebuah tabung?', '["0","1","2","Banyak"]'::jsonb, '"0"'::jsonb, 1, 10, 'Tabung tidak punya titik sudut tajam.'
  ),
(
    'k6-mtk-05-09', 'k6-mtk-05', 'choose_correct', 'Berapa banyak titik sudut pada prisma segitiga?', '["3","5","6","9"]'::jsonb, '"6"'::jsonb, 1, 10, '3 di alas, 3 di tutup.'
  ),
(
    'k6-mtk-05-10', 'k6-mtk-05', 'choose_correct', 'Berapa banyak sisi pada tabung?', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 1, 10, 'Alas, tutup, dan selimut (3 buah).'
  ),
(
    'k6-mtk-05-11', 'k6-mtk-05', 'choose_correct', 'Banyak rusuk pada prisma segi lima beraturan adalah...', '["5","10","15","20"]'::jsonb, '"15"'::jsonb, 2, 10, 'Alas 5, tutup 5, tegak 5. Total 15.'
  ),
(
    'k6-mtk-05-12', 'k6-mtk-05', 'choose_correct', 'Prisma segi-8 memiliki jumlah titik sudut sebanyak...', '["8","16","24","10"]'::jsonb, '"16"'::jsonb, 2, 10, '8 alas + 8 tutup = 16.'
  ),
(
    'k6-mtk-05-13', 'k6-mtk-05', 'choose_correct', 'Jaring-jaring prisma segitiga terdiri dari...', '["2 segitiga dan 3 persegi panjang","1 segitiga dan 3 persegi panjang","2 segitiga dan 2 persegi panjang","3 segitiga dan 3 persegi panjang"]'::jsonb, '"2 segitiga dan 3 persegi panjang"'::jsonb, 2, 10, 'Alas+tutup (2 segitiga), sisi tegak (3 persegi panjang).'
  ),
(
    'k6-mtk-05-14', 'k6-mtk-05', 'choose_correct', 'Sisi alas tabung saling ... dengan sisi tutupnya.', '["Berpotongan","Tegak lurus","Sejajar","Menyatu"]'::jsonb, '"Sejajar"'::jsonb, 2, 10, 'Atas dan bawah sejajar.'
  ),
(
    'k6-mtk-05-15', 'k6-mtk-05', 'choose_correct', 'Pada prisma segi-n, rumus mencari banyak rusuknya adalah...', '["n + 2","2 x n","3 x n","n x n"]'::jsonb, '"3 x n"'::jsonb, 2, 10, 'Rusuk alas (n), rusuk tutup (n), rusuk tegak (n) -> 3n.'
  ),
(
    'k6-mtk-05-16', 'k6-mtk-05', 'choose_correct', 'Pada tabung, jarak dari pusat lingkaran alas ke pusat lingkaran tutup disebut...', '["Jari-jari tabung","Tinggi tabung","Garis pelukis","Diameter tabung"]'::jsonb, '"Tinggi tabung"'::jsonb, 2, 10, 'Tinggi menghubungkan alas dan tutup.'
  ),
(
    'k6-mtk-05-17', 'k6-mtk-05', 'choose_correct', 'Jika sebuah kubus semua rusuknya berjumlah 12, maka total sisi, rusuk, dan titik sudut kubus berturut-turut adalah...', '["6, 12, 8","8, 12, 6","6, 8, 12","12, 6, 8"]'::jsonb, '"6, 12, 8"'::jsonb, 2, 10, 'Sisi 6, Rusuk 12, Sudut 8.'
  ),
(
    'k6-mtk-05-18', 'k6-mtk-05', 'choose_correct', 'Perbandingan panjang rusuk alas dan rusuk tegak prisma segi enam adalah sama (semua rusuk sama panjang). Jika panjang satu rusuknya 5 cm, maka total panjang kawat yang dibutuhkan untuk membuat kerangka prisma ini adalah...', '["30 cm","60 cm","90 cm","120 cm"]'::jsonb, '"90 cm"'::jsonb, 3, 10, 'Rusuk segi-6 ada 18 (3xn). 18 x 5 = 90 cm.'
  ),
(
    'k6-mtk-05-19', 'k6-mtk-05', 'choose_correct', 'Diketahui selimut tabung berbentuk persegi panjang dengan ukuran panjang 44 cm dan lebar 10 cm. Jika lebar tersebut merupakan tinggi tabung, berapakah jari-jari alas tabungnya? (π = 22/7)', '["7 cm","14 cm","22 cm","3,5 cm"]'::jsonb, '"7 cm"'::jsonb, 3, 10, 'Panjang selimut = keliling alas. 44 = 2 x 22/7 x r -> 44 = 44/7 r -> r = 7.'
  ),
(
    'k6-mtk-05-20', 'k6-mtk-05', 'choose_correct', 'Sebuah wadah berbentuk balok berukuran 10 cm x 8 cm x 6 cm. Sebuah prisma segitiga siku-siku akan dimasukkan ke dalamnya, alas segitiga berukuran siku-siku 10 cm dan 8 cm, tinggi prisma 6 cm. Prisma memakan setengah ruang balok. Ini merupakan ilustrasi dari pembuktian volume prisma, yaitu...', '["Volume prisma = 2 x volume balok","Volume prisma = 1/2 x panjang x lebar x tinggi balok","Volume balok sama dengan limas","Prisma tidak bisa masuk balok"]'::jsonb, '"Volume prisma = 1/2 x panjang x lebar x tinggi balok"'::jsonb, 3, 10, 'Balok diiris diagonal menghasilkan 2 prisma segitiga yang sama.'
  ),
(
    'k6-mtk-06-01', 'k6-mtk-06', 'choose_correct', 'Bangun ruang yang alasnya berbentuk segi-n dan sisi tegaknya berbentuk segitiga yang menyatu di satu titik puncak disebut...', '["Prisma","Limas","Tabung","Kerucut"]'::jsonb, '"Limas"'::jsonb, 1, 10, 'Ciri utama limas.'
  ),
(
    'k6-mtk-06-02', 'k6-mtk-06', 'choose_correct', 'Piramida di Mesir adalah contoh bangun ruang yang berbentuk...', '["Limas segitiga","Limas segiempat","Kerucut","Prisma segi lima"]'::jsonb, '"Limas segiempat"'::jsonb, 1, 10, 'Alasnya segiempat.'
  ),
(
    'k6-mtk-06-03', 'k6-mtk-06', 'choose_correct', 'Limas yang alasnya berbentuk lingkaran disebut...', '["Bola","Tabung","Kerucut","Limas bulat"]'::jsonb, '"Kerucut"'::jsonb, 1, 10, 'Kerucut adalah limas alas lingkaran.'
  ),
(
    'k6-mtk-06-04', 'k6-mtk-06', 'choose_correct', 'Bangun ruang yang tidak memiliki rusuk dan titik sudut sama sekali adalah...', '["Kerucut","Tabung","Bola","Limas bundar"]'::jsonb, '"Bola"'::jsonb, 1, 10, 'Bola punya sisi lengkung penuh tak berujung.'
  ),
(
    'k6-mtk-06-05', 'k6-mtk-06', 'choose_correct', 'Banyak titik sudut pada limas segiempat adalah...', '["4","5","8","6"]'::jsonb, '"5"'::jsonb, 1, 10, '4 di alas + 1 puncak = 5.'
  ),
(
    'k6-mtk-06-06', 'k6-mtk-06', 'choose_correct', 'Banyak sisi pada kerucut adalah...', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Alas lingkaran dan selimut kerucut.'
  ),
(
    'k6-mtk-06-07', 'k6-mtk-06', 'choose_correct', 'Titik sudut yang dimiliki kerucut disebut...', '["Titik alas","Titik pusat","Titik puncak","Titik potong"]'::jsonb, '"Titik puncak"'::jsonb, 1, 10, 'Bagian tajam kerucut.'
  ),
(
    'k6-mtk-06-08', 'k6-mtk-06', 'choose_correct', 'Banyak rusuk pada kerucut adalah...', '["0","1","2","3"]'::jsonb, '"1"'::jsonb, 1, 10, 'Satu rusuk lengkung pada alas (batas alas dan selimut).'
  ),
(
    'k6-mtk-06-09', 'k6-mtk-06', 'choose_correct', 'Topi ulang tahun biasanya berbentuk...', '["Tabung","Bola","Kerucut","Limas segiempat"]'::jsonb, '"Kerucut"'::jsonb, 1, 10, 'Kerucut (cone).'
  ),
(
    'k6-mtk-06-10', 'k6-mtk-06', 'choose_correct', 'Sisi lengkung pada kerucut disebut...', '["Alas","Tutup","Selimut","Tali busur"]'::jsonb, '"Selimut"'::jsonb, 1, 10, 'Selimut kerucut.'
  ),
(
    'k6-mtk-06-11', 'k6-mtk-06', 'choose_correct', 'Garis pelukis (s) pada kerucut merupakan sisi miring pada segitiga siku-siku antara...', '["Jari-jari alas dan titik pusat","Tinggi kerucut dan jari-jari alas","Diameter dan tinggi tabung","Keliling alas dan puncak"]'::jsonb, '"Tinggi kerucut dan jari-jari alas"'::jsonb, 2, 10, 'Membentuk pythagoras: s² = r² + t².'
  ),
(
    'k6-mtk-06-12', 'k6-mtk-06', 'choose_correct', 'Berapa banyak rusuk pada limas segienam?', '["6","10","12","18"]'::jsonb, '"12"'::jsonb, 2, 10, 'Rusuk alas (6) + Rusuk tegak ke puncak (6) = 12 (rumus 2xn).'
  ),
(
    'k6-mtk-06-13', 'k6-mtk-06', 'choose_correct', 'Jaring-jaring limas segiempat terdiri dari...', '["1 persegi dan 4 segitiga","2 persegi dan 4 segitiga","1 persegi dan 3 segitiga","4 persegi dan 1 segitiga"]'::jsonb, '"1 persegi dan 4 segitiga"'::jsonb, 2, 10, 'Alas (1), sisi tegak (4).'
  ),
(
    'k6-mtk-06-14', 'k6-mtk-06', 'choose_correct', 'Jaring-jaring kerucut jika dibentangkan terdiri dari...', '["1 lingkaran dan 1 juring lingkaran","2 lingkaran dan 1 juring","1 lingkaran dan 1 segitiga","1 lingkaran dan 1 persegi panjang"]'::jsonb, '"1 lingkaran dan 1 juring lingkaran"'::jsonb, 2, 10, 'Alas (lingkaran) dan selimut (juring lingkaran dari lingkaran besar).'
  ),
(
    'k6-mtk-06-15', 'k6-mtk-06', 'choose_correct', 'Rumus mencari banyak sisi pada limas segi-n adalah...', '["n x 2","n + 1","n + 2","3 x n"]'::jsonb, '"n + 1"'::jsonb, 2, 10, 'Alas (1) + sisi tegak (n).'
  ),
(
    'k6-mtk-06-16', 'k6-mtk-06', 'choose_correct', 'Bola dibentuk oleh suatu lingkaran yang diputar sebanyak...', '["180 derajat","90 derajat","360 derajat","270 derajat"]'::jsonb, '"360 derajat"'::jsonb, 2, 10, 'Pemutaran penuh (revolusi) lingkaran pada diameternya.'
  ),
(
    'k6-mtk-06-17', 'k6-mtk-06', 'choose_correct', 'Banyak titik sudut pada bola adalah...', '["0","1","2","Tidak terhingga"]'::jsonb, '"0"'::jsonb, 2, 10, 'Bola tidak punya sudut tajam.'
  ),
(
    'k6-mtk-06-18', 'k6-mtk-06', 'choose_correct', 'Sebuah kerucut memiliki jari-jari alas (r) 6 cm dan tinggi (t) 8 cm. Panjang garis pelukisnya (s) adalah...', '["10 cm","12 cm","14 cm","100 cm"]'::jsonb, '"10 cm"'::jsonb, 3, 10, 'Pythagoras: s² = 6² + 8² = 36 + 64 = 100. s = akar(100) = 10.'
  ),
(
    'k6-mtk-06-19', 'k6-mtk-06', 'choose_correct', 'Bangun ruang A tidak memiliki titik sudut, memiliki 2 rusuk lengkung, dan 3 sisi. Bangun ruang B memiliki 1 titik puncak, 1 rusuk lengkung, dan 2 sisi. A dan B berturut-turut adalah...', '["Tabung dan Kerucut","Bola dan Kerucut","Kerucut dan Bola","Tabung dan Limas"]'::jsonb, '"Tabung dan Kerucut"'::jsonb, 3, 10, 'Tabung: sudut=0, rusuk=2, sisi=3. Kerucut: puncak=1, rusuk=1, sisi=2.'
  ),
(
    'k6-mtk-06-20', 'k6-mtk-06', 'choose_correct', 'Sebuah limas persegi memiliki panjang sisi alas 10 cm dan tinggi segitiga sisi tegaknya 13 cm. Tinggi limas dari titik puncak ke alas tegak lurus adalah...', '["10 cm","12 cm","15 cm","13 cm"]'::jsonb, '"12 cm"'::jsonb, 3, 10, 'Pythagoras: (Tinggi tegak)² = (Tinggi limas)² + (setengah alas)². 13² = t² + 5². 169 = t² + 25. t²=144, t=12.'
  ),
(
    'k6-mtk-07-01', 'k6-mtk-07', 'choose_correct', 'Luas permukaan sebuah bangun ruang adalah...', '["Ruang di bagian dalamnya","Jumlah luas seluruh sisi/bidang yang menyelimuti bangun tersebut","Ukuran berat bangun","Panjang kerangkanya"]'::jsonb, '"Jumlah luas seluruh sisi/bidang yang menyelimuti bangun tersebut"'::jsonb, 1, 10, 'Definisi luas permukaan (seperti bungkus kado).'
  ),
(
    'k6-mtk-07-02', 'k6-mtk-07', 'choose_correct', 'Rumus luas permukaan kubus (panjang rusuk=s) adalah...', '["s x s x s","4 x s x s","6 x s x s","12 x s"]'::jsonb, '"6 x s x s"'::jsonb, 1, 10, 'Kubus punya 6 sisi berbentuk persegi yang luasnya sxs.'
  ),
(
    'k6-mtk-07-03', 'k6-mtk-07', 'choose_correct', 'Luas permukaan kubus yang rusuknya 5 cm adalah...', '["125 cm²","100 cm²","150 cm²","30 cm²"]'::jsonb, '"150 cm²"'::jsonb, 1, 10, '6 x 5 x 5 = 150.'
  ),
(
    'k6-mtk-07-04', 'k6-mtk-07', 'choose_correct', 'Rumus luas permukaan balok (p, l, t) adalah...', '["p x l x t","2 x (p.l + p.t + l.t)","4 x (p + l + t)","p.l + p.t + l.t"]'::jsonb, '"2 x (p.l + p.t + l.t)"'::jsonb, 1, 10, 'Punya 3 pasang sisi yang sama besar.'
  ),
(
    'k6-mtk-07-05', 'k6-mtk-07', 'choose_correct', 'Balok berukuran p=4 cm, l=3 cm, t=2 cm. Luas permukaannya adalah...', '["24 cm²","52 cm²","48 cm²","36 cm²"]'::jsonb, '"52 cm²"'::jsonb, 1, 10, '2 x (12 + 8 + 6) = 2 x 26 = 52.'
  ),
(
    'k6-mtk-07-06', 'k6-mtk-07', 'choose_correct', 'Luas selimut tabung (tanpa tutup dan alas) rumusnya adalah...', '["2 x π x r x t","π x r² x t","π x d","π x r²"]'::jsonb, '"2 x π x r x t"'::jsonb, 1, 10, 'L selimut = Keliling alas x tinggi.'
  ),
(
    'k6-mtk-07-07', 'k6-mtk-07', 'choose_correct', 'Luas seluruh permukaan tabung adalah luas selimut ditambah dengan...', '["Luas alas","Luas dua kali alas (alas dan tutup)","Volume tabung","Keliling alas"]'::jsonb, '"Luas dua kali alas (alas dan tutup)"'::jsonb, 1, 10, 'Tabung ada alas dan tutup lingkaran.'
  ),
(
    'k6-mtk-07-08', 'k6-mtk-07', 'choose_correct', 'Luas permukaan limas segiempat dihitung dengan menjumlahkan luas alas dengan...', '["Tinggi limas","Luas empat segitiga tegak","Luas juring","Luas penampang"]'::jsonb, '"Luas empat segitiga tegak"'::jsonb, 1, 10, 'Alas + 4 sisi tegak (segitiga).'
  ),
(
    'k6-mtk-07-09', 'k6-mtk-07', 'choose_correct', 'Rumus luas permukaan kerucut adalah...', '["π.r(r + t)","π.r(r + s)","1/3 x π.r² x t","2.π.r x t"]'::jsonb, '"π.r(r + s)"'::jsonb, 1, 10, 'Luas alas (π.r²) + luas selimut (π.r.s) = π.r(r+s).'
  ),
(
    'k6-mtk-07-10', 'k6-mtk-07', 'choose_correct', 'Rumus luas permukaan bola adalah...', '["4 x π x r²","3/4 x π x r³","2 x π x r","π x r² x t"]'::jsonb, '"4 x π x r²"'::jsonb, 1, 10, 'Setara 4 kali luas lingkaran dengan jari-jari sama.'
  ),
(
    'k6-mtk-07-11', 'k6-mtk-07', 'choose_correct', 'Tabung jari-jari 7 cm dan tinggi 10 cm. Luas selimutnya adalah... (π=22/7)', '["220 cm²","440 cm²","154 cm²","748 cm²"]'::jsonb, '"440 cm²"'::jsonb, 2, 10, '2 x 22/7 x 7 x 10 = 440.'
  ),
(
    'k6-mtk-07-12', 'k6-mtk-07', 'choose_correct', 'Dari soal sebelumnya, luas permukaan tabung seluruhnya (dengan tutup) adalah...', '["748 cm²","594 cm²","880 cm²","440 cm²"]'::jsonb, '"748 cm²"'::jsonb, 2, 10, 'L_selimut (440) + 2xL_alas (2x154=308) = 748.'
  ),
(
    'k6-mtk-07-13', 'k6-mtk-07', 'choose_correct', 'Bola berjari-jari 7 cm. Luas permukaannya adalah...', '["154 cm²","308 cm²","616 cm²","44 cm²"]'::jsonb, '"616 cm²"'::jsonb, 2, 10, '4 x 22/7 x 7 x 7 = 4 x 154 = 616.'
  ),
(
    'k6-mtk-07-14', 'k6-mtk-07', 'choose_correct', 'Limas dengan alas persegi sisinya 10 cm. Luas segitiga tegaknya (1 buah) = 65 cm². Luas permukaan limas adalah...', '["165 cm²","360 cm²","260 cm²","460 cm²"]'::jsonb, '"360 cm²"'::jsonb, 2, 10, 'L_alas = 100. L_4segitiga = 4 x 65 = 260. Total = 360.'
  ),
(
    'k6-mtk-07-15', 'k6-mtk-07', 'choose_correct', 'Kerucut berjari-jari alas 7 cm dan garis pelukisnya (s) 10 cm. Luas permukaan seluruh kerucut adalah...', '["220 cm²","374 cm²","154 cm²","320 cm²"]'::jsonb, '"374 cm²"'::jsonb, 2, 10, 'π.r(r+s) = 22/7 x 7 x (7+10) = 22 x 17 = 374.'
  ),
(
    'k6-mtk-07-16', 'k6-mtk-07', 'choose_correct', 'Luas selimut kerucut saja (r=7, s=10) adalah...', '["154 cm²","220 cm²","374 cm²","440 cm²"]'::jsonb, '"220 cm²"'::jsonb, 2, 10, 'π.r.s = 22/7 x 7 x 10 = 220.'
  ),
(
    'k6-mtk-07-17', 'k6-mtk-07', 'choose_correct', 'Sebuah kaleng susu tanpa tutup (berbentuk tabung) memiliki r=7 cm dan t=10 cm. Luas permukaan bahan kaleng tersebut adalah...', '["748 cm²","594 cm²","440 cm²","154 cm²"]'::jsonb, '"594 cm²"'::jsonb, 2, 10, 'Hanya L_selimut + 1x L_alas. 440 + 154 = 594.'
  ),
(
    'k6-mtk-07-18', 'k6-mtk-07', 'choose_correct', 'Luas permukaan sebuah kubus adalah 384 cm². Panjang satu sisi (rusuk) kubus tersebut adalah...', '["6 cm","8 cm","10 cm","12 cm"]'::jsonb, '"8 cm"'::jsonb, 3, 10, '6.s² = 384 -> s² = 64 -> s = 8.'
  ),
(
    'k6-mtk-07-19', 'k6-mtk-07', 'choose_correct', 'Sebuah tenda berbentuk prisma segitiga tegak (alas bentuk segitiga). Panjang alas segitiga 6m, tingginya 4m. Panjang tenda (tinggi prisma) 10m. Jika kain tenda membungkus seluruh sisi KECUALI bagian lantai bawah. Berapa luas kain? (Garis miring segitiga 5m)', '["120 m²","144 m²","124 m²","184 m²"]'::jsonb, '"124 m²"'::jsonb, 3, 10, 'Sisi tenda (atas/miring) 2x (5x10)=100. Depan-belakang (segitiga) 2x (1/2 x 6x4)=24. Total = 124 m².'
  ),
(
    'k6-mtk-07-20', 'k6-mtk-07', 'choose_correct', 'Volume suatu balok adalah 105 cm³. Jika ukuran p=7 cm, l=3 cm, maka tinggi (t) dan luas permukaannya berturut-turut adalah...', '["5 cm dan 142 cm²","5 cm dan 105 cm²","5 cm dan 124 cm²","15 cm dan 200 cm²"]'::jsonb, '"5 cm dan 142 cm²"'::jsonb, 3, 10, '105 = 7 x 3 x t -> t = 5. Luas P = 2x(21 + 35 + 15) = 2x(71) = 142.'
  ),
(
    'k6-mtk-08-01', 'k6-mtk-08', 'choose_correct', 'Volume bangun ruang menunjukkan...', '["Luas kulit pembungkus","Isi atau seberapa banyak ruang yang di dalam","Jarak antar titik","Jumlah rusuknya"]'::jsonb, '"Isi atau seberapa banyak ruang yang di dalam"'::jsonb, 1, 10, 'Volume = kapasitas isi.'
  ),
(
    'k6-mtk-08-02', 'k6-mtk-08', 'choose_correct', 'Rumus volume balok adalah...', '["p + l + t","2(p+l+t)","p x l x t","1/3 x p x l x t"]'::jsonb, '"p x l x t"'::jsonb, 1, 10, 'Panjang x lebar x tinggi.'
  ),
(
    'k6-mtk-08-03', 'k6-mtk-08', 'choose_correct', 'Volume kubus (rusuk s) adalah...', '["6 x s","s + s + s","s x s x s","3 x s"]'::jsonb, '"s x s x s"'::jsonb, 1, 10, 'V = s³.'
  ),
(
    'k6-mtk-08-04', 'k6-mtk-08', 'choose_correct', 'Kubus dengan rusuk 4 cm. Volumenya adalah...', '["12 cm³","16 cm³","64 cm³","48 cm³"]'::jsonb, '"64 cm³"'::jsonb, 1, 10, '4 x 4 x 4 = 64.'
  ),
(
    'k6-mtk-08-05', 'k6-mtk-08', 'choose_correct', 'Balok dengan p=10 cm, l=5 cm, t=2 cm. Volumenya adalah...', '["17 cm³","100 cm³","200 cm³","50 cm³"]'::jsonb, '"100 cm³"'::jsonb, 1, 10, '10 x 5 x 2 = 100.'
  ),
(
    'k6-mtk-08-06', 'k6-mtk-08', 'choose_correct', 'Secara umum, volume bangun prisma (termasuk balok, tabung) dirumuskan...', '["1/3 x Luas alas x tinggi","Luas alas x tinggi","1/2 x Luas alas","Keliling alas x tinggi"]'::jsonb, '"Luas alas x tinggi"'::jsonb, 1, 10, 'Semua prisma V = Luas alas x t.'
  ),
(
    'k6-mtk-08-07', 'k6-mtk-08', 'choose_correct', 'Volume tabung rumusnya adalah...', '["π x r² x t","1/3 x π x r² x t","2 x π x r x t","4/3 x π x r³"]'::jsonb, '"π x r² x t"'::jsonb, 1, 10, 'Karena alasnya lingkaran, Luas alas (π.r²) dikali t.'
  ),
(
    'k6-mtk-08-08', 'k6-mtk-08', 'choose_correct', 'Secara umum, volume bangun Limas dan Kerucut (yang berujung runcing) rumusnya dikalikan faktor...', '["1/2","1/3","2/3","3/4"]'::jsonb, '"1/3"'::jsonb, 1, 10, 'Selalu 1/3 x Luas alas x tinggi.'
  ),
(
    'k6-mtk-08-09', 'k6-mtk-08', 'choose_correct', 'Rumus volume kerucut adalah...', '["π x r² x t","1/3 x π x r² x t","1/2 x π x r² x t","1/3 x π x r x s"]'::jsonb, '"1/3 x π x r² x t"'::jsonb, 1, 10, '1/3 x (luas lingkaran) x t.'
  ),
(
    'k6-mtk-08-10', 'k6-mtk-08', 'choose_correct', 'Volume bola dirumuskan...', '["4/3 x π x r³","3/4 x π x r³","4 x π x r²","1/3 x π x r³"]'::jsonb, '"4/3 x π x r³"'::jsonb, 1, 10, 'Rumus pasti volume bola.'
  ),
(
    'k6-mtk-08-11', 'k6-mtk-08', 'choose_correct', 'Volume tabung dengan r=7 cm dan tinggi=10 cm adalah... (π=22/7)', '["154 cm³","1.540 cm³","440 cm³","748 cm³"]'::jsonb, '"1.540 cm³"'::jsonb, 2, 10, '22/7 x 7 x 7 x 10 = 154 x 10 = 1540.'
  ),
(
    'k6-mtk-08-12', 'k6-mtk-08', 'choose_correct', 'Limas segiempat dengan alas persegi bersisi 10 cm, tingginya 12 cm. Volumenya adalah...', '["1.200 cm³","600 cm³","400 cm³","300 cm³"]'::jsonb, '"400 cm³"'::jsonb, 2, 10, '1/3 x (10x10) x 12 = 100 x 4 = 400.'
  ),
(
    'k6-mtk-08-13', 'k6-mtk-08', 'choose_correct', 'Sebuah kerucut jari-jari alas 7 cm, tingginya 21 cm. Volumenya adalah... (π=22/7)', '["3.234 cm³","1.078 cm³","1.540 cm³","462 cm³"]'::jsonb, '"1.078 cm³"'::jsonb, 2, 10, '1/3 x (22/7 x 7 x 7) x 21 = 154 x 7 = 1078.'
  ),
(
    'k6-mtk-08-14', 'k6-mtk-08', 'choose_correct', 'Volume sebuah kubus 1.000 liter. Berapa meter panjang rusuknya?', '["1 m","10 m","100 m","0,1 m"]'::jsonb, '"1 m"'::jsonb, 2, 10, '1000 liter = 1000 dm³. rusuk = 10 dm = 1 meter.'
  ),
(
    'k6-mtk-08-15', 'k6-mtk-08', 'choose_correct', 'Berapa volume bola dengan jari-jari 21 cm? (π=22/7)', '["38.808 cm³","4.851 cm³","19.404 cm³","12.936 cm³"]'::jsonb, '"38.808 cm³"'::jsonb, 2, 10, '4/3 x 22/7 x 21 x 21 x 21 = 4 x 22 x 21 x 21 = 88 x 441 = 38.808.'
  ),
(
    'k6-mtk-08-16', 'k6-mtk-08', 'choose_correct', 'Sebuah kolam renang balok berukuran 10m x 5m dengan kedalaman 2m penuh air. Air tersebut dipindah ke tangki berbentuk kubus dengan rusuk 5m. Apakah tangki tersebut muat?', '["Muat dan sisa banyak","Kurang 25 m³ tangki","Muat pas tidak tumpah","Tidak muat sama sekali (tumpah)"]'::jsonb, '"Muat pas tidak tumpah"'::jsonb, 2, 10, 'V kolam = 100 m³. V kubus = 5x5x5 = 125 m³. Jadi muat dan ada sisa.'
  ),
(
    'k6-mtk-08-17', 'k6-mtk-08', 'choose_correct', 'Akuarium balok berisi setengah air (p=60 cm, l=40 cm, t air = 20 cm). Volume air di akuarium adalah...', '["48.000 cm³","96.000 cm³","24.000 cm³","4.800 cm³"]'::jsonb, '"48.000 cm³"'::jsonb, 2, 10, '60 x 40 x 20 = 48.000.'
  ),
(
    'k6-mtk-08-18', 'k6-mtk-08', 'choose_correct', 'Tabung A memiliki jari-jari R dan tinggi T. Tabung B jari-jarinya 2x tabung A, tingginya sama. Perbandingan volume Tabung B terhadap Tabung A adalah...', '["2 kali lipat","4 kali lipat","8 kali lipat","Sama besar"]'::jsonb, '"4 kali lipat"'::jsonb, 3, 10, 'V = π.r².t. Jika r jadi 2r, maka (2r)² = 4r². Jadi 4x lipat.'
  ),
(
    'k6-mtk-08-19', 'k6-mtk-08', 'choose_correct', 'Sebuah bangun gabungan terdiri dari balok (alas 10x10, tinggi 5) dan di atasnya ada kubus (rusuk 5). Volume total bangun adalah...', '["500 cm³","125 cm³","625 cm³","750 cm³"]'::jsonb, '"625 cm³"'::jsonb, 3, 10, 'V Balok = 10x10x5 = 500. V Kubus = 5x5x5 = 125. Total = 625.'
  ),
(
    'k6-mtk-08-20', 'k6-mtk-08', 'choose_correct', 'Sebuah drum silinder tinggi 1 meter terisi minyak penuh. Jari-jari 35 cm. Minyak dituangkan ke botol 1 liter. Berapa banyak botol yang bisa diisi penuh? (π=22/7, 1 liter=1000 cm³)', '["385 botol","770 botol","154 botol","38 botol"]'::jsonb, '"385 botol"'::jsonb, 3, 10, 'V drum = 22/7 x 35 x 35 x 100 = 385.000 cm³ = 385 liter. Bisa isi 385 botol.'
  ),
(
    'k6-mtk-09-01', 'k6-mtk-09', 'choose_correct', 'Nilai yang paling sering muncul dalam suatu data disebut...', '["Mean","Median","Modus","Range"]'::jsonb, '"Modus"'::jsonb, 1, 10, 'Modus = frekuensi terbanyak.'
  ),
(
    'k6-mtk-09-02', 'k6-mtk-09', 'choose_correct', 'Nilai rata-rata dari suatu kelompok data disebut...', '["Mean","Median","Modus","Selisih"]'::jsonb, '"Mean"'::jsonb, 1, 10, 'Mean = rata-rata hitung.'
  ),
(
    'k6-mtk-09-03', 'k6-mtk-09', 'choose_correct', 'Nilai tengah dari suatu data yang telah diurutkan dari terkecil ke terbesar disebut...', '["Mean","Median","Modus","Kuartil"]'::jsonb, '"Median"'::jsonb, 1, 10, 'Median = nilai di posisi tengah.'
  ),
(
    'k6-mtk-09-04', 'k6-mtk-09', 'choose_correct', 'Data umur siswa: 10, 11, 10, 12, 10, 11. Modus dari data tersebut adalah...', '["10","11","12","10 dan 11"]'::jsonb, '"10"'::jsonb, 1, 10, '10 muncul 3 kali (terbanyak).'
  ),
(
    'k6-mtk-09-05', 'k6-mtk-09', 'choose_correct', 'Cari rata-rata dari angka: 6, 7, 8.', '["6","7","8","21"]'::jsonb, '"7"'::jsonb, 1, 10, '(6+7+8) / 3 = 21 / 3 = 7.'
  ),
(
    'k6-mtk-09-06', 'k6-mtk-09', 'choose_correct', 'Nilai ulangan Andi: 80, 90, 80. Berapa rata-ratanya?', '["80","85","83,3","90"]'::jsonb, '"83,3"'::jsonb, 1, 10, '(80+90+80) / 3 = 250 / 3 = 83,33.'
  ),
(
    'k6-mtk-09-07', 'k6-mtk-09', 'choose_correct', 'Tentukan median dari data ganjil yang sudah urut: 5, 6, 8, 9, 10.', '["6","8","9","7,5"]'::jsonb, '"8"'::jsonb, 1, 10, 'Angka ke-3 adalah nilai tengah = 8.'
  ),
(
    'k6-mtk-09-08', 'k6-mtk-09', 'choose_correct', 'Apakah sebuah data bisa memiliki lebih dari satu modus?', '["Tidak bisa","Bisa, jika frekuensi terbesarnya ada dua/lebih angka","Hanya bisa jika jumlah data genap","Modus selalu tunggal"]'::jsonb, '"Bisa, jika frekuensi terbesarnya ada dua/lebih angka"'::jsonb, 1, 10, 'Bisa bimodal/multimodal.'
  ),
(
    'k6-mtk-09-09', 'k6-mtk-09', 'choose_correct', 'Cara mencari rata-rata (mean) adalah...', '["Nilai maksimum dikurang minimum","Jumlah semua data dibagi banyak data","Mencari angka yang di tengah","Mencari yang paling banyak muncul"]'::jsonb, '"Jumlah semua data dibagi banyak data"'::jsonb, 1, 10, 'Rumus mean: Jumlah data / Banyak data.'
  ),
(
    'k6-mtk-09-10', 'k6-mtk-09', 'choose_correct', 'Tabel berat badan: 30kg (3 anak), 32kg (5 anak), 35kg (2 anak). Modusnya adalah...', '["30 kg","32 kg","35 kg","5 anak"]'::jsonb, '"32 kg"'::jsonb, 1, 10, '32 kg punya anak terbanyak (5 anak).'
  ),
(
    'k6-mtk-09-11', 'k6-mtk-09', 'choose_correct', 'Data (belum urut): 8, 6, 9, 7, 10, 8. Median dari data tersebut adalah...', '["9","8,5","8","7,5"]'::jsonb, '"8"'::jsonb, 2, 10, 'Urut: 6, 7, 8, 8, 9, 10. Tengah ada dua: 8 dan 8. (8+8)/2 = 8.'
  ),
(
    'k6-mtk-09-12', 'k6-mtk-09', 'choose_correct', 'Median dari data: 4, 6, 5, 7, 8, 9 (genap).', '["6","6,5","7","5,5"]'::jsonb, '"6,5"'::jsonb, 2, 10, 'Urut: 4, 5, 6, 7, 8, 9. Tengah: (6+7)/2 = 6,5.'
  ),
(
    'k6-mtk-09-13', 'k6-mtk-09', 'choose_correct', 'Nilai 5 ulangan Matematika Ali: 7, 8, 8, 9, 8. Mean, Median, Modusnya secara berturut-turut adalah...', '["8, 8, 8","7.5, 8, 8","8, 8, 9","8.2, 8, 8"]'::jsonb, '"8, 8, 8"'::jsonb, 2, 10, 'Jumlah=40, Mean=40/5=8. Urut: 7,8,8,8,9 (Med=8). Modus=8.'
  ),
(
    'k6-mtk-09-14', 'k6-mtk-09', 'choose_correct', 'Tabel frekuensi: Nilai 6(2), 7(4), 8(3), 9(1). Berapa banyak siswa seluruhnya?', '["10","4","30","15"]'::jsonb, '"10"'::jsonb, 2, 10, '2 + 4 + 3 + 1 = 10 anak.'
  ),
(
    'k6-mtk-09-15', 'k6-mtk-09', 'choose_correct', 'Rata-rata tinggi 5 orang anak adalah 130 cm. Jumlah total tinggi kelima anak tersebut adalah...', '["26 cm","500 cm","650 cm","750 cm"]'::jsonb, '"650 cm"'::jsonb, 2, 10, 'Jumlah = Rata-rata x Banyak data = 130 x 5 = 650.'
  ),
(
    'k6-mtk-09-16', 'k6-mtk-09', 'choose_correct', 'Diagram lingkaran hasil panen (Total 200 ton): Padi 50%, Jagung 25%, Kedelai 10%, Kacang sisanya. Hasil panen kacang adalah...', '["30 ton","15 ton","20 ton","50 ton"]'::jsonb, '"30 ton"'::jsonb, 2, 10, 'Sisa persen kacang = 100 - (50+25+10) = 15%. 15/100 x 200 = 30 ton.'
  ),
(
    'k6-mtk-09-17', 'k6-mtk-09', 'choose_correct', 'Nilai Rata-rata 4 kali ulangan Budi adalah 80. Budi ikut ulangan ke-5 dan mendapat 90. Rata-rata nilai Budi sekarang menjadi...', '["82","85","84","88"]'::jsonb, '"82"'::jsonb, 2, 10, 'Total lama = 4x80=320. Total baru = 320+90=410. Mean baru = 410/5 = 82.'
  ),
(
    'k6-mtk-09-18', 'k6-mtk-09', 'choose_correct', 'Nilai rata-rata Matematika 20 siswa adalah 75. Ada 5 siswa yang nilainya menyusul lalu ikut dihitung, sehingga rata-rata kelas menjadi 77. Rata-rata nilai 5 siswa yang baru masuk itu adalah...', '["80","82","85","90"]'::jsonb, '"85"'::jsonb, 3, 10, 'Total lama 20x75=1500. Total baru 25x77=1925. Selisih=425. Mean 5 org = 425/5=85.'
  ),
(
    'k6-mtk-09-19', 'k6-mtk-09', 'choose_correct', 'Rata-rata berat laki-laki di kelas adalah 45 kg (15 siswa). Rata-rata perempuan 40 kg (10 siswa). Rata-rata berat seluruh siswa di kelas tersebut adalah...', '["42,5 kg","43 kg","42 kg","44 kg"]'::jsonb, '"43 kg"'::jsonb, 3, 10, '(15x45 + 10x40) / 25 = (675+400)/25 = 1075/25 = 43.'
  ),
(
    'k6-mtk-09-20', 'k6-mtk-09', 'choose_correct', 'Diketahui data: x, 7, 8, 10, 6, 9. Jika rata-ratanya adalah 8, maka nilai median dari data tersebut adalah...', '["7","8","8,5","7,5"]'::jsonb, '"8"'::jsonb, 3, 10, 'Total = 6x8=48. 7+8+10+6+9 = 40. Berarti x=8. Data: 6,7,8,8,9,10. Median = (8+8)/2 = 8.'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
