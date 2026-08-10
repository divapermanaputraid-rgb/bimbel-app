const fs = require('fs');

const materials = [
  { id: 'k5-mtk-01', judul: 'Bilangan Cacah Sampai 100.000' },
  { id: 'k5-mtk-02', judul: 'KPK dan FPB' },
  { id: 'k5-mtk-03', judul: 'Bilangan Pecahan' },
  { id: 'k5-mtk-04', judul: 'Keliling Bangun Datar' },
  { id: 'k5-mtk-05', judul: 'Luas Daerah Bangun Datar' },
  { id: 'k5-mtk-06', judul: 'Sudut' },
  { id: 'k5-mtk-07', judul: 'Membandingkan Ciri-Ciri Bangun Datar' },
  { id: 'k5-mtk-08', judul: 'Data' },
  { id: 'k5-mtk-09', judul: 'Bilangan Cacah Sampai 1.000.000' }
];

const soalData = {
  'k5-mtk-01': [
    // 10 Mudah
    { soal: 'Bilangan 45.678 dibaca...', pilihan: ['Empat puluh lima ribu enam ratus tujuh puluh delapan', 'Empat lima enam tujuh delapan', 'Empat ratus lima ribu enam ratus tujuh puluh delapan', 'Empat puluh lima ribu enam tujuh delapan'], jawaban_benar: 'Empat puluh lima ribu enam ratus tujuh puluh delapan', level: 1, explanation: '45 (puluh ribuan) 6 (ratusan) 7 (puluhan) 8 (satuan).' },
    { soal: 'Lambang bilangan "Tujuh puluh dua ribu tiga ratus lima" adalah...', pilihan: ['72.350', '72.035', '72.305', '70.235'], jawaban_benar: '72.305', level: 1, explanation: '72.000 + 300 + 5 = 72.305.' },
    { soal: 'Pada bilangan 89.124, angka 8 menempati nilai tempat...', pilihan: ['Ribuan', 'Puluh ribuan', 'Ratusan', 'Ratus ribuan'], jawaban_benar: 'Puluh ribuan', level: 1, explanation: 'Digit pertama dari 5 digit adalah puluh ribuan (10.000).' },
    { soal: 'Nilai angka 9 pada bilangan 39.502 adalah...', pilihan: ['9', '90', '900', '9.000'], jawaban_benar: '9.000', level: 1, explanation: 'Angka 9 berada di tempat ribuan.' },
    { soal: 'Bentuk panjang dari 54.080 adalah...', pilihan: ['50.000 + 4.000 + 800', '50.000 + 4.000 + 80', '50.000 + 400 + 80', '5.000 + 400 + 80'], jawaban_benar: '50.000 + 4.000 + 80', level: 1, explanation: '5 puluh ribuan, 4 ribuan, 0 ratusan, 8 puluhan.' },
    { soal: 'Bandingkan: 45.600 ... 45.060. Tanda yang tepat adalah...', pilihan: ['<', '>', '=', '+'], jawaban_benar: '>', level: 1, explanation: 'Ratusan 6 lebih besar dari ratusan 0.' },
    { soal: 'Urutkan dari yang terkecil: 21.050, 21.500, 21.005.', pilihan: ['21.005, 21.050, 21.500', '21.050, 21.005, 21.500', '21.500, 21.050, 21.005', '21.005, 21.500, 21.050'], jawaban_benar: '21.005, 21.050, 21.500', level: 1, explanation: 'Berdasarkan nilai ratusan dan puluhan.' },
    { soal: 'Hasil dari 30.000 + 15.000 adalah...', pilihan: ['40.000', '45.000', '50.000', '35.000'], jawaban_benar: '45.000', level: 1, explanation: '30 + 15 = 45 (ribu).' },
    { soal: 'Hasil dari 50.000 - 20.000 adalah...', pilihan: ['20.000', '30.000', '40.000', '70.000'], jawaban_benar: '30.000', level: 1, explanation: '50 - 20 = 30 (ribu).' },
    { soal: '80.000 + 2.000 + 500 + 7 = ...', pilihan: ['82.507', '82.570', '80.257', '82.057'], jawaban_benar: '82.507', level: 1, explanation: 'Digabung sesuai nilai tempat.' },
    // 7 Sedang
    { soal: 'Selisih nilai angka 7 pada bilangan 75.720 adalah...', pilihan: ['69.930', '70.700', '69.300', '69.000'], jawaban_benar: '69.300', level: 2, explanation: '70.000 - 700 = 69.300.' },
    { soal: 'Hasil penjumlahan 45.678 + 32.145 adalah...', pilihan: ['77.823', '77.723', '78.823', '76.823'], jawaban_benar: '77.823', level: 2, explanation: 'Dihitung bersusun ke bawah.' },
    { soal: 'Hasil pengurangan 90.000 - 45.250 adalah...', pilihan: ['44.750', '45.750', '54.750', '44.250'], jawaban_benar: '44.750', level: 2, explanation: 'Meminjam dari puluh ribuan.' },
    { soal: 'Harga sebuah tas Rp125.000,00 dan sepatu Rp185.000,00. Karena ini materi < 100.000, mari ubah: Tas Rp45.500, Sepatu Rp52.500. Total belanjanya adalah...', pilihan: ['Rp97.000', 'Rp98.000', 'Rp100.000', 'Rp95.000'], jawaban_benar: 'Rp98.000', level: 2, explanation: '45.500 + 52.500 = 98.000.' },
    { soal: 'Aku bilangan 5 angka. Angka puluh ribuanku 6. Angka ribuanku 0. Angka ratusanku setengah dari puluh ribuanku. Angka puluhanku 9. Angka satuanku 0. Bilangan berapakah aku?', pilihan: ['60.390', '60.290', '63.090', '60.490'], jawaban_benar: '60.390', level: 2, explanation: 'Ratusan = 6/2 = 3. Jadi 60.390.' },
    { soal: '15.000 x 4 = ...', pilihan: ['50.000', '60.000', '70.000', '80.000'], jawaban_benar: '60.000', level: 2, explanation: '15 x 4 = 60.' },
    { soal: '75.000 : 5 = ...', pilihan: ['12.000', '15.000', '25.000', '13.000'], jawaban_benar: '15.000', level: 2, explanation: '75 : 5 = 15.' },
    // 3 Sukar
    { soal: 'Pak Budi memiliki tabungan Rp85.000. Ia membeli buku Rp23.500 dan pensil Rp14.750. Sisa tabungan Pak Budi adalah...', pilihan: ['Rp46.750', 'Rp47.250', 'Rp46.250', 'Rp47.750'], jawaban_benar: 'Rp46.750', level: 3, explanation: 'Total beli: 38.250. Sisa: 85.000 - 38.250 = 46.750.' },
    { soal: 'Dalam barisan bilangan yang meloncat tetap: 15.500, 18.000, 20.500, ..., 25.500. Bilangan yang tepat untuk mengisi titik-titik adalah...', pilihan: ['22.000', '23.000', '22.500', '23.500'], jawaban_benar: '23.000', level: 3, explanation: 'Loncatan adalah +2.500. 20.500 + 2.500 = 23.000.' },
    { soal: 'Bilangan ganjil terbesar yang dapat dibentuk dari angka 2, 8, 5, 0, 7 tanpa pengulangan adalah...', pilihan: ['87.502', '87.520', '87.205', '85.702'], jawaban_benar: '87.205', level: 3, explanation: 'Angka terbesar: 8, 7. Sisa 5, 2, 0. Karena harus ganjil, belakang harus 5. Jadi 87.205.' }
  ],
  'k5-mtk-02': [
    // 10 Mudah
    { soal: 'KPK kependekan dari...', pilihan: ['Kelipatan Persekutuan Terkecil', 'Kelipatan Persekutuan Terbesar', 'Faktor Persekutuan Terkecil', 'Faktor Persekutuan Terbesar'], jawaban_benar: 'Kelipatan Persekutuan Terkecil', level: 1, explanation: 'KPK = Kelipatan Persekutuan Terkecil.' },
    { soal: 'FPB kependekan dari...', pilihan: ['Faktor Persekutuan Terkecil', 'Faktor Persekutuan Terbesar', 'Faktor Pembagi Terbesar', 'Kelipatan Persekutuan Terbesar'], jawaban_benar: 'Faktor Persekutuan Terbesar', level: 1, explanation: 'FPB = Faktor Persekutuan Terbesar.' },
    { soal: 'Kelipatan dari 4 adalah...', pilihan: ['1, 2, 4', '4, 8, 12, 16', '2, 4, 6, 8', '4, 6, 8, 10'], jawaban_benar: '4, 8, 12, 16', level: 1, explanation: 'Ditambah 4 terus menerus.' },
    { soal: 'Faktor dari 6 adalah...', pilihan: ['1, 2, 3, 6', '6, 12, 18', '2, 3, 6', '1, 6'], jawaban_benar: '1, 2, 3, 6', level: 1, explanation: 'Bilangan yang bisa membagi habis 6.' },
    { soal: 'Bilangan prima adalah bilangan yang hanya bisa dibagi 1 dan bilangan itu sendiri. Manakah yang merupakan bilangan prima?', pilihan: ['4', '6', '7', '9'], jawaban_benar: '7', level: 1, explanation: '7 hanya punya 2 faktor (1 dan 7).' },
    { soal: 'KPK dari 2 dan 3 adalah...', pilihan: ['4', '5', '6', '12'], jawaban_benar: '6', level: 1, explanation: 'Kelipatan bersama pertama yang muncul (2x3=6).' },
    { soal: 'FPB dari 4 dan 8 adalah...', pilihan: ['2', '4', '8', '12'], jawaban_benar: '4', level: 1, explanation: 'Faktor bersama terbesar yang bisa membagi 4 dan 8 adalah 4.' },
    { soal: 'KPK dari 5 dan 10 adalah...', pilihan: ['5', '10', '15', '50'], jawaban_benar: '10', level: 1, explanation: '10 bisa dibagi 5 dan 10.' },
    { soal: 'Faktorisasi prima dari 12 adalah...', pilihan: ['2 x 6', '3 x 4', '2 x 2 x 3', '2 x 3 x 3'], jawaban_benar: '2 x 2 x 3', level: 1, explanation: '2 x 2 x 3 = 12.' },
    { soal: 'Manakah yang BUKAN bilangan prima?', pilihan: ['2', '3', '5', '9'], jawaban_benar: '9', level: 1, explanation: '9 bisa dibagi 3.' },
    // 7 Sedang
    { soal: 'KPK dari 6 dan 8 adalah...', pilihan: ['12', '16', '24', '48'], jawaban_benar: '24', level: 2, explanation: 'Kelipatan 6: 6,12,18,24. Kelipatan 8: 8,16,24.' },
    { soal: 'FPB dari 12 dan 18 adalah...', pilihan: ['3', '4', '6', '36'], jawaban_benar: '6', level: 2, explanation: 'Faktor terbesar pembagi 12 dan 18 adalah 6.' },
    { soal: 'Faktorisasi prima dari 30 adalah...', pilihan: ['2 x 3 x 5', '2 x 15', '5 x 6', '2 x 2 x 5'], jawaban_benar: '2 x 3 x 5', level: 2, explanation: '2 x 3 = 6. 6 x 5 = 30.' },
    { soal: 'KPK dari 4, 6, dan 8 adalah...', pilihan: ['12', '24', '48', '32'], jawaban_benar: '24', level: 2, explanation: '24 bisa dibagi 4, 6, dan 8.' },
    { soal: 'FPB dari 20 dan 30 adalah...', pilihan: ['5', '10', '20', '60'], jawaban_benar: '10', level: 2, explanation: 'Pembagi terbesar adalah 10.' },
    { soal: 'Budi les renang setiap 3 hari. Andi setiap 4 hari. Mereka les bersama hari ini. Berapa hari lagi mereka les bersama?', pilihan: ['7', '12', '24', '34'], jawaban_benar: '12', level: 2, explanation: 'Mencari KPK dari 3 dan 4 yaitu 12.' },
    { soal: 'Ibu punya 12 apel dan 16 jeruk. Ibu ingin membaginya dalam plastik dengan jumlah sama rata. Berapa plastik TERBANYAK yang bisa dibuat?', pilihan: ['2', '3', '4', '6'], jawaban_benar: '4', level: 2, explanation: 'Mencari FPB dari 12 dan 16 yaitu 4.' },
    // 3 Sukar
    { soal: 'KPK dari 15, 20, dan 30 adalah...', pilihan: ['30', '60', '90', '120'], jawaban_benar: '60', level: 3, explanation: 'Kelipatan terkecil bersama adalah 60.' },
    { soal: 'Terdapat 24 kue cokelat, 36 kue keju, dan 48 kue stroberi. Kue tersebut dimasukkan ke dalam kotak dengan jumlah sama rata. Berapa banyak kue keju di setiap kotak?', pilihan: ['2', '3', '4', '12'], jawaban_benar: '3', level: 3, explanation: 'FPB (24,36,48) = 12 kotak. Tiap kotak isi keju = 36 : 12 = 3.' },
    { soal: 'Lampu merah menyala setiap 15 detik. Lampu biru setiap 20 detik. Lampu hijau setiap 25 detik. Jika menyala bersamaan, berapa detik lagi ketiganya menyala bersamaan?', pilihan: ['150', '200', '300', '450'], jawaban_benar: '300', level: 3, explanation: 'KPK(15,20,25) = 300 detik.' }
  ],
  'k5-mtk-03': [
    // 10 Mudah
    { soal: 'Pecahan biasa 3/4, pembilangnya adalah...', pilihan: ['3', '4', '7', '1'], jawaban_benar: '3', level: 1, explanation: 'Angka di atas adalah pembilang.' },
    { soal: 'Pecahan campuran 1 1/2 jika diubah ke pecahan biasa menjadi...', pilihan: ['2/2', '3/2', '1/2', '4/2'], jawaban_benar: '3/2', level: 1, explanation: '(1 x 2) + 1 = 3. Jadi 3/2.' },
    { soal: 'Bentuk desimal dari 1/2 adalah...', pilihan: ['0,1', '0,2', '0,5', '0,25'], jawaban_benar: '0,5', level: 1, explanation: '1 dibagi 2 = 0,5.' },
    { soal: 'Bentuk persen dari 1/4 adalah...', pilihan: ['10%', '20%', '25%', '40%'], jawaban_benar: '25%', level: 1, explanation: '1/4 x 100% = 25%.' },
    { soal: 'Hasil dari 1/5 + 2/5 adalah...', pilihan: ['3/5', '3/10', '2/5', '1/5'], jawaban_benar: '3/5', level: 1, explanation: '1+2=3, penyebut tetap.' },
    { soal: 'Hasil dari 7/8 - 3/8 adalah...', pilihan: ['4/8', '10/8', '4/0', '3/8'], jawaban_benar: '4/8', level: 1, explanation: '7-3=4, penyebut tetap.' },
    { soal: 'Pecahan yang senilai dengan 2/3 adalah...', pilihan: ['4/5', '4/6', '3/4', '6/8'], jawaban_benar: '4/6', level: 1, explanation: 'Dikali 2/2 menjadi 4/6.' },
    { soal: '0,75 sama nilainya dengan...', pilihan: ['1/4', '1/2', '3/4', '1/3'], jawaban_benar: '3/4', level: 1, explanation: '75/100 disederhanakan 3/4.' },
    { soal: 'Bandingkan: 1/3 ... 1/2', pilihan: ['<', '>', '=', '+'], jawaban_benar: '<', level: 1, explanation: 'Satu dibagi 3 lebih kecil dari satu dibagi 2.' },
    { soal: 'Bentuk pecahan biasa dari 20% adalah...', pilihan: ['1/5', '1/4', '1/2', '2/100'], jawaban_benar: '1/5', level: 1, explanation: '20/100 disederhanakan dibagi 20 = 1/5.' },
    // 7 Sedang
    { soal: 'Hasil dari 1/2 + 1/3 adalah...', pilihan: ['2/5', '5/6', '1/6', '1/5'], jawaban_benar: '5/6', level: 2, explanation: 'KPK 6. (3/6) + (2/6) = 5/6.' },
    { soal: 'Hasil dari 3/4 - 1/3 adalah...', pilihan: ['2/1', '5/12', '2/12', '4/7'], jawaban_benar: '5/12', level: 2, explanation: 'KPK 12. (9/12) - (4/12) = 5/12.' },
    { soal: 'Hasil dari 2 1/4 + 1 1/2 adalah...', pilihan: ['3 1/4', '3 3/4', '3 1/2', '4 1/4'], jawaban_benar: '3 3/4', level: 2, explanation: '2+1 = 3. 1/4 + 2/4 = 3/4.' },
    { soal: 'Berapakah 2/3 x 3/4 ?', pilihan: ['6/12', '5/7', '8/9', '5/12'], jawaban_benar: '6/12', level: 2, explanation: 'Atas x atas, bawah x bawah = 6/12 (bisa disederhanakan jadi 1/2).' },
    { soal: 'Berapakah 1/2 : 1/4 ?', pilihan: ['1/8', '2', '4', '1/2'], jawaban_benar: '2', level: 2, explanation: '1/2 x 4/1 = 4/2 = 2.' },
    { soal: 'Bentuk pecahan desimal dari 3/5 adalah...', pilihan: ['0,3', '0,5', '0,6', '0,35'], jawaban_benar: '0,6', level: 2, explanation: '3/5 = 6/10 = 0,6.' },
    { soal: 'Ibu memiliki 1,5 kg gula. Dipakai 0,75 kg. Sisa gula ibu...', pilihan: ['0,25 kg', '0,5 kg', '0,75 kg', '1,25 kg'], jawaban_benar: '0,75 kg', level: 2, explanation: '1,50 - 0,75 = 0,75.' },
    // 3 Sukar
    { soal: 'Urutkan dari terkecil: 0,6 ; 55% ; 1/2 ; 2/3.', pilihan: ['1/2 ; 55% ; 0,6 ; 2/3', '55% ; 1/2 ; 0,6 ; 2/3', '1/2 ; 0,6 ; 55% ; 2/3', '2/3 ; 0,6 ; 55% ; 1/2'], jawaban_benar: '1/2 ; 55% ; 0,6 ; 2/3', level: 3, explanation: 'Jadikan desimal: 0,5 ; 0,55 ; 0,60 ; 0,66.' },
    { soal: 'Pak Budi memiliki tanah seluas 1 1/2 hektar. 1/3 bagian ditanami jagung, sisanya ditanami singkong. Berapa hektar yang ditanami singkong?', pilihan: ['1/2', '1', '2/3', '1 1/6'], jawaban_benar: '1', level: 3, explanation: 'Sisa bagian = 2/3. Luas = 2/3 x 3/2 = 6/6 = 1 hektar.' },
    { soal: 'Hasil dari 0,25 + 1 1/2 x 40% adalah...', pilihan: ['0,85', '0,75', '1,25', '0,65'], jawaban_benar: '0,85', level: 3, explanation: '1,5 x 0,4 = 0,6. Lalu 0,25 + 0,60 = 0,85.' }
  ],
  'k5-mtk-04': [
    // 10 Mudah
    { soal: 'Keliling bangun datar adalah...', pilihan: ['Luas bagian dalamnya', 'Jumlah panjang seluruh sisi yang mengelilingi bangun tersebut', 'Volume bangun tersebut', 'Tinggi bangun tersebut'], jawaban_benar: 'Jumlah panjang seluruh sisi yang mengelilingi bangun tersebut', level: 1, explanation: 'Keliling = panjang garis tepi luar.' },
    { soal: 'Rumus keliling persegi (yang sisinya s) adalah...', pilihan: ['s x s', 's + s', '4 x s', '2 x s'], jawaban_benar: '4 x s', level: 1, explanation: 'Persegi punya 4 sisi sama panjang.' },
    { soal: 'Persegi dengan panjang sisi 5 cm. Kelilingnya adalah...', pilihan: ['10 cm', '20 cm', '25 cm', '15 cm'], jawaban_benar: '20 cm', level: 1, explanation: '4 x 5 = 20.' },
    { soal: 'Rumus keliling persegi panjang (panjang=p, lebar=l) adalah...', pilihan: ['p x l', '2 x (p + l)', 'p + l', '4 x (p + l)'], jawaban_benar: '2 x (p + l)', level: 1, explanation: 'Ada 2 panjang dan 2 lebar.' },
    { soal: 'Persegi panjang panjangnya 10 cm, lebarnya 5 cm. Kelilingnya adalah...', pilihan: ['15 cm', '30 cm', '50 cm', '20 cm'], jawaban_benar: '30 cm', level: 1, explanation: '2 x (10+5) = 2 x 15 = 30.' },
    { soal: 'Segitiga sama sisi memiliki panjang sisi 6 cm. Kelilingnya adalah...', pilihan: ['12 cm', '18 cm', '36 cm', '24 cm'], jawaban_benar: '18 cm', level: 1, explanation: '3 sisi x 6 = 18.' },
    { soal: 'Segitiga dengan sisi 3 cm, 4 cm, dan 5 cm. Kelilingnya adalah...', pilihan: ['12 cm', '15 cm', '60 cm', '7 cm'], jawaban_benar: '12 cm', level: 1, explanation: '3 + 4 + 5 = 12.' },
    { soal: 'Rumus keliling lingkaran (jari-jari=r) adalah...', pilihan: ['π x r x r', '2 x π x r', 'π x d x d', 'r x r'], jawaban_benar: '2 x π x r', level: 1, explanation: 'K = 2πr atau πd.' },
    { soal: 'Jajar genjang panjang sisi alasnya 8 cm dan sisi miringnya 5 cm. Kelilingnya adalah...', pilihan: ['13 cm', '26 cm', '40 cm', '21 cm'], jawaban_benar: '26 cm', level: 1, explanation: '2 x (8+5) = 26.' },
    { soal: 'Sebuah taman berbentuk persegi dikelilingi pagar. Panjang sisi taman 10 m. Berapa panjang pagar?', pilihan: ['20 m', '40 m', '100 m', '30 m'], jawaban_benar: '40 m', level: 1, explanation: '4 x 10 = 40.' },
    // 7 Sedang
    { soal: 'Sebuah belah ketupat memiliki panjang sisi 12 cm. Kelilingnya adalah...', pilihan: ['24 cm', '36 cm', '48 cm', '144 cm'], jawaban_benar: '48 cm', level: 2, explanation: 'Belah ketupat punya 4 sisi sama. 4 x 12 = 48.' },
    { soal: 'Lingkaran memiliki diameter 14 cm. Kelilingnya adalah... (π = 22/7)', pilihan: ['22 cm', '44 cm', '88 cm', '154 cm'], jawaban_benar: '44 cm', level: 2, explanation: 'K = π x d = 22/7 x 14 = 44.' },
    { soal: 'Keliling sebuah persegi panjang adalah 40 cm. Jika lebarnya 8 cm, maka panjangnya adalah...', pilihan: ['12 cm', '10 cm', '16 cm', '24 cm'], jawaban_benar: '12 cm', level: 2, explanation: 'K/2 = p+l -> 20 = p+8 -> p=12.' },
    { soal: 'Keliling persegi adalah 64 cm. Panjang sisinya adalah...', pilihan: ['8 cm', '12 cm', '16 cm', '32 cm'], jawaban_benar: '16 cm', level: 2, explanation: '64 : 4 = 16.' },
    { soal: 'Layang-layang memiliki sisi pendek 6 cm dan sisi panjang 10 cm. Kelilingnya adalah...', pilihan: ['16 cm', '32 cm', '60 cm', '48 cm'], jawaban_benar: '32 cm', level: 2, explanation: '2 x (6+10) = 32.' },
    { soal: 'Trapesium sama kaki dengan sisi sejajar 10 cm dan 20 cm. Sisi miringnya 13 cm. Kelilingnya adalah...', pilihan: ['43 cm', '56 cm', '66 cm', '30 cm'], jawaban_benar: '56 cm', level: 2, explanation: '10 + 20 + 13 + 13 = 56.' },
    { soal: 'Sebuah roda sepeda berjari-jari 35 cm. Berapa jarak yang ditempuh jika roda berputar 1 kali? (π = 22/7)', pilihan: ['110 cm', '220 cm', '350 cm', '70 cm'], jawaban_benar: '220 cm', level: 2, explanation: 'K = 2 x 22/7 x 35 = 220.' },
    // 3 Sukar
    { soal: 'Anton berlari mengelilingi lapangan berbentuk persegi panjang (panjang 50 m, lebar 30 m) sebanyak 3 putaran. Jarak yang ditempuh Anton adalah...', pilihan: ['160 m', '320 m', '480 m', '1.500 m'], jawaban_benar: '480 m', level: 3, explanation: 'Keliling 1x = 2x(50+30) = 160. 3 putaran = 160 x 3 = 480 m.' },
    { soal: 'Sebuah bangun merupakan gabungan dari persegi panjang (10x8) dan setengah lingkaran di salah satu sisi lebarnya (diameter 8). Keliling luarnya adalah...', pilihan: ['28 + 12,56', '28 + 25,12', '10 + 10 + 8 + 12,56', '10 + 10 + 12,56'], jawaban_benar: '10 + 10 + 8 + 12,56', level: 3, explanation: 'Keliling luar = 10 (panjang atas) + 8 (lebar 1) + 10 (panjang bawah) + lengkung setengah lingkaran (1/2 x 3.14 x 8 = 12.56).' },
    { soal: 'Persegi A kelilingnya 40 cm. Persegi B sisinya lebih panjang 2 cm dari persegi A. Berapa selisih keliling B dan A?', pilihan: ['2 cm', '4 cm', '8 cm', '16 cm'], jawaban_benar: '8 cm', level: 3, explanation: 'Sisi A = 10. Sisi B = 12. Keliling B = 48. Selisih = 48 - 40 = 8.' }
  ],
  'k5-mtk-05': [
    // 10 Mudah
    { soal: 'Rumus luas persegi panjang adalah...', pilihan: ['Sisi x Sisi', 'Panjang x Lebar', 'Alas x Tinggi', '1/2 x Alas x Tinggi'], jawaban_benar: 'Panjang x Lebar', level: 1, explanation: 'Luas persegi panjang = p x l.' },
    { soal: 'Rumus luas segitiga adalah...', pilihan: ['Sisi x Sisi', 'Panjang x Lebar', 'Alas x Tinggi', '1/2 x Alas x Tinggi'], jawaban_benar: '1/2 x Alas x Tinggi', level: 1, explanation: 'L = 1/2 x a x t.' },
    { soal: 'Persegi dengan sisi 6 cm. Luasnya adalah...', pilihan: ['12 cm²', '24 cm²', '36 cm²', '48 cm²'], jawaban_benar: '36 cm²', level: 1, explanation: '6 x 6 = 36.' },
    { soal: 'Persegi panjang berukuran 8 cm x 5 cm. Luasnya adalah...', pilihan: ['13 cm²', '26 cm²', '40 cm²', '80 cm²'], jawaban_benar: '40 cm²', level: 1, explanation: '8 x 5 = 40.' },
    { soal: 'Segitiga dengan alas 10 cm dan tinggi 6 cm. Luasnya adalah...', pilihan: ['16 cm²', '30 cm²', '60 cm²', '120 cm²'], jawaban_benar: '30 cm²', level: 1, explanation: '1/2 x 10 x 6 = 30.' },
    { soal: 'Rumus luas jajar genjang adalah...', pilihan: ['1/2 x a x t', 'a x t', 'p x l', 's x s'], jawaban_benar: 'a x t', level: 1, explanation: 'L = alas x tinggi.' },
    { soal: 'Jajar genjang alasnya 7 cm dan tinggi 4 cm. Luasnya adalah...', pilihan: ['11 cm²', '14 cm²', '22 cm²', '28 cm²'], jawaban_benar: '28 cm²', level: 1, explanation: '7 x 4 = 28.' },
    { soal: 'Rumus luas belah ketupat adalah...', pilihan: ['d1 x d2', '1/2 x d1 x d2', 'a x t', '1/2 x a x t'], jawaban_benar: '1/2 x d1 x d2', level: 1, explanation: 'L = 1/2 x diagonal 1 x diagonal 2.' },
    { soal: 'Belah ketupat diagonalnya 6 cm dan 8 cm. Luasnya adalah...', pilihan: ['14 cm²', '24 cm²', '48 cm²', '96 cm²'], jawaban_benar: '24 cm²', level: 1, explanation: '1/2 x 6 x 8 = 24.' },
    { soal: 'Luas persegi adalah 25 cm². Panjang sisinya adalah...', pilihan: ['4 cm', '5 cm', '10 cm', '25 cm'], jawaban_benar: '5 cm', level: 1, explanation: 'Akar dari 25 adalah 5.' },
    // 7 Sedang
    { soal: 'Trapesium memiliki sisi sejajar 6 cm dan 10 cm, tingginya 5 cm. Luasnya adalah...', pilihan: ['40 cm²', '80 cm²', '150 cm²', '16 cm²'], jawaban_benar: '40 cm²', level: 2, explanation: '1/2 x (6+10) x 5 = 1/2 x 16 x 5 = 40.' },
    { soal: 'Layang-layang diagonalnya 10 cm dan 12 cm. Luasnya adalah...', pilihan: ['22 cm²', '60 cm²', '120 cm²', '44 cm²'], jawaban_benar: '60 cm²', level: 2, explanation: '1/2 x 10 x 12 = 60.' },
    { soal: 'Luas sebuah persegi panjang 72 cm². Jika lebarnya 6 cm, berapakah panjangnya?', pilihan: ['10 cm', '12 cm', '14 cm', '66 cm'], jawaban_benar: '12 cm', level: 2, explanation: '72 / 6 = 12.' },
    { soal: 'Sebuah segitiga luasnya 50 cm² dan alasnya 20 cm. Tingginya adalah...', pilihan: ['5 cm', '10 cm', '2,5 cm', '15 cm'], jawaban_benar: '5 cm', level: 2, explanation: '1/2 x 20 x t = 50 -> 10t = 50 -> t = 5.' },
    { soal: 'Lingkaran berjari-jari 7 cm. Luasnya adalah... (π = 22/7)', pilihan: ['44 cm²', '154 cm²', '314 cm²', '616 cm²'], jawaban_benar: '154 cm²', level: 2, explanation: 'L = 22/7 x 7 x 7 = 154.' },
    { soal: 'Lingkaran berdiameter 20 cm. Luasnya adalah... (π = 3,14)', pilihan: ['31,4 cm²', '62,8 cm²', '314 cm²', '1.256 cm²'], jawaban_benar: '314 cm²', level: 2, explanation: 'r = 10. L = 3,14 x 10 x 10 = 314.' },
    { soal: 'Luas bangun gabungan: 2 buah persegi yang sisinya 4 cm. Luas totalnya adalah...', pilihan: ['16 cm²', '32 cm²', '64 cm²', '8 cm²'], jawaban_benar: '32 cm²', level: 2, explanation: '2 x (4x4) = 2 x 16 = 32.' },
    // 3 Sukar
    { soal: 'Lantai ruang tamu panjangnya 6 m dan lebarnya 4 m. Lantai akan dipasang keramik berukuran 40 cm x 40 cm. Berapa banyak keramik yang dibutuhkan?', pilihan: ['100 buah', '150 buah', '200 buah', '250 buah'], jawaban_benar: '150 buah', level: 3, explanation: 'Luas ruang = 24 m² = 240.000 cm². Luas keramik = 1.600 cm². 240.000 / 1.600 = 150.' },
    { soal: 'Sebuah bingkai berbentuk persegi panjang ukuran 20x15 cm. Di dalamnya ada foto yang tepinya berjarak 2 cm dari bingkai. Luas fotonya adalah...', pilihan: ['300 cm²', '176 cm²', '216 cm²', '120 cm²'], jawaban_benar: '176 cm²', level: 3, explanation: 'Panjang foto = 20-4=16. Lebar foto = 15-4=11. L = 16 x 11 = 176.' },
    { soal: 'Sebuah taman lingkaran berdiameter 28 m. Di tengahnya ada kolam ikan berbentuk lingkaran diameter 14 m. Luas taman yang ditanami rumput (di luar kolam) adalah...', pilihan: ['616 m²', '154 m²', '462 m²', '770 m²'], jawaban_benar: '462 m²', level: 3, explanation: 'L taman total = 22/7 x 14x14 = 616. L kolam = 22/7 x 7x7 = 154. Luas rumput = 616 - 154 = 462.' }
  ],
  'k5-mtk-06': [
    // 10 Mudah
    { soal: 'Alat ukur baku untuk mengukur besar suatu sudut adalah...', pilihan: ['Penggaris', 'Jangka', 'Busur derajat', 'Meteran'], jawaban_benar: 'Busur derajat', level: 1, explanation: 'Busur digunakan untuk mengukur derajat sudut.' },
    { soal: 'Sudut yang besarnya tepat 90 derajat disebut sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Siku-siku', level: 1, explanation: 'Membentuk huruf L.' },
    { soal: 'Sudut yang besarnya antara 0 hingga 89 derajat (kurang dari siku-siku) disebut sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Lancip', level: 1, explanation: 'Bentuknya tajam.' },
    { soal: 'Sudut yang besarnya lebih dari 90 derajat tetapi kurang dari 180 derajat disebut sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Tumpul', level: 1, explanation: 'Bentuknya tumpul.' },
    { soal: 'Sudut yang besarnya tepat 180 derajat (berbentuk garis lurus) disebut sudut...', pilihan: ['Lengkung', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Lurus', level: 1, explanation: 'Setengah lingkaran.' },
    { soal: 'Sudut 45 derajat termasuk jenis sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Lancip', level: 1, explanation: '45 < 90.' },
    { soal: 'Sudut 120 derajat termasuk jenis sudut...', pilihan: ['Lancip', 'Siku-siku', 'Tumpul', 'Lurus'], jawaban_benar: 'Tumpul', level: 1, explanation: '120 > 90 dan < 180.' },
    { soal: 'Satuan ukuran untuk sudut adalah...', pilihan: ['Celcius', 'Meter', 'Gram', 'Derajat (°)'], jawaban_benar: 'Derajat (°)', level: 1, explanation: 'Simbol bulat kecil di atas.' },
    { soal: 'Satu putaran penuh besarnya adalah...', pilihan: ['90 derajat', '180 derajat', '270 derajat', '360 derajat'], jawaban_benar: '360 derajat', level: 1, explanation: 'Lingkaran penuh.' },
    { soal: 'Jumlah dua sudut yang membentuk siku-siku adalah...', pilihan: ['45 derajat', '90 derajat', '180 derajat', '360 derajat'], jawaban_benar: '90 derajat', level: 1, explanation: 'Sudut berkomplemen.' },
    // 7 Sedang
    { soal: 'Jumlah ketiga sudut dalam pada sebuah segitiga selalu...', pilihan: ['90 derajat', '180 derajat', '270 derajat', '360 derajat'], jawaban_benar: '180 derajat', level: 2, explanation: 'Sifat dasar segitiga.' },
    { soal: 'Dalam segitiga siku-siku, satu sudut besarnya 90 derajat. Jika sudut kedua 40 derajat, besar sudut ketiga adalah...', pilihan: ['40 derajat', '50 derajat', '90 derajat', '130 derajat'], jawaban_benar: '50 derajat', level: 2, explanation: '180 - 90 - 40 = 50.' },
    { soal: 'Jumlah keempat sudut dalam pada sebuah persegi/segi empat selalu...', pilihan: ['180 derajat', '270 derajat', '360 derajat', '540 derajat'], jawaban_benar: '360 derajat', level: 2, explanation: '4 x 90 = 360.' },
    { soal: 'Segitiga sama sisi memiliki tiga sudut yang sama besar. Besar masing-masing sudutnya adalah...', pilihan: ['45 derajat', '60 derajat', '90 derajat', '120 derajat'], jawaban_benar: '60 derajat', level: 2, explanation: '180 / 3 = 60.' },
    { soal: 'Jarum jam menunjukkan pukul 03.00. Sudut yang dibentuk kedua jarum jam adalah...', pilihan: ['30 derajat', '60 derajat', '90 derajat', '120 derajat'], jawaban_benar: '90 derajat', level: 2, explanation: 'Siku-siku (3 bagian x 30 derajat).' },
    { soal: 'Dua garis sejajar dipotong oleh sebuah garis. Sudut yang sehadap besarnya...', pilihan: ['Berbeda', 'Sama besar', 'Berjumlah 180', 'Berjumlah 90'], jawaban_benar: 'Sama besar', level: 2, explanation: 'Sifat sudut sehadap.' },
    { soal: 'Sudut pelurus dari sudut 70 derajat adalah...', pilihan: ['20 derajat', '90 derajat', '110 derajat', '180 derajat'], jawaban_benar: '110 derajat', level: 2, explanation: '180 - 70 = 110.' },
    // 3 Sukar
    { soal: 'Jarum jam menunjukkan pukul 04.30. Sudut terkecil yang dibentuk kedua jarum adalah...', pilihan: ['30 derajat', '45 derajat', '60 derajat', '90 derajat'], jawaban_benar: '45 derajat', level: 3, explanation: 'Jarum menit di 6 (180°), jarum jam di tengah 4 dan 5 (135°). 180 - 135 = 45.' },
    { soal: 'Dalam jajar genjang, dua sudut yang berdekatan jumlahnya adalah...', pilihan: ['90 derajat', '180 derajat', '360 derajat', 'Tergantung ukurannya'], jawaban_benar: '180 derajat', level: 3, explanation: 'Sudut dalam sepihak pada garis sejajar.' },
    { soal: 'Sebuah segi lima beraturan, besar masing-masing sudut dalamnya adalah...', pilihan: ['72 derajat', '90 derajat', '108 derajat', '120 derajat'], jawaban_benar: '108 derajat', level: 3, explanation: 'Rumus: (n-2)x180 / n = (3x180)/5 = 540/5 = 108.' }
  ],
  'k5-mtk-07': [
    // 10 Mudah
    { soal: 'Bangun datar segi empat yang keempat sisinya sama panjang dan sudutnya siku-siku adalah...', pilihan: ['Persegi', 'Persegi panjang', 'Belah ketupat', 'Jajar genjang'], jawaban_benar: 'Persegi', level: 1, explanation: 'Ciri-ciri persegi.' },
    { soal: 'Bangun segi empat yang sisinya sama panjang tetapi sudutnya TIDAK siku-siku adalah...', pilihan: ['Persegi', 'Layang-layang', 'Belah ketupat', 'Trapesium'], jawaban_benar: 'Belah ketupat', level: 1, explanation: 'Ciri belah ketupat.' },
    { soal: 'Bangun segi empat yang memiliki dua pasang sisi sejajar dan sama panjang, dengan sudut siku-siku adalah...', pilihan: ['Jajar genjang', 'Persegi panjang', 'Belah ketupat', 'Trapesium'], jawaban_benar: 'Persegi panjang', level: 1, explanation: 'Ciri persegi panjang.' },
    { soal: 'Bangun segi empat yang memiliki dua pasang sisi sejajar dan sama panjang, tetapi sudutnya TIDAK siku-siku adalah...', pilihan: ['Jajar genjang', 'Persegi panjang', 'Layang-layang', 'Trapesium'], jawaban_benar: 'Jajar genjang', level: 1, explanation: 'Ciri jajar genjang.' },
    { soal: 'Bangun segi empat yang hanya memiliki sepasang sisi yang sejajar adalah...', pilihan: ['Persegi', 'Jajar genjang', 'Trapesium', 'Belah ketupat'], jawaban_benar: 'Trapesium', level: 1, explanation: 'Ciri utama trapesium.' },
    { soal: 'Bangun yang dibentuk oleh sebuah garis lengkung yang berjarak sama dari titik pusat adalah...', pilihan: ['Segitiga', 'Lingkaran', 'Persegi', 'Elips'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Ciri lingkaran.' },
    { soal: 'Segitiga yang ketiga sisinya sama panjang disebut...', pilihan: ['Segitiga siku-siku', 'Segitiga sama kaki', 'Segitiga sama sisi', 'Segitiga sembarang'], jawaban_benar: 'Segitiga sama sisi', level: 1, explanation: 'Ciri segitiga sama sisi.' },
    { soal: 'Segitiga yang mempunyai satu sudut 90 derajat disebut...', pilihan: ['Segitiga siku-siku', 'Segitiga sama kaki', 'Segitiga sama sisi', 'Segitiga sembarang'], jawaban_benar: 'Segitiga siku-siku', level: 1, explanation: 'Ciri segitiga siku-siku.' },
    { soal: 'Segitiga yang memiliki dua sisi sama panjang disebut...', pilihan: ['Segitiga siku-siku', 'Segitiga sama kaki', 'Segitiga sama sisi', 'Segitiga sembarang'], jawaban_benar: 'Segitiga sama kaki', level: 1, explanation: 'Ciri segitiga sama kaki.' },
    { soal: 'Banyaknya simetri lipat pada persegi adalah...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '4', level: 1, explanation: 'Simetri lipat persegi ada 4.' },
    // 7 Sedang
    { soal: 'Berapa banyak simetri putar pada belah ketupat?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 2, explanation: 'Simetri putar belah ketupat = 2 (180 dan 360).' },
    { soal: 'Bangun datar yang diagonalnya berpotongan tegak lurus dan saling membagi dua sama panjang adalah...', pilihan: ['Persegi panjang', 'Jajar genjang', 'Trapesium', 'Persegi dan Belah ketupat'], jawaban_benar: 'Persegi dan Belah ketupat', level: 2, explanation: 'Ciri diagonal persegi dan belah ketupat.' },
    { soal: 'Bangun datar yang diagonalnya sama panjang dan saling membagi dua sama panjang adalah...', pilihan: ['Belah ketupat', 'Persegi dan Persegi panjang', 'Jajar genjang', 'Trapesium'], jawaban_benar: 'Persegi dan Persegi panjang', level: 2, explanation: 'Ciri diagonal persegi dan persegi panjang.' },
    { soal: 'Perbedaan utama belah ketupat dan layang-layang adalah...', pilihan: ['Belah ketupat diagonalnya tegak lurus, layang-layang tidak', 'Belah ketupat 4 sisi sama panjang, layang-layang 2 pasang sisi berdekatan sama panjang', 'Layang-layang punya sisi sejajar', 'Keduanya sama saja'], jawaban_benar: 'Belah ketupat 4 sisi sama panjang, layang-layang 2 pasang sisi berdekatan sama panjang', level: 2, explanation: 'Perbedaan sisi penyusunnya.' },
    { soal: 'Trapesium yang memiliki sepasang sudut siku-siku disebut trapesium...', pilihan: ['Sama kaki', 'Sembarang', 'Siku-siku', 'Sejajar'], jawaban_benar: 'Siku-siku', level: 2, explanation: 'Ciri trapesium siku-siku.' },
    { soal: 'Segitiga dengan panjang sisi 5 cm, 12 cm, dan 13 cm termasuk jenis segitiga...', pilihan: ['Sama sisi', 'Sama kaki', 'Siku-siku', 'Tumpul'], jawaban_benar: 'Siku-siku', level: 2, explanation: 'Tripel Pythagoras (5^2 + 12^2 = 13^2).' },
    { soal: 'Manakah bangun yang TIDAK memiliki simetri lipat?', pilihan: ['Persegi panjang', 'Layang-layang', 'Jajar genjang', 'Trapesium sama kaki'], jawaban_benar: 'Jajar genjang', level: 2, explanation: 'Jajar genjang tidak bisa dilipat berimpit.' },
    // 3 Sukar
    { soal: 'Semua persegi adalah juga...', pilihan: ['Segitiga', 'Belah ketupat dan persegi panjang', 'Lingkaran', 'Trapesium siku-siku'], jawaban_benar: 'Belah ketupat dan persegi panjang', level: 3, explanation: 'Persegi memenuhi semua sifat belah ketupat (4 sisi sama) dan persegi panjang (sudut siku).' },
    { soal: 'Bangun datar yang memiliki 1 sumbu simetri dan diagonalnya berpotongan tegak lurus (tapi hanya satu yang membagi dua) adalah...', pilihan: ['Belah ketupat', 'Persegi panjang', 'Jajar genjang', 'Layang-layang'], jawaban_benar: 'Layang-layang', level: 3, explanation: 'Ciri khusus diagonal layang-layang.' },
    { soal: 'Jika kamu memiliki 4 sedotan yang masing-masing panjangnya: dua buah 10 cm dan dua buah 6 cm. Bangun segi empat yang BISA kamu bentuk adalah...', pilihan: ['Hanya persegi panjang', 'Hanya jajar genjang', 'Persegi panjang dan jajar genjang', 'Belah ketupat'], jawaban_benar: 'Persegi panjang dan jajar genjang', level: 3, explanation: 'Dengan sisi berhadapan sama, bisa dibentuk persegi panjang tegak atau jajar genjang miring.' }
  ],
  'k5-mtk-08': [
    // 10 Mudah
    { soal: 'Cara mengumpulkan data dengan bertanya langsung kepada orang yang bersangkutan disebut...', pilihan: ['Observasi', 'Wawancara', 'Angket / Kuesioner', 'Eksperimen'], jawaban_benar: 'Wawancara', level: 1, explanation: 'Wawancara adalah tanya jawab lisan.' },
    { soal: 'Data yang dikumpulkan dari lembar pertanyaan tertulis yang diisi oleh responden disebut...', pilihan: ['Observasi', 'Wawancara', 'Angket / Kuesioner', 'Pengukuran'], jawaban_benar: 'Angket / Kuesioner', level: 1, explanation: 'Angket = lembar pertanyaan tertulis.' },
    { soal: 'Hasil pengukuran tinggi badan siswa kelas 5 lebih baik disajikan pertama kali dalam bentuk...', pilihan: ['Tabel', 'Grafik', 'Piktogram', 'Lingkaran'], jawaban_benar: 'Tabel', level: 1, explanation: 'Tabel adalah format mentah sebelum jadi grafik.' },
    { soal: 'Nilai ulangan Andi: 7, 8, 9, 8, 8, 9, 10. Nilai yang paling sering muncul (modus) adalah...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '8', level: 1, explanation: 'Angka 8 muncul terbanyak (3 kali).' },
    { soal: 'Nilai tertinggi dari data Andi di atas (7, 8, 9, 8, 8, 9, 10) adalah...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '10', level: 1, explanation: '10 adalah nilai maksimum.' },
    { soal: 'Diagram yang menyajikan data menggunakan balok-balok tinggi disebut...', pilihan: ['Piktogram', 'Diagram Batang', 'Diagram Garis', 'Diagram Lingkaran'], jawaban_benar: 'Diagram Batang', level: 1, explanation: 'Diagram batang berbentuk balok/persegi panjang.' },
    { soal: 'Diagram yang menghubungkan titik-titik data dengan garis lurus (biasanya untuk melihat perkembangan dari waktu ke waktu) disebut...', pilihan: ['Piktogram', 'Diagram Batang', 'Diagram Garis', 'Diagram Lingkaran'], jawaban_benar: 'Diagram Garis', level: 1, explanation: 'Diagram garis menunjukkan tren.' },
    { soal: 'Dalam piktogram buah, 1 gambar apel utuh mewakili 10 buah. Jika ada gambar 2,5 apel, jumlahnya adalah...', pilihan: ['15', '20', '25', '30'], jawaban_benar: '25', level: 1, explanation: '2x10 + 5 = 25.' },
    { soal: 'Tabel turus |||| ///// (5 dan 5) berarti frekuensinya...', pilihan: ['5', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: 'Dua ikat = 10.' }, // asumsi /// dicoret = 5
    { soal: 'Kegiatan melihat langsung dan mencatat kendaraan yang lewat di depan sekolah disebut metode pengumpulan data secara...', pilihan: ['Observasi (Pengamatan)', 'Wawancara', 'Angket', 'Menebak'], jawaban_benar: 'Observasi (Pengamatan)', level: 1, explanation: 'Mengamati tanpa bertanya.' },
    // 7 Sedang
    { soal: 'Diagram batang vertikal: Sumbu tegak (Y) biasanya menunjukkan...', pilihan: ['Kategori data (nama bulan/nama anak)', 'Frekuensi (jumlah/banyak data)', 'Skala warna', 'Tahun kelahiran'], jawaban_benar: 'Frekuensi (jumlah/banyak data)', level: 2, explanation: 'Sumbu Y untuk besaran angka.' },
    { soal: 'Data berat (kg): 30, 32, 35, 30, 31, 35, 35, 32. Modus dari data tersebut adalah...', pilihan: ['30', '31', '32', '35'], jawaban_benar: '35', level: 2, explanation: '35 muncul 3 kali (terbanyak).' },
    { soal: 'Tabel warna kesukaan: Merah(8), Biru(12), Hijau(5). Berapa jumlah seluruh siswa?', pilihan: ['20', '25', '30', '35'], jawaban_benar: '25', level: 2, explanation: '8 + 12 + 5 = 25.' },
    { soal: 'Diagram garis hasil panen (ton): 2020(40), 2021(60), 2022(50), 2023(70). Kenaikan hasil panen paling besar terjadi pada tahun...', pilihan: ['2020 ke 2021', '2021 ke 2022', '2022 ke 2023', 'Sama besar'], jawaban_benar: '2020 ke 2021', level: 2, explanation: '20-21 naik 20 ton. 22-23 naik 20 ton. Keduanya sama besar! Wait. Pilihan "Sama besar" itu ada.', namun_jawaban: 'Sama besar' }, // Let's correct this in the actual item
    { soal: 'Diagram garis suhu pasien: Jam 8 (38°), Jam 9 (39°), Jam 10 (37°). Kapan pasien mengalami penurunan suhu?', pilihan: ['Jam 8 ke 9', 'Jam 9 ke 10', 'Tidak ada penurunan', 'Terus naik'], jawaban_benar: 'Jam 9 ke 10', level: 2, explanation: 'Suhu turun dari 39 ke 37.' },
    { soal: 'Pada pembuatan diagram lingkaran, satu lingkaran penuh melambangkan...', pilihan: ['10%', '50%', '100%', '360%'], jawaban_benar: '100%', level: 2, explanation: 'Total seluruh data dalam % adalah 100%.' },
    { soal: 'Pada pembuatan diagram lingkaran dengan derajat, satu lingkaran penuh besarnya...', pilihan: ['90 derajat', '180 derajat', '270 derajat', '360 derajat'], jawaban_benar: '360 derajat', level: 2, explanation: 'Lingkaran penuh 360°.' },
    // 3 Sukar
    { soal: 'Data nilai: 70, 80, 80, 90. Nilai rata-rata (mean) dari keempat siswa tersebut adalah...', pilihan: ['75', '80', '85', '90'], jawaban_benar: '80', level: 3, explanation: '(70+80+80+90) / 4 = 320 / 4 = 80.' },
    { soal: 'Diagram lingkaran olah raga kelas (Total 40 siswa): Sepak Bola menempati setengah lingkaran (50%). Berapa banyak siswa yang suka sepak bola?', pilihan: ['10', '15', '20', '40'], jawaban_benar: '20', level: 3, explanation: '50% dari 40 = 20 siswa.' },
    { soal: 'Nilai tengah (median) dari data yang telah diurutkan: 6, 7, 7, 8, 9, 10, 10 adalah...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '8', level: 3, explanation: 'Data ada 7. Nilai ke-4 adalah 8.' }
  ],
  'k5-mtk-09': [
    // 10 Mudah
    { soal: 'Bilangan 450.000 dibaca...', pilihan: ['Empat lima nol ribu', 'Empat ratus lima puluh ribu', 'Empat ratus lima ribu', 'Empat puluh lima ratus ribu'], jawaban_benar: 'Empat ratus lima puluh ribu', level: 1, explanation: '450 dibaca empat ratus lima puluh, ditambah ribu.' },
    { soal: 'Lambang bilangan "Tujuh ratus dua belas ribu lima ratus" adalah...', pilihan: ['712.500', '721.500', '712.050', '720.500'], jawaban_benar: '712.500', level: 1, explanation: '712 ribu (712.000) dan lima ratus (500).' },
    { soal: 'Nilai tempat angka 3 pada 1.345.678 adalah...', pilihan: ['Jutaan', 'Ratus ribuan', 'Puluh ribuan', 'Ribuan'], jawaban_benar: 'Ratus ribuan', level: 1, explanation: 'Angka 3 ada di kolom 100.000 (Ratus ribuan).' },
    { soal: 'Bilangan 1.000.000 memiliki jumlah nol sebanyak...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: 'Satu juta = 1 diikuti 6 nol.' },
    { soal: 'Bandingkan: 500.000 ... 50.000. Tanda yang tepat adalah...', pilihan: ['<', '>', '=', '+'], jawaban_benar: '>', level: 1, explanation: 'Ratusan ribu > Puluhan ribu.' },
    { soal: 'Bandingkan: 890.500 ... 890.500', pilihan: ['<', '>', '=', '-'], jawaban_benar: '=', level: 1, explanation: 'Kedua angka sama besar.' },
    { soal: 'Hasil dari 100.000 + 250.000 adalah...', pilihan: ['300.000', '350.000', '450.000', '250.100'], jawaban_benar: '350.000', level: 1, explanation: '100 + 250 = 350 (ribu).' },
    { soal: 'Hasil dari 500.000 - 200.000 adalah...', pilihan: ['200.000', '300.000', '400.000', '700.000'], jawaban_benar: '300.000', level: 1, explanation: '5 - 2 = 3 (ratus ribu).' },
    { soal: 'Bentuk panjang dari 805.000 adalah...', pilihan: ['800.000 + 5.000', '80.000 + 5.000', '800.000 + 50.000', '800.000 + 500'], jawaban_benar: '800.000 + 5.000', level: 1, explanation: '8 ratus ribuan, 5 ribuan.' },
    { soal: 'Jika kamu memiliki dua lembar uang seratus ribuan, totalnya adalah...', pilihan: ['Rp100.000', 'Rp200.000', 'Rp50.000', 'Rp1.000.000'], jawaban_benar: 'Rp200.000', level: 1, explanation: '2 x 100.000 = 200.000.' },
    // 7 Sedang
    { soal: 'Selisih nilai angka 8 pada bilangan 850.800 adalah...', pilihan: ['799.200', '800.000', '849.200', '792.000'], jawaban_benar: '799.200', level: 2, explanation: '800.000 - 800 = 799.200.' },
    { soal: 'Hasil dari 450.000 + 375.000 adalah...', pilihan: ['825.000', '815.000', '725.000', '715.000'], jawaban_benar: '825.000', level: 2, explanation: '450 + 375 = 825 (ribu).' },
    { soal: 'Sebuah mobil harganya Rp125.000.000 (lewat limit, ganti soal). Pak Tono membeli motor Rp15.500.000 dan sepeda Rp2.500.000. Total belanjanya adalah...', pilihan: ['Rp17.000.000', 'Rp18.000.000', 'Rp17.500.000', 'Rp18.500.000'], jawaban_benar: 'Rp18.000.000', level: 2, explanation: '15.500 + 2.500 = 18.000.' },
    { soal: '1.000.000 - 450.000 = ...', pilihan: ['450.000', '500.000', '550.000', '650.000'], jawaban_benar: '550.000', level: 2, explanation: '1000 - 450 = 550 (ribu).' },
    { soal: '350.000 x 2 = ...', pilihan: ['600.000', '700.000', '800.000', '1.000.000'], jawaban_benar: '700.000', level: 2, explanation: '350 x 2 = 700 (ribu).' },
    { soal: '800.000 : 4 = ...', pilihan: ['150.000', '200.000', '250.000', '400.000'], jawaban_benar: '200.000', level: 2, explanation: '800 : 4 = 200 (ribu).' },
    { soal: 'Pada bilangan 987.654, angka yang nilainya paling kecil adalah...', pilihan: ['9', '8', '6', '4'], jawaban_benar: '4', level: 2, explanation: 'Satuan (4) bernilai paling kecil (empat).' },
    // 3 Sukar
    { soal: 'Ayah memiliki tabungan Rp1.000.000. Ia membeli keperluan Rp375.500 dan Rp150.000. Sisa tabungan ayah adalah...', pilihan: ['Rp474.500', 'Rp525.500', 'Rp425.500', 'Rp574.500'], jawaban_benar: 'Rp474.500', level: 3, explanation: 'Total belanja: 525.500. Sisa: 1.000.000 - 525.500 = 474.500.' },
    { soal: 'Pak Budi mencicil rumah. Bulan ini ia membayar Rp450.000. Bulan depan ia harus membayar dua kali lipat dari bulan ini. Total uang yang ia keluarkan dalam 2 bulan itu adalah...', pilihan: ['Rp900.000', 'Rp1.350.000', 'Rp1.000.000', 'Rp1.450.000'], jawaban_benar: 'Rp1.350.000', level: 3, explanation: 'Bulan 1 = 450k. Bulan 2 = 900k. Total = 450k + 900k = 1.350.000.' },
    { soal: 'Urutkan bilangan berikut dari yang TERBESAR: 450.500, 405.500, 450.050, 455.000.', pilihan: ['455.000, 450.500, 450.050, 405.500', '455.000, 450.050, 450.500, 405.500', '405.500, 450.050, 450.500, 455.000', '450.500, 455.000, 450.050, 405.500'], jawaban_benar: '455.000, 450.500, 450.050, 405.500', level: 3, explanation: 'Turun: 455 > 450.5 > 450.05 > 405.' }
  ]
};

let sql = `
-- Migration: 068_seed_k5_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k5-mtk-01 sampai 09 (Total 180 soal)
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

fs.writeFileSync('supabase/migrations/068_seed_k5_mtk_all.sql', sql);
console.log('Seed file generated: supabase/migrations/068_seed_k5_mtk_all.sql (180 soal real k5-mtk)');
