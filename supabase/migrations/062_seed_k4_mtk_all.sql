
-- Migration: 062_seed_k4_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k4-mtk-01 sampai 06 (Total 120 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k4-mtk-01-01', 'k4-mtk-01', 'choose_correct', 'Bilangan 4.567 dibaca...', '["Empat lima enam tujuh","Empat ribu lima ratus enam puluh tujuh","Empat ribu lima ratus enam tujuh","Empat ratus lima puluh enam"]'::jsonb, '"Empat ribu lima ratus enam puluh tujuh"'::jsonb, 1, 10, '4 (ribuan), 5 (ratusan), 6 (puluhan), 7 (satuan).'
),
(
  'k4-mtk-01-02', 'k4-mtk-01', 'choose_correct', 'Lambang bilangan dari "Delapan ribu dua ratus lima" adalah...', '["8.250","8.025","8.205","8.520"]'::jsonb, '"8.205"'::jsonb, 1, 10, '8.000 + 200 + 5 = 8.205.'
),
(
  'k4-mtk-01-03', 'k4-mtk-01', 'choose_correct', 'Pada bilangan 7.391, angka 3 menempati nilai tempat...', '["Ribuan","Ratusan","Puluhan","Satuan"]'::jsonb, '"Ratusan"'::jsonb, 1, 10, 'Digit kedua dari kiri pada bilangan 4 digit adalah ratusan.'
),
(
  'k4-mtk-01-04', 'k4-mtk-01', 'choose_correct', 'Nilai angka 9 pada bilangan 5.924 adalah...', '["9","90","900","9.000"]'::jsonb, '"900"'::jsonb, 1, 10, 'Angka 9 berada di tempat ratusan.'
),
(
  'k4-mtk-01-05', 'k4-mtk-01', 'choose_correct', 'Bentuk panjang dari 3.405 adalah...', '["3.000 + 400 + 5","3.000 + 40 + 5","3.000 + 400 + 50","300 + 40 + 5"]'::jsonb, '"3.000 + 400 + 5"'::jsonb, 1, 10, '3 ribuan, 4 ratusan, 0 puluhan, 5 satuan.'
),
(
  'k4-mtk-01-06', 'k4-mtk-01', 'choose_correct', 'Bandingkan: 5.670 ... 5.760. Tanda yang tepat adalah...', '["<",">","=","+"]'::jsonb, '"<"'::jsonb, 1, 10, 'Ratusan 6 lebih kecil dari ratusan 7.'
),
(
  'k4-mtk-01-07', 'k4-mtk-01', 'choose_correct', 'Urutkan dari yang terkecil: 4.120, 4.021, 4.210.', '["4.021, 4.120, 4.210","4.120, 4.021, 4.210","4.210, 4.120, 4.021","4.021, 4.210, 4.120"]'::jsonb, '"4.021, 4.120, 4.210"'::jsonb, 1, 10, 'Ratusan 0 < 1 < 2.'
),
(
  'k4-mtk-01-08', 'k4-mtk-01', 'choose_correct', 'Hasil dari 2.300 + 1.500 adalah...', '["3.800","3.700","4.800","2.800"]'::jsonb, '"3.800"'::jsonb, 1, 10, '23 + 15 = 38 (ribuan).'
),
(
  'k4-mtk-01-09', 'k4-mtk-01', 'choose_correct', 'Hasil dari 4.500 - 2.000 adalah...', '["2.000","2.500","3.500","6.500"]'::jsonb, '"2.500"'::jsonb, 1, 10, '45 - 20 = 25 (ribuan).'
),
(
  'k4-mtk-01-10', 'k4-mtk-01', 'choose_correct', '5.000 + 300 + 20 + 8 = ...', '["5.328","5.382","5.238","5.832"]'::jsonb, '"5.328"'::jsonb, 1, 10, 'Sesuai urutan ribuan, ratusan, puluhan, satuan.'
),
(
  'k4-mtk-01-11', 'k4-mtk-01', 'choose_correct', 'Selisih nilai angka 6 pada bilangan 6.265 adalah...', '["5.940","6.000","5.400","60"]'::jsonb, '"5.940"'::jsonb, 2, 10, 'Angka 6 pertama = 6.000. Angka 6 kedua = 60. Selisih = 6.000 - 60 = 5.940.'
),
(
  'k4-mtk-01-12', 'k4-mtk-01', 'choose_correct', 'Hasil penjumlahan 3.456 + 2.789 adalah...', '["6.245","6.235","6.145","6.345"]'::jsonb, '"6.245"'::jsonb, 2, 10, '6+9=15. 5+8+1=14. 4+7+1=12. 3+2+1=6. Jadi 6.245.'
),
(
  'k4-mtk-01-13', 'k4-mtk-01', 'choose_correct', 'Hasil pengurangan 7.000 - 3.450 adalah...', '["3.450","3.550","4.550","3.650"]'::jsonb, '"3.550"'::jsonb, 2, 10, 'Meminjam dari ribuan. 7.000 - 3.450 = 3.550.'
),
(
  'k4-mtk-01-14', 'k4-mtk-01', 'choose_correct', 'Sebuah pabrik memproduksi 4.250 pasang sepatu pada bulan pertama dan 3.875 pasang pada bulan kedua. Total produksi selama dua bulan adalah...', '["8.125","8.025","7.125","8.225"]'::jsonb, '"8.125"'::jsonb, 2, 10, '4.250 + 3.875 = 8.125.'
),
(
  'k4-mtk-01-15', 'k4-mtk-01', 'choose_correct', 'Aku bilangan 4 angka. Angka ribuanku adalah hasil dari 2 x 4. Angka ratusanku kurang 3 dari angka ribuanku. Angka puluhanku 0, dan satuanku 5. Berapakah aku?', '["8.505","8.305","8.205","6.305"]'::jsonb, '"8.505"'::jsonb, 2, 10, 'Ribuan = 8. Ratusan = 8 - 3 = 5. Puluhan = 0. Satuan = 5.'
),
(
  'k4-mtk-01-16', 'k4-mtk-01', 'choose_correct', 'Berapakah 2.500 dikalikan 3?', '["6.500","7.000","7.500","8.500"]'::jsonb, '"7.500"'::jsonb, 2, 10, '25 x 3 = 75.'
),
(
  'k4-mtk-01-17', 'k4-mtk-01', 'choose_correct', 'Berapakah 8.400 dibagi 4?', '["2.100","2.010","2.200","2.400"]'::jsonb, '"2.100"'::jsonb, 2, 10, '84 : 4 = 21.'
),
(
  'k4-mtk-01-18', 'k4-mtk-01', 'choose_correct', 'Pak Budi memiliki uang Rp10.000,00. Ia membeli buku seharga Rp3.500,00 dan pensil Rp1.750,00. Sisa uang Pak Budi adalah...', '["Rp4.500,00","Rp4.750,00","Rp5.250,00","Rp5.750,00"]'::jsonb, '"Rp4.750,00"'::jsonb, 3, 10, 'Total belanja: 3.500 + 1.750 = 5.250. Sisa: 10.000 - 5.250 = 4.750.'
),
(
  'k4-mtk-01-19', 'k4-mtk-01', 'choose_correct', 'Dalam barisan bilangan yang meloncat tetap: 2.350, 2.500, 2.650, ..., 2.950. Bilangan yang tepat untuk mengisi titik-titik adalah...', '["2.750","2.800","2.850","2.700"]'::jsonb, '"2.800"'::jsonb, 3, 10, 'Loncatan adalah +150. 2.650 + 150 = 2.800.'
),
(
  'k4-mtk-01-20', 'k4-mtk-01', 'choose_correct', 'Berapa banyak bilangan genap di antara 5.001 dan 5.010?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 3, 10, 'Bilangan genap antara 5.001 dan 5.010 adalah: 5.002, 5.004, 5.006, 5.008. Total 4 bilangan.'
),
(
  'k4-mtk-02-01', 'k4-mtk-02', 'choose_correct', 'Pecahan yang melambangkan satu bagian dari dua bagian yang sama besar adalah...', '["1/2","1/3","1/4","2/1"]'::jsonb, '"1/2"'::jsonb, 1, 10, '1 dibagi 2 ditulis 1/2.'
),
(
  'k4-mtk-02-02', 'k4-mtk-02', 'choose_correct', 'Pada pecahan 3/4, angka 3 disebut...', '["Penyebut","Pembilang","Pembagi","Hasil"]'::jsonb, '"Pembilang"'::jsonb, 1, 10, 'Angka di atas garis pada pecahan disebut pembilang.'
),
(
  'k4-mtk-02-03', 'k4-mtk-02', 'choose_correct', 'Pada pecahan 3/4, angka 4 disebut...', '["Pembilang","Penyebut","Pembagi","Hasil"]'::jsonb, '"Penyebut"'::jsonb, 1, 10, 'Angka di bawah garis pada pecahan disebut penyebut.'
),
(
  'k4-mtk-02-04', 'k4-mtk-02', 'choose_correct', 'Pecahan 1/2 dibaca...', '["Satu per dua / Setengah","Satu bagi dua","Dua per satu","Satu kurang dua"]'::jsonb, '"Satu per dua / Setengah"'::jsonb, 1, 10, '1/2 bisa dibaca satu per dua atau setengah.'
),
(
  'k4-mtk-02-05', 'k4-mtk-02', 'choose_correct', 'Bandingkan: 1/2 ... 1/4', '["<",">","=","+"]'::jsonb, '">"'::jsonb, 1, 10, 'Setengah kue lebih besar daripada seperempat kue.'
),
(
  'k4-mtk-02-06', 'k4-mtk-02', 'choose_correct', 'Bandingkan: 2/4 ... 1/2', '["<",">","=","+"]'::jsonb, '"="'::jsonb, 1, 10, '2/4 senilai dengan 1/2.'
),
(
  'k4-mtk-02-07', 'k4-mtk-02', 'choose_correct', 'Hasil dari 1/4 + 2/4 adalah...', '["3/4","3/8","2/8","1/4"]'::jsonb, '"3/4"'::jsonb, 1, 10, 'Jika penyebut sudah sama, pembilang tinggal ditambahkan: 1+2 = 3.'
),
(
  'k4-mtk-02-08', 'k4-mtk-02', 'choose_correct', 'Hasil dari 4/5 - 1/5 adalah...', '["5/5","3/10","3/5","1/5"]'::jsonb, '"3/5"'::jsonb, 1, 10, '4 - 1 = 3, penyebut tetap 5.'
),
(
  'k4-mtk-02-09', 'k4-mtk-02', 'choose_correct', 'Pecahan yang senilai dengan 1/3 adalah...', '["2/6","3/6","2/3","4/9"]'::jsonb, '"2/6"'::jsonb, 1, 10, '1/3 dikalikan 2/2 menjadi 2/6.'
),
(
  'k4-mtk-02-10', 'k4-mtk-02', 'choose_correct', 'Satu buah apel dipotong menjadi 8 bagian sama besar. Adik memakan 3 bagian. Pecahan yang menunjukkan apel yang dimakan adik adalah...', '["3/8","8/3","5/8","1/8"]'::jsonb, '"3/8"'::jsonb, 1, 10, '3 bagian dari total 8 bagian.'
),
(
  'k4-mtk-02-11', 'k4-mtk-02', 'choose_correct', 'Pecahan paling sederhana dari 4/8 adalah...', '["1/4","1/2","2/4","3/4"]'::jsonb, '"1/2"'::jsonb, 2, 10, 'Dibagi 4 atas dan bawah: 4:4=1, 8:4=2. Jadi 1/2.'
),
(
  'k4-mtk-02-12', 'k4-mtk-02', 'choose_correct', 'Bandingkan: 2/3 ... 3/4. Tanda yang tepat adalah...', '["<",">","=","+"]'::jsonb, '"<"'::jsonb, 2, 10, 'Samakan penyebut (12). 2/3 = 8/12. 3/4 = 9/12. 8/12 < 9/12.'
),
(
  'k4-mtk-02-13', 'k4-mtk-02', 'choose_correct', 'Ibu memiliki 3/4 kg terigu, kemudian dipakai untuk menggoreng tempe sebanyak 1/4 kg. Sisa terigu ibu adalah...', '["1/2 kg","2/8 kg","4/4 kg","1/4 kg"]'::jsonb, '"1/2 kg"'::jsonb, 2, 10, '3/4 - 1/4 = 2/4. 2/4 disederhanakan menjadi 1/2.'
),
(
  'k4-mtk-02-14', 'k4-mtk-02', 'choose_correct', 'Hasil penjumlahan 1/2 + 1/4 adalah...', '["2/6","3/4","2/4","1/4"]'::jsonb, '"3/4"'::jsonb, 2, 10, 'Samakan penyebut: 1/2 = 2/4. 2/4 + 1/4 = 3/4.'
),
(
  'k4-mtk-02-15', 'k4-mtk-02', 'choose_correct', 'Ayah membeli pizza. Andi makan 2/8 bagian, Dina makan 3/8 bagian. Berapa bagian pizza yang tersisa?', '["3/8","5/8","1/8","4/8"]'::jsonb, '"3/8"'::jsonb, 2, 10, 'Total dimakan = 5/8. Sisa = 8/8 - 5/8 = 3/8.'
),
(
  'k4-mtk-02-16', 'k4-mtk-02', 'choose_correct', 'Pecahan campuran dari 7/3 adalah...', '["2 1/3","1 4/3","2 2/3","3 1/3"]'::jsonb, '"2 1/3"'::jsonb, 2, 10, '7 dibagi 3 dapat 2, sisa 1. Jadi 2 1/3.'
),
(
  'k4-mtk-02-17', 'k4-mtk-02', 'choose_correct', 'Bentuk pecahan biasa dari 1 2/5 adalah...', '["7/5","3/5","8/5","12/5"]'::jsonb, '"7/5"'::jsonb, 2, 10, '(1 x 5) + 2 = 7. Jadi 7/5.'
),
(
  'k4-mtk-02-18', 'k4-mtk-02', 'choose_correct', 'Berapakah hasil dari 1 - 2/5 + 1/5 ?', '["4/5","2/5","3/5","5/5"]'::jsonb, '"4/5"'::jsonb, 3, 10, '1 = 5/5. 5/5 - 2/5 = 3/5. 3/5 + 1/5 = 4/5.'
),
(
  'k4-mtk-02-19', 'k4-mtk-02', 'choose_correct', 'Andi memiliki kelereng sebanyak 24 butir. 1/3 dari kelerengnya berwarna merah, 1/4 berwarna biru, sisanya hijau. Berapa banyak kelereng hijau?', '["10 butir","8 butir","6 butir","12 butir"]'::jsonb, '"10 butir"'::jsonb, 3, 10, 'Merah = 1/3 x 24 = 8. Biru = 1/4 x 24 = 6. Hijau = 24 - 8 - 6 = 10.'
),
(
  'k4-mtk-02-20', 'k4-mtk-02', 'choose_correct', 'Urutkan pecahan berikut dari yang terkecil: 1/2, 2/5, 3/10.', '["3/10, 2/5, 1/2","2/5, 3/10, 1/2","1/2, 2/5, 3/10","3/10, 1/2, 2/5"]'::jsonb, '"3/10, 2/5, 1/2"'::jsonb, 3, 10, 'Jadikan per 10: 1/2=5/10; 2/5=4/10; 3/10=3/10. Terkecil 3/10, 4/10, 5/10.'
),
(
  'k4-mtk-03-01', 'k4-mtk-03', 'choose_correct', 'Perhatikan pola bilangan berikut: 2, 4, 6, 8, ... Bilangan selanjutnya adalah...', '["9","10","11","12"]'::jsonb, '"10"'::jsonb, 1, 10, 'Pola loncat 2 (+2).'
),
(
  'k4-mtk-03-02', 'k4-mtk-03', 'choose_correct', 'Perhatikan pola bilangan ganjil: 1, 3, 5, 7, ... Bilangan selanjutnya adalah...', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 1, 10, 'Pola loncat 2 (+2).'
),
(
  'k4-mtk-03-03', 'k4-mtk-03', 'choose_correct', 'Perhatikan pola gambar: Segitiga, Lingkaran, Persegi, Segitiga, Lingkaran, ... Gambar selanjutnya adalah...', '["Persegi","Segitiga","Lingkaran","Bintang"]'::jsonb, '"Persegi"'::jsonb, 1, 10, 'Pola berulang 3 bentuk: Segitiga, Lingkaran, Persegi.'
),
(
  'k4-mtk-03-04', 'k4-mtk-03', 'choose_correct', 'Pola susunan kelereng: 1, 3, 5, 7. Pola ini disebut pola bilangan...', '["Genap","Ganjil","Prima","Segitiga"]'::jsonb, '"Ganjil"'::jsonb, 1, 10, 'Terdiri dari angka ganjil.'
),
(
  'k4-mtk-03-05', 'k4-mtk-03', 'choose_correct', 'Pola bilangan mundur: 20, 18, 16, 14, ... Angka berikutnya...', '["13","12","11","10"]'::jsonb, '"12"'::jsonb, 1, 10, 'Pola dikurangi 2 (-2).'
),
(
  'k4-mtk-03-06', 'k4-mtk-03', 'choose_correct', 'Pola kelipatan 5: 5, 10, 15, ..., 25. Angka yang hilang adalah...', '["18","20","22","24"]'::jsonb, '"20"'::jsonb, 1, 10, 'Loncat 5 (+5).'
),
(
  'k4-mtk-03-07', 'k4-mtk-03', 'choose_correct', 'Perhatikan susunan huruf: A, C, E, G, ... Huruf selanjutnya adalah...', '["H","I","J","K"]'::jsonb, '"I"'::jsonb, 1, 10, 'Melewati 1 huruf (A, b, C, d, E, f, G, h, I).'
),
(
  'k4-mtk-03-08', 'k4-mtk-03', 'choose_correct', 'Lengkapi pola bilangan ini: 10, 20, 30, ..., 50.', '["35","40","45","60"]'::jsonb, '"40"'::jsonb, 1, 10, 'Pola loncat 10 (+10).'
),
(
  'k4-mtk-03-09', 'k4-mtk-03', 'choose_correct', 'Pola susunan dadu: 6, 5, 4, 3, ...', '["1","2","4","5"]'::jsonb, '"2"'::jsonb, 1, 10, 'Berkurang 1 (-1).'
),
(
  'k4-mtk-03-10', 'k4-mtk-03', 'choose_correct', 'Jika pola bilangan adalah +3, maka setelah 12 adalah...', '["14","15","16","17"]'::jsonb, '"15"'::jsonb, 1, 10, '12 + 3 = 15.'
),
(
  'k4-mtk-03-11', 'k4-mtk-03', 'choose_correct', 'Perhatikan pola bilangan segitiga: 1, 3, 6, 10, ... Bilangan selanjutnya adalah...', '["12","14","15","16"]'::jsonb, '"15"'::jsonb, 2, 10, 'Penambahannya meningkat: +2, +3, +4, +5. Jadi 10 + 5 = 15.'
),
(
  'k4-mtk-03-12', 'k4-mtk-03', 'choose_correct', 'Pola bilangan persegi: 1, 4, 9, 16, ... Bilangan selanjutnya adalah...', '["20","24","25","30"]'::jsonb, '"25"'::jsonb, 2, 10, 'Hasil kuadrat: 1x1, 2x2, 3x3, 4x4, 5x5 = 25.'
),
(
  'k4-mtk-03-13', 'k4-mtk-03', 'choose_correct', 'Lengkapi pola berikut: 2, 4, 8, 16, ...', '["20","24","32","64"]'::jsonb, '"32"'::jsonb, 2, 10, 'Pola dikali 2 (x2). 16 x 2 = 32.'
),
(
  'k4-mtk-03-14', 'k4-mtk-03', 'choose_correct', 'Pola bilangan: 100, 95, 90, 85, ..., ... Dua bilangan selanjutnya adalah...', '["80, 75","80, 70","75, 70","75, 65"]'::jsonb, '"80, 75"'::jsonb, 2, 10, 'Berkurang 5 (-5).'
),
(
  'k4-mtk-03-15', 'k4-mtk-03', 'choose_correct', 'Pola huruf: Z, X, V, T, ... Huruf selanjutnya adalah...', '["S","R","Q","P"]'::jsonb, '"R"'::jsonb, 2, 10, 'Mundur melewati 1 huruf (Z, y, X, w, V, u, T, s, R).'
),
(
  'k4-mtk-03-16', 'k4-mtk-03', 'choose_correct', 'Dalam tumpukan kaleng, baris paling bawah ada 8 kaleng, baris di atasnya 7 kaleng, lalu 6 kaleng. Jika susunan diteruskan sampai 1 kaleng, pola ini membentuk pola bilangan...', '["Turun konstan","Naik","Persegi","Prima"]'::jsonb, '"Turun konstan"'::jsonb, 2, 10, 'Pola menurun -1 (8,7,6,5,4,3,2,1).'
),
(
  'k4-mtk-03-17', 'k4-mtk-03', 'choose_correct', 'Lengkapi pola bilangan ini: 3, 6, 12, 24, ...', '["30","36","48","60"]'::jsonb, '"48"'::jsonb, 2, 10, 'Pola dikali 2. 24 x 2 = 48.'
),
(
  'k4-mtk-03-18', 'k4-mtk-03', 'choose_correct', 'Perhatikan pola ini: 1, 1, 2, 3, 5, 8, 13, ... Bilangan selanjutnya adalah...', '["18","20","21","24"]'::jsonb, '"21"'::jsonb, 3, 10, 'Pola Fibonacci (penjumlahan 2 angka sebelumnya). 8 + 13 = 21.'
),
(
  'k4-mtk-03-19', 'k4-mtk-03', 'choose_correct', 'Terdapat pola titik-titik membentuk persegi panjang: 2, 6, 12, 20, ... Berapa titik pada susunan berikutnya?', '["28","30","32","36"]'::jsonb, '"30"'::jsonb, 3, 10, 'Pola hasil perkalian berurut: 1x2, 2x3, 3x4, 4x5, 5x6 = 30.'
),
(
  'k4-mtk-03-20', 'k4-mtk-03', 'choose_correct', 'Lengkapi pola huruf dan angka berikut: A1, C4, E9, G16, ...', '["I20","I25","H25","J25"]'::jsonb, '"I25"'::jsonb, 3, 10, 'Huruf: A, C, E, G, I (+2). Angka: 1, 4, 9, 16, 25 (Pola persegi).'
),
(
  'k4-mtk-04-01', 'k4-mtk-04', 'choose_correct', 'Besaran daerah di dalam sebuah bangun datar disebut...', '["Keliling","Luas","Volume","Panjang"]'::jsonb, '"Luas"'::jsonb, 1, 10, 'Luas adalah ukuran permukaan bidang datar.'
),
(
  'k4-mtk-04-02', 'k4-mtk-04', 'choose_correct', 'Ukuran ruang yang bisa diisi ke dalam bangun ruang (benda 3 dimensi) disebut...', '["Keliling","Luas","Volume","Tinggi"]'::jsonb, '"Volume"'::jsonb, 1, 10, 'Volume (isi) adalah kapasitas ruang (3D).'
),
(
  'k4-mtk-04-03', 'k4-mtk-04', 'choose_correct', 'Satuan baku untuk LUAS adalah...', '["cm","cm²","cm³","gram"]'::jsonb, '"cm²"'::jsonb, 1, 10, 'Luas menggunakan satuan persegi (pangkat 2).'
),
(
  'k4-mtk-04-04', 'k4-mtk-04', 'choose_correct', 'Satuan baku untuk VOLUME cairan (seperti air botol) adalah...', '["Meter","Gram","Liter","Celcius"]'::jsonb, '"Liter"'::jsonb, 1, 10, 'Volume benda cair sering diukur dalam Liter atau ml.'
),
(
  'k4-mtk-04-05', 'k4-mtk-04', 'choose_correct', 'Satuan baku untuk VOLUME bangun ruang padat (seperti balok kayu) adalah...', '["cm","cm²","cm³","kg"]'::jsonb, '"cm³"'::jsonb, 1, 10, 'Volume menggunakan satuan kubik (pangkat 3).'
),
(
  'k4-mtk-04-06', 'k4-mtk-04', 'choose_correct', 'Sebuah persegi dipenuhi oleh 9 buah persegi satuan kecil yang ukurannya 1 cm². Luas persegi tersebut adalah...', '["9 cm","9 cm²","9 cm³","3 cm"]'::jsonb, '"9 cm²"'::jsonb, 1, 10, 'Luas = jumlah persegi satuan penyusunnya.'
),
(
  'k4-mtk-04-07', 'k4-mtk-04', 'choose_correct', 'Rumus luas persegi panjang adalah...', '["Panjang + Lebar","Panjang x Lebar","2 x Panjang + 2 x Lebar","Sisi x Sisi x Sisi"]'::jsonb, '"Panjang x Lebar"'::jsonb, 1, 10, 'L = p x l.'
),
(
  'k4-mtk-04-08', 'k4-mtk-04', 'choose_correct', 'Sebuah buku memiliki panjang 20 cm dan lebar 10 cm. Luas sampul buku tersebut adalah...', '["30 cm²","200 cm²","60 cm²","200 cm"]'::jsonb, '"200 cm²"'::jsonb, 1, 10, '20 x 10 = 200 cm².'
),
(
  'k4-mtk-04-09', 'k4-mtk-04', 'choose_correct', 'Rumus luas persegi yang panjang sisinya = s adalah...', '["s + s","s x s","s x 4","s x s x s"]'::jsonb, '"s x s"'::jsonb, 1, 10, 'L = sisi x sisi.'
),
(
  'k4-mtk-04-10', 'k4-mtk-04', 'choose_correct', 'Kertas persegi memiliki sisi 5 cm. Luas kertas itu adalah...', '["10 cm²","20 cm²","25 cm²","25 cm"]'::jsonb, '"25 cm²"'::jsonb, 1, 10, '5 x 5 = 25 cm².'
),
(
  'k4-mtk-04-11', 'k4-mtk-04', 'choose_correct', 'Sebuah kotak mainan berbentuk kubus dipenuhi oleh kubus-kubus satuan. Jika di bagian alas ada 4 kubus, lebarnya 4 kubus, dan tingginya 4 lapis. Volume kotak itu adalah...', '["12 kubus satuan","16 kubus satuan","32 kubus satuan","64 kubus satuan"]'::jsonb, '"64 kubus satuan"'::jsonb, 2, 10, 'Volume kubus = s x s x s = 4 x 4 x 4 = 64.'
),
(
  'k4-mtk-04-12', 'k4-mtk-04', 'choose_correct', 'Bak mandi berbentuk balok dengan panjang 2 m, lebar 1 m, dan tinggi 1 m. Volume bak mandi tersebut adalah...', '["2 m³","3 m³","4 m³","5 m³"]'::jsonb, '"2 m³"'::jsonb, 2, 10, 'Volume balok = p x l x t = 2 x 1 x 1 = 2 m³.'
),
(
  'k4-mtk-04-13', 'k4-mtk-04', 'choose_correct', 'Rumus volume balok adalah...', '["p x l","s x s x s","p x l x t","p + l + t"]'::jsonb, '"p x l x t"'::jsonb, 2, 10, 'Panjang x Lebar x Tinggi.'
),
(
  'k4-mtk-04-14', 'k4-mtk-04', 'choose_correct', 'Luas kebun kakek berbentuk persegi adalah 36 m². Panjang sisi kebun kakek adalah...', '["5 m","6 m","8 m","9 m"]'::jsonb, '"6 m"'::jsonb, 2, 10, 'Karena 6 x 6 = 36.'
),
(
  'k4-mtk-04-15', 'k4-mtk-04', 'choose_correct', 'Lantai kamar berbentuk persegi panjang berukuran panjang 5 m dan lebar 4 m. Jika 1 m² lantai membutuhkan 10 ubin, berapa ubin yang dibutuhkan?', '["9 ubin","20 ubin","90 ubin","200 ubin"]'::jsonb, '"200 ubin"'::jsonb, 2, 10, 'Luas kamar = 5 x 4 = 20 m². Total ubin = 20 x 10 = 200.'
),
(
  'k4-mtk-04-16', 'k4-mtk-04', 'choose_correct', '1 Liter (L) setara (sama volumenya) dengan...', '["1 cm³","10 cm³","1.000 cm³ (atau 1 dm³)","1 m³"]'::jsonb, '"1.000 cm³ (atau 1 dm³)"'::jsonb, 2, 10, '1 Liter = 1 dm³ = 1.000 cm³.'
),
(
  'k4-mtk-04-17', 'k4-mtk-04', 'choose_correct', 'Sebuah botol minuman tertulis volume 500 ml. Berapa botol yang dibutuhkan agar terkumpul air 2 Liter?', '["2 botol","4 botol","5 botol","10 botol"]'::jsonb, '"4 botol"'::jsonb, 2, 10, '2 Liter = 2000 ml. 2000 / 500 = 4 botol.'
),
(
  'k4-mtk-04-18', 'k4-mtk-04', 'choose_correct', 'Sebuah kolam renang balok berukuran 10 m x 5 m x 2 m. Jika diisi air sampai penuh, berapa Liter volume air kolam tersebut? (Ingat 1 m³ = 1.000 Liter)', '["100 Liter","1.000 Liter","10.000 Liter","100.000 Liter"]'::jsonb, '"100.000 Liter"'::jsonb, 3, 10, 'Volume = 10x5x2 = 100 m³. 100 m³ = 100.000 Liter.'
),
(
  'k4-mtk-04-19', 'k4-mtk-04', 'choose_correct', 'Dua buah bangun persegi panjang, A berukuran 8cm x 5cm, B berukuran 10cm x 4cm. Manakah pernyataan yang benar?', '["Luas A lebih besar dari B","Luas A lebih kecil dari B","Luas A sama dengan B, tapi keliling B lebih panjang","Luas A sama dengan B, dan keliling mereka sama panjang"]'::jsonb, '"Luas A sama dengan B, tapi keliling B lebih panjang"'::jsonb, 3, 10, 'Luas A=40, B=40. Keliling A=26, Keliling B=28.'
),
(
  'k4-mtk-04-20', 'k4-mtk-04', 'choose_correct', 'Sebuah balok kayu volumenya 120 cm³. Jika panjang balok 6 cm dan lebarnya 5 cm, maka tinggi balok tersebut adalah...', '["4 cm","5 cm","6 cm","10 cm"]'::jsonb, '"4 cm"'::jsonb, 3, 10, 'V = p x l x t -> 120 = 6 x 5 x t -> 120 = 30 x t. t = 120 / 30 = 4 cm.'
),
(
  'k4-mtk-05-01', 'k4-mtk-05', 'choose_correct', 'Bangun datar yang memiliki 3 sisi dan 3 titik sudut adalah...', '["Persegi","Segitiga","Lingkaran","Jajar genjang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Ciri utama segitiga.'
),
(
  'k4-mtk-05-02', 'k4-mtk-05', 'choose_correct', 'Segitiga yang KETIGA sisinya SAMA PANJANG disebut segitiga...', '["Siku-siku","Sama kaki","Sama sisi","Sembarang"]'::jsonb, '"Sama sisi"'::jsonb, 1, 10, 'Ketiga sisinya sama besar/panjang.'
),
(
  'k4-mtk-05-03', 'k4-mtk-05', 'choose_correct', 'Segitiga yang hanya memiliki DUA sisi yang sama panjang disebut segitiga...', '["Siku-siku","Sama kaki","Sama sisi","Sembarang"]'::jsonb, '"Sama kaki"'::jsonb, 1, 10, 'Hanya kaki-kakinya (dua sisi) yang sama panjang.'
),
(
  'k4-mtk-05-04', 'k4-mtk-05', 'choose_correct', 'Segitiga yang salah satu sudutnya membentuk 90 derajat (membentuk huruf L tegak) disebut segitiga...', '["Siku-siku","Sama kaki","Sama sisi","Sembarang"]'::jsonb, '"Siku-siku"'::jsonb, 1, 10, 'Memiliki satu sudut tegak lurus (90°).'
),
(
  'k4-mtk-05-05', 'k4-mtk-05', 'choose_correct', 'Bangun segi empat yang memiliki 2 pasang sisi sejajar, sisi berhadapan sama panjang, dan semua sudutnya siku-siku adalah...', '["Persegi panjang","Jajar genjang","Trapesium","Belah ketupat"]'::jsonb, '"Persegi panjang"'::jsonb, 1, 10, 'Definisi persegi panjang.'
),
(
  'k4-mtk-05-06', 'k4-mtk-05', 'choose_correct', 'Jajar genjang adalah bangun datar segi empat yang bentuknya mirip dengan persegi panjang, TETAPI...', '["Tidak punya 4 sisi","Ditekan hingga miring sehingga sudutnya tidak lagi siku-siku (90 derajat)","Berbentuk bulat","Hanya punya 3 sisi"]'::jsonb, '"Ditekan hingga miring sehingga sudutnya tidak lagi siku-siku (90 derajat)"'::jsonb, 1, 10, 'Jajar genjang adalah "persegi panjang miring" dengan sudut lancip dan tumpul.'
),
(
  'k4-mtk-05-07', 'k4-mtk-05', 'choose_correct', 'Bangun segi empat yang hanya memiliki sepasang sisi yang sejajar (atas dan bawah sejajar, tapi kiri kanan tidak) adalah...', '["Persegi","Trapesium","Belah ketupat","Jajar genjang"]'::jsonb, '"Trapesium"'::jsonb, 1, 10, 'Ciri khas trapesium.'
),
(
  'k4-mtk-05-08', 'k4-mtk-05', 'choose_correct', 'Garis maya yang dapat membagi bangun datar menjadi dua bagian yang sama persis bentuk dan ukurannya (bisa dilipat pas) disebut...', '["Garis diagonal","Sumbu simetri","Keliling","Luas"]'::jsonb, '"Sumbu simetri"'::jsonb, 1, 10, 'Simetri lipat mengandalkan sumbu simetri.'
),
(
  'k4-mtk-05-09', 'k4-mtk-05', 'choose_correct', 'Berapa banyak sumbu simetri lipat yang dimiliki bangun PERSEGI (Kotak)?', '["1","2","3","4"]'::jsonb, '"4"'::jsonb, 1, 10, 'Vertikal, horizontal, dan dua diagonal (total 4).'
),
(
  'k4-mtk-05-10', 'k4-mtk-05', 'choose_correct', 'Berapa banyak sumbu simetri lipat yang dimiliki PERSEGI PANJANG?', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Hanya vertikal dan horizontal (diagonalnya tidak bisa dilipat pas berimpit).'
),
(
  'k4-mtk-05-11', 'k4-mtk-05', 'choose_correct', 'Belah ketupat memiliki kesamaan dengan persegi, yaitu...', '["Semua sudutnya siku-siku","Keempat sisinya sama panjang","Punya 4 sumbu simetri","Tidak punya sudut tumpul"]'::jsonb, '"Keempat sisinya sama panjang"'::jsonb, 2, 10, 'Perbedaan mereka hanya di besar sudut.'
),
(
  'k4-mtk-05-12', 'k4-mtk-05', 'choose_correct', 'Layang-layang adalah bangun segi empat yang memiliki...', '["4 sisi sama panjang","2 pasang sisi yang sama panjang dan berdekatan","Sisi sejajar","4 sudut siku-siku"]'::jsonb, '"2 pasang sisi yang sama panjang dan berdekatan"'::jsonb, 2, 10, 'Ciri layang-layang (sisi atas pendek, sisi bawah panjang).'
),
(
  'k4-mtk-05-13', 'k4-mtk-05', 'choose_correct', 'Berapa banyak simetri lipat pada LINGKARAN?', '["0","1","4","Tak terhingga (sangat banyak)"]'::jsonb, '"Tak terhingga (sangat banyak)"'::jsonb, 2, 10, 'Lingkaran bisa dilipat dari sudut/titik pinggir mana pun asalkan lewat titik pusat.'
),
(
  'k4-mtk-05-14', 'k4-mtk-05', 'choose_correct', 'Berapa simetri putar yang dimiliki persegi panjang?', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 2, 10, 'Diputar 180° dan 360° akan kembali menempati bingkainya.'
),
(
  'k4-mtk-05-15', 'k4-mtk-05', 'choose_correct', 'Trapesium sama kaki memiliki ... simetri lipat.', '["0","1","2","4"]'::jsonb, '"1"'::jsonb, 2, 10, 'Hanya bisa dilipat satu kali tepat di tengah (vertikal).'
),
(
  'k4-mtk-05-16', 'k4-mtk-05', 'choose_correct', 'Segitiga sembarang memiliki berapa simetri lipat?', '["0","1","2","3"]'::jsonb, '"0"'::jsonb, 2, 10, 'Sisinya tidak beraturan sehingga tidak bisa dilipat pas.'
),
(
  'k4-mtk-05-17', 'k4-mtk-05', 'choose_correct', 'Jajar genjang memiliki berapa simetri lipat?', '["0","1","2","4"]'::jsonb, '"0"'::jsonb, 2, 10, 'Jajar genjang tidak bisa dilipat saling menutupi, hanya punya simetri putar 2.'
),
(
  'k4-mtk-05-18', 'k4-mtk-05', 'choose_correct', 'Jumlah semua sudut bagian dalam pada sebuah segitiga (apa pun jenisnya) selalu...', '["90 derajat","180 derajat","270 derajat","360 derajat"]'::jsonb, '"180 derajat"'::jsonb, 3, 10, 'Hukum dasar geometri segitiga.'
),
(
  'k4-mtk-05-19', 'k4-mtk-05', 'choose_correct', 'Jumlah semua sudut bagian dalam pada sebuah segi empat (persegi, jajar genjang, trapesium) selalu...', '["180 derajat","270 derajat","360 derajat","720 derajat"]'::jsonb, '"360 derajat"'::jsonb, 3, 10, 'Segi empat sama dengan dua buah segitiga (180 x 2 = 360).'
),
(
  'k4-mtk-05-20', 'k4-mtk-05', 'choose_correct', 'Sebuah segitiga sama kaki memiliki satu sudut puncak sebesar 80 derajat. Berapakah besar salah satu sudut di bagian kakinya?', '["40 derajat","50 derajat","80 derajat","100 derajat"]'::jsonb, '"50 derajat"'::jsonb, 3, 10, 'Total 180. 180 - 80 = 100. Sudut kaki sama besar = 100 / 2 = 50 derajat.'
),
(
  'k4-mtk-06-01', 'k4-mtk-06', 'choose_correct', 'Diagram yang menyajikan data menggunakan SIMBOL GAMBAR (seperti gambar orang, apel, buku) disebut...', '["Diagram batang","Diagram garis","Piktogram (Diagram Gambar)","Diagram lingkaran"]'::jsonb, '"Piktogram (Diagram Gambar)"'::jsonb, 1, 10, 'Piktogram menggunakan ikon/gambar untuk mewakili jumlah data.'
),
(
  'k4-mtk-06-02', 'k4-mtk-06', 'choose_correct', 'Diagram yang menggunakan kotak persegi panjang/balok vertikal atau horizontal untuk menunjukkan jumlah data disebut...', '["Piktogram","Diagram Batang","Tabel","Diagram Lingkaran"]'::jsonb, '"Diagram Batang"'::jsonb, 1, 10, 'Diagram batang berbentuk balok-balok.'
),
(
  'k4-mtk-06-03', 'k4-mtk-06', 'choose_correct', 'Pada diagram batang vertikal (berdiri), sumbu mendatar (bawah) biasanya berisi keterangan...', '["Jumlah (angka)","Nama benda / kategori (jenis buah, kelas)","Tanda tangan","Tanggal pembuatan diagram"]'::jsonb, '"Nama benda / kategori (jenis buah, kelas)"'::jsonb, 1, 10, 'Sumbu X (bawah) untuk kategori, sumbu Y (tegak) untuk frekuensi/jumlah.'
),
(
  'k4-mtk-06-04', 'k4-mtk-06', 'choose_correct', 'Pada diagram batang, semakin tinggi batangnya, artinya...', '["Semakin sedikit jumlah datanya","Semakin banyak jumlah datanya","Harganya makin mahal","Kualitasnya jelek"]'::jsonb, '"Semakin banyak jumlah datanya"'::jsonb, 1, 10, 'Tinggi batang proporsional dengan jumlah frekuensi.'
),
(
  'k4-mtk-06-05', 'k4-mtk-06', 'choose_correct', 'Dalam piktogram Peminjaman Buku Perpustakaan, 1 gambar "Buku besar" mewakili 10 buku. Jika ada 3 gambar buku besar di hari Senin, berarti jumlah buku yang dipinjam adalah...', '["3 buku","13 buku","30 buku","300 buku"]'::jsonb, '"30 buku"'::jsonb, 1, 10, '3 x 10 = 30 buku.'
),
(
  'k4-mtk-06-06', 'k4-mtk-06', 'choose_correct', 'Dalam piktogram Penjualan Apel, 1 gambar "Apel penuh" = 10 buah. Sedangkan gambar "Setengah Apel" = 5 buah. Jika Pak Budi mendapat 2 gambar apel penuh dan 1 setengah apel, totalnya adalah...', '["21 buah","25 buah","30 buah","35 buah"]'::jsonb, '"25 buah"'::jsonb, 1, 10, '(2 x 10) + 5 = 25.'
),
(
  'k4-mtk-06-07', 'k4-mtk-06', 'choose_correct', 'Sebuah diagram batang menunjukkan siswa yang suka Berenang = tinggi di angka 8. Siswa suka Lari = tinggi di angka 5. Olahraga mana yang lebih banyak disukai?', '["Berenang","Lari","Sama banyak","Tidak tahu"]'::jsonb, '"Berenang"'::jsonb, 1, 10, '8 lebih besar dari 5.'
),
(
  'k4-mtk-06-08', 'k4-mtk-06', 'choose_correct', 'Manfaat utama dari penyajian data menggunakan diagram (batang/piktogram) adalah...', '["Lebih cepat rusak","Lebih mudah dibaca dan menarik secara visual untuk melihat perbandingan","Menghabiskan tinta printer","Hanya untuk anak kecil"]'::jsonb, '"Lebih mudah dibaca dan menarik secara visual untuk melihat perbandingan"'::jsonb, 1, 10, 'Visualisasi membantu otak menangkap tren perbandingan data lebih cepat.'
),
(
  'k4-mtk-06-09', 'k4-mtk-06', 'choose_correct', 'Data yang disajikan dalam diagram batang diambil dari sebuah...', '["Tebakan","Mimpi","Tabel data / hasil pengumpulan data","Buku dongeng"]'::jsonb, '"Tabel data / hasil pengumpulan data"'::jsonb, 1, 10, 'Diagram dibuat dari data faktual (tabel).'
),
(
  'k4-mtk-06-10', 'k4-mtk-06', 'choose_correct', 'Sumbu tegak (vertikal) pada diagram batang biasanya berisi...', '["Nama hari","Nama warna","Angka jumlah (frekuensi)","Gambar-gambar"]'::jsonb, '"Angka jumlah (frekuensi)"'::jsonb, 1, 10, 'Sumbu Y digunakan untuk skala angka jumlah.'
),
(
  'k4-mtk-06-11', 'k4-mtk-06', 'choose_correct', 'Pada diagram batang Hasil Panen (dalam Ton), ujung batang Jagung berada di tengah-tengah antara angka 40 dan 50 pada sumbu tegak. Berapa ton hasil panen Jagung?', '["40 Ton","45 Ton","50 Ton","90 Ton"]'::jsonb, '"45 Ton"'::jsonb, 2, 10, 'Tengah-tengah antara 40 dan 50 adalah 45.'
),
(
  'k4-mtk-06-12', 'k4-mtk-06', 'choose_correct', 'Piktogram panen Jeruk: Desa A (4 simbol Jeruk), Desa B (7 simbol Jeruk). Jika 1 simbol = 100 kg. Berapa selisih panen desa B dan A?', '["3 kg","30 kg","300 kg","1100 kg"]'::jsonb, '"300 kg"'::jsonb, 2, 10, 'Selisih simbol = 7 - 4 = 3. 3 x 100 kg = 300 kg.'
),
(
  'k4-mtk-06-13', 'k4-mtk-06', 'choose_correct', 'Tabel nilai: 70 (3 anak), 80 (5 anak), 90 (2 anak). Jika dibuat diagram batang, batang manakah yang paling TINGGI?', '["Batang nilai 70","Batang nilai 80","Batang nilai 90","Batang jumlah anak"]'::jsonb, '"Batang nilai 80"'::jsonb, 2, 10, 'Nilai 80 memiliki frekuensi terbanyak (5).'
),
(
  'k4-mtk-06-14', 'k4-mtk-06', 'choose_correct', 'Piktogram jumlah Penduduk. 1 gambar orang mewakili 1.000 penduduk. Desa Sukamaju memiliki penduduk 5.000 jiwa. Berapa gambar orang yang harus dilukis untuk desa Sukamaju?', '["1 gambar","5 gambar","10 gambar","5.000 gambar"]'::jsonb, '"5 gambar"'::jsonb, 2, 10, '5.000 / 1.000 = 5 gambar.'
),
(
  'k4-mtk-06-15', 'k4-mtk-06', 'choose_correct', 'Diagram batang Kunjungan Wisatawan. Senin(100), Selasa(150), Rabu(120), Kamis(90), Jumat(200). Hari apa kunjungan paling SEPI?', '["Senin","Rabu","Kamis","Jumat"]'::jsonb, '"Kamis"'::jsonb, 2, 10, 'Kamis memiliki batang terpendek (90).'
),
(
  'k4-mtk-06-16', 'k4-mtk-06', 'choose_correct', 'Diagram batang horizontal (mendatar) memiliki sumbu yang terbalik posisinya. Jika sumbu tegak berisi Kategori (misal: Jenis Buah), maka sumbu mendatar berisi...', '["Nama Siswa","Bulan","Angka jumlah (frekuensi)","Gambar"]'::jsonb, '"Angka jumlah (frekuensi)"'::jsonb, 2, 10, 'Pada diagram horizontal, batang memanjang ke kanan sejajar sumbu X.'
),
(
  'k4-mtk-06-17', 'k4-mtk-06', 'choose_correct', 'Dalam piktogram, sangat penting untuk mencantumkan ... di bagian bawah gambar agar pembaca tidak salah menghitung.', '["Nomor HP pembuatnya","Keterangan legenda (Nilai 1 simbol gambar mewakili berapa data)","Harga barang","Nama sekolah"]'::jsonb, '"Keterangan legenda (Nilai 1 simbol gambar mewakili berapa data)"'::jsonb, 2, 10, 'Tanpa legenda, piktogram tidak bisa dibaca nilai pastinya.'
),
(
  'k4-mtk-06-18', 'k4-mtk-06', 'choose_correct', 'Pada diagram batang Nilai Matematika Kelas 4, batang nilai 70 (5 anak), batang nilai 80 (8 anak), batang nilai 90 (12 anak), batang nilai 100 (x anak). Jika total seluruh siswa ada 30 anak, di angka berapakah ujung batang nilai 100 akan digambar?', '["3","5","10","15"]'::jsonb, '"5"'::jsonb, 3, 10, '5 + 8 + 12 = 25 anak. Nilai 100 = 30 - 25 = 5 anak. Batang di angka 5.'
),
(
  'k4-mtk-06-19', 'k4-mtk-06', 'choose_correct', 'Piktogram Hasil Tangkapan Ikan. 1 Ikan Besar = 50 kg. 1 Ikan Kecil = 25 kg. Nelayan A digambar dengan 3 Ikan Besar dan 2 Ikan Kecil. Nelayan B digambar dengan 4 Ikan Besar. Siapa yang hasil tangkapannya lebih berat?', '["Nelayan A","Nelayan B","Sama berat","Tidak tahu"]'::jsonb, '"Sama berat"'::jsonb, 3, 10, 'A = (3x50) + (2x25) = 150 + 50 = 200 kg. B = 4x50 = 200 kg.'
),
(
  'k4-mtk-06-20', 'k4-mtk-06', 'choose_correct', 'Data berat badan kelas 4 disajikan dalam diagram batang dengan skala kelipatan 5 (0, 5, 10, 15, dst) pada sumbu Y. Ujung batang kelompok berat "35 kg" terletak pada garis angka 15 (sumbu Y). Apa makna batang tersebut?', '["Ada 35 anak yang beratnya 15 kg","Berat total semua anak adalah 15 kg","Ada 15 anak yang berat badannya 35 kg","Rata-rata beratnya 50 kg"]'::jsonb, '"Ada 15 anak yang berat badannya 35 kg"'::jsonb, 3, 10, 'Sumbu X (kategori) = berat 35 kg. Sumbu Y (frekuensi) = jumlah anak 15.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
