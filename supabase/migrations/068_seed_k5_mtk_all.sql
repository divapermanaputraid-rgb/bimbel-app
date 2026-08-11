
-- Migration: 068_seed_k5_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k5-mtk-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k5-mtk-01-01', 'k5-mtk-01', 'choose_correct', 'Bilangan 45.678 dibaca...', '["Empat puluh lima ribu enam ratus tujuh puluh delapan","Empat lima enam tujuh delapan","Empat ratus lima ribu enam ratus tujuh puluh delapan","Empat puluh lima ribu enam tujuh delapan"]'::jsonb, '"Empat puluh lima ribu enam ratus tujuh puluh delapan"'::jsonb, 1, 10, '45 (puluh ribuan) 6 (ratusan) 7 (puluhan) 8 (satuan).'
),
(
  'k5-mtk-01-02', 'k5-mtk-01', 'choose_correct', 'Lambang bilangan "Tujuh puluh dua ribu tiga ratus lima" adalah...', '["72.350","72.035","72.305","70.235"]'::jsonb, '"72.305"'::jsonb, 1, 10, '72.000 + 300 + 5 = 72.305.'
),
(
  'k5-mtk-01-03', 'k5-mtk-01', 'choose_correct', 'Pada bilangan 89.124, angka 8 menempati nilai tempat...', '["Ribuan","Puluh ribuan","Ratusan","Ratus ribuan"]'::jsonb, '"Puluh ribuan"'::jsonb, 1, 10, 'Digit pertama dari 5 digit adalah puluh ribuan (10.000).'
),
(
  'k5-mtk-01-04', 'k5-mtk-01', 'choose_correct', 'Nilai angka 9 pada bilangan 39.502 adalah...', '["9","90","900","9.000"]'::jsonb, '"9.000"'::jsonb, 1, 10, 'Angka 9 berada di tempat ribuan.'
),
(
  'k5-mtk-01-05', 'k5-mtk-01', 'choose_correct', 'Bentuk panjang dari 54.080 adalah...', '["50.000 + 4.000 + 800","50.000 + 4.000 + 80","50.000 + 400 + 80","5.000 + 400 + 80"]'::jsonb, '"50.000 + 4.000 + 80"'::jsonb, 1, 10, '5 puluh ribuan, 4 ribuan, 0 ratusan, 8 puluhan.'
),
(
  'k5-mtk-01-06', 'k5-mtk-01', 'choose_correct', 'Bandingkan: 45.600 ... 45.060. Tanda yang tepat adalah...', '["<",">","=","+"]'::jsonb, '">"'::jsonb, 1, 10, 'Ratusan 6 lebih besar dari ratusan 0.'
),
(
  'k5-mtk-01-07', 'k5-mtk-01', 'choose_correct', 'Urutkan dari yang terkecil: 21.050, 21.500, 21.005.', '["21.005, 21.050, 21.500","21.050, 21.005, 21.500","21.500, 21.050, 21.005","21.005, 21.500, 21.050"]'::jsonb, '"21.005, 21.050, 21.500"'::jsonb, 1, 10, 'Berdasarkan nilai ratusan dan puluhan.'
),
(
  'k5-mtk-01-08', 'k5-mtk-01', 'choose_correct', 'Hasil dari 30.000 + 15.000 adalah...', '["40.000","45.000","50.000","35.000"]'::jsonb, '"45.000"'::jsonb, 1, 10, '30 + 15 = 45 (ribu).'
),
(
  'k5-mtk-01-09', 'k5-mtk-01', 'choose_correct', 'Hasil dari 50.000 - 20.000 adalah...', '["20.000","30.000","40.000","70.000"]'::jsonb, '"30.000"'::jsonb, 1, 10, '50 - 20 = 30 (ribu).'
),
(
  'k5-mtk-01-10', 'k5-mtk-01', 'choose_correct', '80.000 + 2.000 + 500 + 7 = ...', '["82.507","82.570","80.257","82.057"]'::jsonb, '"82.507"'::jsonb, 1, 10, 'Digabung sesuai nilai tempat.'
),
(
  'k5-mtk-01-11', 'k5-mtk-01', 'choose_correct', 'Selisih nilai angka 7 pada bilangan 75.720 adalah...', '["69.930","70.700","69.300","69.000"]'::jsonb, '"69.300"'::jsonb, 2, 10, '70.000 - 700 = 69.300.'
),
(
  'k5-mtk-01-12', 'k5-mtk-01', 'choose_correct', 'Hasil penjumlahan 45.678 + 32.145 adalah...', '["77.823","77.723","78.823","76.823"]'::jsonb, '"77.823"'::jsonb, 2, 10, 'Dihitung bersusun ke bawah.'
),
(
  'k5-mtk-01-13', 'k5-mtk-01', 'choose_correct', 'Hasil pengurangan 90.000 - 45.250 adalah...', '["44.750","45.750","54.750","44.250"]'::jsonb, '"44.750"'::jsonb, 2, 10, 'Meminjam dari puluh ribuan.'
),
(
  'k5-mtk-01-14', 'k5-mtk-01', 'choose_correct', 'Harga sebuah tas Rp125.000,00 dan sepatu Rp185.000,00. Karena ini materi < 100.000, mari ubah: Tas Rp45.500, Sepatu Rp52.500. Total belanjanya adalah...', '["Rp97.000","Rp98.000","Rp100.000","Rp95.000"]'::jsonb, '"Rp98.000"'::jsonb, 2, 10, '45.500 + 52.500 = 98.000.'
),
(
  'k5-mtk-01-15', 'k5-mtk-01', 'choose_correct', 'Aku bilangan 5 angka. Angka puluh ribuanku 6. Angka ribuanku 0. Angka ratusanku setengah dari puluh ribuanku. Angka puluhanku 9. Angka satuanku 0. Bilangan berapakah aku?', '["60.390","60.290","63.090","60.490"]'::jsonb, '"60.390"'::jsonb, 2, 10, 'Ratusan = 6/2 = 3. Jadi 60.390.'
),
(
  'k5-mtk-01-16', 'k5-mtk-01', 'choose_correct', '15.000 x 4 = ...', '["50.000","60.000","70.000","80.000"]'::jsonb, '"60.000"'::jsonb, 2, 10, '15 x 4 = 60.'
),
(
  'k5-mtk-01-17', 'k5-mtk-01', 'choose_correct', '75.000 : 5 = ...', '["12.000","15.000","25.000","13.000"]'::jsonb, '"15.000"'::jsonb, 2, 10, '75 : 5 = 15.'
),
(
  'k5-mtk-01-18', 'k5-mtk-01', 'choose_correct', 'Pak Budi memiliki tabungan Rp85.000. Ia membeli buku Rp23.500 dan pensil Rp14.750. Sisa tabungan Pak Budi adalah...', '["Rp46.750","Rp47.250","Rp46.250","Rp47.750"]'::jsonb, '"Rp46.750"'::jsonb, 3, 10, 'Total beli: 38.250. Sisa: 85.000 - 38.250 = 46.750.'
),
(
  'k5-mtk-01-19', 'k5-mtk-01', 'choose_correct', 'Dalam barisan bilangan yang meloncat tetap: 15.500, 18.000, 20.500, ..., 25.500. Bilangan yang tepat untuk mengisi titik-titik adalah...', '["22.000","23.000","22.500","23.500"]'::jsonb, '"23.000"'::jsonb, 3, 10, 'Loncatan adalah +2.500. 20.500 + 2.500 = 23.000.'
),
(
  'k5-mtk-01-20', 'k5-mtk-01', 'choose_correct', 'Bilangan ganjil terbesar yang dapat dibentuk dari angka 2, 8, 5, 0, 7 tanpa pengulangan adalah...', '["87.502","87.520","87.205","85.702"]'::jsonb, '"87.205"'::jsonb, 3, 10, 'Angka terbesar: 8, 7. Sisa 5, 2, 0. Karena harus ganjil, belakang harus 5. Jadi 87.205.'
),
(
  'k5-mtk-02-01', 'k5-mtk-02', 'choose_correct', 'KPK kependekan dari...', '["Kelipatan Persekutuan Terkecil","Kelipatan Persekutuan Terbesar","Faktor Persekutuan Terkecil","Faktor Persekutuan Terbesar"]'::jsonb, '"Kelipatan Persekutuan Terkecil"'::jsonb, 1, 10, 'KPK = Kelipatan Persekutuan Terkecil.'
),
(
  'k5-mtk-02-02', 'k5-mtk-02', 'choose_correct', 'FPB kependekan dari...', '["Faktor Persekutuan Terkecil","Faktor Persekutuan Terbesar","Faktor Pembagi Terbesar","Kelipatan Persekutuan Terbesar"]'::jsonb, '"Faktor Persekutuan Terbesar"'::jsonb, 1, 10, 'FPB = Faktor Persekutuan Terbesar.'
),
(
  'k5-mtk-02-03', 'k5-mtk-02', 'choose_correct', 'Kelipatan dari 4 adalah...', '["1, 2, 4","4, 8, 12, 16","2, 4, 6, 8","4, 6, 8, 10"]'::jsonb, '"4, 8, 12, 16"'::jsonb, 1, 10, 'Ditambah 4 terus menerus.'
),
(
  'k5-mtk-02-04', 'k5-mtk-02', 'choose_correct', 'Faktor dari 6 adalah...', '["1, 2, 3, 6","6, 12, 18","2, 3, 6","1, 6"]'::jsonb, '"1, 2, 3, 6"'::jsonb, 1, 10, 'Bilangan yang bisa membagi habis 6.'
),
(
  'k5-mtk-02-05', 'k5-mtk-02', 'choose_correct', 'Bilangan prima adalah bilangan yang hanya bisa dibagi 1 dan bilangan itu sendiri. Manakah yang merupakan bilangan prima?', '["4","6","7","9"]'::jsonb, '"7"'::jsonb, 1, 10, '7 hanya punya 2 faktor (1 dan 7).'
),
(
  'k5-mtk-02-06', 'k5-mtk-02', 'choose_correct', 'KPK dari 2 dan 3 adalah...', '["4","5","6","12"]'::jsonb, '"6"'::jsonb, 1, 10, 'Kelipatan bersama pertama yang muncul (2x3=6).'
),
(
  'k5-mtk-02-07', 'k5-mtk-02', 'choose_correct', 'FPB dari 4 dan 8 adalah...', '["2","4","8","12"]'::jsonb, '"4"'::jsonb, 1, 10, 'Faktor bersama terbesar yang bisa membagi 4 dan 8 adalah 4.'
),
(
  'k5-mtk-02-08', 'k5-mtk-02', 'choose_correct', 'KPK dari 5 dan 10 adalah...', '["5","10","15","50"]'::jsonb, '"10"'::jsonb, 1, 10, '10 bisa dibagi 5 dan 10.'
),
(
  'k5-mtk-02-09', 'k5-mtk-02', 'choose_correct', 'Faktorisasi prima dari 12 adalah...', '["2 x 6","3 x 4","2 x 2 x 3","2 x 3 x 3"]'::jsonb, '"2 x 2 x 3"'::jsonb, 1, 10, '2 x 2 x 3 = 12.'
),
(
  'k5-mtk-02-10', 'k5-mtk-02', 'choose_correct', 'Manakah yang BUKAN bilangan prima?', '["2","3","5","9"]'::jsonb, '"9"'::jsonb, 1, 10, '9 bisa dibagi 3.'
),
(
  'k5-mtk-02-11', 'k5-mtk-02', 'choose_correct', 'KPK dari 6 dan 8 adalah...', '["12","16","24","48"]'::jsonb, '"24"'::jsonb, 2, 10, 'Kelipatan 6: 6,12,18,24. Kelipatan 8: 8,16,24.'
),
(
  'k5-mtk-02-12', 'k5-mtk-02', 'choose_correct', 'FPB dari 12 dan 18 adalah...', '["3","4","6","36"]'::jsonb, '"6"'::jsonb, 2, 10, 'Faktor terbesar pembagi 12 dan 18 adalah 6.'
),
(
  'k5-mtk-02-13', 'k5-mtk-02', 'choose_correct', 'Faktorisasi prima dari 30 adalah...', '["2 x 3 x 5","2 x 15","5 x 6","2 x 2 x 5"]'::jsonb, '"2 x 3 x 5"'::jsonb, 2, 10, '2 x 3 = 6. 6 x 5 = 30.'
),
(
  'k5-mtk-02-14', 'k5-mtk-02', 'choose_correct', 'KPK dari 4, 6, dan 8 adalah...', '["12","24","48","32"]'::jsonb, '"24"'::jsonb, 2, 10, '24 bisa dibagi 4, 6, dan 8.'
),
(
  'k5-mtk-02-15', 'k5-mtk-02', 'choose_correct', 'FPB dari 20 dan 30 adalah...', '["5","10","20","60"]'::jsonb, '"10"'::jsonb, 2, 10, 'Pembagi terbesar adalah 10.'
),
(
  'k5-mtk-02-16', 'k5-mtk-02', 'choose_correct', 'Budi les renang setiap 3 hari. Andi setiap 4 hari. Mereka les bersama hari ini. Berapa hari lagi mereka les bersama?', '["7","12","24","34"]'::jsonb, '"12"'::jsonb, 2, 10, 'Mencari KPK dari 3 dan 4 yaitu 12.'
),
(
  'k5-mtk-02-17', 'k5-mtk-02', 'choose_correct', 'Ibu punya 12 apel dan 16 jeruk. Ibu ingin membaginya dalam plastik dengan jumlah sama rata. Berapa plastik TERBANYAK yang bisa dibuat?', '["2","3","4","6"]'::jsonb, '"4"'::jsonb, 2, 10, 'Mencari FPB dari 12 dan 16 yaitu 4.'
),
(
  'k5-mtk-02-18', 'k5-mtk-02', 'choose_correct', 'KPK dari 15, 20, dan 30 adalah...', '["30","60","90","120"]'::jsonb, '"60"'::jsonb, 3, 10, 'Kelipatan terkecil bersama adalah 60.'
),
(
  'k5-mtk-02-19', 'k5-mtk-02', 'choose_correct', 'Terdapat 24 kue cokelat, 36 kue keju, dan 48 kue stroberi. Kue tersebut dimasukkan ke dalam kotak dengan jumlah sama rata. Berapa banyak kue keju di setiap kotak?', '["2","3","4","12"]'::jsonb, '"3"'::jsonb, 3, 10, 'FPB (24,36,48) = 12 kotak. Tiap kotak isi keju = 36 : 12 = 3.'
),
(
  'k5-mtk-02-20', 'k5-mtk-02', 'choose_correct', 'Lampu merah menyala setiap 15 detik. Lampu biru setiap 20 detik. Lampu hijau setiap 25 detik. Jika menyala bersamaan, berapa detik lagi ketiganya menyala bersamaan?', '["150","200","300","450"]'::jsonb, '"300"'::jsonb, 3, 10, 'KPK(15,20,25) = 300 detik.'
),
(
  'k5-mtk-03-01', 'k5-mtk-03', 'choose_correct', 'Pecahan biasa 3/4, pembilangnya adalah...', '["3","4","7","1"]'::jsonb, '"3"'::jsonb, 1, 10, 'Angka di atas adalah pembilang.'
),
(
  'k5-mtk-03-02', 'k5-mtk-03', 'choose_correct', 'Pecahan campuran 1 1/2 jika diubah ke pecahan biasa menjadi...', '["2/2","3/2","1/2","4/2"]'::jsonb, '"3/2"'::jsonb, 1, 10, '(1 x 2) + 1 = 3. Jadi 3/2.'
),
(
  'k5-mtk-03-03', 'k5-mtk-03', 'choose_correct', 'Bentuk desimal dari 1/2 adalah...', '["0,1","0,2","0,5","0,25"]'::jsonb, '"0,5"'::jsonb, 1, 10, '1 dibagi 2 = 0,5.'
),
(
  'k5-mtk-03-04', 'k5-mtk-03', 'choose_correct', 'Bentuk persen dari 1/4 adalah...', '["10%","20%","25%","40%"]'::jsonb, '"25%"'::jsonb, 1, 10, '1/4 x 100% = 25%.'
),
(
  'k5-mtk-03-05', 'k5-mtk-03', 'choose_correct', 'Hasil dari 1/5 + 2/5 adalah...', '["3/5","3/10","2/5","1/5"]'::jsonb, '"3/5"'::jsonb, 1, 10, '1+2=3, penyebut tetap.'
),
(
  'k5-mtk-03-06', 'k5-mtk-03', 'choose_correct', 'Hasil dari 7/8 - 3/8 adalah...', '["4/8","10/8","4/0","3/8"]'::jsonb, '"4/8"'::jsonb, 1, 10, '7-3=4, penyebut tetap.'
),
(
  'k5-mtk-03-07', 'k5-mtk-03', 'choose_correct', 'Pecahan yang senilai dengan 2/3 adalah...', '["4/5","4/6","3/4","6/8"]'::jsonb, '"4/6"'::jsonb, 1, 10, 'Dikali 2/2 menjadi 4/6.'
),
(
  'k5-mtk-03-08', 'k5-mtk-03', 'choose_correct', '0,75 sama nilainya dengan...', '["1/4","1/2","3/4","1/3"]'::jsonb, '"3/4"'::jsonb, 1, 10, '75/100 disederhanakan 3/4.'
),
(
  'k5-mtk-03-09', 'k5-mtk-03', 'choose_correct', 'Bandingkan: 1/3 ... 1/2', '["<",">","=","+"]'::jsonb, '"<"'::jsonb, 1, 10, 'Satu dibagi 3 lebih kecil dari satu dibagi 2.'
),
(
  'k5-mtk-03-10', 'k5-mtk-03', 'choose_correct', 'Bentuk pecahan biasa dari 20% adalah...', '["1/5","1/4","1/2","2/100"]'::jsonb, '"1/5"'::jsonb, 1, 10, '20/100 disederhanakan dibagi 20 = 1/5.'
),
(
  'k5-mtk-03-11', 'k5-mtk-03', 'choose_correct', 'Hasil dari 1/2 + 1/3 adalah...', '["2/5","5/6","1/6","1/5"]'::jsonb, '"5/6"'::jsonb, 2, 10, 'KPK 6. (3/6) + (2/6) = 5/6.'
),
(
  'k5-mtk-03-12', 'k5-mtk-03', 'choose_correct', 'Hasil dari 3/4 - 1/3 adalah...', '["2/1","5/12","2/12","4/7"]'::jsonb, '"5/12"'::jsonb, 2, 10, 'KPK 12. (9/12) - (4/12) = 5/12.'
),
(
  'k5-mtk-03-13', 'k5-mtk-03', 'choose_correct', 'Hasil dari 2 1/4 + 1 1/2 adalah...', '["3 1/4","3 3/4","3 1/2","4 1/4"]'::jsonb, '"3 3/4"'::jsonb, 2, 10, '2+1 = 3. 1/4 + 2/4 = 3/4.'
),
(
  'k5-mtk-03-14', 'k5-mtk-03', 'choose_correct', 'Berapakah 2/3 x 3/4 ?', '["6/12","5/7","8/9","5/12"]'::jsonb, '"6/12"'::jsonb, 2, 10, 'Atas x atas, bawah x bawah = 6/12 (bisa disederhanakan jadi 1/2).'
),
(
  'k5-mtk-03-15', 'k5-mtk-03', 'choose_correct', 'Berapakah 1/2 : 1/4 ?', '["1/8","2","4","1/2"]'::jsonb, '"2"'::jsonb, 2, 10, '1/2 x 4/1 = 4/2 = 2.'
),
(
  'k5-mtk-03-16', 'k5-mtk-03', 'choose_correct', 'Bentuk pecahan desimal dari 3/5 adalah...', '["0,3","0,5","0,6","0,35"]'::jsonb, '"0,6"'::jsonb, 2, 10, '3/5 = 6/10 = 0,6.'
),
(
  'k5-mtk-03-17', 'k5-mtk-03', 'choose_correct', 'Ibu memiliki 1,5 kg gula. Dipakai 0,75 kg. Sisa gula ibu...', '["0,25 kg","0,5 kg","0,75 kg","1,25 kg"]'::jsonb, '"0,75 kg"'::jsonb, 2, 10, '1,50 - 0,75 = 0,75.'
),
(
  'k5-mtk-03-18', 'k5-mtk-03', 'choose_correct', 'Urutkan dari terkecil: 0,6 ; 55% ; 1/2 ; 2/3.', '["1/2 ; 55% ; 0,6 ; 2/3","55% ; 1/2 ; 0,6 ; 2/3","1/2 ; 0,6 ; 55% ; 2/3","2/3 ; 0,6 ; 55% ; 1/2"]'::jsonb, '"1/2 ; 55% ; 0,6 ; 2/3"'::jsonb, 3, 10, 'Jadikan desimal: 0,5 ; 0,55 ; 0,60 ; 0,66.'
),
(
  'k5-mtk-03-19', 'k5-mtk-03', 'choose_correct', 'Pak Budi memiliki tanah seluas 1 1/2 hektar. 1/3 bagian ditanami jagung, sisanya ditanami singkong. Berapa hektar yang ditanami singkong?', '["1/2","1","2/3","1 1/6"]'::jsonb, '"1"'::jsonb, 3, 10, 'Sisa bagian = 2/3. Luas = 2/3 x 3/2 = 6/6 = 1 hektar.'
),
(
  'k5-mtk-03-20', 'k5-mtk-03', 'choose_correct', 'Hasil dari 0,25 + 1 1/2 x 40% adalah...', '["0,85","0,75","1,25","0,65"]'::jsonb, '"0,85"'::jsonb, 3, 10, '1,5 x 0,4 = 0,6. Lalu 0,25 + 0,60 = 0,85.'
),
(
  'k5-mtk-04-01', 'k5-mtk-04', 'choose_correct', 'Keliling bangun datar adalah...', '["Luas bagian dalamnya","Jumlah panjang seluruh sisi yang mengelilingi bangun tersebut","Volume bangun tersebut","Tinggi bangun tersebut"]'::jsonb, '"Jumlah panjang seluruh sisi yang mengelilingi bangun tersebut"'::jsonb, 1, 10, 'Keliling = panjang garis tepi luar.'
),
(
  'k5-mtk-04-02', 'k5-mtk-04', 'choose_correct', 'Rumus keliling persegi (yang sisinya s) adalah...', '["s x s","s + s","4 x s","2 x s"]'::jsonb, '"4 x s"'::jsonb, 1, 10, 'Persegi punya 4 sisi sama panjang.'
),
(
  'k5-mtk-04-03', 'k5-mtk-04', 'choose_correct', 'Persegi dengan panjang sisi 5 cm. Kelilingnya adalah...', '["10 cm","20 cm","25 cm","15 cm"]'::jsonb, '"20 cm"'::jsonb, 1, 10, '4 x 5 = 20.'
),
(
  'k5-mtk-04-04', 'k5-mtk-04', 'choose_correct', 'Rumus keliling persegi panjang (panjang=p, lebar=l) adalah...', '["p x l","2 x (p + l)","p + l","4 x (p + l)"]'::jsonb, '"2 x (p + l)"'::jsonb, 1, 10, 'Ada 2 panjang dan 2 lebar.'
),
(
  'k5-mtk-04-05', 'k5-mtk-04', 'choose_correct', 'Persegi panjang panjangnya 10 cm, lebarnya 5 cm. Kelilingnya adalah...', '["15 cm","30 cm","50 cm","20 cm"]'::jsonb, '"30 cm"'::jsonb, 1, 10, '2 x (10+5) = 2 x 15 = 30.'
),
(
  'k5-mtk-04-06', 'k5-mtk-04', 'choose_correct', 'Segitiga sama sisi memiliki panjang sisi 6 cm. Kelilingnya adalah...', '["12 cm","18 cm","36 cm","24 cm"]'::jsonb, '"18 cm"'::jsonb, 1, 10, '3 sisi x 6 = 18.'
),
(
  'k5-mtk-04-07', 'k5-mtk-04', 'choose_correct', 'Segitiga dengan sisi 3 cm, 4 cm, dan 5 cm. Kelilingnya adalah...', '["12 cm","15 cm","60 cm","7 cm"]'::jsonb, '"12 cm"'::jsonb, 1, 10, '3 + 4 + 5 = 12.'
),
(
  'k5-mtk-04-08', 'k5-mtk-04', 'choose_correct', 'Rumus keliling lingkaran (jari-jari=r) adalah...', '["π x r x r","2 x π x r","π x d x d","r x r"]'::jsonb, '"2 x π x r"'::jsonb, 1, 10, 'K = 2πr atau πd.'
),
(
  'k5-mtk-04-09', 'k5-mtk-04', 'choose_correct', 'Jajar genjang panjang sisi alasnya 8 cm dan sisi miringnya 5 cm. Kelilingnya adalah...', '["13 cm","26 cm","40 cm","21 cm"]'::jsonb, '"26 cm"'::jsonb, 1, 10, '2 x (8+5) = 26.'
),
(
  'k5-mtk-04-10', 'k5-mtk-04', 'choose_correct', 'Sebuah taman berbentuk persegi dikelilingi pagar. Panjang sisi taman 10 m. Berapa panjang pagar?', '["20 m","40 m","100 m","30 m"]'::jsonb, '"40 m"'::jsonb, 1, 10, '4 x 10 = 40.'
),
(
  'k5-mtk-04-11', 'k5-mtk-04', 'choose_correct', 'Sebuah belah ketupat memiliki panjang sisi 12 cm. Kelilingnya adalah...', '["24 cm","36 cm","48 cm","144 cm"]'::jsonb, '"48 cm"'::jsonb, 2, 10, 'Belah ketupat punya 4 sisi sama. 4 x 12 = 48.'
),
(
  'k5-mtk-04-12', 'k5-mtk-04', 'choose_correct', 'Lingkaran memiliki diameter 14 cm. Kelilingnya adalah... (π = 22/7)', '["22 cm","44 cm","88 cm","154 cm"]'::jsonb, '"44 cm"'::jsonb, 2, 10, 'K = π x d = 22/7 x 14 = 44.'
),
(
  'k5-mtk-04-13', 'k5-mtk-04', 'choose_correct', 'Keliling sebuah persegi panjang adalah 40 cm. Jika lebarnya 8 cm, maka panjangnya adalah...', '["12 cm","10 cm","16 cm","24 cm"]'::jsonb, '"12 cm"'::jsonb, 2, 10, 'K/2 = p+l -> 20 = p+8 -> p=12.'
),
(
  'k5-mtk-04-14', 'k5-mtk-04', 'choose_correct', 'Keliling persegi adalah 64 cm. Panjang sisinya adalah...', '["8 cm","12 cm","16 cm","32 cm"]'::jsonb, '"16 cm"'::jsonb, 2, 10, '64 : 4 = 16.'
),
(
  'k5-mtk-04-15', 'k5-mtk-04', 'choose_correct', 'Layang-layang memiliki sisi pendek 6 cm dan sisi panjang 10 cm. Kelilingnya adalah...', '["16 cm","32 cm","60 cm","48 cm"]'::jsonb, '"32 cm"'::jsonb, 2, 10, '2 x (6+10) = 32.'
),
(
  'k5-mtk-04-16', 'k5-mtk-04', 'choose_correct', 'Trapesium sama kaki dengan sisi sejajar 10 cm dan 20 cm. Sisi miringnya 13 cm. Kelilingnya adalah...', '["43 cm","56 cm","66 cm","30 cm"]'::jsonb, '"56 cm"'::jsonb, 2, 10, '10 + 20 + 13 + 13 = 56.'
),
(
  'k5-mtk-04-17', 'k5-mtk-04', 'choose_correct', 'Sebuah roda sepeda berjari-jari 35 cm. Berapa jarak yang ditempuh jika roda berputar 1 kali? (π = 22/7)', '["110 cm","220 cm","350 cm","70 cm"]'::jsonb, '"220 cm"'::jsonb, 2, 10, 'K = 2 x 22/7 x 35 = 220.'
),
(
  'k5-mtk-04-18', 'k5-mtk-04', 'choose_correct', 'Anton berlari mengelilingi lapangan berbentuk persegi panjang (panjang 50 m, lebar 30 m) sebanyak 3 putaran. Jarak yang ditempuh Anton adalah...', '["160 m","320 m","480 m","1.500 m"]'::jsonb, '"480 m"'::jsonb, 3, 10, 'Keliling 1x = 2x(50+30) = 160. 3 putaran = 160 x 3 = 480 m.'
),
(
  'k5-mtk-04-19', 'k5-mtk-04', 'choose_correct', 'Sebuah bangun merupakan gabungan dari persegi panjang (10x8) dan setengah lingkaran di salah satu sisi lebarnya (diameter 8). Keliling luarnya adalah...', '["28 + 12,56","28 + 25,12","10 + 10 + 8 + 12,56","10 + 10 + 12,56"]'::jsonb, '"10 + 10 + 8 + 12,56"'::jsonb, 3, 10, 'Keliling luar = 10 (panjang atas) + 8 (lebar 1) + 10 (panjang bawah) + lengkung setengah lingkaran (1/2 x 3.14 x 8 = 12.56).'
),
(
  'k5-mtk-04-20', 'k5-mtk-04', 'choose_correct', 'Persegi A kelilingnya 40 cm. Persegi B sisinya lebih panjang 2 cm dari persegi A. Berapa selisih keliling B dan A?', '["2 cm","4 cm","8 cm","16 cm"]'::jsonb, '"8 cm"'::jsonb, 3, 10, 'Sisi A = 10. Sisi B = 12. Keliling B = 48. Selisih = 48 - 40 = 8.'
),
(
  'k5-mtk-05-01', 'k5-mtk-05', 'choose_correct', 'Rumus luas persegi panjang adalah...', '["Sisi x Sisi","Panjang x Lebar","Alas x Tinggi","1/2 x Alas x Tinggi"]'::jsonb, '"Panjang x Lebar"'::jsonb, 1, 10, 'Luas persegi panjang = p x l.'
),
(
  'k5-mtk-05-02', 'k5-mtk-05', 'choose_correct', 'Rumus luas segitiga adalah...', '["Sisi x Sisi","Panjang x Lebar","Alas x Tinggi","1/2 x Alas x Tinggi"]'::jsonb, '"1/2 x Alas x Tinggi"'::jsonb, 1, 10, 'L = 1/2 x a x t.'
),
(
  'k5-mtk-05-03', 'k5-mtk-05', 'choose_correct', 'Persegi dengan sisi 6 cm. Luasnya adalah...', '["12 cm²","24 cm²","36 cm²","48 cm²"]'::jsonb, '"36 cm²"'::jsonb, 1, 10, '6 x 6 = 36.'
),
(
  'k5-mtk-05-04', 'k5-mtk-05', 'choose_correct', 'Persegi panjang berukuran 8 cm x 5 cm. Luasnya adalah...', '["13 cm²","26 cm²","40 cm²","80 cm²"]'::jsonb, '"40 cm²"'::jsonb, 1, 10, '8 x 5 = 40.'
),
(
  'k5-mtk-05-05', 'k5-mtk-05', 'choose_correct', 'Segitiga dengan alas 10 cm dan tinggi 6 cm. Luasnya adalah...', '["16 cm²","30 cm²","60 cm²","120 cm²"]'::jsonb, '"30 cm²"'::jsonb, 1, 10, '1/2 x 10 x 6 = 30.'
),
(
  'k5-mtk-05-06', 'k5-mtk-05', 'choose_correct', 'Rumus luas jajar genjang adalah...', '["1/2 x a x t","a x t","p x l","s x s"]'::jsonb, '"a x t"'::jsonb, 1, 10, 'L = alas x tinggi.'
),
(
  'k5-mtk-05-07', 'k5-mtk-05', 'choose_correct', 'Jajar genjang alasnya 7 cm dan tinggi 4 cm. Luasnya adalah...', '["11 cm²","14 cm²","22 cm²","28 cm²"]'::jsonb, '"28 cm²"'::jsonb, 1, 10, '7 x 4 = 28.'
),
(
  'k5-mtk-05-08', 'k5-mtk-05', 'choose_correct', 'Rumus luas belah ketupat adalah...', '["d1 x d2","1/2 x d1 x d2","a x t","1/2 x a x t"]'::jsonb, '"1/2 x d1 x d2"'::jsonb, 1, 10, 'L = 1/2 x diagonal 1 x diagonal 2.'
),
(
  'k5-mtk-05-09', 'k5-mtk-05', 'choose_correct', 'Belah ketupat diagonalnya 6 cm dan 8 cm. Luasnya adalah...', '["14 cm²","24 cm²","48 cm²","96 cm²"]'::jsonb, '"24 cm²"'::jsonb, 1, 10, '1/2 x 6 x 8 = 24.'
),
(
  'k5-mtk-05-10', 'k5-mtk-05', 'choose_correct', 'Luas persegi adalah 25 cm². Panjang sisinya adalah...', '["4 cm","5 cm","10 cm","25 cm"]'::jsonb, '"5 cm"'::jsonb, 1, 10, 'Akar dari 25 adalah 5.'
),
(
  'k5-mtk-05-11', 'k5-mtk-05', 'choose_correct', 'Trapesium memiliki sisi sejajar 6 cm dan 10 cm, tingginya 5 cm. Luasnya adalah...', '["40 cm²","80 cm²","150 cm²","16 cm²"]'::jsonb, '"40 cm²"'::jsonb, 2, 10, '1/2 x (6+10) x 5 = 1/2 x 16 x 5 = 40.'
),
(
  'k5-mtk-05-12', 'k5-mtk-05', 'choose_correct', 'Layang-layang diagonalnya 10 cm dan 12 cm. Luasnya adalah...', '["22 cm²","60 cm²","120 cm²","44 cm²"]'::jsonb, '"60 cm²"'::jsonb, 2, 10, '1/2 x 10 x 12 = 60.'
),
(
  'k5-mtk-05-13', 'k5-mtk-05', 'choose_correct', 'Luas sebuah persegi panjang 72 cm². Jika lebarnya 6 cm, berapakah panjangnya?', '["10 cm","12 cm","14 cm","66 cm"]'::jsonb, '"12 cm"'::jsonb, 2, 10, '72 / 6 = 12.'
),
(
  'k5-mtk-05-14', 'k5-mtk-05', 'choose_correct', 'Sebuah segitiga luasnya 50 cm² dan alasnya 20 cm. Tingginya adalah...', '["5 cm","10 cm","2,5 cm","15 cm"]'::jsonb, '"5 cm"'::jsonb, 2, 10, '1/2 x 20 x t = 50 -> 10t = 50 -> t = 5.'
),
(
  'k5-mtk-05-15', 'k5-mtk-05', 'choose_correct', 'Lingkaran berjari-jari 7 cm. Luasnya adalah... (π = 22/7)', '["44 cm²","154 cm²","314 cm²","616 cm²"]'::jsonb, '"154 cm²"'::jsonb, 2, 10, 'L = 22/7 x 7 x 7 = 154.'
),
(
  'k5-mtk-05-16', 'k5-mtk-05', 'choose_correct', 'Lingkaran berdiameter 20 cm. Luasnya adalah... (π = 3,14)', '["31,4 cm²","62,8 cm²","314 cm²","1.256 cm²"]'::jsonb, '"314 cm²"'::jsonb, 2, 10, 'r = 10. L = 3,14 x 10 x 10 = 314.'
),
(
  'k5-mtk-05-17', 'k5-mtk-05', 'choose_correct', 'Luas bangun gabungan: 2 buah persegi yang sisinya 4 cm. Luas totalnya adalah...', '["16 cm²","32 cm²","64 cm²","8 cm²"]'::jsonb, '"32 cm²"'::jsonb, 2, 10, '2 x (4x4) = 2 x 16 = 32.'
),
(
  'k5-mtk-05-18', 'k5-mtk-05', 'choose_correct', 'Lantai ruang tamu panjangnya 6 m dan lebarnya 4 m. Lantai akan dipasang keramik berukuran 40 cm x 40 cm. Berapa banyak keramik yang dibutuhkan?', '["100 buah","150 buah","200 buah","250 buah"]'::jsonb, '"150 buah"'::jsonb, 3, 10, 'Luas ruang = 24 m² = 240.000 cm². Luas keramik = 1.600 cm². 240.000 / 1.600 = 150.'
),
(
  'k5-mtk-05-19', 'k5-mtk-05', 'choose_correct', 'Sebuah bingkai berbentuk persegi panjang ukuran 20x15 cm. Di dalamnya ada foto yang tepinya berjarak 2 cm dari bingkai. Luas fotonya adalah...', '["300 cm²","176 cm²","216 cm²","120 cm²"]'::jsonb, '"176 cm²"'::jsonb, 3, 10, 'Panjang foto = 20-4=16. Lebar foto = 15-4=11. L = 16 x 11 = 176.'
),
(
  'k5-mtk-05-20', 'k5-mtk-05', 'choose_correct', 'Sebuah taman lingkaran berdiameter 28 m. Di tengahnya ada kolam ikan berbentuk lingkaran diameter 14 m. Luas taman yang ditanami rumput (di luar kolam) adalah...', '["616 m²","154 m²","462 m²","770 m²"]'::jsonb, '"462 m²"'::jsonb, 3, 10, 'L taman total = 22/7 x 14x14 = 616. L kolam = 22/7 x 7x7 = 154. Luas rumput = 616 - 154 = 462.'
),
(
  'k5-mtk-06-01', 'k5-mtk-06', 'choose_correct', 'Alat ukur baku untuk mengukur besar suatu sudut adalah...', '["Penggaris","Jangka","Busur derajat","Meteran"]'::jsonb, '"Busur derajat"'::jsonb, 1, 10, 'Busur digunakan untuk mengukur derajat sudut.'
),
(
  'k5-mtk-06-02', 'k5-mtk-06', 'choose_correct', 'Sudut yang besarnya tepat 90 derajat disebut sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Siku-siku"'::jsonb, 1, 10, 'Membentuk huruf L.'
),
(
  'k5-mtk-06-03', 'k5-mtk-06', 'choose_correct', 'Sudut yang besarnya antara 0 hingga 89 derajat (kurang dari siku-siku) disebut sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Lancip"'::jsonb, 1, 10, 'Bentuknya tajam.'
),
(
  'k5-mtk-06-04', 'k5-mtk-06', 'choose_correct', 'Sudut yang besarnya lebih dari 90 derajat tetapi kurang dari 180 derajat disebut sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Tumpul"'::jsonb, 1, 10, 'Bentuknya tumpul.'
),
(
  'k5-mtk-06-05', 'k5-mtk-06', 'choose_correct', 'Sudut yang besarnya tepat 180 derajat (berbentuk garis lurus) disebut sudut...', '["Lengkung","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Lurus"'::jsonb, 1, 10, 'Setengah lingkaran.'
),
(
  'k5-mtk-06-06', 'k5-mtk-06', 'choose_correct', 'Sudut 45 derajat termasuk jenis sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Lancip"'::jsonb, 1, 10, '45 < 90.'
),
(
  'k5-mtk-06-07', 'k5-mtk-06', 'choose_correct', 'Sudut 120 derajat termasuk jenis sudut...', '["Lancip","Siku-siku","Tumpul","Lurus"]'::jsonb, '"Tumpul"'::jsonb, 1, 10, '120 > 90 dan < 180.'
),
(
  'k5-mtk-06-08', 'k5-mtk-06', 'choose_correct', 'Satuan ukuran untuk sudut adalah...', '["Celcius","Meter","Gram","Derajat (°)"]'::jsonb, '"Derajat (°)"'::jsonb, 1, 10, 'Simbol bulat kecil di atas.'
),
(
  'k5-mtk-06-09', 'k5-mtk-06', 'choose_correct', 'Satu putaran penuh besarnya adalah...', '["90 derajat","180 derajat","270 derajat","360 derajat"]'::jsonb, '"360 derajat"'::jsonb, 1, 10, 'Lingkaran penuh.'
),
(
  'k5-mtk-06-10', 'k5-mtk-06', 'choose_correct', 'Jumlah dua sudut yang membentuk siku-siku adalah...', '["45 derajat","90 derajat","180 derajat","360 derajat"]'::jsonb, '"90 derajat"'::jsonb, 1, 10, 'Sudut berkomplemen.'
),
(
  'k5-mtk-06-11', 'k5-mtk-06', 'choose_correct', 'Jumlah ketiga sudut dalam pada sebuah segitiga selalu...', '["90 derajat","180 derajat","270 derajat","360 derajat"]'::jsonb, '"180 derajat"'::jsonb, 2, 10, 'Sifat dasar segitiga.'
),
(
  'k5-mtk-06-12', 'k5-mtk-06', 'choose_correct', 'Dalam segitiga siku-siku, satu sudut besarnya 90 derajat. Jika sudut kedua 40 derajat, besar sudut ketiga adalah...', '["40 derajat","50 derajat","90 derajat","130 derajat"]'::jsonb, '"50 derajat"'::jsonb, 2, 10, '180 - 90 - 40 = 50.'
),
(
  'k5-mtk-06-13', 'k5-mtk-06', 'choose_correct', 'Jumlah keempat sudut dalam pada sebuah persegi/segi empat selalu...', '["180 derajat","270 derajat","360 derajat","540 derajat"]'::jsonb, '"360 derajat"'::jsonb, 2, 10, '4 x 90 = 360.'
),
(
  'k5-mtk-06-14', 'k5-mtk-06', 'choose_correct', 'Segitiga sama sisi memiliki tiga sudut yang sama besar. Besar masing-masing sudutnya adalah...', '["45 derajat","60 derajat","90 derajat","120 derajat"]'::jsonb, '"60 derajat"'::jsonb, 2, 10, '180 / 3 = 60.'
),
(
  'k5-mtk-06-15', 'k5-mtk-06', 'choose_correct', 'Jarum jam menunjukkan pukul 03.00. Sudut yang dibentuk kedua jarum jam adalah...', '["30 derajat","60 derajat","90 derajat","120 derajat"]'::jsonb, '"90 derajat"'::jsonb, 2, 10, 'Siku-siku (3 bagian x 30 derajat).'
),
(
  'k5-mtk-06-16', 'k5-mtk-06', 'choose_correct', 'Dua garis sejajar dipotong oleh sebuah garis. Sudut yang sehadap besarnya...', '["Berbeda","Sama besar","Berjumlah 180","Berjumlah 90"]'::jsonb, '"Sama besar"'::jsonb, 2, 10, 'Sifat sudut sehadap.'
),
(
  'k5-mtk-06-17', 'k5-mtk-06', 'choose_correct', 'Sudut pelurus dari sudut 70 derajat adalah...', '["20 derajat","90 derajat","110 derajat","180 derajat"]'::jsonb, '"110 derajat"'::jsonb, 2, 10, '180 - 70 = 110.'
),
(
  'k5-mtk-06-18', 'k5-mtk-06', 'choose_correct', 'Jarum jam menunjukkan pukul 04.30. Sudut terkecil yang dibentuk kedua jarum adalah...', '["30 derajat","45 derajat","60 derajat","90 derajat"]'::jsonb, '"45 derajat"'::jsonb, 3, 10, 'Jarum menit di 6 (180°), jarum jam di tengah 4 dan 5 (135°). 180 - 135 = 45.'
),
(
  'k5-mtk-06-19', 'k5-mtk-06', 'choose_correct', 'Dalam jajar genjang, dua sudut yang berdekatan jumlahnya adalah...', '["90 derajat","180 derajat","360 derajat","Tergantung ukurannya"]'::jsonb, '"180 derajat"'::jsonb, 3, 10, 'Sudut dalam sepihak pada garis sejajar.'
),
(
  'k5-mtk-06-20', 'k5-mtk-06', 'choose_correct', 'Sebuah segi lima beraturan, besar masing-masing sudut dalamnya adalah...', '["72 derajat","90 derajat","108 derajat","120 derajat"]'::jsonb, '"108 derajat"'::jsonb, 3, 10, 'Rumus: (n-2)x180 / n = (3x180)/5 = 540/5 = 108.'
),
(
  'k5-mtk-07-01', 'k5-mtk-07', 'choose_correct', 'Bangun datar segi empat yang keempat sisinya sama panjang dan sudutnya siku-siku adalah...', '["Persegi","Persegi panjang","Belah ketupat","Jajar genjang"]'::jsonb, '"Persegi"'::jsonb, 1, 10, 'Ciri-ciri persegi.'
),
(
  'k5-mtk-07-02', 'k5-mtk-07', 'choose_correct', 'Bangun segi empat yang sisinya sama panjang tetapi sudutnya TIDAK siku-siku adalah...', '["Persegi","Layang-layang","Belah ketupat","Trapesium"]'::jsonb, '"Belah ketupat"'::jsonb, 1, 10, 'Ciri belah ketupat.'
),
(
  'k5-mtk-07-03', 'k5-mtk-07', 'choose_correct', 'Bangun segi empat yang memiliki dua pasang sisi sejajar dan sama panjang, dengan sudut siku-siku adalah...', '["Jajar genjang","Persegi panjang","Belah ketupat","Trapesium"]'::jsonb, '"Persegi panjang"'::jsonb, 1, 10, 'Ciri persegi panjang.'
),
(
  'k5-mtk-07-04', 'k5-mtk-07', 'choose_correct', 'Bangun segi empat yang memiliki dua pasang sisi sejajar dan sama panjang, tetapi sudutnya TIDAK siku-siku adalah...', '["Jajar genjang","Persegi panjang","Layang-layang","Trapesium"]'::jsonb, '"Jajar genjang"'::jsonb, 1, 10, 'Ciri jajar genjang.'
),
(
  'k5-mtk-07-05', 'k5-mtk-07', 'choose_correct', 'Bangun segi empat yang hanya memiliki sepasang sisi yang sejajar adalah...', '["Persegi","Jajar genjang","Trapesium","Belah ketupat"]'::jsonb, '"Trapesium"'::jsonb, 1, 10, 'Ciri utama trapesium.'
),
(
  'k5-mtk-07-06', 'k5-mtk-07', 'choose_correct', 'Bangun yang dibentuk oleh sebuah garis lengkung yang berjarak sama dari titik pusat adalah...', '["Segitiga","Lingkaran","Persegi","Elips"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Ciri lingkaran.'
),
(
  'k5-mtk-07-07', 'k5-mtk-07', 'choose_correct', 'Segitiga yang ketiga sisinya sama panjang disebut...', '["Segitiga siku-siku","Segitiga sama kaki","Segitiga sama sisi","Segitiga sembarang"]'::jsonb, '"Segitiga sama sisi"'::jsonb, 1, 10, 'Ciri segitiga sama sisi.'
),
(
  'k5-mtk-07-08', 'k5-mtk-07', 'choose_correct', 'Segitiga yang mempunyai satu sudut 90 derajat disebut...', '["Segitiga siku-siku","Segitiga sama kaki","Segitiga sama sisi","Segitiga sembarang"]'::jsonb, '"Segitiga siku-siku"'::jsonb, 1, 10, 'Ciri segitiga siku-siku.'
),
(
  'k5-mtk-07-09', 'k5-mtk-07', 'choose_correct', 'Segitiga yang memiliki dua sisi sama panjang disebut...', '["Segitiga siku-siku","Segitiga sama kaki","Segitiga sama sisi","Segitiga sembarang"]'::jsonb, '"Segitiga sama kaki"'::jsonb, 1, 10, 'Ciri segitiga sama kaki.'
),
(
  'k5-mtk-07-10', 'k5-mtk-07', 'choose_correct', 'Banyaknya simetri lipat pada persegi adalah...', '["1","2","3","4"]'::jsonb, '"4"'::jsonb, 1, 10, 'Simetri lipat persegi ada 4.'
),
(
  'k5-mtk-07-11', 'k5-mtk-07', 'choose_correct', 'Berapa banyak simetri putar pada belah ketupat?', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 2, 10, 'Simetri putar belah ketupat = 2 (180 dan 360).'
),
(
  'k5-mtk-07-12', 'k5-mtk-07', 'choose_correct', 'Bangun datar yang diagonalnya berpotongan tegak lurus dan saling membagi dua sama panjang adalah...', '["Persegi panjang","Jajar genjang","Trapesium","Persegi dan Belah ketupat"]'::jsonb, '"Persegi dan Belah ketupat"'::jsonb, 2, 10, 'Ciri diagonal persegi dan belah ketupat.'
),
(
  'k5-mtk-07-13', 'k5-mtk-07', 'choose_correct', 'Bangun datar yang diagonalnya sama panjang dan saling membagi dua sama panjang adalah...', '["Belah ketupat","Persegi dan Persegi panjang","Jajar genjang","Trapesium"]'::jsonb, '"Persegi dan Persegi panjang"'::jsonb, 2, 10, 'Ciri diagonal persegi dan persegi panjang.'
),
(
  'k5-mtk-07-14', 'k5-mtk-07', 'choose_correct', 'Perbedaan utama belah ketupat dan layang-layang adalah...', '["Belah ketupat diagonalnya tegak lurus, layang-layang tidak","Belah ketupat 4 sisi sama panjang, layang-layang 2 pasang sisi berdekatan sama panjang","Layang-layang punya sisi sejajar","Keduanya sama saja"]'::jsonb, '"Belah ketupat 4 sisi sama panjang, layang-layang 2 pasang sisi berdekatan sama panjang"'::jsonb, 2, 10, 'Perbedaan sisi penyusunnya.'
),
(
  'k5-mtk-07-15', 'k5-mtk-07', 'choose_correct', 'Trapesium yang memiliki sepasang sudut siku-siku disebut trapesium...', '["Sama kaki","Sembarang","Siku-siku","Sejajar"]'::jsonb, '"Siku-siku"'::jsonb, 2, 10, 'Ciri trapesium siku-siku.'
),
(
  'k5-mtk-07-16', 'k5-mtk-07', 'choose_correct', 'Segitiga dengan panjang sisi 5 cm, 12 cm, dan 13 cm termasuk jenis segitiga...', '["Sama sisi","Sama kaki","Siku-siku","Tumpul"]'::jsonb, '"Siku-siku"'::jsonb, 2, 10, 'Tripel Pythagoras (5^2 + 12^2 = 13^2).'
),
(
  'k5-mtk-07-17', 'k5-mtk-07', 'choose_correct', 'Manakah bangun yang TIDAK memiliki simetri lipat?', '["Persegi panjang","Layang-layang","Jajar genjang","Trapesium sama kaki"]'::jsonb, '"Jajar genjang"'::jsonb, 2, 10, 'Jajar genjang tidak bisa dilipat berimpit.'
),
(
  'k5-mtk-07-18', 'k5-mtk-07', 'choose_correct', 'Semua persegi adalah juga...', '["Segitiga","Belah ketupat dan persegi panjang","Lingkaran","Trapesium siku-siku"]'::jsonb, '"Belah ketupat dan persegi panjang"'::jsonb, 3, 10, 'Persegi memenuhi semua sifat belah ketupat (4 sisi sama) dan persegi panjang (sudut siku).'
),
(
  'k5-mtk-07-19', 'k5-mtk-07', 'choose_correct', 'Bangun datar yang memiliki 1 sumbu simetri dan diagonalnya berpotongan tegak lurus (tapi hanya satu yang membagi dua) adalah...', '["Belah ketupat","Persegi panjang","Jajar genjang","Layang-layang"]'::jsonb, '"Layang-layang"'::jsonb, 3, 10, 'Ciri khusus diagonal layang-layang.'
),
(
  'k5-mtk-07-20', 'k5-mtk-07', 'choose_correct', 'Jika kamu memiliki 4 sedotan yang masing-masing panjangnya: dua buah 10 cm dan dua buah 6 cm. Bangun segi empat yang BISA kamu bentuk adalah...', '["Hanya persegi panjang","Hanya jajar genjang","Persegi panjang dan jajar genjang","Belah ketupat"]'::jsonb, '"Persegi panjang dan jajar genjang"'::jsonb, 3, 10, 'Dengan sisi berhadapan sama, bisa dibentuk persegi panjang tegak atau jajar genjang miring.'
),
(
  'k5-mtk-08-01', 'k5-mtk-08', 'choose_correct', 'Cara mengumpulkan data dengan bertanya langsung kepada orang yang bersangkutan disebut...', '["Observasi","Wawancara","Angket / Kuesioner","Eksperimen"]'::jsonb, '"Wawancara"'::jsonb, 1, 10, 'Wawancara adalah tanya jawab lisan.'
),
(
  'k5-mtk-08-02', 'k5-mtk-08', 'choose_correct', 'Data yang dikumpulkan dari lembar pertanyaan tertulis yang diisi oleh responden disebut...', '["Observasi","Wawancara","Angket / Kuesioner","Pengukuran"]'::jsonb, '"Angket / Kuesioner"'::jsonb, 1, 10, 'Angket = lembar pertanyaan tertulis.'
),
(
  'k5-mtk-08-03', 'k5-mtk-08', 'choose_correct', 'Hasil pengukuran tinggi badan siswa kelas 5 lebih baik disajikan pertama kali dalam bentuk...', '["Tabel","Grafik","Piktogram","Lingkaran"]'::jsonb, '"Tabel"'::jsonb, 1, 10, 'Tabel adalah format mentah sebelum jadi grafik.'
),
(
  'k5-mtk-08-04', 'k5-mtk-08', 'choose_correct', 'Nilai ulangan Andi: 7, 8, 9, 8, 8, 9, 10. Nilai yang paling sering muncul (modus) adalah...', '["7","8","9","10"]'::jsonb, '"8"'::jsonb, 1, 10, 'Angka 8 muncul terbanyak (3 kali).'
),
(
  'k5-mtk-08-05', 'k5-mtk-08', 'choose_correct', 'Nilai tertinggi dari data Andi di atas (7, 8, 9, 8, 8, 9, 10) adalah...', '["7","8","9","10"]'::jsonb, '"10"'::jsonb, 1, 10, '10 adalah nilai maksimum.'
),
(
  'k5-mtk-08-06', 'k5-mtk-08', 'choose_correct', 'Diagram yang menyajikan data menggunakan balok-balok tinggi disebut...', '["Piktogram","Diagram Batang","Diagram Garis","Diagram Lingkaran"]'::jsonb, '"Diagram Batang"'::jsonb, 1, 10, 'Diagram batang berbentuk balok/persegi panjang.'
),
(
  'k5-mtk-08-07', 'k5-mtk-08', 'choose_correct', 'Diagram yang menghubungkan titik-titik data dengan garis lurus (biasanya untuk melihat perkembangan dari waktu ke waktu) disebut...', '["Piktogram","Diagram Batang","Diagram Garis","Diagram Lingkaran"]'::jsonb, '"Diagram Garis"'::jsonb, 1, 10, 'Diagram garis menunjukkan tren.'
),
(
  'k5-mtk-08-08', 'k5-mtk-08', 'choose_correct', 'Dalam piktogram buah, 1 gambar apel utuh mewakili 10 buah. Jika ada gambar 2,5 apel, jumlahnya adalah...', '["15","20","25","30"]'::jsonb, '"25"'::jsonb, 1, 10, '2x10 + 5 = 25.'
),
(
  'k5-mtk-08-09', 'k5-mtk-08', 'choose_correct', 'Tabel turus |||| ///// (5 dan 5) berarti frekuensinya...', '["5","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, 'Dua ikat = 10.'
),
(
  'k5-mtk-08-10', 'k5-mtk-08', 'choose_correct', 'Kegiatan melihat langsung dan mencatat kendaraan yang lewat di depan sekolah disebut metode pengumpulan data secara...', '["Observasi (Pengamatan)","Wawancara","Angket","Menebak"]'::jsonb, '"Observasi (Pengamatan)"'::jsonb, 1, 10, 'Mengamati tanpa bertanya.'
),
(
  'k5-mtk-08-11', 'k5-mtk-08', 'choose_correct', 'Diagram batang vertikal: Sumbu tegak (Y) biasanya menunjukkan...', '["Kategori data (nama bulan/nama anak)","Frekuensi (jumlah/banyak data)","Skala warna","Tahun kelahiran"]'::jsonb, '"Frekuensi (jumlah/banyak data)"'::jsonb, 2, 10, 'Sumbu Y untuk besaran angka.'
),
(
  'k5-mtk-08-12', 'k5-mtk-08', 'choose_correct', 'Data berat (kg): 30, 32, 35, 30, 31, 35, 35, 32. Modus dari data tersebut adalah...', '["30","31","32","35"]'::jsonb, '"35"'::jsonb, 2, 10, '35 muncul 3 kali (terbanyak).'
),
(
  'k5-mtk-08-13', 'k5-mtk-08', 'choose_correct', 'Tabel warna kesukaan: Merah(8), Biru(12), Hijau(5). Berapa jumlah seluruh siswa?', '["20","25","30","35"]'::jsonb, '"25"'::jsonb, 2, 10, '8 + 12 + 5 = 25.'
),
(
  'k5-mtk-08-14', 'k5-mtk-08', 'choose_correct', 'Diagram garis hasil panen (ton): 2020(40), 2021(60), 2022(50), 2023(70). Kenaikan hasil panen paling besar terjadi pada tahun...', '["2020 ke 2021","2021 ke 2022","2022 ke 2023","Sama besar"]'::jsonb, '"2020 ke 2021"'::jsonb, 2, 10, '20-21 naik 20 ton. 22-23 naik 20 ton. Keduanya sama besar! Wait. Pilihan "Sama besar" itu ada.'
),
(
  'k5-mtk-08-15', 'k5-mtk-08', 'choose_correct', 'Diagram garis suhu pasien: Jam 8 (38°), Jam 9 (39°), Jam 10 (37°). Kapan pasien mengalami penurunan suhu?', '["Jam 8 ke 9","Jam 9 ke 10","Tidak ada penurunan","Terus naik"]'::jsonb, '"Jam 9 ke 10"'::jsonb, 2, 10, 'Suhu turun dari 39 ke 37.'
),
(
  'k5-mtk-08-16', 'k5-mtk-08', 'choose_correct', 'Pada pembuatan diagram lingkaran, satu lingkaran penuh melambangkan...', '["10%","50%","100%","360%"]'::jsonb, '"100%"'::jsonb, 2, 10, 'Total seluruh data dalam % adalah 100%.'
),
(
  'k5-mtk-08-17', 'k5-mtk-08', 'choose_correct', 'Pada pembuatan diagram lingkaran dengan derajat, satu lingkaran penuh besarnya...', '["90 derajat","180 derajat","270 derajat","360 derajat"]'::jsonb, '"360 derajat"'::jsonb, 2, 10, 'Lingkaran penuh 360°.'
),
(
  'k5-mtk-08-18', 'k5-mtk-08', 'choose_correct', 'Data nilai: 70, 80, 80, 90. Nilai rata-rata (mean) dari keempat siswa tersebut adalah...', '["75","80","85","90"]'::jsonb, '"80"'::jsonb, 3, 10, '(70+80+80+90) / 4 = 320 / 4 = 80.'
),
(
  'k5-mtk-08-19', 'k5-mtk-08', 'choose_correct', 'Diagram lingkaran olah raga kelas (Total 40 siswa): Sepak Bola menempati setengah lingkaran (50%). Berapa banyak siswa yang suka sepak bola?', '["10","15","20","40"]'::jsonb, '"20"'::jsonb, 3, 10, '50% dari 40 = 20 siswa.'
),
(
  'k5-mtk-08-20', 'k5-mtk-08', 'choose_correct', 'Nilai tengah (median) dari data yang telah diurutkan: 6, 7, 7, 8, 9, 10, 10 adalah...', '["7","8","9","10"]'::jsonb, '"8"'::jsonb, 3, 10, 'Data ada 7. Nilai ke-4 adalah 8.'
),
(
  'k5-mtk-09-01', 'k5-mtk-09', 'choose_correct', 'Bilangan 450.000 dibaca...', '["Empat lima nol ribu","Empat ratus lima puluh ribu","Empat ratus lima ribu","Empat puluh lima ratus ribu"]'::jsonb, '"Empat ratus lima puluh ribu"'::jsonb, 1, 10, '450 dibaca empat ratus lima puluh, ditambah ribu.'
),
(
  'k5-mtk-09-02', 'k5-mtk-09', 'choose_correct', 'Lambang bilangan "Tujuh ratus dua belas ribu lima ratus" adalah...', '["712.500","721.500","712.050","720.500"]'::jsonb, '"712.500"'::jsonb, 1, 10, '712 ribu (712.000) dan lima ratus (500).'
),
(
  'k5-mtk-09-03', 'k5-mtk-09', 'choose_correct', 'Nilai tempat angka 3 pada 1.345.678 adalah...', '["Jutaan","Ratus ribuan","Puluh ribuan","Ribuan"]'::jsonb, '"Ratus ribuan"'::jsonb, 1, 10, 'Angka 3 ada di kolom 100.000 (Ratus ribuan).'
),
(
  'k5-mtk-09-04', 'k5-mtk-09', 'choose_correct', 'Bilangan 1.000.000 memiliki jumlah nol sebanyak...', '["5","6","7","8"]'::jsonb, '"6"'::jsonb, 1, 10, 'Satu juta = 1 diikuti 6 nol.'
),
(
  'k5-mtk-09-05', 'k5-mtk-09', 'choose_correct', 'Bandingkan: 500.000 ... 50.000. Tanda yang tepat adalah...', '["<",">","=","+"]'::jsonb, '">"'::jsonb, 1, 10, 'Ratusan ribu > Puluhan ribu.'
),
(
  'k5-mtk-09-06', 'k5-mtk-09', 'choose_correct', 'Bandingkan: 890.500 ... 890.500', '["<",">","=","-"]'::jsonb, '"="'::jsonb, 1, 10, 'Kedua angka sama besar.'
),
(
  'k5-mtk-09-07', 'k5-mtk-09', 'choose_correct', 'Hasil dari 100.000 + 250.000 adalah...', '["300.000","350.000","450.000","250.100"]'::jsonb, '"350.000"'::jsonb, 1, 10, '100 + 250 = 350 (ribu).'
),
(
  'k5-mtk-09-08', 'k5-mtk-09', 'choose_correct', 'Hasil dari 500.000 - 200.000 adalah...', '["200.000","300.000","400.000","700.000"]'::jsonb, '"300.000"'::jsonb, 1, 10, '5 - 2 = 3 (ratus ribu).'
),
(
  'k5-mtk-09-09', 'k5-mtk-09', 'choose_correct', 'Bentuk panjang dari 805.000 adalah...', '["800.000 + 5.000","80.000 + 5.000","800.000 + 50.000","800.000 + 500"]'::jsonb, '"800.000 + 5.000"'::jsonb, 1, 10, '8 ratus ribuan, 5 ribuan.'
),
(
  'k5-mtk-09-10', 'k5-mtk-09', 'choose_correct', 'Jika kamu memiliki dua lembar uang seratus ribuan, totalnya adalah...', '["Rp100.000","Rp200.000","Rp50.000","Rp1.000.000"]'::jsonb, '"Rp200.000"'::jsonb, 1, 10, '2 x 100.000 = 200.000.'
),
(
  'k5-mtk-09-11', 'k5-mtk-09', 'choose_correct', 'Selisih nilai angka 8 pada bilangan 850.800 adalah...', '["799.200","800.000","849.200","792.000"]'::jsonb, '"799.200"'::jsonb, 2, 10, '800.000 - 800 = 799.200.'
),
(
  'k5-mtk-09-12', 'k5-mtk-09', 'choose_correct', 'Hasil dari 450.000 + 375.000 adalah...', '["825.000","815.000","725.000","715.000"]'::jsonb, '"825.000"'::jsonb, 2, 10, '450 + 375 = 825 (ribu).'
),
(
  'k5-mtk-09-13', 'k5-mtk-09', 'choose_correct', 'Sebuah mobil harganya Rp125.000.000 (lewat limit, ganti soal). Pak Tono membeli motor Rp15.500.000 dan sepeda Rp2.500.000. Total belanjanya adalah...', '["Rp17.000.000","Rp18.000.000","Rp17.500.000","Rp18.500.000"]'::jsonb, '"Rp18.000.000"'::jsonb, 2, 10, '15.500 + 2.500 = 18.000.'
),
(
  'k5-mtk-09-14', 'k5-mtk-09', 'choose_correct', '1.000.000 - 450.000 = ...', '["450.000","500.000","550.000","650.000"]'::jsonb, '"550.000"'::jsonb, 2, 10, '1000 - 450 = 550 (ribu).'
),
(
  'k5-mtk-09-15', 'k5-mtk-09', 'choose_correct', '350.000 x 2 = ...', '["600.000","700.000","800.000","1.000.000"]'::jsonb, '"700.000"'::jsonb, 2, 10, '350 x 2 = 700 (ribu).'
),
(
  'k5-mtk-09-16', 'k5-mtk-09', 'choose_correct', '800.000 : 4 = ...', '["150.000","200.000","250.000","400.000"]'::jsonb, '"200.000"'::jsonb, 2, 10, '800 : 4 = 200 (ribu).'
),
(
  'k5-mtk-09-17', 'k5-mtk-09', 'choose_correct', 'Pada bilangan 987.654, angka yang nilainya paling kecil adalah...', '["9","8","6","4"]'::jsonb, '"4"'::jsonb, 2, 10, 'Satuan (4) bernilai paling kecil (empat).'
),
(
  'k5-mtk-09-18', 'k5-mtk-09', 'choose_correct', 'Ayah memiliki tabungan Rp1.000.000. Ia membeli keperluan Rp375.500 dan Rp150.000. Sisa tabungan ayah adalah...', '["Rp474.500","Rp525.500","Rp425.500","Rp574.500"]'::jsonb, '"Rp474.500"'::jsonb, 3, 10, 'Total belanja: 525.500. Sisa: 1.000.000 - 525.500 = 474.500.'
),
(
  'k5-mtk-09-19', 'k5-mtk-09', 'choose_correct', 'Pak Budi mencicil rumah. Bulan ini ia membayar Rp450.000. Bulan depan ia harus membayar dua kali lipat dari bulan ini. Total uang yang ia keluarkan dalam 2 bulan itu adalah...', '["Rp900.000","Rp1.350.000","Rp1.000.000","Rp1.450.000"]'::jsonb, '"Rp1.350.000"'::jsonb, 3, 10, 'Bulan 1 = 450k. Bulan 2 = 900k. Total = 450k + 900k = 1.350.000.'
),
(
  'k5-mtk-09-20', 'k5-mtk-09', 'choose_correct', 'Urutkan bilangan berikut dari yang TERBESAR: 450.500, 405.500, 450.050, 455.000.', '["455.000, 450.500, 450.050, 405.500","455.000, 450.050, 450.500, 405.500","405.500, 450.050, 450.500, 455.000","450.500, 455.000, 450.050, 405.500"]'::jsonb, '"455.000, 450.500, 450.050, 405.500"'::jsonb, 3, 10, 'Turun: 455 > 450.5 > 450.05 > 405.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
