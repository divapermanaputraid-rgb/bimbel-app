const fs = require('fs');

const materials = [
  { id: 'k4-mtk-01', judul: 'Bilangan Cacah sampai 10.000' },
  { id: 'k4-mtk-02', judul: 'Pecahan' },
  { id: 'k4-mtk-03', judul: 'Pola Gambar dan Pola Bilangan' },
  { id: 'k4-mtk-04', judul: 'Pengukuran Luas dan Volume' },
  { id: 'k4-mtk-05', judul: 'Bangun Datar' },
  { id: 'k4-mtk-06', judul: 'Piktogram dan Diagram Batang' }
];

const soalData = {
  'k4-mtk-01': [
    // 10 Mudah
    { soal: 'Bilangan 4.567 dibaca...', pilihan: ['Empat lima enam tujuh', 'Empat ribu lima ratus enam puluh tujuh', 'Empat ribu lima ratus enam tujuh', 'Empat ratus lima puluh enam'], jawaban_benar: 'Empat ribu lima ratus enam puluh tujuh', level: 1, explanation: '4 (ribuan), 5 (ratusan), 6 (puluhan), 7 (satuan).' },
    { soal: 'Lambang bilangan dari "Delapan ribu dua ratus lima" adalah...', pilihan: ['8.250', '8.025', '8.205', '8.520'], jawaban_benar: '8.205', level: 1, explanation: '8.000 + 200 + 5 = 8.205.' },
    { soal: 'Pada bilangan 7.391, angka 3 menempati nilai tempat...', pilihan: ['Ribuan', 'Ratusan', 'Puluhan', 'Satuan'], jawaban_benar: 'Ratusan', level: 1, explanation: 'Digit kedua dari kiri pada bilangan 4 digit adalah ratusan.' },
    { soal: 'Nilai angka 9 pada bilangan 5.924 adalah...', pilihan: ['9', '90', '900', '9.000'], jawaban_benar: '900', level: 1, explanation: 'Angka 9 berada di tempat ratusan.' },
    { soal: 'Bentuk panjang dari 3.405 adalah...', pilihan: ['3.000 + 400 + 5', '3.000 + 40 + 5', '3.000 + 400 + 50', '300 + 40 + 5'], jawaban_benar: '3.000 + 400 + 5', level: 1, explanation: '3 ribuan, 4 ratusan, 0 puluhan, 5 satuan.' },
    { soal: 'Bandingkan: 5.670 ... 5.760. Tanda yang tepat adalah...', pilihan: ['<', '>', '=', '+'], jawaban_benar: '<', level: 1, explanation: 'Ratusan 6 lebih kecil dari ratusan 7.' },
    { soal: 'Urutkan dari yang terkecil: 4.120, 4.021, 4.210.', pilihan: ['4.021, 4.120, 4.210', '4.120, 4.021, 4.210', '4.210, 4.120, 4.021', '4.021, 4.210, 4.120'], jawaban_benar: '4.021, 4.120, 4.210', level: 1, explanation: 'Ratusan 0 < 1 < 2.' },
    { soal: 'Hasil dari 2.300 + 1.500 adalah...', pilihan: ['3.800', '3.700', '4.800', '2.800'], jawaban_benar: '3.800', level: 1, explanation: '23 + 15 = 38 (ribuan).' },
    { soal: 'Hasil dari 4.500 - 2.000 adalah...', pilihan: ['2.000', '2.500', '3.500', '6.500'], jawaban_benar: '2.500', level: 1, explanation: '45 - 20 = 25 (ribuan).' },
    { soal: '5.000 + 300 + 20 + 8 = ...', pilihan: ['5.328', '5.382', '5.238', '5.832'], jawaban_benar: '5.328', level: 1, explanation: 'Sesuai urutan ribuan, ratusan, puluhan, satuan.' },
    // 7 Sedang
    { soal: 'Selisih nilai angka 6 pada bilangan 6.265 adalah...', pilihan: ['5.940', '6.000', '5.400', '60'], jawaban_benar: '5.940', level: 2, explanation: 'Angka 6 pertama = 6.000. Angka 6 kedua = 60. Selisih = 6.000 - 60 = 5.940.' },
    { soal: 'Hasil penjumlahan 3.456 + 2.789 adalah...', pilihan: ['6.245', '6.235', '6.145', '6.345'], jawaban_benar: '6.245', level: 2, explanation: '6+9=15. 5+8+1=14. 4+7+1=12. 3+2+1=6. Jadi 6.245.' },
    { soal: 'Hasil pengurangan 7.000 - 3.450 adalah...', pilihan: ['3.450', '3.550', '4.550', '3.650'], jawaban_benar: '3.550', level: 2, explanation: 'Meminjam dari ribuan. 7.000 - 3.450 = 3.550.' },
    { soal: 'Sebuah pabrik memproduksi 4.250 pasang sepatu pada bulan pertama dan 3.875 pasang pada bulan kedua. Total produksi selama dua bulan adalah...', pilihan: ['8.125', '8.025', '7.125', '8.225'], jawaban_benar: '8.125', level: 2, explanation: '4.250 + 3.875 = 8.125.' },
    { soal: 'Aku bilangan 4 angka. Angka ribuanku adalah hasil dari 2 x 4. Angka ratusanku kurang 3 dari angka ribuanku. Angka puluhanku 0, dan satuanku 5. Berapakah aku?', pilihan: ['8.505', '8.305', '8.205', '6.305'], jawaban_benar: '8.505', level: 2, explanation: 'Ribuan = 8. Ratusan = 8 - 3 = 5. Puluhan = 0. Satuan = 5.' },
    { soal: 'Berapakah 2.500 dikalikan 3?', pilihan: ['6.500', '7.000', '7.500', '8.500'], jawaban_benar: '7.500', level: 2, explanation: '25 x 3 = 75.' },
    { soal: 'Berapakah 8.400 dibagi 4?', pilihan: ['2.100', '2.010', '2.200', '2.400'], jawaban_benar: '2.100', level: 2, explanation: '84 : 4 = 21.' },
    // 3 Sukar
    { soal: 'Pak Budi memiliki uang Rp10.000,00. Ia membeli buku seharga Rp3.500,00 dan pensil Rp1.750,00. Sisa uang Pak Budi adalah...', pilihan: ['Rp4.500,00', 'Rp4.750,00', 'Rp5.250,00', 'Rp5.750,00'], jawaban_benar: 'Rp4.750,00', level: 3, explanation: 'Total belanja: 3.500 + 1.750 = 5.250. Sisa: 10.000 - 5.250 = 4.750.' },
    { soal: 'Dalam barisan bilangan yang meloncat tetap: 2.350, 2.500, 2.650, ..., 2.950. Bilangan yang tepat untuk mengisi titik-titik adalah...', pilihan: ['2.750', '2.800', '2.850', '2.700'], jawaban_benar: '2.800', level: 3, explanation: 'Loncatan adalah +150. 2.650 + 150 = 2.800.' },
    { soal: 'Berapa banyak bilangan genap di antara 5.001 dan 5.010?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 3, explanation: 'Bilangan genap antara 5.001 dan 5.010 adalah: 5.002, 5.004, 5.006, 5.008. Total 4 bilangan.' }
  ],
  'k4-mtk-02': [
    // 10 Mudah
    { soal: 'Pecahan yang melambangkan satu bagian dari dua bagian yang sama besar adalah...', pilihan: ['1/2', '1/3', '1/4', '2/1'], jawaban_benar: '1/2', level: 1, explanation: '1 dibagi 2 ditulis 1/2.' },
    { soal: 'Pada pecahan 3/4, angka 3 disebut...', pilihan: ['Penyebut', 'Pembilang', 'Pembagi', 'Hasil'], jawaban_benar: 'Pembilang', level: 1, explanation: 'Angka di atas garis pada pecahan disebut pembilang.' },
    { soal: 'Pada pecahan 3/4, angka 4 disebut...', pilihan: ['Pembilang', 'Penyebut', 'Pembagi', 'Hasil'], jawaban_benar: 'Penyebut', level: 1, explanation: 'Angka di bawah garis pada pecahan disebut penyebut.' },
    { soal: 'Pecahan 1/2 dibaca...', pilihan: ['Satu per dua / Setengah', 'Satu bagi dua', 'Dua per satu', 'Satu kurang dua'], jawaban_benar: 'Satu per dua / Setengah', level: 1, explanation: '1/2 bisa dibaca satu per dua atau setengah.' },
    { soal: 'Bandingkan: 1/2 ... 1/4', pilihan: ['<', '>', '=', '+'], jawaban_benar: '>', level: 1, explanation: 'Setengah kue lebih besar daripada seperempat kue.' },
    { soal: 'Bandingkan: 2/4 ... 1/2', pilihan: ['<', '>', '=', '+'], jawaban_benar: '=', level: 1, explanation: '2/4 senilai dengan 1/2.' },
    { soal: 'Hasil dari 1/4 + 2/4 adalah...', pilihan: ['3/4', '3/8', '2/8', '1/4'], jawaban_benar: '3/4', level: 1, explanation: 'Jika penyebut sudah sama, pembilang tinggal ditambahkan: 1+2 = 3.' },
    { soal: 'Hasil dari 4/5 - 1/5 adalah...', pilihan: ['5/5', '3/10', '3/5', '1/5'], jawaban_benar: '3/5', level: 1, explanation: '4 - 1 = 3, penyebut tetap 5.' },
    { soal: 'Pecahan yang senilai dengan 1/3 adalah...', pilihan: ['2/6', '3/6', '2/3', '4/9'], jawaban_benar: '2/6', level: 1, explanation: '1/3 dikalikan 2/2 menjadi 2/6.' },
    { soal: 'Satu buah apel dipotong menjadi 8 bagian sama besar. Adik memakan 3 bagian. Pecahan yang menunjukkan apel yang dimakan adik adalah...', pilihan: ['3/8', '8/3', '5/8', '1/8'], jawaban_benar: '3/8', level: 1, explanation: '3 bagian dari total 8 bagian.' },
    // 7 Sedang
    { soal: 'Pecahan paling sederhana dari 4/8 adalah...', pilihan: ['1/4', '1/2', '2/4', '3/4'], jawaban_benar: '1/2', level: 2, explanation: 'Dibagi 4 atas dan bawah: 4:4=1, 8:4=2. Jadi 1/2.' },
    { soal: 'Bandingkan: 2/3 ... 3/4. Tanda yang tepat adalah...', pilihan: ['<', '>', '=', '+'], jawaban_benar: '<', level: 2, explanation: 'Samakan penyebut (12). 2/3 = 8/12. 3/4 = 9/12. 8/12 < 9/12.' },
    { soal: 'Ibu memiliki 3/4 kg terigu, kemudian dipakai untuk menggoreng tempe sebanyak 1/4 kg. Sisa terigu ibu adalah...', pilihan: ['1/2 kg', '2/8 kg', '4/4 kg', '1/4 kg'], jawaban_benar: '1/2 kg', level: 2, explanation: '3/4 - 1/4 = 2/4. 2/4 disederhanakan menjadi 1/2.' },
    { soal: 'Hasil penjumlahan 1/2 + 1/4 adalah...', pilihan: ['2/6', '3/4', '2/4', '1/4'], jawaban_benar: '3/4', level: 2, explanation: 'Samakan penyebut: 1/2 = 2/4. 2/4 + 1/4 = 3/4.' },
    { soal: 'Ayah membeli pizza. Andi makan 2/8 bagian, Dina makan 3/8 bagian. Berapa bagian pizza yang tersisa?', pilihan: ['3/8', '5/8', '1/8', '4/8'], jawaban_benar: '3/8', level: 2, explanation: 'Total dimakan = 5/8. Sisa = 8/8 - 5/8 = 3/8.' },
    { soal: 'Pecahan campuran dari 7/3 adalah...', pilihan: ['2 1/3', '1 4/3', '2 2/3', '3 1/3'], jawaban_benar: '2 1/3', level: 2, explanation: '7 dibagi 3 dapat 2, sisa 1. Jadi 2 1/3.' },
    { soal: 'Bentuk pecahan biasa dari 1 2/5 adalah...', pilihan: ['7/5', '3/5', '8/5', '12/5'], jawaban_benar: '7/5', level: 2, explanation: '(1 x 5) + 2 = 7. Jadi 7/5.' },
    // 3 Sukar
    { soal: 'Berapakah hasil dari 1 - 2/5 + 1/5 ?', pilihan: ['4/5', '2/5', '3/5', '5/5'], jawaban_benar: '4/5', level: 3, explanation: '1 = 5/5. 5/5 - 2/5 = 3/5. 3/5 + 1/5 = 4/5.' },
    { soal: 'Andi memiliki kelereng sebanyak 24 butir. 1/3 dari kelerengnya berwarna merah, 1/4 berwarna biru, sisanya hijau. Berapa banyak kelereng hijau?', pilihan: ['10 butir', '8 butir', '6 butir', '12 butir'], jawaban_benar: '10 butir', level: 3, explanation: 'Merah = 1/3 x 24 = 8. Biru = 1/4 x 24 = 6. Hijau = 24 - 8 - 6 = 10.' },
    { soal: 'Urutkan pecahan berikut dari yang terkecil: 1/2, 2/5, 3/10.', pilihan: ['3/10, 2/5, 1/2', '2/5, 3/10, 1/2', '1/2, 2/5, 3/10', '3/10, 1/2, 2/5'], jawaban_benar: '3/10, 2/5, 1/2', level: 3, explanation: 'Jadikan per 10: 1/2=5/10; 2/5=4/10; 3/10=3/10. Terkecil 3/10, 4/10, 5/10.' }
  ],
  'k4-mtk-03': [
    // 10 Mudah
    { soal: 'Perhatikan pola bilangan berikut: 2, 4, 6, 8, ... Bilangan selanjutnya adalah...', pilihan: ['9', '10', '11', '12'], jawaban_benar: '10', level: 1, explanation: 'Pola loncat 2 (+2).' },
    { soal: 'Perhatikan pola bilangan ganjil: 1, 3, 5, 7, ... Bilangan selanjutnya adalah...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 1, explanation: 'Pola loncat 2 (+2).' },
    { soal: 'Perhatikan pola gambar: Segitiga, Lingkaran, Persegi, Segitiga, Lingkaran, ... Gambar selanjutnya adalah...', pilihan: ['Persegi', 'Segitiga', 'Lingkaran', 'Bintang'], jawaban_benar: 'Persegi', level: 1, explanation: 'Pola berulang 3 bentuk: Segitiga, Lingkaran, Persegi.' },
    { soal: 'Pola susunan kelereng: 1, 3, 5, 7. Pola ini disebut pola bilangan...', pilihan: ['Genap', 'Ganjil', 'Prima', 'Segitiga'], jawaban_benar: 'Ganjil', level: 1, explanation: 'Terdiri dari angka ganjil.' },
    { soal: 'Pola bilangan mundur: 20, 18, 16, 14, ... Angka berikutnya...', pilihan: ['13', '12', '11', '10'], jawaban_benar: '12', level: 1, explanation: 'Pola dikurangi 2 (-2).' },
    { soal: 'Pola kelipatan 5: 5, 10, 15, ..., 25. Angka yang hilang adalah...', pilihan: ['18', '20', '22', '24'], jawaban_benar: '20', level: 1, explanation: 'Loncat 5 (+5).' },
    { soal: 'Perhatikan susunan huruf: A, C, E, G, ... Huruf selanjutnya adalah...', pilihan: ['H', 'I', 'J', 'K'], jawaban_benar: 'I', level: 1, explanation: 'Melewati 1 huruf (A, b, C, d, E, f, G, h, I).' },
    { soal: 'Lengkapi pola bilangan ini: 10, 20, 30, ..., 50.', pilihan: ['35', '40', '45', '60'], jawaban_benar: '40', level: 1, explanation: 'Pola loncat 10 (+10).' },
    { soal: 'Pola susunan dadu: 6, 5, 4, 3, ...', pilihan: ['1', '2', '4', '5'], jawaban_benar: '2', level: 1, explanation: 'Berkurang 1 (-1).' },
    { soal: 'Jika pola bilangan adalah +3, maka setelah 12 adalah...', pilihan: ['14', '15', '16', '17'], jawaban_benar: '15', level: 1, explanation: '12 + 3 = 15.' },
    // 7 Sedang
    { soal: 'Perhatikan pola bilangan segitiga: 1, 3, 6, 10, ... Bilangan selanjutnya adalah...', pilihan: ['12', '14', '15', '16'], jawaban_benar: '15', level: 2, explanation: 'Penambahannya meningkat: +2, +3, +4, +5. Jadi 10 + 5 = 15.' },
    { soal: 'Pola bilangan persegi: 1, 4, 9, 16, ... Bilangan selanjutnya adalah...', pilihan: ['20', '24', '25', '30'], jawaban_benar: '25', level: 2, explanation: 'Hasil kuadrat: 1x1, 2x2, 3x3, 4x4, 5x5 = 25.' },
    { soal: 'Lengkapi pola berikut: 2, 4, 8, 16, ...', pilihan: ['20', '24', '32', '64'], jawaban_benar: '32', level: 2, explanation: 'Pola dikali 2 (x2). 16 x 2 = 32.' },
    { soal: 'Pola bilangan: 100, 95, 90, 85, ..., ... Dua bilangan selanjutnya adalah...', pilihan: ['80, 75', '80, 70', '75, 70', '75, 65'], jawaban_benar: '80, 75', level: 2, explanation: 'Berkurang 5 (-5).' },
    { soal: 'Pola huruf: Z, X, V, T, ... Huruf selanjutnya adalah...', pilihan: ['S', 'R', 'Q', 'P'], jawaban_benar: 'R', level: 2, explanation: 'Mundur melewati 1 huruf (Z, y, X, w, V, u, T, s, R).' },
    { soal: 'Dalam tumpukan kaleng, baris paling bawah ada 8 kaleng, baris di atasnya 7 kaleng, lalu 6 kaleng. Jika susunan diteruskan sampai 1 kaleng, pola ini membentuk pola bilangan...', pilihan: ['Turun konstan', 'Naik', 'Persegi', 'Prima'], jawaban_benar: 'Turun konstan', level: 2, explanation: 'Pola menurun -1 (8,7,6,5,4,3,2,1).' },
    { soal: 'Lengkapi pola bilangan ini: 3, 6, 12, 24, ...', pilihan: ['30', '36', '48', '60'], jawaban_benar: '48', level: 2, explanation: 'Pola dikali 2. 24 x 2 = 48.' },
    // 3 Sukar
    { soal: 'Perhatikan pola ini: 1, 1, 2, 3, 5, 8, 13, ... Bilangan selanjutnya adalah...', pilihan: ['18', '20', '21', '24'], jawaban_benar: '21', level: 3, explanation: 'Pola Fibonacci (penjumlahan 2 angka sebelumnya). 8 + 13 = 21.' },
    { soal: 'Terdapat pola titik-titik membentuk persegi panjang: 2, 6, 12, 20, ... Berapa titik pada susunan berikutnya?', pilihan: ['28', '30', '32', '36'], jawaban_benar: '30', level: 3, explanation: 'Pola hasil perkalian berurut: 1x2, 2x3, 3x4, 4x5, 5x6 = 30.' },
    { soal: 'Lengkapi pola huruf dan angka berikut: A1, C4, E9, G16, ...', pilihan: ['I20', 'I25', 'H25', 'J25'], jawaban_benar: 'I25', level: 3, explanation: 'Huruf: A, C, E, G, I (+2). Angka: 1, 4, 9, 16, 25 (Pola persegi).' }
  ],
  'k4-mtk-04': [
    // 10 Mudah
    { soal: 'Besaran daerah di dalam sebuah bangun datar disebut...', pilihan: ['Keliling', 'Luas', 'Volume', 'Panjang'], jawaban_benar: 'Luas', level: 1, explanation: 'Luas adalah ukuran permukaan bidang datar.' },
    { soal: 'Ukuran ruang yang bisa diisi ke dalam bangun ruang (benda 3 dimensi) disebut...', pilihan: ['Keliling', 'Luas', 'Volume', 'Tinggi'], jawaban_benar: 'Volume', level: 1, explanation: 'Volume (isi) adalah kapasitas ruang (3D).' },
    { soal: 'Satuan baku untuk LUAS adalah...', pilihan: ['cm', 'cm²', 'cm³', 'gram'], jawaban_benar: 'cm²', level: 1, explanation: 'Luas menggunakan satuan persegi (pangkat 2).' },
    { soal: 'Satuan baku untuk VOLUME cairan (seperti air botol) adalah...', pilihan: ['Meter', 'Gram', 'Liter', 'Celcius'], jawaban_benar: 'Liter', level: 1, explanation: 'Volume benda cair sering diukur dalam Liter atau ml.' },
    { soal: 'Satuan baku untuk VOLUME bangun ruang padat (seperti balok kayu) adalah...', pilihan: ['cm', 'cm²', 'cm³', 'kg'], jawaban_benar: 'cm³', level: 1, explanation: 'Volume menggunakan satuan kubik (pangkat 3).' },
    { soal: 'Sebuah persegi dipenuhi oleh 9 buah persegi satuan kecil yang ukurannya 1 cm². Luas persegi tersebut adalah...', pilihan: ['9 cm', '9 cm²', '9 cm³', '3 cm'], jawaban_benar: '9 cm²', level: 1, explanation: 'Luas = jumlah persegi satuan penyusunnya.' },
    { soal: 'Rumus luas persegi panjang adalah...', pilihan: ['Panjang + Lebar', 'Panjang x Lebar', '2 x Panjang + 2 x Lebar', 'Sisi x Sisi x Sisi'], jawaban_benar: 'Panjang x Lebar', level: 1, explanation: 'L = p x l.' },
    { soal: 'Sebuah buku memiliki panjang 20 cm dan lebar 10 cm. Luas sampul buku tersebut adalah...', pilihan: ['30 cm²', '200 cm²', '60 cm²', '200 cm'], jawaban_benar: '200 cm²', level: 1, explanation: '20 x 10 = 200 cm².' },
    { soal: 'Rumus luas persegi yang panjang sisinya = s adalah...', pilihan: ['s + s', 's x s', 's x 4', 's x s x s'], jawaban_benar: 's x s', level: 1, explanation: 'L = sisi x sisi.' },
    { soal: 'Kertas persegi memiliki sisi 5 cm. Luas kertas itu adalah...', pilihan: ['10 cm²', '20 cm²', '25 cm²', '25 cm'], jawaban_benar: '25 cm²', level: 1, explanation: '5 x 5 = 25 cm².' },
    // 7 Sedang
    { soal: 'Sebuah kotak mainan berbentuk kubus dipenuhi oleh kubus-kubus satuan. Jika di bagian alas ada 4 kubus, lebarnya 4 kubus, dan tingginya 4 lapis. Volume kotak itu adalah...', pilihan: ['12 kubus satuan', '16 kubus satuan', '32 kubus satuan', '64 kubus satuan'], jawaban_benar: '64 kubus satuan', level: 2, explanation: 'Volume kubus = s x s x s = 4 x 4 x 4 = 64.' },
    { soal: 'Bak mandi berbentuk balok dengan panjang 2 m, lebar 1 m, dan tinggi 1 m. Volume bak mandi tersebut adalah...', pilihan: ['2 m³', '3 m³', '4 m³', '5 m³'], jawaban_benar: '2 m³', level: 2, explanation: 'Volume balok = p x l x t = 2 x 1 x 1 = 2 m³.' },
    { soal: 'Rumus volume balok adalah...', pilihan: ['p x l', 's x s x s', 'p x l x t', 'p + l + t'], jawaban_benar: 'p x l x t', level: 2, explanation: 'Panjang x Lebar x Tinggi.' },
    { soal: 'Luas kebun kakek berbentuk persegi adalah 36 m². Panjang sisi kebun kakek adalah...', pilihan: ['5 m', '6 m', '8 m', '9 m'], jawaban_benar: '6 m', level: 2, explanation: 'Karena 6 x 6 = 36.' },
    { soal: 'Lantai kamar berbentuk persegi panjang berukuran panjang 5 m dan lebar 4 m. Jika 1 m² lantai membutuhkan 10 ubin, berapa ubin yang dibutuhkan?', pilihan: ['9 ubin', '20 ubin', '90 ubin', '200 ubin'], jawaban_benar: '200 ubin', level: 2, explanation: 'Luas kamar = 5 x 4 = 20 m². Total ubin = 20 x 10 = 200.' },
    { soal: '1 Liter (L) setara (sama volumenya) dengan...', pilihan: ['1 cm³', '10 cm³', '1.000 cm³ (atau 1 dm³)', '1 m³'], jawaban_benar: '1.000 cm³ (atau 1 dm³)', level: 2, explanation: '1 Liter = 1 dm³ = 1.000 cm³.' },
    { soal: 'Sebuah botol minuman tertulis volume 500 ml. Berapa botol yang dibutuhkan agar terkumpul air 2 Liter?', pilihan: ['2 botol', '4 botol', '5 botol', '10 botol'], jawaban_benar: '4 botol', level: 2, explanation: '2 Liter = 2000 ml. 2000 / 500 = 4 botol.' },
    // 3 Sukar
    { soal: 'Sebuah kolam renang balok berukuran 10 m x 5 m x 2 m. Jika diisi air sampai penuh, berapa Liter volume air kolam tersebut? (Ingat 1 m³ = 1.000 Liter)', pilihan: ['100 Liter', '1.000 Liter', '10.000 Liter', '100.000 Liter'], jawaban_benar: '100.000 Liter', level: 3, explanation: 'Volume = 10x5x2 = 100 m³. 100 m³ = 100.000 Liter.' },
    { soal: 'Dua buah bangun persegi panjang, A berukuran 8cm x 5cm, B berukuran 10cm x 4cm. Manakah pernyataan yang benar?', pilihan: ['Luas A lebih besar dari B', 'Luas A lebih kecil dari B', 'Luas A sama dengan B, tapi keliling B lebih panjang', 'Luas A sama dengan B, dan keliling mereka sama panjang'], jawaban_benar: 'Luas A sama dengan B, tapi keliling B lebih panjang', level: 3, explanation: 'Luas A=40, B=40. Keliling A=26, Keliling B=28.' },
    { soal: 'Sebuah balok kayu volumenya 120 cm³. Jika panjang balok 6 cm dan lebarnya 5 cm, maka tinggi balok tersebut adalah...', pilihan: ['4 cm', '5 cm', '6 cm', '10 cm'], jawaban_benar: '4 cm', level: 3, explanation: 'V = p x l x t -> 120 = 6 x 5 x t -> 120 = 30 x t. t = 120 / 30 = 4 cm.' }
  ],
  'k4-mtk-05': [
    // 10 Mudah
    { soal: 'Bangun datar yang memiliki 3 sisi dan 3 titik sudut adalah...', pilihan: ['Persegi', 'Segitiga', 'Lingkaran', 'Jajar genjang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Ciri utama segitiga.' },
    { soal: 'Segitiga yang KETIGA sisinya SAMA PANJANG disebut segitiga...', pilihan: ['Siku-siku', 'Sama kaki', 'Sama sisi', 'Sembarang'], jawaban_benar: 'Sama sisi', level: 1, explanation: 'Ketiga sisinya sama besar/panjang.' },
    { soal: 'Segitiga yang hanya memiliki DUA sisi yang sama panjang disebut segitiga...', pilihan: ['Siku-siku', 'Sama kaki', 'Sama sisi', 'Sembarang'], jawaban_benar: 'Sama kaki', level: 1, explanation: 'Hanya kaki-kakinya (dua sisi) yang sama panjang.' },
    { soal: 'Segitiga yang salah satu sudutnya membentuk 90 derajat (membentuk huruf L tegak) disebut segitiga...', pilihan: ['Siku-siku', 'Sama kaki', 'Sama sisi', 'Sembarang'], jawaban_benar: 'Siku-siku', level: 1, explanation: 'Memiliki satu sudut tegak lurus (90°).' },
    { soal: 'Bangun segi empat yang memiliki 2 pasang sisi sejajar, sisi berhadapan sama panjang, dan semua sudutnya siku-siku adalah...', pilihan: ['Persegi panjang', 'Jajar genjang', 'Trapesium', 'Belah ketupat'], jawaban_benar: 'Persegi panjang', level: 1, explanation: 'Definisi persegi panjang.' },
    { soal: 'Jajar genjang adalah bangun datar segi empat yang bentuknya mirip dengan persegi panjang, TETAPI...', pilihan: ['Tidak punya 4 sisi', 'Ditekan hingga miring sehingga sudutnya tidak lagi siku-siku (90 derajat)', 'Berbentuk bulat', 'Hanya punya 3 sisi'], jawaban_benar: 'Ditekan hingga miring sehingga sudutnya tidak lagi siku-siku (90 derajat)', level: 1, explanation: 'Jajar genjang adalah "persegi panjang miring" dengan sudut lancip dan tumpul.' },
    { soal: 'Bangun segi empat yang hanya memiliki sepasang sisi yang sejajar (atas dan bawah sejajar, tapi kiri kanan tidak) adalah...', pilihan: ['Persegi', 'Trapesium', 'Belah ketupat', 'Jajar genjang'], jawaban_benar: 'Trapesium', level: 1, explanation: 'Ciri khas trapesium.' },
    { soal: 'Garis maya yang dapat membagi bangun datar menjadi dua bagian yang sama persis bentuk dan ukurannya (bisa dilipat pas) disebut...', pilihan: ['Garis diagonal', 'Sumbu simetri', 'Keliling', 'Luas'], jawaban_benar: 'Sumbu simetri', level: 1, explanation: 'Simetri lipat mengandalkan sumbu simetri.' },
    { soal: 'Berapa banyak sumbu simetri lipat yang dimiliki bangun PERSEGI (Kotak)?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '4', level: 1, explanation: 'Vertikal, horizontal, dan dua diagonal (total 4).' },
    { soal: 'Berapa banyak sumbu simetri lipat yang dimiliki PERSEGI PANJANG?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Hanya vertikal dan horizontal (diagonalnya tidak bisa dilipat pas berimpit).' },
    // 7 Sedang
    { soal: 'Belah ketupat memiliki kesamaan dengan persegi, yaitu...', pilihan: ['Semua sudutnya siku-siku', 'Keempat sisinya sama panjang', 'Punya 4 sumbu simetri', 'Tidak punya sudut tumpul'], jawaban_benar: 'Keempat sisinya sama panjang', level: 2, explanation: 'Perbedaan mereka hanya di besar sudut.' },
    { soal: 'Layang-layang adalah bangun segi empat yang memiliki...', pilihan: ['4 sisi sama panjang', '2 pasang sisi yang sama panjang dan berdekatan', 'Sisi sejajar', '4 sudut siku-siku'], jawaban_benar: '2 pasang sisi yang sama panjang dan berdekatan', level: 2, explanation: 'Ciri layang-layang (sisi atas pendek, sisi bawah panjang).' },
    { soal: 'Berapa banyak simetri lipat pada LINGKARAN?', pilihan: ['0', '1', '4', 'Tak terhingga (sangat banyak)'], jawaban_benar: 'Tak terhingga (sangat banyak)', level: 2, explanation: 'Lingkaran bisa dilipat dari sudut/titik pinggir mana pun asalkan lewat titik pusat.' },
    { soal: 'Berapa simetri putar yang dimiliki persegi panjang?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 2, explanation: 'Diputar 180° dan 360° akan kembali menempati bingkainya.' },
    { soal: 'Trapesium sama kaki memiliki ... simetri lipat.', pilihan: ['0', '1', '2', '4'], jawaban_benar: '1', level: 2, explanation: 'Hanya bisa dilipat satu kali tepat di tengah (vertikal).' },
    { soal: 'Segitiga sembarang memiliki berapa simetri lipat?', pilihan: ['0', '1', '2', '3'], jawaban_benar: '0', level: 2, explanation: 'Sisinya tidak beraturan sehingga tidak bisa dilipat pas.' },
    { soal: 'Jajar genjang memiliki berapa simetri lipat?', pilihan: ['0', '1', '2', '4'], jawaban_benar: '0', level: 2, explanation: 'Jajar genjang tidak bisa dilipat saling menutupi, hanya punya simetri putar 2.' },
    // 3 Sukar
    { soal: 'Jumlah semua sudut bagian dalam pada sebuah segitiga (apa pun jenisnya) selalu...', pilihan: ['90 derajat', '180 derajat', '270 derajat', '360 derajat'], jawaban_benar: '180 derajat', level: 3, explanation: 'Hukum dasar geometri segitiga.' },
    { soal: 'Jumlah semua sudut bagian dalam pada sebuah segi empat (persegi, jajar genjang, trapesium) selalu...', pilihan: ['180 derajat', '270 derajat', '360 derajat', '720 derajat'], jawaban_benar: '360 derajat', level: 3, explanation: 'Segi empat sama dengan dua buah segitiga (180 x 2 = 360).' },
    { soal: 'Sebuah segitiga sama kaki memiliki satu sudut puncak sebesar 80 derajat. Berapakah besar salah satu sudut di bagian kakinya?', pilihan: ['40 derajat', '50 derajat', '80 derajat', '100 derajat'], jawaban_benar: '50 derajat', level: 3, explanation: 'Total 180. 180 - 80 = 100. Sudut kaki sama besar = 100 / 2 = 50 derajat.' }
  ],
  'k4-mtk-06': [
    // 10 Mudah
    { soal: 'Diagram yang menyajikan data menggunakan SIMBOL GAMBAR (seperti gambar orang, apel, buku) disebut...', pilihan: ['Diagram batang', 'Diagram garis', 'Piktogram (Diagram Gambar)', 'Diagram lingkaran'], jawaban_benar: 'Piktogram (Diagram Gambar)', level: 1, explanation: 'Piktogram menggunakan ikon/gambar untuk mewakili jumlah data.' },
    { soal: 'Diagram yang menggunakan kotak persegi panjang/balok vertikal atau horizontal untuk menunjukkan jumlah data disebut...', pilihan: ['Piktogram', 'Diagram Batang', 'Tabel', 'Diagram Lingkaran'], jawaban_benar: 'Diagram Batang', level: 1, explanation: 'Diagram batang berbentuk balok-balok.' },
    { soal: 'Pada diagram batang vertikal (berdiri), sumbu mendatar (bawah) biasanya berisi keterangan...', pilihan: ['Jumlah (angka)', 'Nama benda / kategori (jenis buah, kelas)', 'Tanda tangan', 'Tanggal pembuatan diagram'], jawaban_benar: 'Nama benda / kategori (jenis buah, kelas)', level: 1, explanation: 'Sumbu X (bawah) untuk kategori, sumbu Y (tegak) untuk frekuensi/jumlah.' },
    { soal: 'Pada diagram batang, semakin tinggi batangnya, artinya...', pilihan: ['Semakin sedikit jumlah datanya', 'Semakin banyak jumlah datanya', 'Harganya makin mahal', 'Kualitasnya jelek'], jawaban_benar: 'Semakin banyak jumlah datanya', level: 1, explanation: 'Tinggi batang proporsional dengan jumlah frekuensi.' },
    { soal: 'Dalam piktogram Peminjaman Buku Perpustakaan, 1 gambar "Buku besar" mewakili 10 buku. Jika ada 3 gambar buku besar di hari Senin, berarti jumlah buku yang dipinjam adalah...', pilihan: ['3 buku', '13 buku', '30 buku', '300 buku'], jawaban_benar: '30 buku', level: 1, explanation: '3 x 10 = 30 buku.' },
    { soal: 'Dalam piktogram Penjualan Apel, 1 gambar "Apel penuh" = 10 buah. Sedangkan gambar "Setengah Apel" = 5 buah. Jika Pak Budi mendapat 2 gambar apel penuh dan 1 setengah apel, totalnya adalah...', pilihan: ['21 buah', '25 buah', '30 buah', '35 buah'], jawaban_benar: '25 buah', level: 1, explanation: '(2 x 10) + 5 = 25.' },
    { soal: 'Sebuah diagram batang menunjukkan siswa yang suka Berenang = tinggi di angka 8. Siswa suka Lari = tinggi di angka 5. Olahraga mana yang lebih banyak disukai?', pilihan: ['Berenang', 'Lari', 'Sama banyak', 'Tidak tahu'], jawaban_benar: 'Berenang', level: 1, explanation: '8 lebih besar dari 5.' },
    { soal: 'Manfaat utama dari penyajian data menggunakan diagram (batang/piktogram) adalah...', pilihan: ['Lebih cepat rusak', 'Lebih mudah dibaca dan menarik secara visual untuk melihat perbandingan', 'Menghabiskan tinta printer', 'Hanya untuk anak kecil'], jawaban_benar: 'Lebih mudah dibaca dan menarik secara visual untuk melihat perbandingan', level: 1, explanation: 'Visualisasi membantu otak menangkap tren perbandingan data lebih cepat.' },
    { soal: 'Data yang disajikan dalam diagram batang diambil dari sebuah...', pilihan: ['Tebakan', 'Mimpi', 'Tabel data / hasil pengumpulan data', 'Buku dongeng'], jawaban_benar: 'Tabel data / hasil pengumpulan data', level: 1, explanation: 'Diagram dibuat dari data faktual (tabel).' },
    { soal: 'Sumbu tegak (vertikal) pada diagram batang biasanya berisi...', pilihan: ['Nama hari', 'Nama warna', 'Angka jumlah (frekuensi)', 'Gambar-gambar'], jawaban_benar: 'Angka jumlah (frekuensi)', level: 1, explanation: 'Sumbu Y digunakan untuk skala angka jumlah.' },
    // 7 Sedang
    { soal: 'Pada diagram batang Hasil Panen (dalam Ton), ujung batang Jagung berada di tengah-tengah antara angka 40 dan 50 pada sumbu tegak. Berapa ton hasil panen Jagung?', pilihan: ['40 Ton', '45 Ton', '50 Ton', '90 Ton'], jawaban_benar: '45 Ton', level: 2, explanation: 'Tengah-tengah antara 40 dan 50 adalah 45.' },
    { soal: 'Piktogram panen Jeruk: Desa A (4 simbol Jeruk), Desa B (7 simbol Jeruk). Jika 1 simbol = 100 kg. Berapa selisih panen desa B dan A?', pilihan: ['3 kg', '30 kg', '300 kg', '1100 kg'], jawaban_benar: '300 kg', level: 2, explanation: 'Selisih simbol = 7 - 4 = 3. 3 x 100 kg = 300 kg.' },
    { soal: 'Tabel nilai: 70 (3 anak), 80 (5 anak), 90 (2 anak). Jika dibuat diagram batang, batang manakah yang paling TINGGI?', pilihan: ['Batang nilai 70', 'Batang nilai 80', 'Batang nilai 90', 'Batang jumlah anak'], jawaban_benar: 'Batang nilai 80', level: 2, explanation: 'Nilai 80 memiliki frekuensi terbanyak (5).' },
    { soal: 'Piktogram jumlah Penduduk. 1 gambar orang mewakili 1.000 penduduk. Desa Sukamaju memiliki penduduk 5.000 jiwa. Berapa gambar orang yang harus dilukis untuk desa Sukamaju?', pilihan: ['1 gambar', '5 gambar', '10 gambar', '5.000 gambar'], jawaban_benar: '5 gambar', level: 2, explanation: '5.000 / 1.000 = 5 gambar.' },
    { soal: 'Diagram batang Kunjungan Wisatawan. Senin(100), Selasa(150), Rabu(120), Kamis(90), Jumat(200). Hari apa kunjungan paling SEPI?', pilihan: ['Senin', 'Rabu', 'Kamis', 'Jumat'], jawaban_benar: 'Kamis', level: 2, explanation: 'Kamis memiliki batang terpendek (90).' },
    { soal: 'Diagram batang horizontal (mendatar) memiliki sumbu yang terbalik posisinya. Jika sumbu tegak berisi Kategori (misal: Jenis Buah), maka sumbu mendatar berisi...', pilihan: ['Nama Siswa', 'Bulan', 'Angka jumlah (frekuensi)', 'Gambar'], jawaban_benar: 'Angka jumlah (frekuensi)', level: 2, explanation: 'Pada diagram horizontal, batang memanjang ke kanan sejajar sumbu X.' },
    { soal: 'Dalam piktogram, sangat penting untuk mencantumkan ... di bagian bawah gambar agar pembaca tidak salah menghitung.', pilihan: ['Nomor HP pembuatnya', 'Keterangan legenda (Nilai 1 simbol gambar mewakili berapa data)', 'Harga barang', 'Nama sekolah'], jawaban_benar: 'Keterangan legenda (Nilai 1 simbol gambar mewakili berapa data)', level: 2, explanation: 'Tanpa legenda, piktogram tidak bisa dibaca nilai pastinya.' },
    // 3 Sukar
    { soal: 'Pada diagram batang Nilai Matematika Kelas 4, batang nilai 70 (5 anak), batang nilai 80 (8 anak), batang nilai 90 (12 anak), batang nilai 100 (x anak). Jika total seluruh siswa ada 30 anak, di angka berapakah ujung batang nilai 100 akan digambar?', pilihan: ['3', '5', '10', '15'], jawaban_benar: '5', level: 3, explanation: '5 + 8 + 12 = 25 anak. Nilai 100 = 30 - 25 = 5 anak. Batang di angka 5.' },
    { soal: 'Piktogram Hasil Tangkapan Ikan. 1 Ikan Besar = 50 kg. 1 Ikan Kecil = 25 kg. Nelayan A digambar dengan 3 Ikan Besar dan 2 Ikan Kecil. Nelayan B digambar dengan 4 Ikan Besar. Siapa yang hasil tangkapannya lebih berat?', pilihan: ['Nelayan A', 'Nelayan B', 'Sama berat', 'Tidak tahu'], jawaban_benar: 'Sama berat', level: 3, explanation: 'A = (3x50) + (2x25) = 150 + 50 = 200 kg. B = 4x50 = 200 kg.' },
    { soal: 'Data berat badan kelas 4 disajikan dalam diagram batang dengan skala kelipatan 5 (0, 5, 10, 15, dst) pada sumbu Y. Ujung batang kelompok berat "35 kg" terletak pada garis angka 15 (sumbu Y). Apa makna batang tersebut?', pilihan: ['Ada 35 anak yang beratnya 15 kg', 'Berat total semua anak adalah 15 kg', 'Ada 15 anak yang berat badannya 35 kg', 'Rata-rata beratnya 50 kg'], jawaban_benar: 'Ada 15 anak yang berat badannya 35 kg', level: 3, explanation: 'Sumbu X (kategori) = berat 35 kg. Sumbu Y (frekuensi) = jumlah anak 15.' }
  ]
};

let sql = `
-- Migration: 062_seed_k4_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k4-mtk-01 sampai 06 (Total 120 soal)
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

fs.writeFileSync('supabase/migrations/062_seed_k4_mtk_all.sql', sql);
console.log('Seed file generated: supabase/migrations/062_seed_k4_mtk_all.sql (120 soal real k4-mtk)');
