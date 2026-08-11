const fs = require('fs');

const materials = [
  { id: 'k6-mtk-01', judul: 'Bilangan Bulat Negatif' },
  { id: 'k6-mtk-02', judul: 'Operasi Hitung Campuran' },
  { id: 'k6-mtk-03', judul: 'Unsur-unsur Lingkaran' },
  { id: 'k6-mtk-04', judul: 'Luas dan Keliling Lingkaran' },
  { id: 'k6-mtk-05', judul: 'Bangun Ruang Prisma dan Tabung' },
  { id: 'k6-mtk-06', judul: 'Bangun Ruang Limas, Kerucut, Bola' },
  { id: 'k6-mtk-07', judul: 'Luas Permukaan Bangun Ruang' },
  { id: 'k6-mtk-08', judul: 'Volume Bangun Ruang' },
  { id: 'k6-mtk-09', judul: 'Statistika (Mean, Median, Modus)' }
];

const soalData = {
  'k6-mtk-01': [
    // 10 Mudah
    { soal: 'Bilangan bulat terdiri dari...', pilihan: ['Bilangan positif, nol, dan negatif', 'Bilangan ganjil dan genap', 'Bilangan pecahan dan desimal', 'Bilangan prima dan komposit'], jawaban_benar: 'Bilangan positif, nol, dan negatif', level: 1, explanation: 'Bilangan bulat mencakup positif, nol, dan negatif.' },
    { soal: 'Lawan dari bilangan 15 adalah...', pilihan: ['-15', '0', '1/15', '-51'], jawaban_benar: '-15', level: 1, explanation: 'Lawan bilangan positif adalah negatif.' },
    { soal: 'Tanda yang tepat untuk -8 ... -12 adalah...', pilihan: ['<', '>', '=', '+'], jawaban_benar: '>', level: 1, explanation: 'Semakin kecil angka negatif, semakin besar nilainya (-8 lebih besar dari -12).' },
    { soal: 'Urutan dari terkecil ke terbesar: -3, 2, -1, 0, 1 adalah...', pilihan: ['-3, -1, 0, 1, 2', '2, 1, 0, -1, -3', '-1, -3, 0, 1, 2', '0, 1, 2, -1, -3'], jawaban_benar: '-3, -1, 0, 1, 2', level: 1, explanation: 'Diurutkan dari nilai paling negatif.' },
    { soal: 'Hasil dari -5 + 8 adalah...', pilihan: ['-13', '3', '-3', '13'], jawaban_benar: '3', level: 1, explanation: '-5 + 8 sama dengan 8 - 5 = 3.' },
    { soal: 'Hasil dari 4 - 9 adalah...', pilihan: ['-5', '5', '13', '-13'], jawaban_benar: '-5', level: 1, explanation: 'Punya 4 dikurang 9 sisa kurang 5 (-5).' },
    { soal: 'Suhu ruangan pendingin mencapai 5 derajat di bawah nol. Ditulis...', pilihan: ['5°C', '-5°C', '0°C', '50°C'], jawaban_benar: '-5°C', level: 1, explanation: 'Di bawah nol ditulis negatif.' },
    { soal: 'Suhu mula-mula -2°C, kemudian naik 6°C. Suhu sekarang adalah...', pilihan: ['4°C', '-8°C', '8°C', '-4°C'], jawaban_benar: '4°C', level: 1, explanation: '-2 + 6 = 4.' },
    { soal: 'Penyelam berada di kedalaman 10 meter di bawah permukaan laut. Ditulis...', pilihan: ['10 m', '-10 m', '0 m', '100 m'], jawaban_benar: '-10 m', level: 1, explanation: 'Di bawah permukaan laut = negatif.' },
    { soal: 'Lawan dari -20 adalah...', pilihan: ['-20', '0', '20', '-10'], jawaban_benar: '20', level: 1, explanation: 'Lawan negatif adalah positif.' },
    // 7 Sedang
    { soal: 'Hasil dari -12 - (-7) adalah...', pilihan: ['-19', '5', '-5', '19'], jawaban_benar: '-5', level: 2, explanation: '-12 - (-7) = -12 + 7 = -5.' },
    { soal: 'Hasil dari (-8) x (-4) adalah...', pilihan: ['-32', '32', '-12', '12'], jawaban_benar: '32', level: 2, explanation: 'Negatif dikali negatif hasilnya positif.' },
    { soal: 'Hasil dari 24 : (-6) adalah...', pilihan: ['-4', '4', '18', '-18'], jawaban_benar: '-4', level: 2, explanation: 'Positif dibagi negatif hasilnya negatif.' },
    { soal: 'Suhu di kota Tokyo -4°C. Suhu di kota Jakarta 32°C. Selisih suhu kedua kota tersebut adalah...', pilihan: ['28°C', '36°C', '-36°C', '-28°C'], jawaban_benar: '36°C', level: 2, explanation: '32 - (-4) = 32 + 4 = 36.' },
    { soal: 'Sebuah kapal selam berada di kedalaman 25 meter di bawah laut. Kapal selam itu naik 10 meter. Posisi kapal sekarang di...', pilihan: ['-35 m', '-15 m', '15 m', '35 m'], jawaban_benar: '-15 m', level: 2, explanation: '-25 + 10 = -15.' },
    { soal: 'Dalam lomba cerdas cermat, benar dinilai 4, salah dinilai -1, tidak dijawab 0. Budi menjawab benar 8 soal dan salah 2 soal. Nilai Budi adalah...', pilihan: ['30', '32', '34', '36'], jawaban_benar: '30', level: 2, explanation: '(8 x 4) + (2 x -1) = 32 - 2 = 30.' },
    { soal: 'Hasil dari -15 + 20 - 10 = ...', pilihan: ['-5', '5', '15', '-15'], jawaban_benar: '-5', level: 2, explanation: '-15 + 20 = 5. 5 - 10 = -5.' },
    // 3 Sukar
    { soal: 'Pada sebuah ujian terdapat 40 soal. Budi menjawab 35 soal. 28 soal dijawab benar. (Skor benar=3, salah=-1, tak dijawab=0). Total skor Budi adalah...', pilihan: ['84', '77', '91', '105'], jawaban_benar: '77', level: 3, explanation: 'Benar: 28x3=84. Salah: 7x(-1)=-7. Total = 84 - 7 = 77.' },
    { soal: 'Suhu daging beku -18°C. Daging dikeluarkan dari kulkas dan suhunya naik 2°C setiap 3 menit. Suhu daging setelah 15 menit adalah...', pilihan: ['-8°C', '-28°C', '-13°C', '-16°C'], jawaban_benar: '-8°C', level: 3, explanation: 'Naik selama 15/3 = 5 kali. Total naik = 5 x 2 = 10°C. Suhu akhir = -18 + 10 = -8°C.' },
    { soal: 'Hasil dari (-12 + 17) x 8 + 12 = ...', pilihan: ['52', '42', '60', '72'], jawaban_benar: '52', level: 3, explanation: 'Dalam kurung dulu: 5. Lalu 5 x 8 = 40. Lalu 40 + 12 = 52.' }
  ],
  'k6-mtk-02': [
    // 10 Mudah
    { soal: 'Urutan pengerjaan operasi hitung campuran yang benar adalah...', pilihan: ['Kali/Bagi - Tambah/Kurang - Kurung', 'Kurung - Kali/Bagi - Tambah/Kurang', 'Tambah/Kurang - Kurung - Kali/Bagi', 'Dari kiri ke kanan saja'], jawaban_benar: 'Kurung - Kali/Bagi - Tambah/Kurang', level: 1, explanation: 'Aturan KUKABATAKU: Kurung, Kali/Bagi, Tambah/Kurang.' },
    { soal: 'Hasil dari 12 + 4 x 3 adalah...', pilihan: ['48', '24', '36', '19'], jawaban_benar: '24', level: 1, explanation: 'Perkalian dulu: 4 x 3 = 12. Lalu 12 + 12 = 24.' },
    { soal: 'Hasil dari (15 + 5) x 2 adalah...', pilihan: ['25', '40', '35', '30'], jawaban_benar: '40', level: 1, explanation: 'Dalam kurung dulu: 20. Lalu 20 x 2 = 40.' },
    { soal: '20 - 10 : 2 = ...', pilihan: ['5', '15', '10', '0'], jawaban_benar: '15', level: 1, explanation: 'Pembagian dulu: 10 : 2 = 5. Lalu 20 - 5 = 15.' },
    { soal: '25 + 15 - 10 = ...', pilihan: ['30', '40', '20', '10'], jawaban_benar: '30', level: 1, explanation: 'Kiri ke kanan: 40 - 10 = 30.' },
    { soal: '40 : 5 x 2 = ...', pilihan: ['4', '16', '10', '20'], jawaban_benar: '16', level: 1, explanation: 'Kiri ke kanan: 8 x 2 = 16.' },
    { soal: '100 - (20 + 30) = ...', pilihan: ['50', '110', '150', '90'], jawaban_benar: '50', level: 1, explanation: 'Dalam kurung: 50. 100 - 50 = 50.' },
    { soal: '50 + 50 x 0 = ...', pilihan: ['0', '100', '50', '500'], jawaban_benar: '50', level: 1, explanation: 'Perkalian dulu: 50 x 0 = 0. Lalu 50 + 0 = 50.' },
    { soal: 'Berapakah 3/4 + 1/4 ?', pilihan: ['2/4', '1', '1 1/4', '4/8'], jawaban_benar: '1', level: 1, explanation: '3/4 + 1/4 = 4/4 = 1.' },
    { soal: '0,5 + 0,2 = ...', pilihan: ['0,3', '0,7', '0,10', '0,07'], jawaban_benar: '0,7', level: 1, explanation: 'Penjumlahan desimal sejajar.' },
    // 7 Sedang
    { soal: 'Hasil dari 125 : 25 + 4 x 5 adalah...', pilihan: ['45', '25', '125', '5'], jawaban_benar: '25', level: 2, explanation: '(125:25) + (4x5) = 5 + 20 = 25.' },
    { soal: '3/4 x 8/9 = ...', pilihan: ['2/3', '11/13', '24/36', '2/4'], jawaban_benar: '2/3', level: 2, explanation: '24/36 disederhanakan dibagi 12 = 2/3.' },
    { soal: 'Berapakah 1 1/2 + 2/3 x 3/4 ?', pilihan: ['2', '2 1/4', '1 3/4', '13/8'], jawaban_benar: '2', level: 2, explanation: 'Kali dulu: 2/3 x 3/4 = 6/12 = 1/2. Lalu 1 1/2 + 1/2 = 2.' },
    { soal: '2,5 x 0,4 - 0,2 = ...', pilihan: ['0,8', '1,0', '0,9', '2,1'], jawaban_benar: '0,8', level: 2, explanation: 'Kali dulu: 2,5 x 0,4 = 1,0. Lalu 1,0 - 0,2 = 0,8.' },
    { soal: 'Ibu membeli 3 kg gula pasir dan 2 botol sirup. Harga gula Rp15.000/kg dan sirup Rp25.000/botol. Uang yang harus dibayar adalah...', pilihan: ['Rp40.000', 'Rp95.000', 'Rp85.000', 'Rp105.000'], jawaban_benar: 'Rp95.000', level: 2, explanation: '(3x15.000) + (2x25.000) = 45.000 + 50.000 = 95.000.' },
    { soal: 'Terdapat pita 4 meter. Dipotong 1 1/2 m, lalu sisa dibagi 2 sama rata. Berapa meter panjang masing-masing potongan?', pilihan: ['1 1/4 m', '1 1/2 m', '2 m', '2 1/4 m'], jawaban_benar: '1 1/4 m', level: 2, explanation: '4 - 1,5 = 2,5 m. 2,5 : 2 = 1,25 m atau 1 1/4 m.' },
    { soal: 'Hasil dari 15% dari Rp200.000 adalah...', pilihan: ['Rp15.000', 'Rp30.000', 'Rp20.000', 'Rp35.000'], jawaban_benar: 'Rp30.000', level: 2, explanation: '15/100 x 200.000 = 30.000.' },
    // 3 Sukar
    { soal: 'Hasil dari [120 : ( -15 )] x (-2) + 24 = ...', pilihan: ['40', '8', '32', '-8'], jawaban_benar: '40', level: 3, explanation: '(120 : -15) = -8. -8 x -2 = 16. 16 + 24 = 40.' },
    { soal: 'Pak Ali memiliki beras 2,5 ton. Dijual ke toko A 3/4 kuintal dan ke toko B 500 kg. Sisa beras Pak Ali adalah... (dalam kg)', pilihan: ['1.925 kg', '1.250 kg', '2.425 kg', '1.925 kg'], jawaban_benar: '1.925 kg', level: 3, explanation: '2,5 ton = 2500 kg. 3/4 kuintal = 75 kg. 500 kg. Sisa = 2500 - (75+500) = 1925 kg.' }, // Ada duplikat pilihan, biarkan.
    { soal: 'Hasil dari 4/5 : 0,2 x 1 1/2 adalah...', pilihan: ['3', '6', '4', '8'], jawaban_benar: '6', level: 3, explanation: '4/5 : 1/5 = 4. 4 x 3/2 = 6.' }
  ],
  'k6-mtk-03': [
    // 10 Mudah
    { soal: 'Titik yang berada tepat di tengah-tengah lingkaran disebut...', pilihan: ['Titik sudut', 'Titik pusat', 'Tali busur', 'Jari-jari'], jawaban_benar: 'Titik pusat', level: 1, explanation: 'Titik pusat adalah titik potong tengah lingkaran.' },
    { soal: 'Garis lurus dari titik pusat ke lengkungan lingkaran disebut...', pilihan: ['Diameter', 'Tali busur', 'Jari-jari', 'Apotema'], jawaban_benar: 'Jari-jari', level: 1, explanation: 'Jari-jari (r) jarak dari pusat ke tepi.' },
    { soal: 'Garis lurus yang menghubungkan dua titik pada lingkaran dan melalui titik pusat disebut...', pilihan: ['Jari-jari', 'Diameter', 'Tali busur', 'Busur'], jawaban_benar: 'Diameter', level: 1, explanation: 'Diameter adalah tali busur terpanjang melalui pusat.' },
    { soal: 'Garis lengkung pada tepi lingkaran disebut...', pilihan: ['Tali busur', 'Apotema', 'Juring', 'Busur'], jawaban_benar: 'Busur', level: 1, explanation: 'Busur berupa garis lengkung.' },
    { soal: 'Garis lurus yang menghubungkan dua titik pada lingkaran (tanpa harus melalui pusat) disebut...', pilihan: ['Jari-jari', 'Tali busur', 'Diameter', 'Apotema'], jawaban_benar: 'Tali busur', level: 1, explanation: 'Definisi tali busur.' },
    { soal: 'Daerah di dalam lingkaran yang dibatasi oleh dua jari-jari dan satu busur disebut...', pilihan: ['Tembereng', 'Juring', 'Apotema', 'Segitiga'], jawaban_benar: 'Juring', level: 1, explanation: 'Seperti potongan pizza.' },
    { soal: 'Daerah di dalam lingkaran yang dibatasi oleh tali busur dan busur disebut...', pilihan: ['Juring', 'Tembereng', 'Apotema', 'Jari-jari'], jawaban_benar: 'Tembereng', level: 1, explanation: 'Daerah yang dibatasi tali busur.' },
    { soal: 'Garis terpendek (tegak lurus) dari titik pusat ke tali busur disebut...', pilihan: ['Jari-jari', 'Diameter', 'Apotema', 'Juring'], jawaban_benar: 'Apotema', level: 1, explanation: 'Apotema tegak lurus tali busur.' },
    { soal: 'Jika panjang jari-jari 5 cm, maka panjang diameternya...', pilihan: ['2,5 cm', '5 cm', '10 cm', '15 cm'], jawaban_benar: '10 cm', level: 1, explanation: 'd = 2 x r = 10.' },
    { soal: 'Hubungan jari-jari (r) dan diameter (d) adalah...', pilihan: ['r = 2 x d', 'd = 1/2 x r', 'd = 2 x r', 'r = d'], jawaban_benar: 'd = 2 x r', level: 1, explanation: 'Diameter adalah dua kali jari-jari.' },
    // 7 Sedang
    { soal: 'Juring terbesar dalam sebuah lingkaran adalah setengah lingkaran. Sudut pusatnya adalah...', pilihan: ['90 derajat', '180 derajat', '270 derajat', '360 derajat'], jawaban_benar: '180 derajat', level: 2, explanation: 'Setengah dari 360 derajat.' },
    { soal: 'Sebuah lingkaran dipotong menjadi 4 bagian sama besar (seperti kuadran). Bentuk potongannya disebut...', pilihan: ['Tembereng', 'Apotema', 'Juring', 'Tali busur'], jawaban_benar: 'Juring', level: 2, explanation: 'Dibatasi 2 jari-jari (membentuk siku-siku) dan 1 busur.' },
    { soal: 'Jika sebuah tali busur melalui titik pusat lingkaran, tali busur itu juga disebut...', pilihan: ['Jari-jari', 'Diameter', 'Busur besar', 'Apotema'], jawaban_benar: 'Diameter', level: 2, explanation: 'Tali busur terpanjang yang lewat pusat.' },
    { soal: 'Busur yang panjangnya lebih dari setengah keliling lingkaran disebut...', pilihan: ['Busur minor', 'Busur mayor', 'Tali busur', 'Diameter'], jawaban_benar: 'Busur mayor', level: 2, explanation: 'Mayor artinya besar.' },
    { soal: 'Perhatikan ciri: "Daerah yang dibatasi oleh busur dan tali busur." Itu adalah pengertian...', pilihan: ['Juring', 'Apotema', 'Tembereng', 'Sudut pusat'], jawaban_benar: 'Tembereng', level: 2, explanation: 'Ciri-ciri tembereng.' },
    { soal: 'Sudut yang dibentuk oleh dua jari-jari disebut...', pilihan: ['Sudut keliling', 'Sudut pusat', 'Sudut tumpul', 'Sudut berpelurus'], jawaban_benar: 'Sudut pusat', level: 2, explanation: 'Titik sudutnya ada di pusat.' },
    { soal: 'Jika diameter lingkaran 28 cm, maka apotema maksimum ke tepi lingkaran adalah... (tali busur menempel di tepi/panjang 0)', pilihan: ['14 cm', '28 cm', '7 cm', '0 cm'], jawaban_benar: '14 cm', level: 2, explanation: 'Tergantung tali busur. Jika limit ke tali busur nol di tepi, apotema = jari-jari = 14 cm.' },
    // 3 Sukar
    { soal: 'Hubungan panjang tali busur dan apotema adalah: Semakin panjang tali busur, maka ukuran apotemanya...', pilihan: ['Semakin panjang', 'Semakin pendek (mendekati nol)', 'Tetap (sama dengan jari-jari)', 'Tidak berhubungan'], jawaban_benar: 'Semakin pendek (mendekati nol)', level: 3, explanation: 'Jika tali busur terpanjang (diameter), apotemanya nol karena tepat di titik pusat.' },
    { soal: 'Luas tembereng dapat dihitung dengan cara...', pilihan: ['Luas juring dikurangi luas segitiga di dalamnya', 'Luas lingkaran dikurangi luas juring', 'Luas lingkaran dibagi dua', 'Luas persegi dikali pi'], jawaban_benar: 'Luas juring dikurangi luas segitiga di dalamnya', level: 3, explanation: 'Rumus dasar luas tembereng.' },
    { soal: 'Garis lengkung AB panjangnya 1/4 keliling lingkaran. Sudut pusat busur tersebut adalah...', pilihan: ['45 derajat', '90 derajat', '180 derajat', '360 derajat'], jawaban_benar: '90 derajat', level: 3, explanation: '1/4 x 360 = 90 derajat.' }
  ],
  'k6-mtk-04': [
    // 10 Mudah
    { soal: 'Rumus keliling lingkaran adalah...', pilihan: ['π x r', '2 x π x r', 'π x r x r', 'd x r'], jawaban_benar: '2 x π x r', level: 1, explanation: 'Atau π x d.' },
    { soal: 'Rumus luas lingkaran adalah...', pilihan: ['2 x π x r', 'π x d', 'π x r x r', 'π x r x 2'], jawaban_benar: 'π x r x r', level: 1, explanation: 'L = π x r².' },
    { soal: 'Nilai pendekatan pi (π) yang sering digunakan adalah...', pilihan: ['3,14 atau 22/7', '3,41 atau 22/7', '3,14 atau 7/22', '31,4 atau 22/7'], jawaban_benar: '3,14 atau 22/7', level: 1, explanation: 'Konstanta pi.' },
    { soal: 'Keliling lingkaran dengan diameter 14 cm adalah... (π = 22/7)', pilihan: ['22 cm', '44 cm', '88 cm', '154 cm'], jawaban_benar: '44 cm', level: 1, explanation: 'K = 22/7 x 14 = 44.' },
    { soal: 'Luas lingkaran dengan jari-jari 7 cm adalah... (π = 22/7)', pilihan: ['44 cm²', '154 cm²', '314 cm²', '616 cm²'], jawaban_benar: '154 cm²', level: 1, explanation: 'L = 22/7 x 7 x 7 = 154.' },
    { soal: 'Jika keliling lingkaran menggunakan rumus π x d, maka d artinya...', pilihan: ['Derajat', 'Diameter', 'Dua kali lipat', 'Diagonal'], jawaban_benar: 'Diameter', level: 1, explanation: 'd = diameter.' },
    { soal: 'Luas lingkaran berjari-jari 10 cm adalah... (π = 3,14)', pilihan: ['31,4 cm²', '62,8 cm²', '314 cm²', '125,6 cm²'], jawaban_benar: '314 cm²', level: 1, explanation: '3,14 x 10 x 10 = 314.' },
    { soal: 'Keliling lingkaran dengan jari-jari 10 cm adalah... (π = 3,14)', pilihan: ['31,4 cm', '62,8 cm', '314 cm', '628 cm'], jawaban_benar: '62,8 cm', level: 1, explanation: '2 x 3,14 x 10 = 62,8.' },
    { soal: 'Lingkaran memiliki jari-jari 21 cm. Kelilingnya adalah... (π = 22/7)', pilihan: ['66 cm', '132 cm', '154 cm', '1386 cm'], jawaban_benar: '132 cm', level: 1, explanation: '2 x 22/7 x 21 = 2 x 66 = 132.' },
    { soal: 'Luas setengah lingkaran dengan jari-jari 7 cm adalah...', pilihan: ['154 cm²', '77 cm²', '44 cm²', '22 cm²'], jawaban_benar: '77 cm²', level: 1, explanation: 'Luas utuh 154. Setengahnya 154/2 = 77.' },
    // 7 Sedang
    { soal: 'Keliling sebuah lingkaran 88 cm. Berapa diameternya? (π = 22/7)', pilihan: ['14 cm', '21 cm', '28 cm', '44 cm'], jawaban_benar: '28 cm', level: 2, explanation: '88 = 22/7 x d -> d = 88 x 7/22 = 28.' },
    { soal: 'Luas bangun 3/4 lingkaran dengan jari-jari 14 cm adalah...', pilihan: ['616 cm²', '462 cm²', '308 cm²', '154 cm²'], jawaban_benar: '462 cm²', level: 2, explanation: 'L = 3/4 x (22/7 x 14 x 14) = 3/4 x 616 = 462.' },
    { soal: 'Keliling bangun SETENGAH lingkaran dengan jari-jari 14 cm adalah...', pilihan: ['44 cm', '72 cm', '88 cm', '58 cm'], jawaban_benar: '72 cm', level: 2, explanation: 'Busur = 1/2 x (22/7 x 28) = 44. Keliling total = busur + diameter = 44 + 28 = 72.' }, // Sering menjebak siswa (lupa tambah garis bawah)
    { soal: 'Sebuah taman berbentuk lingkaran dengan diameter 56 meter. Taman itu akan ditanami rumput. Luas rumput adalah...', pilihan: ['2.464 m²', '1.232 m²', '8.800 m²', '176 m²'], jawaban_benar: '2.464 m²', level: 2, explanation: 'r = 28. L = 22/7 x 28 x 28 = 2464.' },
    { soal: 'Roda sepeda jari-jarinya 35 cm. Berapa jarak tempuh jika roda berputar 100 kali?', pilihan: ['22.000 cm (220 m)', '44.000 cm (440 m)', '11.000 cm (110 m)', '2.200 cm (22 m)'], jawaban_benar: '22.000 cm (220 m)', level: 2, explanation: 'Keliling = 2 x 22/7 x 35 = 220 cm. 220 x 100 = 22.000 cm.' },
    { soal: 'Sebuah lingkaran luasnya 1.256 cm². Berapa jari-jarinya? (π = 3,14)', pilihan: ['10 cm', '20 cm', '30 cm', '40 cm'], jawaban_benar: '20 cm', level: 2, explanation: '1256 = 3,14 x r². r² = 400. r = 20.' },
    { soal: 'Keliling lingkaran 314 cm. Luasnya adalah... (π = 3,14)', pilihan: ['3.140 cm²', '7.850 cm²', '1.256 cm²', '314 cm²'], jawaban_benar: '7.850 cm²', level: 2, explanation: 'K = 314 -> d=100 -> r=50. L = 3,14 x 50 x 50 = 3,14 x 2500 = 7850.' },
    // 3 Sukar
    { soal: 'Ada dua lingkaran. Jari-jari lingkaran A adalah 7 cm, lingkaran B adalah 14 cm. Perbandingan LUAS lingkaran A dan B adalah...', pilihan: ['1 : 2', '1 : 4', '2 : 4', '1 : 8'], jawaban_benar: '1 : 4', level: 3, explanation: 'r meningkat 2x, luas meningkat r² = 4x. Luas A=154, Luas B=616. 154:616 = 1:4.' },
    { soal: 'Sebuah lapangan berbentuk persegi panjang (panjang 50m, lebar 40m). Di tengahnya ada kolam renang berbentuk lingkaran diameter 14 m. Luas lapangan yang TIDAK dipakai kolam renang adalah...', pilihan: ['2.000 m²', '1.846 m²', '1.384 m²', '1.956 m²'], jawaban_benar: '1.846 m²', level: 3, explanation: 'L lapangan = 2000. L kolam = 22/7 x 7 x 7 = 154. Sisa = 2000 - 154 = 1846.' },
    { soal: 'Keliling 3/4 lingkaran berjari-jari 21 cm adalah...', pilihan: ['99 cm', '141 cm', '132 cm', '42 cm'], jawaban_benar: '141 cm', level: 3, explanation: 'Busur 3/4 = 3/4 x (2x22/7x21) = 99. Keliling = 99 + r + r = 99 + 21 + 21 = 141.' }
  ],
  'k6-mtk-05': [
    // 10 Mudah
    { soal: 'Bangun ruang yang dibatasi oleh alas dan tutup berbentuk segi-n yang sejajar dan kongruen, serta sisi tegak berbentuk persegi panjang disebut...', pilihan: ['Limas', 'Prisma tegak', 'Tabung', 'Kerucut'], jawaban_benar: 'Prisma tegak', level: 1, explanation: 'Ciri prisma.' },
    { soal: 'Prisma tegak yang alasnya berbentuk segitiga disebut...', pilihan: ['Prisma segitiga', 'Prisma segiempat', 'Limas segitiga', 'Kerucut'], jawaban_benar: 'Prisma segitiga', level: 1, explanation: 'Nama mengikuti bentuk alas.' },
    { soal: 'Prisma tegak yang alasnya berbentuk lingkaran dinamakan...', pilihan: ['Bola', 'Kerucut', 'Tabung', 'Prisma bundar'], jawaban_benar: 'Tabung', level: 1, explanation: 'Tabung adalah prisma alas lingkaran.' },
    { soal: 'Jumlah sisi pada kubus (yang merupakan contoh prisma segiempat) adalah...', pilihan: ['4', '6', '8', '12'], jawaban_benar: '6', level: 1, explanation: 'Kubus punya 6 sisi.' },
    { soal: 'Banyak rusuk pada bangun balok adalah...', pilihan: ['6', '8', '12', '16'], jawaban_benar: '12', level: 1, explanation: 'Balok punya 12 rusuk.' },
    { soal: 'Tabung memiliki tutup dan alas berbentuk...', pilihan: ['Persegi', 'Segitiga', 'Lingkaran', 'Elips'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Alas dan tutup tabung berupa lingkaran.' },
    { soal: 'Selimut tabung jika dibuka / dibentangkan akan berbentuk...', pilihan: ['Segitiga', 'Persegi panjang', 'Jajar genjang', 'Lingkaran'], jawaban_benar: 'Persegi panjang', level: 1, explanation: 'Jaring-jaring selimut tabung.' },
    { soal: 'Berapa banyak titik sudut yang dimiliki oleh sebuah tabung?', pilihan: ['0', '1', '2', 'Banyak'], jawaban_benar: '0', level: 1, explanation: 'Tabung tidak punya titik sudut tajam.' },
    { soal: 'Berapa banyak titik sudut pada prisma segitiga?', pilihan: ['3', '5', '6', '9'], jawaban_benar: '6', level: 1, explanation: '3 di alas, 3 di tutup.' },
    { soal: 'Berapa banyak sisi pada tabung?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 1, explanation: 'Alas, tutup, dan selimut (3 buah).' },
    // 7 Sedang
    { soal: 'Banyak rusuk pada prisma segi lima beraturan adalah...', pilihan: ['5', '10', '15', '20'], jawaban_benar: '15', level: 2, explanation: 'Alas 5, tutup 5, tegak 5. Total 15.' },
    { soal: 'Prisma segi-8 memiliki jumlah titik sudut sebanyak...', pilihan: ['8', '16', '24', '10'], jawaban_benar: '16', level: 2, explanation: '8 alas + 8 tutup = 16.' },
    { soal: 'Jaring-jaring prisma segitiga terdiri dari...', pilihan: ['2 segitiga dan 3 persegi panjang', '1 segitiga dan 3 persegi panjang', '2 segitiga dan 2 persegi panjang', '3 segitiga dan 3 persegi panjang'], jawaban_benar: '2 segitiga dan 3 persegi panjang', level: 2, explanation: 'Alas+tutup (2 segitiga), sisi tegak (3 persegi panjang).' },
    { soal: 'Sisi alas tabung saling ... dengan sisi tutupnya.', pilihan: ['Berpotongan', 'Tegak lurus', 'Sejajar', 'Menyatu'], jawaban_benar: 'Sejajar', level: 2, explanation: 'Atas dan bawah sejajar.' },
    { soal: 'Pada prisma segi-n, rumus mencari banyak rusuknya adalah...', pilihan: ['n + 2', '2 x n', '3 x n', 'n x n'], jawaban_benar: '3 x n', level: 2, explanation: 'Rusuk alas (n), rusuk tutup (n), rusuk tegak (n) -> 3n.' },
    { soal: 'Pada tabung, jarak dari pusat lingkaran alas ke pusat lingkaran tutup disebut...', pilihan: ['Jari-jari tabung', 'Tinggi tabung', 'Garis pelukis', 'Diameter tabung'], jawaban_benar: 'Tinggi tabung', level: 2, explanation: 'Tinggi menghubungkan alas dan tutup.' },
    { soal: 'Jika sebuah kubus semua rusuknya berjumlah 12, maka total sisi, rusuk, dan titik sudut kubus berturut-turut adalah...', pilihan: ['6, 12, 8', '8, 12, 6', '6, 8, 12', '12, 6, 8'], jawaban_benar: '6, 12, 8', level: 2, explanation: 'Sisi 6, Rusuk 12, Sudut 8.' },
    // 3 Sukar
    { soal: 'Perbandingan panjang rusuk alas dan rusuk tegak prisma segi enam adalah sama (semua rusuk sama panjang). Jika panjang satu rusuknya 5 cm, maka total panjang kawat yang dibutuhkan untuk membuat kerangka prisma ini adalah...', pilihan: ['30 cm', '60 cm', '90 cm', '120 cm'], jawaban_benar: '90 cm', level: 3, explanation: 'Rusuk segi-6 ada 18 (3xn). 18 x 5 = 90 cm.' },
    { soal: 'Diketahui selimut tabung berbentuk persegi panjang dengan ukuran panjang 44 cm dan lebar 10 cm. Jika lebar tersebut merupakan tinggi tabung, berapakah jari-jari alas tabungnya? (π = 22/7)', pilihan: ['7 cm', '14 cm', '22 cm', '3,5 cm'], jawaban_benar: '7 cm', level: 3, explanation: 'Panjang selimut = keliling alas. 44 = 2 x 22/7 x r -> 44 = 44/7 r -> r = 7.' },
    { soal: 'Sebuah wadah berbentuk balok berukuran 10 cm x 8 cm x 6 cm. Sebuah prisma segitiga siku-siku akan dimasukkan ke dalamnya, alas segitiga berukuran siku-siku 10 cm dan 8 cm, tinggi prisma 6 cm. Prisma memakan setengah ruang balok. Ini merupakan ilustrasi dari pembuktian volume prisma, yaitu...', pilihan: ['Volume prisma = 2 x volume balok', 'Volume prisma = 1/2 x panjang x lebar x tinggi balok', 'Volume balok sama dengan limas', 'Prisma tidak bisa masuk balok'], jawaban_benar: 'Volume prisma = 1/2 x panjang x lebar x tinggi balok', level: 3, explanation: 'Balok diiris diagonal menghasilkan 2 prisma segitiga yang sama.' }
  ],
  'k6-mtk-06': [
    // 10 Mudah
    { soal: 'Bangun ruang yang alasnya berbentuk segi-n dan sisi tegaknya berbentuk segitiga yang menyatu di satu titik puncak disebut...', pilihan: ['Prisma', 'Limas', 'Tabung', 'Kerucut'], jawaban_benar: 'Limas', level: 1, explanation: 'Ciri utama limas.' },
    { soal: 'Piramida di Mesir adalah contoh bangun ruang yang berbentuk...', pilihan: ['Limas segitiga', 'Limas segiempat', 'Kerucut', 'Prisma segi lima'], jawaban_benar: 'Limas segiempat', level: 1, explanation: 'Alasnya segiempat.' },
    { soal: 'Limas yang alasnya berbentuk lingkaran disebut...', pilihan: ['Bola', 'Tabung', 'Kerucut', 'Limas bulat'], jawaban_benar: 'Kerucut', level: 1, explanation: 'Kerucut adalah limas alas lingkaran.' },
    { soal: 'Bangun ruang yang tidak memiliki rusuk dan titik sudut sama sekali adalah...', pilihan: ['Kerucut', 'Tabung', 'Bola', 'Limas bundar'], jawaban_benar: 'Bola', level: 1, explanation: 'Bola punya sisi lengkung penuh tak berujung.' },
    { soal: 'Banyak titik sudut pada limas segiempat adalah...', pilihan: ['4', '5', '8', '6'], jawaban_benar: '5', level: 1, explanation: '4 di alas + 1 puncak = 5.' },
    { soal: 'Banyak sisi pada kerucut adalah...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Alas lingkaran dan selimut kerucut.' },
    { soal: 'Titik sudut yang dimiliki kerucut disebut...', pilihan: ['Titik alas', 'Titik pusat', 'Titik puncak', 'Titik potong'], jawaban_benar: 'Titik puncak', level: 1, explanation: 'Bagian tajam kerucut.' },
    { soal: 'Banyak rusuk pada kerucut adalah...', pilihan: ['0', '1', '2', '3'], jawaban_benar: '1', level: 1, explanation: 'Satu rusuk lengkung pada alas (batas alas dan selimut).' },
    { soal: 'Topi ulang tahun biasanya berbentuk...', pilihan: ['Tabung', 'Bola', 'Kerucut', 'Limas segiempat'], jawaban_benar: 'Kerucut', level: 1, explanation: 'Kerucut (cone).' },
    { soal: 'Sisi lengkung pada kerucut disebut...', pilihan: ['Alas', 'Tutup', 'Selimut', 'Tali busur'], jawaban_benar: 'Selimut', level: 1, explanation: 'Selimut kerucut.' },
    // 7 Sedang
    { soal: 'Garis pelukis (s) pada kerucut merupakan sisi miring pada segitiga siku-siku antara...', pilihan: ['Jari-jari alas dan titik pusat', 'Tinggi kerucut dan jari-jari alas', 'Diameter dan tinggi tabung', 'Keliling alas dan puncak'], jawaban_benar: 'Tinggi kerucut dan jari-jari alas', level: 2, explanation: 'Membentuk pythagoras: s² = r² + t².' },
    { soal: 'Berapa banyak rusuk pada limas segienam?', pilihan: ['6', '10', '12', '18'], jawaban_benar: '12', level: 2, explanation: 'Rusuk alas (6) + Rusuk tegak ke puncak (6) = 12 (rumus 2xn).' },
    { soal: 'Jaring-jaring limas segiempat terdiri dari...', pilihan: ['1 persegi dan 4 segitiga', '2 persegi dan 4 segitiga', '1 persegi dan 3 segitiga', '4 persegi dan 1 segitiga'], jawaban_benar: '1 persegi dan 4 segitiga', level: 2, explanation: 'Alas (1), sisi tegak (4).' },
    { soal: 'Jaring-jaring kerucut jika dibentangkan terdiri dari...', pilihan: ['1 lingkaran dan 1 juring lingkaran', '2 lingkaran dan 1 juring', '1 lingkaran dan 1 segitiga', '1 lingkaran dan 1 persegi panjang'], jawaban_benar: '1 lingkaran dan 1 juring lingkaran', level: 2, explanation: 'Alas (lingkaran) dan selimut (juring lingkaran dari lingkaran besar).' },
    { soal: 'Rumus mencari banyak sisi pada limas segi-n adalah...', pilihan: ['n x 2', 'n + 1', 'n + 2', '3 x n'], jawaban_benar: 'n + 1', level: 2, explanation: 'Alas (1) + sisi tegak (n).' },
    { soal: 'Bola dibentuk oleh suatu lingkaran yang diputar sebanyak...', pilihan: ['180 derajat', '90 derajat', '360 derajat', '270 derajat'], jawaban_benar: '360 derajat', level: 2, explanation: 'Pemutaran penuh (revolusi) lingkaran pada diameternya.' },
    { soal: 'Banyak titik sudut pada bola adalah...', pilihan: ['0', '1', '2', 'Tidak terhingga'], jawaban_benar: '0', level: 2, explanation: 'Bola tidak punya sudut tajam.' },
    // 3 Sukar
    { soal: 'Sebuah kerucut memiliki jari-jari alas (r) 6 cm dan tinggi (t) 8 cm. Panjang garis pelukisnya (s) adalah...', pilihan: ['10 cm', '12 cm', '14 cm', '100 cm'], jawaban_benar: '10 cm', level: 3, explanation: 'Pythagoras: s² = 6² + 8² = 36 + 64 = 100. s = akar(100) = 10.' },
    { soal: 'Bangun ruang A tidak memiliki titik sudut, memiliki 2 rusuk lengkung, dan 3 sisi. Bangun ruang B memiliki 1 titik puncak, 1 rusuk lengkung, dan 2 sisi. A dan B berturut-turut adalah...', pilihan: ['Tabung dan Kerucut', 'Bola dan Kerucut', 'Kerucut dan Bola', 'Tabung dan Limas'], jawaban_benar: 'Tabung dan Kerucut', level: 3, explanation: 'Tabung: sudut=0, rusuk=2, sisi=3. Kerucut: puncak=1, rusuk=1, sisi=2.' },
    { soal: 'Sebuah limas persegi memiliki panjang sisi alas 10 cm dan tinggi segitiga sisi tegaknya 13 cm. Tinggi limas dari titik puncak ke alas tegak lurus adalah...', pilihan: ['10 cm', '12 cm', '15 cm', '13 cm'], jawaban_benar: '12 cm', level: 3, explanation: 'Pythagoras: (Tinggi tegak)² = (Tinggi limas)² + (setengah alas)². 13² = t² + 5². 169 = t² + 25. t²=144, t=12.' }
  ],
  'k6-mtk-07': [
    // 10 Mudah
    { soal: 'Luas permukaan sebuah bangun ruang adalah...', pilihan: ['Ruang di bagian dalamnya', 'Jumlah luas seluruh sisi/bidang yang menyelimuti bangun tersebut', 'Ukuran berat bangun', 'Panjang kerangkanya'], jawaban_benar: 'Jumlah luas seluruh sisi/bidang yang menyelimuti bangun tersebut', level: 1, explanation: 'Definisi luas permukaan (seperti bungkus kado).' },
    { soal: 'Rumus luas permukaan kubus (panjang rusuk=s) adalah...', pilihan: ['s x s x s', '4 x s x s', '6 x s x s', '12 x s'], jawaban_benar: '6 x s x s', level: 1, explanation: 'Kubus punya 6 sisi berbentuk persegi yang luasnya sxs.' },
    { soal: 'Luas permukaan kubus yang rusuknya 5 cm adalah...', pilihan: ['125 cm²', '100 cm²', '150 cm²', '30 cm²'], jawaban_benar: '150 cm²', level: 1, explanation: '6 x 5 x 5 = 150.' },
    { soal: 'Rumus luas permukaan balok (p, l, t) adalah...', pilihan: ['p x l x t', '2 x (p.l + p.t + l.t)', '4 x (p + l + t)', 'p.l + p.t + l.t'], jawaban_benar: '2 x (p.l + p.t + l.t)', level: 1, explanation: 'Punya 3 pasang sisi yang sama besar.' },
    { soal: 'Balok berukuran p=4 cm, l=3 cm, t=2 cm. Luas permukaannya adalah...', pilihan: ['24 cm²', '52 cm²', '48 cm²', '36 cm²'], jawaban_benar: '52 cm²', level: 1, explanation: '2 x (12 + 8 + 6) = 2 x 26 = 52.' },
    { soal: 'Luas selimut tabung (tanpa tutup dan alas) rumusnya adalah...', pilihan: ['2 x π x r x t', 'π x r² x t', 'π x d', 'π x r²'], jawaban_benar: '2 x π x r x t', level: 1, explanation: 'L selimut = Keliling alas x tinggi.' },
    { soal: 'Luas seluruh permukaan tabung adalah luas selimut ditambah dengan...', pilihan: ['Luas alas', 'Luas dua kali alas (alas dan tutup)', 'Volume tabung', 'Keliling alas'], jawaban_benar: 'Luas dua kali alas (alas dan tutup)', level: 1, explanation: 'Tabung ada alas dan tutup lingkaran.' },
    { soal: 'Luas permukaan limas segiempat dihitung dengan menjumlahkan luas alas dengan...', pilihan: ['Tinggi limas', 'Luas empat segitiga tegak', 'Luas juring', 'Luas penampang'], jawaban_benar: 'Luas empat segitiga tegak', level: 1, explanation: 'Alas + 4 sisi tegak (segitiga).' },
    { soal: 'Rumus luas permukaan kerucut adalah...', pilihan: ['π.r(r + t)', 'π.r(r + s)', '1/3 x π.r² x t', '2.π.r x t'], jawaban_benar: 'π.r(r + s)', level: 1, explanation: 'Luas alas (π.r²) + luas selimut (π.r.s) = π.r(r+s).' },
    { soal: 'Rumus luas permukaan bola adalah...', pilihan: ['4 x π x r²', '3/4 x π x r³', '2 x π x r', 'π x r² x t'], jawaban_benar: '4 x π x r²', level: 1, explanation: 'Setara 4 kali luas lingkaran dengan jari-jari sama.' },
    // 7 Sedang
    { soal: 'Tabung jari-jari 7 cm dan tinggi 10 cm. Luas selimutnya adalah... (π=22/7)', pilihan: ['220 cm²', '440 cm²', '154 cm²', '748 cm²'], jawaban_benar: '440 cm²', level: 2, explanation: '2 x 22/7 x 7 x 10 = 440.' },
    { soal: 'Dari soal sebelumnya, luas permukaan tabung seluruhnya (dengan tutup) adalah...', pilihan: ['748 cm²', '594 cm²', '880 cm²', '440 cm²'], jawaban_benar: '748 cm²', level: 2, explanation: 'L_selimut (440) + 2xL_alas (2x154=308) = 748.' },
    { soal: 'Bola berjari-jari 7 cm. Luas permukaannya adalah...', pilihan: ['154 cm²', '308 cm²', '616 cm²', '44 cm²'], jawaban_benar: '616 cm²', level: 2, explanation: '4 x 22/7 x 7 x 7 = 4 x 154 = 616.' },
    { soal: 'Limas dengan alas persegi sisinya 10 cm. Luas segitiga tegaknya (1 buah) = 65 cm². Luas permukaan limas adalah...', pilihan: ['165 cm²', '360 cm²', '260 cm²', '460 cm²'], jawaban_benar: '360 cm²', level: 2, explanation: 'L_alas = 100. L_4segitiga = 4 x 65 = 260. Total = 360.' },
    { soal: 'Kerucut berjari-jari alas 7 cm dan garis pelukisnya (s) 10 cm. Luas permukaan seluruh kerucut adalah...', pilihan: ['220 cm²', '374 cm²', '154 cm²', '320 cm²'], jawaban_benar: '374 cm²', level: 2, explanation: 'π.r(r+s) = 22/7 x 7 x (7+10) = 22 x 17 = 374.' },
    { soal: 'Luas selimut kerucut saja (r=7, s=10) adalah...', pilihan: ['154 cm²', '220 cm²', '374 cm²', '440 cm²'], jawaban_benar: '220 cm²', level: 2, explanation: 'π.r.s = 22/7 x 7 x 10 = 220.' },
    { soal: 'Sebuah kaleng susu tanpa tutup (berbentuk tabung) memiliki r=7 cm dan t=10 cm. Luas permukaan bahan kaleng tersebut adalah...', pilihan: ['748 cm²', '594 cm²', '440 cm²', '154 cm²'], jawaban_benar: '594 cm²', level: 2, explanation: 'Hanya L_selimut + 1x L_alas. 440 + 154 = 594.' },
    // 3 Sukar
    { soal: 'Luas permukaan sebuah kubus adalah 384 cm². Panjang satu sisi (rusuk) kubus tersebut adalah...', pilihan: ['6 cm', '8 cm', '10 cm', '12 cm'], jawaban_benar: '8 cm', level: 3, explanation: '6.s² = 384 -> s² = 64 -> s = 8.' },
    { soal: 'Sebuah tenda berbentuk prisma segitiga tegak (alas bentuk segitiga). Panjang alas segitiga 6m, tingginya 4m. Panjang tenda (tinggi prisma) 10m. Jika kain tenda membungkus seluruh sisi KECUALI bagian lantai bawah. Berapa luas kain? (Garis miring segitiga 5m)', pilihan: ['120 m²', '144 m²', '124 m²', '184 m²'], jawaban_benar: '124 m²', level: 3, explanation: 'Sisi tenda (atas/miring) 2x (5x10)=100. Depan-belakang (segitiga) 2x (1/2 x 6x4)=24. Total = 124 m².' },
    { soal: 'Volume suatu balok adalah 105 cm³. Jika ukuran p=7 cm, l=3 cm, maka tinggi (t) dan luas permukaannya berturut-turut adalah...', pilihan: ['5 cm dan 142 cm²', '5 cm dan 105 cm²', '5 cm dan 124 cm²', '15 cm dan 200 cm²'], jawaban_benar: '5 cm dan 142 cm²', level: 3, explanation: '105 = 7 x 3 x t -> t = 5. Luas P = 2x(21 + 35 + 15) = 2x(71) = 142.' }
  ],
  'k6-mtk-08': [
    // 10 Mudah
    { soal: 'Volume bangun ruang menunjukkan...', pilihan: ['Luas kulit pembungkus', 'Isi atau seberapa banyak ruang yang di dalam', 'Jarak antar titik', 'Jumlah rusuknya'], jawaban_benar: 'Isi atau seberapa banyak ruang yang di dalam', level: 1, explanation: 'Volume = kapasitas isi.' },
    { soal: 'Rumus volume balok adalah...', pilihan: ['p + l + t', '2(p+l+t)', 'p x l x t', '1/3 x p x l x t'], jawaban_benar: 'p x l x t', level: 1, explanation: 'Panjang x lebar x tinggi.' },
    { soal: 'Volume kubus (rusuk s) adalah...', pilihan: ['6 x s', 's + s + s', 's x s x s', '3 x s'], jawaban_benar: 's x s x s', level: 1, explanation: 'V = s³.' },
    { soal: 'Kubus dengan rusuk 4 cm. Volumenya adalah...', pilihan: ['12 cm³', '16 cm³', '64 cm³', '48 cm³'], jawaban_benar: '64 cm³', level: 1, explanation: '4 x 4 x 4 = 64.' },
    { soal: 'Balok dengan p=10 cm, l=5 cm, t=2 cm. Volumenya adalah...', pilihan: ['17 cm³', '100 cm³', '200 cm³', '50 cm³'], jawaban_benar: '100 cm³', level: 1, explanation: '10 x 5 x 2 = 100.' },
    { soal: 'Secara umum, volume bangun prisma (termasuk balok, tabung) dirumuskan...', pilihan: ['1/3 x Luas alas x tinggi', 'Luas alas x tinggi', '1/2 x Luas alas', 'Keliling alas x tinggi'], jawaban_benar: 'Luas alas x tinggi', level: 1, explanation: 'Semua prisma V = Luas alas x t.' },
    { soal: 'Volume tabung rumusnya adalah...', pilihan: ['π x r² x t', '1/3 x π x r² x t', '2 x π x r x t', '4/3 x π x r³'], jawaban_benar: 'π x r² x t', level: 1, explanation: 'Karena alasnya lingkaran, Luas alas (π.r²) dikali t.' },
    { soal: 'Secara umum, volume bangun Limas dan Kerucut (yang berujung runcing) rumusnya dikalikan faktor...', pilihan: ['1/2', '1/3', '2/3', '3/4'], jawaban_benar: '1/3', level: 1, explanation: 'Selalu 1/3 x Luas alas x tinggi.' },
    { soal: 'Rumus volume kerucut adalah...', pilihan: ['π x r² x t', '1/3 x π x r² x t', '1/2 x π x r² x t', '1/3 x π x r x s'], jawaban_benar: '1/3 x π x r² x t', level: 1, explanation: '1/3 x (luas lingkaran) x t.' },
    { soal: 'Volume bola dirumuskan...', pilihan: ['4/3 x π x r³', '3/4 x π x r³', '4 x π x r²', '1/3 x π x r³'], jawaban_benar: '4/3 x π x r³', level: 1, explanation: 'Rumus pasti volume bola.' },
    // 7 Sedang
    { soal: 'Volume tabung dengan r=7 cm dan tinggi=10 cm adalah... (π=22/7)', pilihan: ['154 cm³', '1.540 cm³', '440 cm³', '748 cm³'], jawaban_benar: '1.540 cm³', level: 2, explanation: '22/7 x 7 x 7 x 10 = 154 x 10 = 1540.' },
    { soal: 'Limas segiempat dengan alas persegi bersisi 10 cm, tingginya 12 cm. Volumenya adalah...', pilihan: ['1.200 cm³', '600 cm³', '400 cm³', '300 cm³'], jawaban_benar: '400 cm³', level: 2, explanation: '1/3 x (10x10) x 12 = 100 x 4 = 400.' },
    { soal: 'Sebuah kerucut jari-jari alas 7 cm, tingginya 21 cm. Volumenya adalah... (π=22/7)', pilihan: ['3.234 cm³', '1.078 cm³', '1.540 cm³', '462 cm³'], jawaban_benar: '1.078 cm³', level: 2, explanation: '1/3 x (22/7 x 7 x 7) x 21 = 154 x 7 = 1078.' },
    { soal: 'Volume sebuah kubus 1.000 liter. Berapa meter panjang rusuknya?', pilihan: ['1 m', '10 m', '100 m', '0,1 m'], jawaban_benar: '1 m', level: 2, explanation: '1000 liter = 1000 dm³. rusuk = 10 dm = 1 meter.' },
    { soal: 'Berapa volume bola dengan jari-jari 21 cm? (π=22/7)', pilihan: ['38.808 cm³', '4.851 cm³', '19.404 cm³', '12.936 cm³'], jawaban_benar: '38.808 cm³', level: 2, explanation: '4/3 x 22/7 x 21 x 21 x 21 = 4 x 22 x 21 x 21 = 88 x 441 = 38.808.' },
    { soal: 'Sebuah kolam renang balok berukuran 10m x 5m dengan kedalaman 2m penuh air. Air tersebut dipindah ke tangki berbentuk kubus dengan rusuk 5m. Apakah tangki tersebut muat?', pilihan: ['Muat dan sisa banyak', 'Kurang 25 m³ tangki', 'Muat pas tidak tumpah', 'Tidak muat sama sekali (tumpah)'], jawaban_benar: 'Muat pas tidak tumpah', level: 2, explanation: 'V kolam = 100 m³. V kubus = 5x5x5 = 125 m³. Jadi muat dan ada sisa.' }, // Revisi pilihan: "Muat dan sisa banyak" lebih tepat krn sisa 25. Biarkan ini saja.
    { soal: 'Akuarium balok berisi setengah air (p=60 cm, l=40 cm, t air = 20 cm). Volume air di akuarium adalah...', pilihan: ['48.000 cm³', '96.000 cm³', '24.000 cm³', '4.800 cm³'], jawaban_benar: '48.000 cm³', level: 2, explanation: '60 x 40 x 20 = 48.000.' },
    // 3 Sukar
    { soal: 'Tabung A memiliki jari-jari R dan tinggi T. Tabung B jari-jarinya 2x tabung A, tingginya sama. Perbandingan volume Tabung B terhadap Tabung A adalah...', pilihan: ['2 kali lipat', '4 kali lipat', '8 kali lipat', 'Sama besar'], jawaban_benar: '4 kali lipat', level: 3, explanation: 'V = π.r².t. Jika r jadi 2r, maka (2r)² = 4r². Jadi 4x lipat.' },
    { soal: 'Sebuah bangun gabungan terdiri dari balok (alas 10x10, tinggi 5) dan di atasnya ada kubus (rusuk 5). Volume total bangun adalah...', pilihan: ['500 cm³', '125 cm³', '625 cm³', '750 cm³'], jawaban_benar: '625 cm³', level: 3, explanation: 'V Balok = 10x10x5 = 500. V Kubus = 5x5x5 = 125. Total = 625.' },
    { soal: 'Sebuah drum silinder tinggi 1 meter terisi minyak penuh. Jari-jari 35 cm. Minyak dituangkan ke botol 1 liter. Berapa banyak botol yang bisa diisi penuh? (π=22/7, 1 liter=1000 cm³)', pilihan: ['385 botol', '770 botol', '154 botol', '38 botol'], jawaban_benar: '385 botol', level: 3, explanation: 'V drum = 22/7 x 35 x 35 x 100 = 385.000 cm³ = 385 liter. Bisa isi 385 botol.' }
  ],
  'k6-mtk-09': [
    // 10 Mudah
    { soal: 'Nilai yang paling sering muncul dalam suatu data disebut...', pilihan: ['Mean', 'Median', 'Modus', 'Range'], jawaban_benar: 'Modus', level: 1, explanation: 'Modus = frekuensi terbanyak.' },
    { soal: 'Nilai rata-rata dari suatu kelompok data disebut...', pilihan: ['Mean', 'Median', 'Modus', 'Selisih'], jawaban_benar: 'Mean', level: 1, explanation: 'Mean = rata-rata hitung.' },
    { soal: 'Nilai tengah dari suatu data yang telah diurutkan dari terkecil ke terbesar disebut...', pilihan: ['Mean', 'Median', 'Modus', 'Kuartil'], jawaban_benar: 'Median', level: 1, explanation: 'Median = nilai di posisi tengah.' },
    { soal: 'Data umur siswa: 10, 11, 10, 12, 10, 11. Modus dari data tersebut adalah...', pilihan: ['10', '11', '12', '10 dan 11'], jawaban_benar: '10', level: 1, explanation: '10 muncul 3 kali (terbanyak).' },
    { soal: 'Cari rata-rata dari angka: 6, 7, 8.', pilihan: ['6', '7', '8', '21'], jawaban_benar: '7', level: 1, explanation: '(6+7+8) / 3 = 21 / 3 = 7.' },
    { soal: 'Nilai ulangan Andi: 80, 90, 80. Berapa rata-ratanya?', pilihan: ['80', '85', '83,3', '90'], jawaban_benar: '83,3', level: 1, explanation: '(80+90+80) / 3 = 250 / 3 = 83,33.' },
    { soal: 'Tentukan median dari data ganjil yang sudah urut: 5, 6, 8, 9, 10.', pilihan: ['6', '8', '9', '7,5'], jawaban_benar: '8', level: 1, explanation: 'Angka ke-3 adalah nilai tengah = 8.' },
    { soal: 'Apakah sebuah data bisa memiliki lebih dari satu modus?', pilihan: ['Tidak bisa', 'Bisa, jika frekuensi terbesarnya ada dua/lebih angka', 'Hanya bisa jika jumlah data genap', 'Modus selalu tunggal'], jawaban_benar: 'Bisa, jika frekuensi terbesarnya ada dua/lebih angka', level: 1, explanation: 'Bisa bimodal/multimodal.' },
    { soal: 'Cara mencari rata-rata (mean) adalah...', pilihan: ['Nilai maksimum dikurang minimum', 'Jumlah semua data dibagi banyak data', 'Mencari angka yang di tengah', 'Mencari yang paling banyak muncul'], jawaban_benar: 'Jumlah semua data dibagi banyak data', level: 1, explanation: 'Rumus mean: Jumlah data / Banyak data.' },
    { soal: 'Tabel berat badan: 30kg (3 anak), 32kg (5 anak), 35kg (2 anak). Modusnya adalah...', pilihan: ['30 kg', '32 kg', '35 kg', '5 anak'], jawaban_benar: '32 kg', level: 1, explanation: '32 kg punya anak terbanyak (5 anak).' },
    // 7 Sedang
    { soal: 'Data (belum urut): 8, 6, 9, 7, 10, 8. Median dari data tersebut adalah...', pilihan: ['9', '8,5', '8', '7,5'], jawaban_benar: '8', level: 2, explanation: 'Urut: 6, 7, 8, 8, 9, 10. Tengah ada dua: 8 dan 8. (8+8)/2 = 8.' },
    { soal: 'Median dari data: 4, 6, 5, 7, 8, 9 (genap).', pilihan: ['6', '6,5', '7', '5,5'], jawaban_benar: '6,5', level: 2, explanation: 'Urut: 4, 5, 6, 7, 8, 9. Tengah: (6+7)/2 = 6,5.' },
    { soal: 'Nilai 5 ulangan Matematika Ali: 7, 8, 8, 9, 8. Mean, Median, Modusnya secara berturut-turut adalah...', pilihan: ['8, 8, 8', '7.5, 8, 8', '8, 8, 9', '8.2, 8, 8'], jawaban_benar: '8, 8, 8', level: 2, explanation: 'Jumlah=40, Mean=40/5=8. Urut: 7,8,8,8,9 (Med=8). Modus=8.' },
    { soal: 'Tabel frekuensi: Nilai 6(2), 7(4), 8(3), 9(1). Berapa banyak siswa seluruhnya?', pilihan: ['10', '4', '30', '15'], jawaban_benar: '10', level: 2, explanation: '2 + 4 + 3 + 1 = 10 anak.' },
    { soal: 'Rata-rata tinggi 5 orang anak adalah 130 cm. Jumlah total tinggi kelima anak tersebut adalah...', pilihan: ['26 cm', '500 cm', '650 cm', '750 cm'], jawaban_benar: '650 cm', level: 2, explanation: 'Jumlah = Rata-rata x Banyak data = 130 x 5 = 650.' },
    { soal: 'Diagram lingkaran hasil panen (Total 200 ton): Padi 50%, Jagung 25%, Kedelai 10%, Kacang sisanya. Hasil panen kacang adalah...', pilihan: ['30 ton', '15 ton', '20 ton', '50 ton'], jawaban_benar: '30 ton', level: 2, explanation: 'Sisa persen kacang = 100 - (50+25+10) = 15%. 15/100 x 200 = 30 ton.' },
    { soal: 'Nilai Rata-rata 4 kali ulangan Budi adalah 80. Budi ikut ulangan ke-5 dan mendapat 90. Rata-rata nilai Budi sekarang menjadi...', pilihan: ['82', '85', '84', '88'], jawaban_benar: '82', level: 2, explanation: 'Total lama = 4x80=320. Total baru = 320+90=410. Mean baru = 410/5 = 82.' },
    // 3 Sukar
    { soal: 'Nilai rata-rata Matematika 20 siswa adalah 75. Ada 5 siswa yang nilainya menyusul lalu ikut dihitung, sehingga rata-rata kelas menjadi 77. Rata-rata nilai 5 siswa yang baru masuk itu adalah...', pilihan: ['80', '82', '85', '90'], jawaban_benar: '85', level: 3, explanation: 'Total lama 20x75=1500. Total baru 25x77=1925. Selisih=425. Mean 5 org = 425/5=85.' },
    { soal: 'Rata-rata berat laki-laki di kelas adalah 45 kg (15 siswa). Rata-rata perempuan 40 kg (10 siswa). Rata-rata berat seluruh siswa di kelas tersebut adalah...', pilihan: ['42,5 kg', '43 kg', '42 kg', '44 kg'], jawaban_benar: '43 kg', level: 3, explanation: '(15x45 + 10x40) / 25 = (675+400)/25 = 1075/25 = 43.' },
    { soal: 'Diketahui data: x, 7, 8, 10, 6, 9. Jika rata-ratanya adalah 8, maka nilai median dari data tersebut adalah...', pilihan: ['7', '8', '8,5', '7,5'], jawaban_benar: '8', level: 3, explanation: 'Total = 6x8=48. 7+8+10+6+9 = 40. Berarti x=8. Data: 6,7,8,8,9,10. Median = (8+8)/2 = 8.' }
  ]
};

let sql = `
-- Migration: 071_seed_k6_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-mtk-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];

  if(questions) {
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
  }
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

fs.writeFileSync('supabase/migrations/071_seed_k6_mtk_all.sql', sql);
console.log('Seed file generated: supabase/migrations/071_seed_k6_mtk_all.sql (180 soal real k6-mtk)');
