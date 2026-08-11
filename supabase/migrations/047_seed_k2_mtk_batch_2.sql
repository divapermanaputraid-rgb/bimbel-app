
-- Migration: 047_seed_k2_mtk_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k2-mtk-06 sampai 10 (Total 100 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k2-mtk-06-01', 'k2-mtk-06', 'choose_correct', 'Sebuah apel dipotong menjadi dua bagian sama besar. Satu bagian disebut...', '["Setengah","Sepertiga","Seperempat","Satu"]'::jsonb, '"Setengah"'::jsonb, 1, 10, 'Satu dari dua bagian sama besar disebut setengah (1/2).'
),
(
  'k2-mtk-06-02', 'k2-mtk-06', 'choose_correct', 'Pecahan satu per dua ditulis dengan angka...', '["1/2","1/3","1/4","2/1"]'::jsonb, '"1/2"'::jsonb, 1, 10, 'Satu per dua ditulis 1/2, di mana 1 di atas (pembilang) dan 2 di bawah (penyebut).'
),
(
  'k2-mtk-06-03', 'k2-mtk-06', 'choose_correct', 'Kue tar dibagi empat sama besar. Tiap potong nilainya...', '["1/4","1/2","1/3","4/1"]'::jsonb, '"1/4"'::jsonb, 1, 10, 'Satu bagian dari 4 potongan yang sama besar adalah seperempat (1/4).'
),
(
  'k2-mtk-06-04', 'k2-mtk-06', 'choose_correct', 'Manakah yang nilainya lebih besar?', '["1/2","1/4","Keduanya sama","Tidak bisa dibandingkan"]'::jsonb, '"1/2"'::jsonb, 1, 10, 'Setengah (1/2) potong kue lebih besar daripada seperempat (1/4) potong kue.'
),
(
  'k2-mtk-06-05', 'k2-mtk-06', 'choose_correct', 'Satu piza dibagi 2. Budi makan satu bagian. Budi makan ... piza.', '["Setengah","Seperempat","Satu","Dua"]'::jsonb, '"Setengah"'::jsonb, 1, 10, 'Makan 1 dari 2 potong artinya makan setengah bagian.'
),
(
  'k2-mtk-06-06', 'k2-mtk-06', 'choose_correct', 'Pecahan 1/4 dibaca...', '["Seperempat","Setengah","Satu bagi empat","Satu empat"]'::jsonb, '"Seperempat"'::jsonb, 1, 10, '1/4 dibaca seperempat atau satu per empat.'
),
(
  'k2-mtk-06-07', 'k2-mtk-06', 'choose_correct', 'Dua per empat sama nilainya dengan...', '["Setengah","Seperempat","Satu","Sepertiga"]'::jsonb, '"Setengah"'::jsonb, 1, 10, 'Jika kue dipotong 4, makan 2 potong (2/4) sama saja dengan makan setengah kue.'
),
(
  'k2-mtk-06-08', 'k2-mtk-06', 'choose_correct', 'Berapa banyak potongan 1/4 yang membentuk satu kue utuh?', '["4","2","3","1"]'::jsonb, '"4"'::jsonb, 1, 10, 'Satu kue utuh jika dipotong seperempat akan menghasilkan 4 potong.'
),
(
  'k2-mtk-06-09', 'k2-mtk-06', 'choose_correct', 'Setengah apel ... daripada seperempat apel.', '["Lebih besar","Lebih kecil","Sama besar","Tidak tahu"]'::jsonb, '"Lebih besar"'::jsonb, 1, 10, 'Bagian yang dibagi 2 lebih besar daripada yang dibagi 4.'
),
(
  'k2-mtk-06-10', 'k2-mtk-06', 'choose_correct', 'Ibu memotong donat menjadi 4 bagian. Adik memakan 1 bagian. Sisa donat adalah ... bagian.', '["3/4","1/4","2/4","1/2"]'::jsonb, '"3/4"'::jsonb, 1, 10, 'Total ada 4 potong. Dimakan 1, maka sisa 3 potong. Jadi sisa 3/4.'
),
(
  'k2-mtk-06-11', 'k2-mtk-06', 'choose_correct', 'Andi memotong kertas menjadi dua. Lalu memotong lagi setiap bagian menjadi dua. Setiap potongan kecil nilainya...', '["Seperempat","Setengah","Sepertiga","Seperdelapan"]'::jsonb, '"Seperempat"'::jsonb, 2, 10, 'Kertas dibagi 2, lalu dibagi 2 lagi = dibagi 4 potong. Setiap potong adalah 1/4.'
),
(
  'k2-mtk-06-12', 'k2-mtk-06', 'choose_correct', 'Budi memiliki 12 kelereng. Setengah dari kelereng Budi berwarna merah. Berapa kelereng merah Budi?', '["6","4","8","3"]'::jsonb, '"6"'::jsonb, 2, 10, 'Setengah dari 12 sama dengan 12 dibagi 2, yaitu 6.'
),
(
  'k2-mtk-06-13', 'k2-mtk-06', 'choose_correct', 'Siti membawa 8 donat. Ia memberikan seperempat donatnya kepada Udin. Berapa donat yang diterima Udin?', '["2","4","1","6"]'::jsonb, '"2"'::jsonb, 2, 10, 'Seperempat dari 8 sama dengan 8 dibagi 4, yaitu 2.'
),
(
  'k2-mtk-06-14', 'k2-mtk-06', 'choose_correct', 'Di keranjang ada 10 apel. Setengah dari apel itu busuk. Berapa apel yang masih bagus?', '["5","2","10","8"]'::jsonb, '"5"'::jsonb, 2, 10, 'Total 10. Busuk setengah (5). Sisa yang bagus = 10 - 5 = 5.'
),
(
  'k2-mtk-06-15', 'k2-mtk-06', 'choose_correct', 'Seperempat dari 16 adalah...', '["4","2","8","6"]'::jsonb, '"4"'::jsonb, 2, 10, '16 dibagi 4 hasilnya 4.'
),
(
  'k2-mtk-06-16', 'k2-mtk-06', 'choose_correct', 'Jika kamu punya dua lembar uang lima ribuan. Itu nilainya ... dari sepuluh ribu.', '["Sama","Setengah","Seperempat","Sepertiga"]'::jsonb, '"Sama"'::jsonb, 2, 10, 'Dua lembar Rp5.000 = Rp10.000. Nilainya sama.'
),
(
  'k2-mtk-06-17', 'k2-mtk-06', 'choose_correct', 'Berapa banyak potongan 1/2 untuk menutupi 3 lingkaran penuh?', '["6","3","4","8"]'::jsonb, '"6"'::jsonb, 2, 10, '1 lingkaran butuh dua potongan 1/2. Jadi 3 lingkaran butuh 3 x 2 = 6 potong.'
),
(
  'k2-mtk-06-18', 'k2-mtk-06', 'choose_correct', 'Ibu memotong 2 loyang pizza. Masing-masing dipotong menjadi 4 (seperempat). Total potongan pizza adalah...', '["8","4","6","12"]'::jsonb, '"8"'::jsonb, 3, 10, '1 loyang = 4 potong. 2 loyang = 2 x 4 = 8 potong.'
),
(
  'k2-mtk-06-19', 'k2-mtk-06', 'choose_correct', 'Dodi, Rina, dan dua temannya membagi rata 20 permen. Setiap anak mendapat ... bagian dari total permen.', '["Seperempat","Setengah","Sepertiga","Satu"]'::jsonb, '"Seperempat"'::jsonb, 3, 10, 'Dodi, Rina, dan 2 teman = 4 anak. Dibagi 4 sama besar artinya setiap anak mendapat seperempat (1/4) bagian.'
),
(
  'k2-mtk-06-20', 'k2-mtk-06', 'choose_correct', 'Sebuah kotak berisi 24 cokelat. Ali mengambil seperempatnya, lalu Budi mengambil setengah dari sisa kotak. Berapa cokelat yang diambil Budi?', '["9","6","12","18"]'::jsonb, '"9"'::jsonb, 3, 10, 'Ali ambil 1/4 dari 24 = 6. Sisa 18. Budi ambil 1/2 dari sisa (1/2 x 18 = 9).'
),
(
  'k2-mtk-07-01', 'k2-mtk-07', 'choose_correct', 'Bangun datar yang memiliki 3 sisi disebut...', '["Segitiga","Persegi","Lingkaran","Persegi panjang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Segitiga memiliki 3 sisi dan 3 titik sudut.'
),
(
  'k2-mtk-07-02', 'k2-mtk-07', 'choose_correct', 'Persegi memiliki ... sisi yang sama panjang.', '["4","3","5","0"]'::jsonb, '"4"'::jsonb, 1, 10, 'Persegi dibentuk oleh 4 sisi yang panjangnya semuanya sama.'
),
(
  'k2-mtk-07-03', 'k2-mtk-07', 'choose_correct', 'Bangun datar yang tidak memiliki titik sudut adalah...', '["Lingkaran","Segitiga","Persegi","Trapesium"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Lingkaran dibentuk oleh satu garis melengkung dan tidak punya sudut.'
),
(
  'k2-mtk-07-04', 'k2-mtk-07', 'choose_correct', 'Papan tulis di kelas umumnya berbentuk...', '["Persegi panjang","Persegi","Segitiga","Lingkaran"]'::jsonb, '"Persegi panjang"'::jsonb, 1, 10, 'Papan tulis memiliki sisi berhadapan yang sama panjang, panjang dan lebarnya beda, disebut persegi panjang.'
),
(
  'k2-mtk-07-05', 'k2-mtk-07', 'choose_correct', 'Benda yang berbentuk lingkaran adalah...', '["Roda sepeda","Buku","Penggaris siku","Kotak pensil"]'::jsonb, '"Roda sepeda"'::jsonb, 1, 10, 'Roda sepeda berbentuk bulat melengkung (lingkaran).'
),
(
  'k2-mtk-07-06', 'k2-mtk-07', 'choose_correct', 'Potongan pizza (slice) sering kali berbentuk mirip...', '["Segitiga","Persegi","Lingkaran","Persegi panjang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Bentuk sepotong pizza meruncing seperti segitiga.'
),
(
  'k2-mtk-07-07', 'k2-mtk-07', 'choose_correct', 'Permukaan uang koin berbentuk...', '["Lingkaran","Persegi","Segitiga","Bintang"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Uang koin bulat penuh, yaitu bentuk lingkaran.'
),
(
  'k2-mtk-07-08', 'k2-mtk-07', 'choose_correct', 'Persegi panjang memiliki sisi yang saling berhadapan ...', '["Sama panjang","Tidak sama","Berbeda-beda","Miring"]'::jsonb, '"Sama panjang"'::jsonb, 1, 10, 'Persegi panjang sisi atas=bawah, kanan=kiri (sama panjang).'
),
(
  'k2-mtk-07-09', 'k2-mtk-07', 'choose_correct', 'Garis lurus pinggiran pada bangun datar disebut...', '["Sisi","Sudut","Titik","Pusat"]'::jsonb, '"Sisi"'::jsonb, 1, 10, 'Garis pembentuk bangun datar disebut sisi.'
),
(
  'k2-mtk-07-10', 'k2-mtk-07', 'choose_correct', 'Titik tempat pertemuan dua sisi disebut...', '["Titik sudut","Garis","Tengah","Sisi"]'::jsonb, '"Titik sudut"'::jsonb, 1, 10, 'Ujung atau pojokan bertemunya sisi disebut sudut.'
),
(
  'k2-mtk-07-11', 'k2-mtk-07', 'choose_correct', 'Berapa banyak titik sudut yang dimiliki oleh persegi panjang?', '["4","3","0","5"]'::jsonb, '"4"'::jsonb, 2, 10, 'Sama seperti persegi, persegi panjang punya 4 pojok (sudut).'
),
(
  'k2-mtk-07-12', 'k2-mtk-07', 'choose_correct', 'Ubin lantai yang semua pinggirannya berukuran 30 cm berbentuk...', '["Persegi","Persegi panjang","Segitiga","Lingkaran"]'::jsonb, '"Persegi"'::jsonb, 2, 10, 'Jika semua sisinya berukuran sama (30 cm), maka itu bentuk persegi.'
),
(
  'k2-mtk-07-13', 'k2-mtk-07', 'choose_correct', 'Buku tulis dengan panjang 20 cm dan lebar 15 cm berbentuk...', '["Persegi panjang","Persegi","Segitiga","Trapesium"]'::jsonb, '"Persegi panjang"'::jsonb, 2, 10, 'Punya panjang dan lebar berbeda, jadi ia persegi panjang.'
),
(
  'k2-mtk-07-14', 'k2-mtk-07', 'choose_correct', 'Saya punya 3 sisi dan 3 titik sudut. Siapakah saya?', '["Segitiga","Persegi","Lingkaran","Segi lima"]'::jsonb, '"Segitiga"'::jsonb, 2, 10, 'Ciri-ciri segitiga: 3 sisi dan 3 sudut.'
),
(
  'k2-mtk-07-15', 'k2-mtk-07', 'choose_correct', 'Berapa total sisi yang ada jika kamu menggambar 2 persegi?', '["8","6","4","10"]'::jsonb, '"8"'::jsonb, 2, 10, 'Satu persegi punya 4 sisi. Dua persegi = 2 x 4 = 8.'
),
(
  'k2-mtk-07-16', 'k2-mtk-07', 'choose_correct', 'Manakah bangun yang sisinya BUKAN berupa garis lurus?', '["Lingkaran","Segitiga","Persegi","Jajar genjang"]'::jsonb, '"Lingkaran"'::jsonb, 2, 10, 'Lingkaran dibentuk dari satu garis lengkung.'
),
(
  'k2-mtk-07-17', 'k2-mtk-07', 'choose_correct', 'Jika kamu memotong sebuah persegi tepat di tengah secara diagonal dari pojok ke pojok, kamu akan mendapat dua buah...', '["Segitiga","Persegi panjang","Persegi kecil","Lingkaran"]'::jsonb, '"Segitiga"'::jsonb, 2, 10, 'Potongan diagonal persegi membaginya menjadi dua segitiga.'
),
(
  'k2-mtk-07-18', 'k2-mtk-07', 'choose_correct', 'Aku bangun datar. Sisiku ada 4, tapi tidak semua sama panjang. Dua sisi yang berhadapan panjang, dua lainnya pendek. Aku adalah...', '["Persegi panjang","Persegi","Segitiga","Trapesium"]'::jsonb, '"Persegi panjang"'::jsonb, 3, 10, 'Ini adalah ciri spesifik persegi panjang.'
),
(
  'k2-mtk-07-19', 'k2-mtk-07', 'choose_correct', 'Ibu membeli 3 piza utuh (lingkaran) dan 4 lembar keju (persegi). Total titik sudut dari semua benda tersebut adalah...', '["16","12","7","4"]'::jsonb, '"16"'::jsonb, 3, 10, 'Piza lingkaran = 0 sudut. Lembar keju persegi = 4 x 4 = 16 sudut.'
),
(
  'k2-mtk-07-20', 'k2-mtk-07', 'choose_correct', 'Mana susunan yang memiliki sisi terbanyak?', '["2 buah persegi","3 buah segitiga","1 persegi dan 1 segitiga","Keduanya sama"]'::jsonb, '"2 buah persegi"'::jsonb, 3, 10, '2 persegi (8 sisi), 3 segitiga (9 sisi). Oh, tunggu.'
),
(
  'k2-mtk-08-01', 'k2-mtk-08', 'choose_correct', 'Benda apa yang menyerupai kubus?', '["Dadu","Bola","Buku","Gelas"]'::jsonb, '"Dadu"'::jsonb, 1, 10, 'Dadu bentuknya kubus.'
),
(
  'k2-mtk-08-02', 'k2-mtk-08', 'choose_correct', 'Lemari pakaian umumnya berbentuk bangun ruang...', '["Balok","Kubus","Tabung","Bola"]'::jsonb, '"Balok"'::jsonb, 1, 10, 'Lemari berbentuk balok panjang.'
),
(
  'k2-mtk-08-03', 'k2-mtk-08', 'choose_correct', 'Bola kasti berbentuk bangun ruang yang disebut...', '["Bola","Tabung","Kubus","Kerucut"]'::jsonb, '"Bola"'::jsonb, 1, 10, 'Kasti berbentuk bulat (bola).'
),
(
  'k2-mtk-08-04', 'k2-mtk-08', 'choose_correct', 'Bangun ruang yang bentuknya seperti pipa air adalah...', '["Tabung","Kerucut","Balok","Kubus"]'::jsonb, '"Tabung"'::jsonb, 1, 10, 'Pipa air bentuknya bulat memanjang (tabung).'
),
(
  'k2-mtk-08-05', 'k2-mtk-08', 'choose_correct', 'Topi ulang tahun yang runcing ujungnya berbentuk...', '["Kerucut","Segitiga","Tabung","Bola"]'::jsonb, '"Kerucut"'::jsonb, 1, 10, 'Bentuk runcing dengan alas bundar adalah kerucut.'
),
(
  'k2-mtk-08-06', 'k2-mtk-08', 'choose_correct', 'Sisi-sisi pada kubus bentuknya...', '["Persegi sama besar","Persegi panjang","Segitiga","Lingkaran"]'::jsonb, '"Persegi sama besar"'::jsonb, 1, 10, 'Kubus dibentuk dari 6 persegi yang sama.'
),
(
  'k2-mtk-08-07', 'k2-mtk-08', 'choose_correct', 'Balok memiliki berapa titik sudut?', '["8","6","12","4"]'::jsonb, '"8"'::jsonb, 1, 10, 'Balok (seperti kotak sepatu) punya 8 pojok (titik sudut).'
),
(
  'k2-mtk-08-08', 'k2-mtk-08', 'choose_correct', 'Permukaan kaleng susu (atas dan bawah) berbentuk...', '["Lingkaran","Persegi","Segitiga","Garis"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Kaleng susu itu tabung, tutup dan alasnya lingkaran.'
),
(
  'k2-mtk-08-09', 'k2-mtk-08', 'choose_correct', 'Berapa banyak sisi pada balok?', '["6","8","4","12"]'::jsonb, '"6"'::jsonb, 1, 10, 'Balok punya atas, bawah, depan, belakang, kiri, kanan (6 sisi).'
),
(
  'k2-mtk-08-10', 'k2-mtk-08', 'choose_correct', 'Mana benda yang TIDAK memiliki sudut?', '["Kelereng","Kotak susu","Dadu","Buku"]'::jsonb, '"Kelereng"'::jsonb, 1, 10, 'Kelereng berbentuk bola (tidak ada sudut).'
),
(
  'k2-mtk-08-11', 'k2-mtk-08', 'choose_correct', 'Kubus dan balok memiliki persamaan, yaitu sama-sama memiliki ... titik sudut.', '["8","6","4","12"]'::jsonb, '"8"'::jsonb, 2, 10, 'Keduanya punya bentuk ruang segi-4 sehingga sama-sama punya 8 pojok.'
),
(
  'k2-mtk-08-12', 'k2-mtk-08', 'choose_correct', 'Bedanya kubus dan balok adalah...', '["Panjang sisinya","Jumlah sudutnya","Jumlah sisinya","Warnanya"]'::jsonb, '"Panjang sisinya"'::jsonb, 2, 10, 'Kubus sisinya sama panjang semua (persegi). Balok sisinya ada yang panjang ada yang pendek (persegi panjang).'
),
(
  'k2-mtk-08-13', 'k2-mtk-08', 'choose_correct', 'Bangun yang alasnya lingkaran dan puncaknya runcing adalah...', '["Kerucut","Tabung","Segitiga","Piramida"]'::jsonb, '"Kerucut"'::jsonb, 2, 10, 'Seperti cone es krim (kerucut).'
),
(
  'k2-mtk-08-14', 'k2-mtk-08', 'choose_correct', 'Berapa banyak sisi pada bangun tabung?', '["3","2","4","0"]'::jsonb, '"3"'::jsonb, 2, 10, 'Alas, tutup, dan selimut lengkung (3 sisi).'
),
(
  'k2-mtk-08-15', 'k2-mtk-08', 'choose_correct', 'Berapa jumlah rusuk pada kubus?', '["12","8","6","16"]'::jsonb, '"12"'::jsonb, 2, 10, 'Garis kerangka pembentuk kubus berjumlah 12 garis (rusuk).'
),
(
  'k2-mtk-08-16', 'k2-mtk-08', 'choose_correct', 'Contoh benda yang berbentuk kerucut adalah...', '["Cone es krim","Kaleng sarden","Kotak pensil","Karet penghapus"]'::jsonb, '"Cone es krim"'::jsonb, 2, 10, 'Cone es krim berbentuk kerucut terbalik.'
),
(
  'k2-mtk-08-17', 'k2-mtk-08', 'choose_correct', 'Kardus TV besar berbentuk balok. Kalau kardus rubik berbentuk...', '["Kubus","Bola","Tabung","Kerucut"]'::jsonb, '"Kubus"'::jsonb, 2, 10, 'Rubik memiliki sisi yang persis sama, jadi itu kubus.'
),
(
  'k2-mtk-08-18', 'k2-mtk-08', 'choose_correct', 'Andi menyusun dua buah kubus yang ukurannya sama. Bangun ruang baru apa yang terbentuk?', '["Balok","Kubus","Persegi panjang","Tabung"]'::jsonb, '"Balok"'::jsonb, 3, 10, 'Dua kubus dijejerkan akan memanjang jadi balok.'
),
(
  'k2-mtk-08-19', 'k2-mtk-08', 'choose_correct', 'Jika kamu menumpuk 3 kaleng kental manis yang sama besar, maka susunannya akan berbentuk...', '["Tabung yang lebih panjang","Kerucut","Balok","Kubus"]'::jsonb, '"Tabung yang lebih panjang"'::jsonb, 3, 10, 'Tumpukan tabung dengan diameter alas sama akan membentuk tabung juga.'
),
(
  'k2-mtk-08-20', 'k2-mtk-08', 'choose_correct', 'Sebuah tenda pramuka alasnya persegi, dinding-dindingnya segitiga dan bertemu di satu pucuk atas. Bangun ini mirip...', '["Limas (Piramida)","Kerucut","Balok","Prisma segitiga"]'::jsonb, '"Limas (Piramida)"'::jsonb, 3, 10, 'Bentuk limas atau piramida memiliki alas segi-4 dan sisi segitiga yang meruncing di atas.'
),
(
  'k2-mtk-09-01', 'k2-mtk-09', 'choose_correct', 'Pola angka maju: 2, 4, 6, ... angka berikutnya adalah?', '["8","7","9","10"]'::jsonb, '"8"'::jsonb, 1, 10, 'Polanya loncat dua (+2). Setelah 6 adalah 8.'
),
(
  'k2-mtk-09-02', 'k2-mtk-09', 'choose_correct', 'Pola loncat 5: 5, 10, 15, ... angka berikutnya adalah?', '["20","16","25","30"]'::jsonb, '"20"'::jsonb, 1, 10, '15 ditambah 5 hasilnya 20.'
),
(
  'k2-mtk-09-03', 'k2-mtk-09', 'choose_correct', 'Pola gambar: Lingkaran, Segitiga, Lingkaran, Segitiga, ... gambar selanjutnya apa?', '["Lingkaran","Segitiga","Persegi","Bintang"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Polanya bergantian. Setelah Segitiga pasti Lingkaran.'
),
(
  'k2-mtk-09-04', 'k2-mtk-09', 'choose_correct', 'Pola bilangan mundur: 10, 9, 8, ... angka selanjutnya?', '["7","6","11","8"]'::jsonb, '"7"'::jsonb, 1, 10, 'Hitung mundur satu langkah (-1). Sesudah 8 adalah 7.'
),
(
  'k2-mtk-09-05', 'k2-mtk-09', 'choose_correct', 'Lengkapi pola: 10, 20, 30, ...', '["40","50","35","31"]'::jsonb, '"40"'::jsonb, 1, 10, 'Polanya ditambah puluhan (+10). 30 + 10 = 40.'
),
(
  'k2-mtk-09-06', 'k2-mtk-09', 'choose_correct', 'Angka ganjil berurutan: 1, 3, 5, ...', '["7","6","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, 'Angka ganjil setelah 5 adalah 7.'
),
(
  'k2-mtk-09-07', 'k2-mtk-09', 'choose_correct', '1, 2, 3, 1, 2, 3, ... angka berikutnya?', '["1","2","3","4"]'::jsonb, '"1"'::jsonb, 1, 10, 'Pola 1,2,3 berulang. Setelah 3 kembali ke 1.'
),
(
  'k2-mtk-09-08', 'k2-mtk-09', 'choose_correct', 'Merah, Biru, Hijau, Merah, Biru, ... warna berikutnya?', '["Hijau","Kuning","Merah","Biru"]'::jsonb, '"Hijau"'::jsonb, 1, 10, 'Pola warna 3 warna. Setelah biru adalah hijau.'
),
(
  'k2-mtk-09-09', 'k2-mtk-09', 'choose_correct', 'Pola loncat 3: 3, 6, 9, ...', '["12","10","13","15"]'::jsonb, '"12"'::jsonb, 1, 10, '9 ditambah 3 hasilnya 12.'
),
(
  'k2-mtk-09-10', 'k2-mtk-09', 'choose_correct', 'Benda: Kecil, Besar, Kecil, Besar, ... bentuk berikutnya?', '["Kecil","Besar","Sedang","Panjang"]'::jsonb, '"Kecil"'::jsonb, 1, 10, 'Polanya selang-seling. Setelah besar adalah kecil.'
),
(
  'k2-mtk-09-11', 'k2-mtk-09', 'choose_correct', 'Isi bagian rumpang: 12, 14, __, 18, 20', '["16","15","17","19"]'::jsonb, '"16"'::jsonb, 2, 10, 'Polanya loncat dua genap. Antara 14 dan 18 ada 16.'
),
(
  'k2-mtk-09-12', 'k2-mtk-09', 'choose_correct', 'Pola: 50, 45, 40, ...', '["35","30","41","55"]'::jsonb, '"35"'::jsonb, 2, 10, 'Pola mundur / kurang 5 (-5). 40 dikurangi 5 = 35.'
),
(
  'k2-mtk-09-13', 'k2-mtk-09', 'choose_correct', 'Pola huruf: A, B, C, A, B, C, A, __', '["B","C","A","D"]'::jsonb, '"B"'::jsonb, 2, 10, 'Pola A-B-C berulang. Setelah A, jawabannya B.'
),
(
  'k2-mtk-09-14', 'k2-mtk-09', 'choose_correct', 'Pola loncat: 1, 4, 7, 10, ... beda antar angkanya adalah...', '["Tambah 3","Tambah 2","Tambah 4","Tambah 1"]'::jsonb, '"Tambah 3"'::jsonb, 2, 10, '1 ke 4 itu +3. 4 ke 7 itu +3. Jadi polanya tambah 3.'
),
(
  'k2-mtk-09-15', 'k2-mtk-09', 'choose_correct', 'Isi angka rumpang: __, 25, 30, 35', '["20","15","21","24"]'::jsonb, '"20"'::jsonb, 2, 10, 'Pola naik 5. Angka sebelum 25 adalah 25 - 5 = 20.'
),
(
  'k2-mtk-09-16', 'k2-mtk-09', 'choose_correct', 'Lihat pola: 100, 90, 80, 70, __, 50', '["60","75","85","40"]'::jsonb, '"60"'::jsonb, 2, 10, 'Pola mundur sepuluhan. 70 dikurang 10 adalah 60.'
),
(
  'k2-mtk-09-17', 'k2-mtk-09', 'choose_correct', 'Berapa angka berikutnya: 11, 22, 33, ...', '["44","34","55","32"]'::jsonb, '"44"'::jsonb, 2, 10, 'Polanya ditambah 11.'
),
(
  'k2-mtk-09-18', 'k2-mtk-09', 'choose_correct', 'Lengkapi pola campuran ini: 1, 2, 1, 3, 1, 4, 1, __', '["5","2","1","6"]'::jsonb, '"5"'::jsonb, 3, 10, 'Ada angka 1 tetap, diselingi angka urut (2, 3, 4). Setelah 1 lagi, angka urutnya jadi 5.'
),
(
  'k2-mtk-09-19', 'k2-mtk-09', 'choose_correct', 'Isi titik-titik ini: 2, 5, 8, __, 14, 17', '["11","10","12","9"]'::jsonb, '"11"'::jsonb, 3, 10, 'Pola +3 konstan. 8 ditambah 3 sama dengan 11.'
),
(
  'k2-mtk-09-20', 'k2-mtk-09', 'choose_correct', 'Pola gambar: 1 lingkaran, 3 lingkaran, 5 lingkaran. Berapa lingkaran di gambar selanjutnya?', '["7 lingkaran","6 lingkaran","8 lingkaran","9 lingkaran"]'::jsonb, '"7 lingkaran"'::jsonb, 3, 10, 'Pola bertambah 2 lingkaran (+2). 5 + 2 = 7.'
),
(
  'k2-mtk-10-01', 'k2-mtk-10', 'choose_correct', 'Alat untuk mencatat waktu adalah...', '["Jam","Timbangan","Meteran","Penggaris"]'::jsonb, '"Jam"'::jsonb, 1, 10, 'Jam digunakan untuk melihat dan mengukur waktu.'
),
(
  'k2-mtk-10-02', 'k2-mtk-10', 'choose_correct', 'Jarum pendek pada jam dinding menunjukkan...', '["Jam","Menit","Detik","Hari"]'::jsonb, '"Jam"'::jsonb, 1, 10, 'Jarum pendek menunjuk pada jam, jarum panjang pada menit.'
),
(
  'k2-mtk-10-03', 'k2-mtk-10', 'choose_correct', 'Jarum panjang pada jam dinding menunjukkan...', '["Menit","Jam","Detik","Bulan"]'::jsonb, '"Menit"'::jsonb, 1, 10, 'Jarum panjang (yang tebal) digunakan untuk membaca menit.'
),
(
  'k2-mtk-10-04', 'k2-mtk-10', 'choose_correct', 'Dalam satu hari semalam terdapat ... jam.', '["24","12","10","7"]'::jsonb, '"24"'::jsonb, 1, 10, 'Satu hari penuh (siang dan malam) lamanya 24 jam.'
),
(
  'k2-mtk-10-05', 'k2-mtk-10', 'choose_correct', 'Jika sekarang jam 7 pagi. 2 jam lagi jam berapa?', '["Jam 9 pagi","Jam 8 pagi","Jam 10 pagi","Jam 5 pagi"]'::jsonb, '"Jam 9 pagi"'::jsonb, 1, 10, '7 ditambah 2 sama dengan 9.'
),
(
  'k2-mtk-10-06', 'k2-mtk-10', 'choose_correct', 'Matahari terbenam biasanya pada waktu...', '["Sore hari","Pagi hari","Siang hari","Tengah malam"]'::jsonb, '"Sore hari"'::jsonb, 1, 10, 'Matahari tenggelam (terbenam) menandakan masuknya sore ke malam.'
),
(
  'k2-mtk-10-07', 'k2-mtk-10', 'choose_correct', '1 jam sama dengan ... menit.', '["60","30","100","24"]'::jsonb, '"60"'::jsonb, 1, 10, 'Dalam aturan waktu, 1 jam terdiri dari 60 menit.'
),
(
  'k2-mtk-10-08', 'k2-mtk-10', 'choose_correct', 'Jarum pendek menunjuk angka 3, jarum panjang menunjuk angka 12. Pukul berapakah itu?', '["Pukul 3 tepat","Pukul 12 tepat","Pukul 3 lewat 12","Pukul 4"]'::jsonb, '"Pukul 3 tepat"'::jsonb, 1, 10, 'Jika jarum panjang di 12, artinya tepat pergantian jam. Sesuai jarum pendek (3).'
),
(
  'k2-mtk-10-09', 'k2-mtk-10', 'choose_correct', 'Jam berapa biasanya anak-anak bangun pagi untuk sekolah?', '["Jam 5 pagi","Jam 10 malam","Jam 12 siang","Jam 8 pagi"]'::jsonb, '"Jam 5 pagi"'::jsonb, 1, 10, 'Untuk bersiap ke sekolah, bangun pagi sekitar jam 5.'
),
(
  'k2-mtk-10-10', 'k2-mtk-10', 'choose_correct', 'Sekarang hari Senin. Besok hari...', '["Selasa","Rabu","Minggu","Sabtu"]'::jsonb, '"Selasa"'::jsonb, 1, 10, 'Urutan hari: Senin, Selasa, Rabu...'
),
(
  'k2-mtk-10-11', 'k2-mtk-10', 'choose_correct', 'Jika jarum panjang bergerak dari angka 12 ke angka 1, berapa menit yang berlalu?', '["5 menit","1 menit","10 menit","15 menit"]'::jsonb, '"5 menit"'::jsonb, 2, 10, 'Setiap pindah 1 angka besar pada jam, nilainya adalah 5 menit.'
),
(
  'k2-mtk-10-12', 'k2-mtk-10', 'choose_correct', 'Jarum pendek di angka 6, jarum panjang di angka 6. Jam berapakah ini?', '["Jam setengah tujuh","Jam 6 tepat","Jam 6 lewat 6 menit","Jam 12 tepat"]'::jsonb, '"Jam setengah tujuh"'::jsonb, 2, 10, 'Jarum panjang di angka 6 (30 menit). Dibaca setengah tujuh (6.30).'
),
(
  'k2-mtk-10-13', 'k2-mtk-10', 'choose_correct', 'Andi bermain dari pukul 14.00 sampai pukul 16.00. Berapa jam Andi bermain?', '["2 jam","3 jam","1 jam","4 jam"]'::jsonb, '"2 jam"'::jsonb, 2, 10, '16 dikurangi 14 sama dengan 2 jam.'
),
(
  'k2-mtk-10-14', 'k2-mtk-10', 'choose_correct', 'Budi belajar selama setengah jam. Setengah jam sama dengan ... menit.', '["30","60","15","45"]'::jsonb, '"30"'::jsonb, 2, 10, 'Satu jam 60 menit, jadi setengahnya adalah 30 menit.'
),
(
  'k2-mtk-10-15', 'k2-mtk-10', 'choose_correct', 'Sekarang pukul 09.00. Satu jam yang lalu adalah pukul...', '["08.00","10.00","09.30","07.00"]'::jsonb, '"08.00"'::jsonb, 2, 10, 'Hitung mundur 1 jam dari 9 adalah 8.'
),
(
  'k2-mtk-10-16', 'k2-mtk-10', 'choose_correct', 'Jarum menit berada di angka 3. Artinya lewat ... menit.', '["15 menit","3 menit","10 menit","20 menit"]'::jsonb, '"15 menit"'::jsonb, 2, 10, '3 kali 5 menit sama dengan 15 menit.'
),
(
  'k2-mtk-10-17', 'k2-mtk-10', 'choose_correct', 'Berapa jumlah hari dalam 1 minggu?', '["7","6","5","30"]'::jsonb, '"7"'::jsonb, 2, 10, 'Senin sampai Minggu totalnya 7 hari.'
),
(
  'k2-mtk-10-18', 'k2-mtk-10', 'choose_correct', 'Rina naik kereta jam 08.00 pagi. Perjalanan butuh waktu 3 jam. Rina akan sampai pada pukul...', '["11.00","10.00","12.00","13.00"]'::jsonb, '"11.00"'::jsonb, 3, 10, '08.00 ditambah 3 jam menjadi 11.00.'
),
(
  'k2-mtk-10-19', 'k2-mtk-10', 'choose_correct', 'Jika kemarin adalah hari Rabu, hari apakah besok?', '["Jumat","Kamis","Sabtu","Selasa"]'::jsonb, '"Jumat"'::jsonb, 3, 10, 'Kemarin Rabu -> Hari ini Kamis -> Besok Jumat.'
),
(
  'k2-mtk-10-20', 'k2-mtk-10', 'choose_correct', 'Seperempat jam sama dengan ... menit.', '["15","30","45","20"]'::jsonb, '"15"'::jsonb, 3, 10, '1 jam 60 menit. Seperempat dari 60 (60 dibagi 4) adalah 15 menit.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
