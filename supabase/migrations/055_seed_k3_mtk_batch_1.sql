
-- Migration: 055_seed_k3_mtk_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k3-mtk-01 sampai 09 (Total 180 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k3-mtk-01-01', 'k3-mtk-01', 'choose_correct', 'Bilangan 234 dibaca...', '["Dua ratus tiga puluh empat","Dua tiga empat","Dua ratus empat puluh tiga","Dua ratus tiga empat"]'::jsonb, '"Dua ratus tiga puluh empat"'::jsonb, 1, 10, '234 dibaca Dua ratus tiga puluh empat.'
),
(
  'k3-mtk-01-02', 'k3-mtk-01', 'choose_correct', 'Lambang bilangan "Lima ratus enam belas" adalah...', '["506","516","560","561"]'::jsonb, '"516"'::jsonb, 1, 10, 'Lima ratus (500) enam belas (16) ditulis 516.'
),
(
  'k3-mtk-01-03', 'k3-mtk-01', 'choose_correct', 'Bilangan 705 dibaca...', '["Tujuh ratus lima puluh","Tujuh ratus lima","Tujuh lima","Tujuh ratus lima belas"]'::jsonb, '"Tujuh ratus lima"'::jsonb, 1, 10, 'Tidak ada angka di tempat puluhan, jadi dibaca Tujuh ratus lima.'
),
(
  'k3-mtk-01-04', 'k3-mtk-01', 'choose_correct', 'Lambang bilangan "Delapan ratus dua puluh" adalah...', '["802","820","812","280"]'::jsonb, '"820"'::jsonb, 1, 10, 'Delapan ratus (800) dua puluh (20) ditulis 820.'
),
(
  'k3-mtk-01-05', 'k3-mtk-01', 'choose_correct', 'Setelah bilangan 499 adalah bilangan...', '["498","500","490","501"]'::jsonb, '"500"'::jsonb, 1, 10, 'Setelah 499 adalah 500.'
),
(
  'k3-mtk-01-06', 'k3-mtk-01', 'choose_correct', 'Sebelum bilangan 300 adalah bilangan...', '["301","299","200","290"]'::jsonb, '"299"'::jsonb, 1, 10, 'Satu angka sebelum 300 adalah 299.'
),
(
  'k3-mtk-01-07', 'k3-mtk-01', 'choose_correct', 'Lengkapilah urutan berikut: 120, 121, ___, 123.', '["124","122","125","130"]'::jsonb, '"122"'::jsonb, 1, 10, 'Setelah 121 adalah 122.'
),
(
  'k3-mtk-01-08', 'k3-mtk-01', 'choose_correct', 'Lengkapilah urutan mundur berikut: 500, 499, ___, 497.', '["498","501","496","490"]'::jsonb, '"498"'::jsonb, 1, 10, 'Sebelum 499 adalah 498.'
),
(
  'k3-mtk-01-09', 'k3-mtk-01', 'choose_correct', 'Bilangan ganjil setelah 101 adalah...', '["102","103","104","105"]'::jsonb, '"103"'::jsonb, 1, 10, '102 itu genap. Ganjil berikutnya adalah 103.'
),
(
  'k3-mtk-01-10', 'k3-mtk-01', 'choose_correct', 'Bilangan genap sebelum 250 adalah...', '["248","249","251","252"]'::jsonb, '"248"'::jsonb, 1, 10, '249 itu ganjil. Genap sebelumnya adalah 248.'
),
(
  'k3-mtk-01-11', 'k3-mtk-01', 'choose_correct', 'Lengkapi deret lompat dua: 110, 112, 114, ___, 118.', '["115","116","117","120"]'::jsonb, '"116"'::jsonb, 2, 10, '114 + 2 = 116.'
),
(
  'k3-mtk-01-12', 'k3-mtk-01', 'choose_correct', 'Lengkapi deret lompat lima: 320, 325, ___, 335.', '["326","330","340","328"]'::jsonb, '"330"'::jsonb, 2, 10, '325 + 5 = 330.'
),
(
  'k3-mtk-01-13', 'k3-mtk-01', 'choose_correct', 'Lengkapi deret lompat sepuluh: 450, 460, 470, ___, 490.', '["475","480","500","485"]'::jsonb, '"480"'::jsonb, 2, 10, '470 + 10 = 480.'
),
(
  'k3-mtk-01-14', 'k3-mtk-01', 'choose_correct', 'Lambang bilangan "Sembilan ratus sembilan" adalah...', '["900","909","990","999"]'::jsonb, '"909"'::jsonb, 2, 10, '9 di ratusan, 0 di puluhan, 9 di satuan.'
),
(
  'k3-mtk-01-15', 'k3-mtk-01', 'choose_correct', 'Bilangan kelipatan 5 yang berada di antara 201 dan 209 adalah...', '["202","205","208","210"]'::jsonb, '"205"'::jsonb, 2, 10, 'Kelipatan 5 selalu berakhiran 0 atau 5. Angka di antaranya adalah 205.'
),
(
  'k3-mtk-01-16', 'k3-mtk-01', 'choose_correct', 'Tono menulis angka "tiga ratus empat belas" menjadi 341. Apakah Tono benar?', '["Benar","Salah, seharusnya 314","Salah, seharusnya 304","Salah, seharusnya 340"]'::jsonb, '"Salah, seharusnya 314"'::jsonb, 2, 10, 'Tiga ratus empat belas ditulis 314.'
),
(
  'k3-mtk-01-17', 'k3-mtk-01', 'choose_correct', 'Bilangan 654 dibaca...', '["Enam ratus lima empat","Enam ratus lima puluh empat","Enam lima empat","Enam ratus empat puluh lima"]'::jsonb, '"Enam ratus lima puluh empat"'::jsonb, 2, 10, '600 (enam ratus) 50 (lima puluh) 4 (empat).'
),
(
  'k3-mtk-01-18', 'k3-mtk-01', 'choose_correct', 'Berapa banyak bilangan genap antara 100 dan 110?', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 3, 10, 'Di antara 100 dan 110 ada: 102, 104, 106, 108. Total 4 bilangan.'
),
(
  'k3-mtk-01-19', 'k3-mtk-01', 'choose_correct', 'Aku adalah bilangan 3 angka. Angka ratusanku 7. Angka puluhanku kurang 2 dari angka ratusanku. Angka satuanku 0. Berapakah aku?', '["720","750","790","702"]'::jsonb, '"750"'::jsonb, 3, 10, 'Ratusan = 7. Puluhan = 7 - 2 = 5. Satuan = 0. Jadi 750.'
),
(
  'k3-mtk-01-20', 'k3-mtk-01', 'choose_correct', 'Dalam hitung mundur lompat tiga: 300, 297, 294, ___, 288. Angka yang hilang adalah...', '["290","291","292","293"]'::jsonb, '"291"'::jsonb, 3, 10, '294 - 3 = 291.'
),
(
  'k3-mtk-02-01', 'k3-mtk-02', 'choose_correct', 'Pada bilangan 456, angka 5 menempati tempat...', '["Satuan","Puluhan","Ratusan","Ribuan"]'::jsonb, '"Puluhan"'::jsonb, 1, 10, '4 (Ratusan), 5 (Puluhan), 6 (Satuan).'
),
(
  'k3-mtk-02-02', 'k3-mtk-02', 'choose_correct', 'Pada bilangan 812, angka 8 menempati tempat...', '["Satuan","Puluhan","Ratusan","Ribuan"]'::jsonb, '"Ratusan"'::jsonb, 1, 10, 'Angka terdepan dari 3 digit adalah ratusan.'
),
(
  'k3-mtk-02-03', 'k3-mtk-02', 'choose_correct', 'Nilai angka 7 pada bilangan 379 adalah...', '["7","70","700","7.000"]'::jsonb, '"70"'::jsonb, 1, 10, 'Angka 7 berada di tempat puluhan, nilainya 70.'
),
(
  'k3-mtk-02-04', 'k3-mtk-02', 'choose_correct', 'Nilai angka 9 pada bilangan 905 adalah...', '["9","90","900","9.000"]'::jsonb, '"900"'::jsonb, 1, 10, 'Angka 9 berada di tempat ratusan, nilainya 900.'
),
(
  'k3-mtk-02-05', 'k3-mtk-02', 'choose_correct', 'Bentuk panjang dari bilangan 234 adalah...', '["200 + 30 + 4","20 + 30 + 4","200 + 3 + 4","2 + 3 + 4"]'::jsonb, '"200 + 30 + 4"'::jsonb, 1, 10, 'Dua ratus ditambah tiga puluh ditambah empat.'
),
(
  'k3-mtk-02-06', 'k3-mtk-02', 'choose_correct', '600 + 50 + 2 = ...', '["652","625","562","256"]'::jsonb, '"652"'::jsonb, 1, 10, 'Gabungan dari nilai ratusan, puluhan, dan satuan tersebut adalah 652.'
),
(
  'k3-mtk-02-07', 'k3-mtk-02', 'choose_correct', 'Angka yang menempati tempat satuan pada bilangan 780 adalah...', '["7","8","0","78"]'::jsonb, '"0"'::jsonb, 1, 10, 'Digit terakhir di sebelah kanan adalah satuan, yaitu 0.'
),
(
  'k3-mtk-02-08', 'k3-mtk-02', 'choose_correct', 'Pada bilangan 199, angka yang bernilai 100 adalah angka...', '["1","9","Kedua 9","Tidak ada"]'::jsonb, '"1"'::jsonb, 1, 10, 'Angka 1 berada di posisi ratusan.'
),
(
  'k3-mtk-02-09', 'k3-mtk-02', 'choose_correct', 'Bentuk panjang dari 507 adalah...', '["500 + 70","500 + 7","50 + 7","5 + 0 + 7"]'::jsonb, '"500 + 7"'::jsonb, 1, 10, '5 ratusan, 0 puluhan, 7 satuan.'
),
(
  'k3-mtk-02-10', 'k3-mtk-02', 'choose_correct', '8 ratusan + 3 puluhan + 0 satuan = ...', '["803","830","380","83"]'::jsonb, '"830"'::jsonb, 1, 10, 'Membentuk angka 830.'
),
(
  'k3-mtk-02-11', 'k3-mtk-02', 'choose_correct', 'Selisih nilai angka 6 dan 2 pada bilangan 652 adalah...', '["4","598","602","650"]'::jsonb, '"598"'::jsonb, 2, 10, 'Nilai 6 = 600. Nilai 2 = 2. Selisih = 600 - 2 = 598.'
),
(
  'k3-mtk-02-12', 'k3-mtk-02', 'choose_correct', 'Pada bilangan 444, nilai angka 4 yang terletak di tengah adalah...', '["4","40","400","44"]'::jsonb, '"40"'::jsonb, 2, 10, 'Angka di tengah adalah posisi puluhan, nilainya 40.'
),
(
  'k3-mtk-02-13', 'k3-mtk-02', 'choose_correct', 'Jumlah nilai angka 3 dan 5 pada bilangan 315 adalah...', '["8","350","305","35"]'::jsonb, '"305"'::jsonb, 2, 10, 'Nilai 3 = 300. Nilai 5 = 5. Jumlah = 300 + 5 = 305.'
),
(
  'k3-mtk-02-14', 'k3-mtk-02', 'choose_correct', 'Jika kamu menukar posisi angka ratusan dan satuan pada bilangan 257, bilangan baru yang terbentuk adalah...', '["752","527","275","725"]'::jsonb, '"752"'::jsonb, 2, 10, '2 di ratusan ditukar dengan 7 di satuan menjadi 752.'
),
(
  'k3-mtk-02-15', 'k3-mtk-02', 'choose_correct', 'Aku bilangan 3 angka. Nilai ratusanku sama dengan 4 + 4. Nilai puluhanku 0. Nilai satuanku sama dengan nilai ratusanku dikurangi 3. Aku adalah...', '["805","850","508","803"]'::jsonb, '"805"'::jsonb, 2, 10, 'Ratusan = 8. Puluhan = 0. Satuan = 8 - 3 = 5. Jadi 805.'
),
(
  'k3-mtk-02-16', 'k3-mtk-02', 'choose_correct', 'Bilangan 7 ratusan + 15 puluhan + 3 satuan sama dengan...', '["7153","718","853","753"]'::jsonb, '"853"'::jsonb, 2, 10, '700 + 150 + 3 = 853.'
),
(
  'k3-mtk-02-17', 'k3-mtk-02', 'choose_correct', 'Manakah bentuk panjang yang SALAH?', '["345 = 300 + 40 + 5","602 = 600 + 20","910 = 900 + 10","111 = 100 + 10 + 1"]'::jsonb, '"602 = 600 + 20"'::jsonb, 2, 10, 'Seharusnya 602 = 600 + 2 (bukan 20).'
),
(
  'k3-mtk-02-18', 'k3-mtk-02', 'choose_correct', 'Andi memiliki bilangan 568. Jika angka puluhannya ditambah 2 dan angka satuannya dikurangi 4, bilangan tersebut menjadi...', '["584","544","764","582"]'::jsonb, '"584"'::jsonb, 3, 10, 'Puluhan 6+2=8. Satuan 8-4=4. Jadi 584.'
),
(
  'k3-mtk-02-19', 'k3-mtk-02', 'choose_correct', 'Bilangan terbesar yang dapat dibentuk dari angka 2, 8, dan 5 tanpa pengulangan adalah...', '["258","825","852","582"]'::jsonb, '"852"'::jsonb, 3, 10, 'Susun angka dari yang terbesar ke terkecil: 8, 5, 2.'
),
(
  'k3-mtk-02-20', 'k3-mtk-02', 'choose_correct', 'Bilangan terkecil ganjil yang dapat dibentuk dari angka 4, 7, dan 6 tanpa pengulangan adalah...', '["467","476","647","746"]'::jsonb, '"467"'::jsonb, 3, 10, 'Terkecil = angka depan 4. Sisa 6,7. Karena harus ganjil, belakangnya harus 7. Jadi 467.'
),
(
  'k3-mtk-03-01', 'k3-mtk-03', 'choose_correct', 'Bandingkan: 350 ... 305', '["< (Kurang dari)","> (Lebih dari)","= (Sama dengan)","+"]'::jsonb, '"> (Lebih dari)"'::jsonb, 1, 10, '350 lebih besar daripada 305.'
),
(
  'k3-mtk-03-02', 'k3-mtk-03', 'choose_correct', 'Bandingkan: 125 ... 215', '["< (Kurang dari)","> (Lebih dari)","= (Sama dengan)","+"]'::jsonb, '"< (Kurang dari)"'::jsonb, 1, 10, 'Ratusan 1 lebih kecil daripada ratusan 2.'
),
(
  'k3-mtk-03-03', 'k3-mtk-03', 'choose_correct', 'Bilangan mana yang paling besar di antara 450, 405, 540?', '["450","405","540","Semua sama"]'::jsonb, '"540"'::jsonb, 1, 10, 'Angka ratusan 5 paling besar.'
),
(
  'k3-mtk-03-04', 'k3-mtk-03', 'choose_correct', 'Bilangan mana yang paling kecil di antara 870, 780, 807?', '["870","780","807","Semua sama"]'::jsonb, '"780"'::jsonb, 1, 10, 'Angka ratusan 7 paling kecil.'
),
(
  'k3-mtk-03-05', 'k3-mtk-03', 'choose_correct', 'Urutkan dari yang terkecil: 230, 210, 250', '["210, 230, 250","250, 230, 210","210, 250, 230","230, 210, 250"]'::jsonb, '"210, 230, 250"'::jsonb, 1, 10, '210 < 230 < 250.'
),
(
  'k3-mtk-03-06', 'k3-mtk-03', 'choose_correct', 'Urutkan dari yang terbesar: 600, 800, 700', '["600, 700, 800","800, 700, 600","800, 600, 700","700, 800, 600"]'::jsonb, '"800, 700, 600"'::jsonb, 1, 10, '800 > 700 > 600.'
),
(
  'k3-mtk-03-07', 'k3-mtk-03', 'choose_correct', '345 ... 345', '["<",">","=","+"]'::jsonb, '"="'::jsonb, 1, 10, 'Kedua angka sama besar.'
),
(
  'k3-mtk-03-08', 'k3-mtk-03', 'choose_correct', 'Manakah pernyataan yang BENAR?', '["150 > 200","320 < 302","450 = 405","510 > 501"]'::jsonb, '"510 > 501"'::jsonb, 1, 10, '510 memang lebih besar dari 501.'
),
(
  'k3-mtk-03-09', 'k3-mtk-03', 'choose_correct', 'Angka ratusannya sama (4). Angka puluhannya sama (2). Satuan A adalah 5, satuan B adalah 8. Maka A ... B', '["Lebih besar","Lebih kecil","Sama dengan","Tidak tahu"]'::jsonb, '"Lebih kecil"'::jsonb, 1, 10, '425 < 428.'
),
(
  'k3-mtk-03-10', 'k3-mtk-03', 'choose_correct', 'Manakah yang lebih besar: 999 atau 1.000?', '["999","1.000","Sama besar","Tidak bisa dibandingkan"]'::jsonb, '"1.000"'::jsonb, 1, 10, '1.000 memiliki 4 digit, lebih besar dari 3 digit.'
),
(
  'k3-mtk-03-11', 'k3-mtk-03', 'choose_correct', 'Urutkan bilangan berikut dari yang terkecil: 567, 576, 657, 675', '["567, 576, 657, 675","675, 657, 576, 567","576, 567, 657, 675","567, 657, 576, 675"]'::jsonb, '"567, 576, 657, 675"'::jsonb, 2, 10, 'Lihat ratusan: 5 lalu 6. Pada ratusan 5, puluhan 6 < 7. Pada ratusan 6, puluhan 5 < 7.'
),
(
  'k3-mtk-03-12', 'k3-mtk-03', 'choose_correct', 'Aku berada di antara 340 dan 350. Aku bilangan ganjil. Angka satuanku lebih dari 7. Siapakah aku?', '["347","348","349","345"]'::jsonb, '"349"'::jsonb, 2, 10, 'Ganjil antara 340-350: 341, 343, 345, 347, 349. Satuan > 7 adalah 349.'
),
(
  'k3-mtk-03-13', 'k3-mtk-03', 'choose_correct', 'Ibu membeli tepung 250 gram, gula 205 gram, dan margarin 255 gram. Barang apakah yang paling berat?', '["Tepung","Gula","Margarin","Sama semua"]'::jsonb, '"Margarin"'::jsonb, 2, 10, '255 > 250 > 205.'
),
(
  'k3-mtk-03-14', 'k3-mtk-03', 'choose_correct', 'Jika kamu melompat mundur sebanyak 10 dari 405, kamu akan berada pada angka...', '["415","395","390","400"]'::jsonb, '"395"'::jsonb, 2, 10, '405 - 10 = 395.'
),
(
  'k3-mtk-03-15', 'k3-mtk-03', 'choose_correct', 'Manakah yang salah urutannya (dari kecil ke besar)?', '["110, 120, 130","405, 415, 425","760, 750, 740","890, 891, 892"]'::jsonb, '"760, 750, 740"'::jsonb, 2, 10, '760, 750, 740 adalah urutan dari besar ke kecil (menurun).'
),
(
  'k3-mtk-03-16', 'k3-mtk-03', 'choose_correct', 'Bilangan kelipatan 10 yang kurang dari 320 tetapi lebih dari 290 adalah...', '["300 dan 310","290 dan 300","310 dan 320","290, 300, 310"]'::jsonb, '"300 dan 310"'::jsonb, 2, 10, 'Di antara 290 dan 320 adalah 300 dan 310.'
),
(
  'k3-mtk-03-17', 'k3-mtk-03', 'choose_correct', 'Berapakah selisih (beda) antara bilangan terbesar dan terkecil dari: 105, 510, 150?', '["405","50","360","450"]'::jsonb, '"405"'::jsonb, 2, 10, 'Terbesar 510, terkecil 105. 510 - 105 = 405.'
),
(
  'k3-mtk-03-18', 'k3-mtk-03', 'choose_correct', 'Budi menyusun 4 bilangan ganjil berurutan mulai dari 401. Bilangan ke-4 dalam barisan tersebut adalah...', '["405","407","409","411"]'::jsonb, '"407"'::jsonb, 3, 10, '401, 403, 405, 407. Bilangan ke-4 adalah 407.'
),
(
  'k3-mtk-03-19', 'k3-mtk-03', 'choose_correct', 'Tono membandingkan bilangan: A = 8 ratusan + 15 puluhan; B = 9 ratusan + 4 satuan. Manakah pernyataan yang benar?', '["A > B","A < B","A = B","Tidak bisa dibandingkan"]'::jsonb, '"A > B"'::jsonb, 3, 10, 'A = 800 + 150 = 950. B = 900 + 4 = 904. 950 > 904.'
),
(
  'k3-mtk-03-20', 'k3-mtk-03', 'choose_correct', 'Ada 5 bilangan berurutan. Bilangan ketiganya (yang di tengah) adalah 250. Berapa jumlah bilangan pertama dan bilangan terakhir?', '["498","500","502","450"]'::jsonb, '"500"'::jsonb, 3, 10, 'Deret: 248, 249, 250, 251, 252. Awal 248 + Akhir 252 = 500.'
),
(
  'k3-mtk-04-01', 'k3-mtk-04', 'choose_correct', '120 + 200 = ...', '["320","300","220","420"]'::jsonb, '"320"'::jsonb, 1, 10, '100 + 200 = 300, tambah 20 jadi 320.'
),
(
  'k3-mtk-04-02', 'k3-mtk-04', 'choose_correct', '345 + 10 = ...', '["350","355","345","445"]'::jsonb, '"355"'::jsonb, 1, 10, 'Hanya angka puluhannya bertambah 1.'
),
(
  'k3-mtk-04-03', 'k3-mtk-04', 'choose_correct', '150 + 150 = ...', '["200","250","300","350"]'::jsonb, '"300"'::jsonb, 1, 10, '100+100=200, 50+50=100. Total 300.'
),
(
  'k3-mtk-04-04', 'k3-mtk-04', 'choose_correct', '215 + 102 = ...', '["317","327","307","417"]'::jsonb, '"317"'::jsonb, 1, 10, '200+100=300, 15+2=17. Jadi 317.'
),
(
  'k3-mtk-04-05', 'k3-mtk-04', 'choose_correct', '600 + 250 = ...', '["800","850","750","950"]'::jsonb, '"850"'::jsonb, 1, 10, '600 + 200 = 800, ditambah 50 jadi 850.'
),
(
  'k3-mtk-04-06', 'k3-mtk-04', 'choose_correct', '400 + 400 = ...', '["600","700","800","900"]'::jsonb, '"800"'::jsonb, 1, 10, 'Empat ditambah empat adalah delapan.'
),
(
  'k3-mtk-04-07', 'k3-mtk-04', 'choose_correct', 'Hitung bersusun: 123 + 234 = ...', '["347","357","457","367"]'::jsonb, '"357"'::jsonb, 1, 10, '1+2=3, 2+3=5, 3+4=7. Jadi 357.'
),
(
  'k3-mtk-04-08', 'k3-mtk-04', 'choose_correct', 'Budi punya 100 kelereng. Diberi ayah 150 kelereng. Jumlah kelereng Budi...', '["200","250","300","150"]'::jsonb, '"250"'::jsonb, 1, 10, '100 + 150 = 250.'
),
(
  'k3-mtk-04-09', 'k3-mtk-04', 'choose_correct', '205 + 50 = ...', '["250","255","305","355"]'::jsonb, '"255"'::jsonb, 1, 10, '205 ditambah 50 jadi 255.'
),
(
  'k3-mtk-04-10', 'k3-mtk-04', 'choose_correct', '500 + 321 = ...', '["821","801","721","831"]'::jsonb, '"821"'::jsonb, 1, 10, '500 + 300 = 800, ditambah 21 jadi 821.'
),
(
  'k3-mtk-04-11', 'k3-mtk-04', 'choose_correct', '275 + 135 = ...', '["310","400","410","420"]'::jsonb, '"410"'::jsonb, 2, 10, '5+5=10 (simpan 1). 1+7+3=11 (simpan 1). 1+2+1=4. Jadi 410.'
),
(
  'k3-mtk-04-12', 'k3-mtk-04', 'choose_correct', 'Ibu panen 345 buah mangga pada hari Senin, dan 280 buah pada hari Selasa. Total mangga ibu adalah...', '["625","615","525","635"]'::jsonb, '"625"'::jsonb, 2, 10, '345 + 280 = 625.'
),
(
  'k3-mtk-04-13', 'k3-mtk-04', 'choose_correct', 'Angka 450 jika ditambah 260 hasilnya adalah...', '["610","710","700","810"]'::jsonb, '"710"'::jsonb, 2, 10, '400+200=600. 50+60=110. 600+110=710.'
),
(
  'k3-mtk-04-14', 'k3-mtk-04', 'choose_correct', '199 + 199 = ...', '["398","388","400","298"]'::jsonb, '"398"'::jsonb, 2, 10, '(200-1) + (200-1) = 400 - 2 = 398.'
),
(
  'k3-mtk-04-15', 'k3-mtk-04', 'choose_correct', 'Berapakah hasil dari 250 + 175 + 125?', '["450","500","550","600"]'::jsonb, '"550"'::jsonb, 2, 10, '175 + 125 = 300. Lalu 250 + 300 = 550.'
),
(
  'k3-mtk-04-16', 'k3-mtk-04', 'choose_correct', '... + 350 = 800. Angka yang tepat untuk mengisi titik-titik adalah...', '["400","450","500","550"]'::jsonb, '"450"'::jsonb, 2, 10, '800 - 350 = 450.'
),
(
  'k3-mtk-04-17', 'k3-mtk-04', 'choose_correct', 'Peternak memiliki 516 ayam betina dan 294 ayam jantan. Total ayam seluruhnya...', '["710","800","810","820"]'::jsonb, '"810"'::jsonb, 2, 10, '516 + 294 = 810.'
),
(
  'k3-mtk-04-18', 'k3-mtk-04', 'choose_correct', 'Tono menambahkan 3 bilangan: 105, 235, dan sebuah bilangan misteri. Hasilnya 500. Berapakah bilangan misteri tersebut?', '["150","160","170","180"]'::jsonb, '"160"'::jsonb, 3, 10, '105 + 235 = 340. 500 - 340 = 160.'
),
(
  'k3-mtk-04-19', 'k3-mtk-04', 'choose_correct', 'Jumlah uang Beni Rp450. Uang Susi lebih banyak Rp175 dari uang Beni. Berapa jumlah uang mereka berdua?', '["625","1.075","800","1.050"]'::jsonb, '"1.075"'::jsonb, 3, 10, 'Uang Susi = 450 + 175 = 625. Jumlah berdua = 450 + 625 = 1.075.'
),
(
  'k3-mtk-04-20', 'k3-mtk-04', 'choose_correct', 'Dua buah bilangan berurutan jika dijumlahkan hasilnya 241. Kedua bilangan itu adalah...', '["110 dan 111","120 dan 121","130 dan 131","115 dan 116"]'::jsonb, '"120 dan 121"'::jsonb, 3, 10, '120 + 121 = 241.'
),
(
  'k3-mtk-05-01', 'k3-mtk-05', 'choose_correct', '300 - 100 = ...', '["100","200","300","400"]'::jsonb, '"200"'::jsonb, 1, 10, '3 - 1 = 2, ditambah ratusan jadi 200.'
),
(
  'k3-mtk-05-02', 'k3-mtk-05', 'choose_correct', '450 - 50 = ...', '["400","410","350","500"]'::jsonb, '"400"'::jsonb, 1, 10, '450 dikurangi puluhannya jadi 400.'
),
(
  'k3-mtk-05-03', 'k3-mtk-05', 'choose_correct', '250 - 150 = ...', '["50","100","150","200"]'::jsonb, '"100"'::jsonb, 1, 10, '250 - 150 = 100.'
),
(
  'k3-mtk-05-04', 'k3-mtk-05', 'choose_correct', '500 - 200 = ...', '["100","200","300","400"]'::jsonb, '"300"'::jsonb, 1, 10, '5 - 2 = 3.'
),
(
  'k3-mtk-05-05', 'k3-mtk-05', 'choose_correct', '175 - 75 = ...', '["75","100","125","150"]'::jsonb, '"100"'::jsonb, 1, 10, 'Sisa nilai ratusannya saja yaitu 100.'
),
(
  'k3-mtk-05-06', 'k3-mtk-05', 'choose_correct', '780 - 80 = ...', '["600","700","800","780"]'::jsonb, '"700"'::jsonb, 1, 10, 'Sisa nilai ratusannya yaitu 700.'
),
(
  'k3-mtk-05-07', 'k3-mtk-05', 'choose_correct', 'Ada 350 lembar kertas. Dipakai 120 lembar. Sisanya adalah...', '["210","220","230","240"]'::jsonb, '"230"'::jsonb, 1, 10, '300-100=200, 50-20=30. Jadi 230.'
),
(
  'k3-mtk-05-08', 'k3-mtk-05', 'choose_correct', '689 - 345 = ...', '["334","344","354","364"]'::jsonb, '"344"'::jsonb, 1, 10, 'Tanpa meminjam: 6-3=3, 8-4=4, 9-5=4. Jadi 344.'
),
(
  'k3-mtk-05-09', 'k3-mtk-05', 'choose_correct', '856 - 450 = ...', '["406","416","306","316"]'::jsonb, '"406"'::jsonb, 1, 10, '800-400=400, 56-50=6. Jadi 406.'
),
(
  'k3-mtk-05-10', 'k3-mtk-05', 'choose_correct', '990 - 900 = ...', '["0","90","9","99"]'::jsonb, '"90"'::jsonb, 1, 10, 'Hanya sisa puluhannya yaitu 90.'
),
(
  'k3-mtk-05-11', 'k3-mtk-05', 'choose_correct', '425 - 150 = ...', '["250","275","300","325"]'::jsonb, '"275"'::jsonb, 2, 10, 'Karena 25 < 50, pinjam dari ratusan. 425 - 150 = 275.'
),
(
  'k3-mtk-05-12', 'k3-mtk-05', 'choose_correct', '500 - 125 = ...', '["350","375","425","475"]'::jsonb, '"375"'::jsonb, 2, 10, 'Pinjam berantai. 500 - 100 = 400. 400 - 25 = 375.'
),
(
  'k3-mtk-05-13', 'k3-mtk-05', 'choose_correct', 'Budi memiliki 810 kelereng. Ia kalah 345 kelereng. Sisa kelereng Budi...', '["465","455","565","555"]'::jsonb, '"465"'::jsonb, 2, 10, '810 - 345 = 465.'
),
(
  'k3-mtk-05-14', 'k3-mtk-05', 'choose_correct', '805 - 296 = ...', '["509","519","609","619"]'::jsonb, '"509"'::jsonb, 2, 10, 'Satuan 5-6 pinjam puluhan, puluhan 0 pinjam ratusan. 805 - 296 = 509.'
),
(
  'k3-mtk-05-15', 'k3-mtk-05', 'choose_correct', 'Selisih antara 900 dan 455 adalah...', '["435","445","455","545"]'::jsonb, '"445"'::jsonb, 2, 10, '900 - 455 = 445.'
),
(
  'k3-mtk-05-16', 'k3-mtk-05', 'choose_correct', '800 - ... = 350. Angka di titik-titik adalah...', '["400","450","500","550"]'::jsonb, '"450"'::jsonb, 2, 10, '800 - 350 = 450.'
),
(
  'k3-mtk-05-17', 'k3-mtk-05', 'choose_correct', 'Pak Budi memanen 735 buah apel. Sebanyak 280 buah dijual ke pasar. Berapa buah apel yang tersisa?', '["455","465","555","565"]'::jsonb, '"455"'::jsonb, 2, 10, '735 - 280 = 455.'
),
(
  'k3-mtk-05-18', 'k3-mtk-05', 'choose_correct', 'Ani punya 500 manik-manik. Ia memakai 175 manik-manik untuk kalung, dan 150 manik-manik untuk gelang. Sisa manik-manik Ani adalah...', '["150","175","200","225"]'::jsonb, '"175"'::jsonb, 3, 10, 'Yang dipakai: 175 + 150 = 325. Sisanya: 500 - 325 = 175.'
),
(
  'k3-mtk-05-19', 'k3-mtk-05', 'choose_correct', 'Bilangan A adalah 650. Bilangan B lebih kecil 275 dari bilangan A. Berapakah jumlah bilangan A dan B?', '["375","925","1.025","1.125"]'::jsonb, '"1.025"'::jsonb, 3, 10, 'B = 650 - 275 = 375. A + B = 650 + 375 = 1.025.'
),
(
  'k3-mtk-05-20', 'k3-mtk-05', 'choose_correct', 'Aku adalah sisa dari pengurangan 1.000 dengan jumlah (345 + 455). Berapakah aku?', '["100","200","300","400"]'::jsonb, '"200"'::jsonb, 3, 10, '345 + 455 = 800. 1.000 - 800 = 200.'
),
(
  'k3-mtk-06-01', 'k3-mtk-06', 'choose_correct', 'Bentuk perkalian dari 3 + 3 + 3 + 3 adalah...', '["3 x 3","4 x 3","3 x 4","4 x 4"]'::jsonb, '"4 x 3"'::jsonb, 1, 10, 'Angka 3 diulang 4 kali, maka ditulis 4 x 3.'
),
(
  'k3-mtk-06-02', 'k3-mtk-06', 'choose_correct', 'Bentuk perkalian dari 5 + 5 + 5 adalah...', '["3 x 5","5 x 3","5 x 5","3 x 3"]'::jsonb, '"3 x 5"'::jsonb, 1, 10, 'Angka 5 diulang 3 kali, maka ditulis 3 x 5.'
),
(
  'k3-mtk-06-03', 'k3-mtk-06', 'choose_correct', 'Hasil dari 4 x 2 adalah...', '["6","8","10","12"]'::jsonb, '"8"'::jsonb, 1, 10, '2 + 2 + 2 + 2 = 8.'
),
(
  'k3-mtk-06-04', 'k3-mtk-06', 'choose_correct', 'Hasil dari 3 x 5 adalah...', '["8","12","15","18"]'::jsonb, '"15"'::jsonb, 1, 10, '5 + 5 + 5 = 15.'
),
(
  'k3-mtk-06-05', 'k3-mtk-06', 'choose_correct', '2 x 8 = ...', '["10","14","16","18"]'::jsonb, '"16"'::jsonb, 1, 10, '8 + 8 = 16.'
),
(
  'k3-mtk-06-06', 'k3-mtk-06', 'choose_correct', 'Semua bilangan jika dikalikan 0 hasilnya adalah...', '["1","0","Bilangan itu sendiri","10"]'::jsonb, '"0"'::jsonb, 1, 10, 'Sifat perkalian dengan 0 selalu menghasilkan 0.'
),
(
  'k3-mtk-06-07', 'k3-mtk-06', 'choose_correct', '5 x 1 = ...', '["1","5","6","0"]'::jsonb, '"5"'::jsonb, 1, 10, 'Perkalian dengan 1 menghasilkan bilangan itu sendiri.'
),
(
  'k3-mtk-06-08', 'k3-mtk-06', 'choose_correct', '3 x 10 = ...', '["13","30","300","0"]'::jsonb, '"30"'::jsonb, 1, 10, '10 + 10 + 10 = 30.'
),
(
  'k3-mtk-06-09', 'k3-mtk-06', 'choose_correct', 'Ibu membeli 3 kotak pensil. Setiap kotak berisi 6 pensil. Berapa jumlah semua pensil?', '["9","12","15","18"]'::jsonb, '"18"'::jsonb, 1, 10, '3 x 6 = 18.'
),
(
  'k3-mtk-06-10', 'k3-mtk-06', 'choose_correct', 'Ada 4 ekor sapi. Berapa jumlah seluruh kaki mereka?', '["8","12","16","20"]'::jsonb, '"16"'::jsonb, 1, 10, '4 sapi x 4 kaki = 16.'
),
(
  'k3-mtk-06-11', 'k3-mtk-06', 'choose_correct', 'Sifat pertukaran pada perkalian ditunjukkan oleh...', '["2 x 3 = 3 x 2","2 + 3 = 5","2 x 0 = 0","4 x 1 = 4"]'::jsonb, '"2 x 3 = 3 x 2"'::jsonb, 2, 10, 'Sifat komutatif (pertukaran) posisi a x b = b x a.'
),
(
  'k3-mtk-06-12', 'k3-mtk-06', 'choose_correct', 'Hasil dari 6 x 7 adalah...', '["42","45","48","49"]'::jsonb, '"42"'::jsonb, 2, 10, '6 kali 7 = 42.'
),
(
  'k3-mtk-06-13', 'k3-mtk-06', 'choose_correct', 'Hasil dari 8 x 9 adalah...', '["64","72","81","70"]'::jsonb, '"72"'::jsonb, 2, 10, '8 kali 9 = 72.'
),
(
  'k3-mtk-06-14', 'k3-mtk-06', 'choose_correct', 'Sebuah gedung memiliki 5 lantai. Setiap lantai ada 8 kamar. Berapa jumlah semua kamar?', '["13","35","40","45"]'::jsonb, '"40"'::jsonb, 2, 10, '5 x 8 = 40 kamar.'
),
(
  'k3-mtk-06-15', 'k3-mtk-06', 'choose_correct', '4 x ... = 36. Angka yang tepat untuk mengisi titik-titik adalah...', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 2, 10, '4 x 9 = 36.'
),
(
  'k3-mtk-06-16', 'k3-mtk-06', 'choose_correct', '12 x 3 = ...', '["24","36","48","60"]'::jsonb, '"36"'::jsonb, 2, 10, '12 + 12 + 12 = 36.'
),
(
  'k3-mtk-06-17', 'k3-mtk-06', 'choose_correct', 'Dalam sepekan ada 7 hari. Berapa hari dalam 4 pekan?', '["21","24","28","35"]'::jsonb, '"28"'::jsonb, 2, 10, '4 x 7 = 28.'
),
(
  'k3-mtk-06-18', 'k3-mtk-06', 'choose_correct', 'Pak Budi mempunyai 5 keranjang mangga dan 3 keranjang jeruk. Tiap keranjang berisi 10 buah. Berapa jumlah seluruh buah Pak Budi?', '["50","60","70","80"]'::jsonb, '"80"'::jsonb, 3, 10, 'Total keranjang 5 + 3 = 8. Lalu 8 x 10 = 80 buah.'
),
(
  'k3-mtk-06-19', 'k3-mtk-06', 'choose_correct', 'Hasil dari (4 x 5) + (3 x 6) adalah...', '["30","35","38","40"]'::jsonb, '"38"'::jsonb, 3, 10, '4x5 = 20. 3x6 = 18. Lalu 20 + 18 = 38.'
),
(
  'k3-mtk-06-20', 'k3-mtk-06', 'choose_correct', 'Aku bilangan hasil dari 15 dikalikan 4. Jika dibagi 2, berapakah aku?', '["20","30","40","60"]'::jsonb, '"30"'::jsonb, 3, 10, '15 x 4 = 60. Lalu setengah dari 60 adalah 30.'
),
(
  'k3-mtk-07-01', 'k3-mtk-07', 'choose_correct', '10 : 2 = ...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '10 dibagi 2 sama dengan 5 (karena 2 x 5 = 10).'
),
(
  'k3-mtk-07-02', 'k3-mtk-07', 'choose_correct', '15 : 3 = ...', '["3","4","5","6"]'::jsonb, '"5"'::jsonb, 1, 10, '15 dibagi 3 sama dengan 5.'
),
(
  'k3-mtk-07-03', 'k3-mtk-07', 'choose_correct', 'Bentuk pengurangan berulang dari 8 : 2 adalah...', '["8-2=6","8-2-2-2=2","8-2-2-2-2=0","8-4-4=0"]'::jsonb, '"8-2-2-2-2=0"'::jsonb, 1, 10, '8 dikurangi 2 sebanyak 4 kali sampai habis.'
),
(
  'k3-mtk-07-04', 'k3-mtk-07', 'choose_correct', 'Ada 12 permen dibagikan kepada 4 anak sama banyak. Berapa permen yang didapat setiap anak?', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, '12 : 4 = 3.'
),
(
  'k3-mtk-07-05', 'k3-mtk-07', 'choose_correct', '20 : 5 = ...', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, '20 dibagi 5 sama dengan 4.'
),
(
  'k3-mtk-07-06', 'k3-mtk-07', 'choose_correct', 'Sebuah bilangan dibagi 1 hasilnya adalah...', '["0","1","Bilangan itu sendiri","10"]'::jsonb, '"Bilangan itu sendiri"'::jsonb, 1, 10, 'Sifat pembagian dengan angka 1 (misal 5 : 1 = 5).'
),
(
  'k3-mtk-07-07', 'k3-mtk-07', 'choose_correct', '16 : 4 = ...', '["3","4","5","6"]'::jsonb, '"4"'::jsonb, 1, 10, '4 x 4 = 16.'
),
(
  'k3-mtk-07-08', 'k3-mtk-07', 'choose_correct', 'Ibu punya 14 donat. Dimasukkan ke dalam 2 kotak sama banyak. Isi tiap kotak adalah...', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, '14 : 2 = 7.'
),
(
  'k3-mtk-07-09', 'k3-mtk-07', 'choose_correct', '25 : 5 = ...', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 1, 10, '5 x 5 = 25.'
),
(
  'k3-mtk-07-10', 'k3-mtk-07', 'choose_correct', '9 : 3 = ...', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 1, 10, '3 x 3 = 9.'
),
(
  'k3-mtk-07-11', 'k3-mtk-07', 'choose_correct', 'Pembagian adalah kebalikan dari operasi...', '["Penjumlahan","Pengurangan","Perkalian","Campuran"]'::jsonb, '"Perkalian"'::jsonb, 2, 10, 'Jika 3 x 4 = 12, maka 12 : 4 = 3.'
),
(
  'k3-mtk-07-12', 'k3-mtk-07', 'choose_correct', '42 : 6 = ...', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 2, 10, '6 x 7 = 42.'
),
(
  'k3-mtk-07-13', 'k3-mtk-07', 'choose_correct', '56 : 8 = ...', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 2, 10, '8 x 7 = 56.'
),
(
  'k3-mtk-07-14', 'k3-mtk-07', 'choose_correct', 'Pak Budi memanen 45 buah melon. Ia memasukkannya ke dalam keranjang. Tiap keranjang diisi 9 melon. Berapa keranjang yang dibutuhkan?', '["4","5","6","7"]'::jsonb, '"5"'::jsonb, 2, 10, '45 : 9 = 5.'
),
(
  'k3-mtk-07-15', 'k3-mtk-07', 'choose_correct', '... : 7 = 8. Angka yang tepat untuk mengisi titik-titik adalah...', '["48","54","56","64"]'::jsonb, '"56"'::jsonb, 2, 10, '7 x 8 = 56.'
),
(
  'k3-mtk-07-16', 'k3-mtk-07', 'choose_correct', 'Satu bulan ada 4 minggu. Jika ada 36 minggu, berapa bulankah itu?', '["8","9","10","12"]'::jsonb, '"9"'::jsonb, 2, 10, '36 : 4 = 9.'
),
(
  'k3-mtk-07-17', 'k3-mtk-07', 'choose_correct', 'Hitunglah: (24 : 4) : 2 = ...', '["2","3","4","6"]'::jsonb, '"3"'::jsonb, 2, 10, '24 : 4 = 6. Lalu 6 : 2 = 3.'
),
(
  'k3-mtk-07-18', 'k3-mtk-07', 'choose_correct', 'Di sekolah ada 72 kursi yang akan dibagikan rata ke 8 kelas. Berapa kursi untuk tiap kelas?', '["7","8","9","10"]'::jsonb, '"9"'::jsonb, 3, 10, '72 : 8 = 9.'
),
(
  'k3-mtk-07-19', 'k3-mtk-07', 'choose_correct', 'Rina punya 50 kelereng. Ia memberikan 10 kelereng kepada adiknya. Sisa kelereng Rina dibagikan rata kepada 5 temannya. Berapa kelereng yang diterima tiap teman Rina?', '["6","7","8","9"]'::jsonb, '"8"'::jsonb, 3, 10, 'Sisa kelereng 50 - 10 = 40. Lalu 40 : 5 = 8.'
),
(
  'k3-mtk-07-20', 'k3-mtk-07', 'choose_correct', 'Berapakah nilai N jika N : 6 = 12?', '["60","66","72","78"]'::jsonb, '"72"'::jsonb, 3, 10, 'N = 6 x 12 = 72.'
),
(
  'k3-mtk-08-01', 'k3-mtk-08', 'choose_correct', 'Ayu memiliki 15 stiker. Dina memiliki 20 stiker. Kalimat matematika untuk menghitung total stiker mereka adalah...', '["15 - 20 = n","15 + 20 = n","20 - 15 = n","15 x 20 = n"]'::jsonb, '"15 + 20 = n"'::jsonb, 1, 10, 'Kata "total" menunjukkan operasi penjumlahan (+).'
),
(
  'k3-mtk-08-02', 'k3-mtk-08', 'choose_correct', 'Di perpustakaan ada 100 buku cerita dan 120 buku pelajaran. Kalimat matematikanya adalah...', '["100 + 120 = n","120 - 100 = n","100 - 120 = n","100 : 120 = n"]'::jsonb, '"100 + 120 = n"'::jsonb, 1, 10, 'Menjumlahkan dua jenis buku.'
),
(
  'k3-mtk-08-03', 'k3-mtk-08', 'choose_correct', 'Ayah memelihara 45 ayam jantan dan 55 ayam betina. Jumlah ayam ayah seluruhnya adalah...', '["90","100","110","120"]'::jsonb, '"100"'::jsonb, 1, 10, '45 + 55 = 100.'
),
(
  'k3-mtk-08-04', 'k3-mtk-08', 'choose_correct', 'Kalimat matematika: 150 + n = 200. Berapakah nilai n?', '["40","50","60","70"]'::jsonb, '"50"'::jsonb, 1, 10, '200 - 150 = 50.'
),
(
  'k3-mtk-08-05', 'k3-mtk-08', 'choose_correct', 'Ibu memanggang 30 kue donat, lalu memanggang lagi 25 kue donat. Total kuenya adalah...', '["45","50","55","60"]'::jsonb, '"55"'::jsonb, 1, 10, '30 + 25 = 55.'
),
(
  'k3-mtk-08-06', 'k3-mtk-08', 'choose_correct', 'Kalimat yang berarti penjumlahan ditandai dengan kata-kata...', '["Sisa, hilang, pecah","Diberikan, diambil, dipinjam","Total, gabungan, dibelikan lagi","Dibagi rata"]'::jsonb, '"Total, gabungan, dibelikan lagi"'::jsonb, 1, 10, 'Kata kunci penjumlahan.'
),
(
  'k3-mtk-08-07', 'k3-mtk-08', 'choose_correct', 'Sebuah toko menjual 125 pensil pada hari Senin dan 110 pensil pada hari Selasa. Total terjual adalah...', '["225","235","245","255"]'::jsonb, '"235"'::jsonb, 1, 10, '125 + 110 = 235.'
),
(
  'k3-mtk-08-08', 'k3-mtk-08', 'choose_correct', 'n + 45 = 100. Berapa nilai n?', '["45","50","55","65"]'::jsonb, '"55"'::jsonb, 1, 10, '100 - 45 = 55.'
),
(
  'k3-mtk-08-09', 'k3-mtk-08', 'choose_correct', 'Untuk merayakan ulang tahun, Riko mengundang 20 teman sekelas dan 15 teman mengaji. Berapa total temannya?', '["30","35","40","45"]'::jsonb, '"35"'::jsonb, 1, 10, '20 + 15 = 35.'
),
(
  'k3-mtk-08-10', 'k3-mtk-08', 'choose_correct', '210 + 105 = n. Nilai n adalah...', '["305","315","325","415"]'::jsonb, '"315"'::jsonb, 1, 10, '210 + 105 = 315.'
),
(
  'k3-mtk-08-11', 'k3-mtk-08', 'choose_correct', 'Siti menabung Rp500, lalu besoknya ia menabung lagi sejumlah uang misteri. Kini uangnya Rp850. Kalimat matematika yang tepat adalah...', '["500 + n = 850","850 + 500 = n","n - 500 = 850","500 - n = 850"]'::jsonb, '"500 + n = 850"'::jsonb, 2, 10, 'Uang awal + tabungan baru (n) = total uang.'
),
(
  'k3-mtk-08-12', 'k3-mtk-08', 'choose_correct', 'Nilai n pada kalimat "n + 125 = 300" adalah...', '["125","150","175","225"]'::jsonb, '"175"'::jsonb, 2, 10, '300 - 125 = 175.'
),
(
  'k3-mtk-08-13', 'k3-mtk-08', 'choose_correct', 'Di gerbong pertama ada 134 penumpang. Di gerbong kedua ada 146 penumpang. Total penumpang kereta tersebut...', '["270","280","290","300"]'::jsonb, '"280"'::jsonb, 2, 10, '134 + 146 = 280.'
),
(
  'k3-mtk-08-14', 'k3-mtk-08', 'choose_correct', 'Tono berjalan 250 meter ke taman, lalu berjalan 185 meter ke toko buku. Berapa total jarak yang ia tempuh?', '["425 meter","435 meter","445 meter","450 meter"]'::jsonb, '"435 meter"'::jsonb, 2, 10, '250 + 185 = 435.'
),
(
  'k3-mtk-08-15', 'k3-mtk-08', 'choose_correct', 'Ibu memiliki dua gulung pita. Pita biru panjangnya 175 cm. Pita merah lebih panjang 50 cm dari pita biru. Berapa panjang pita merah?', '["125 cm","200 cm","225 cm","250 cm"]'::jsonb, '"225 cm"'::jsonb, 2, 10, '175 + 50 = 225 cm.'
),
(
  'k3-mtk-08-16', 'k3-mtk-08', 'choose_correct', 'Peternakan A menghasilkan 450 telur. Peternakan B menghasilkan 375 telur. Kalimat untuk mencari total telur adalah 450 + 375 = n. Nilai n adalah...', '["725","825","715","815"]'::jsonb, '"825"'::jsonb, 2, 10, '450 + 375 = 825.'
),
(
  'k3-mtk-08-17', 'k3-mtk-08', 'choose_correct', 'Kakak membaca buku setebal 250 halaman. Ia sudah membaca 115 halaman. Kalimat matematika untuk sisa halaman adalah...', '["115 + n = 250 (atau 250 - 115 = n)","250 + 115 = n","n - 115 = 250","n + 250 = 115"]'::jsonb, '"115 + n = 250 (atau 250 - 115 = n)"'::jsonb, 2, 10, 'Telah dibaca + Sisa = Total.'
),
(
  'k3-mtk-08-18', 'k3-mtk-08', 'choose_correct', 'Jumlah siswa di SD Melati adalah 425 orang. Jumlah siswa perempuan 215 orang. Berapa jumlah siswa laki-laki?', '["200","210","220","230"]'::jsonb, '"210"'::jsonb, 3, 10, '215 + Laki = 425. Jadi Laki = 425 - 215 = 210.'
),
(
  'k3-mtk-08-19', 'k3-mtk-08', 'choose_correct', 'Ayah memanen 3 keranjang mangga. Keranjang pertama berisi 115 buah. Keranjang kedua berisi 125 buah. Keranjang ketiga berisi 150 buah. Total mangga ayah...', '["380","390","400","410"]'::jsonb, '"390"'::jsonb, 3, 10, '115 + 125 + 150 = 240 + 150 = 390.'
),
(
  'k3-mtk-08-20', 'k3-mtk-08', 'choose_correct', 'Budi, Andi, dan Tono mengumpulkan prangko. Budi punya 105 prangko. Andi punya 20 lebih banyak dari Budi. Tono punya 15 lebih banyak dari Andi. Berapa jumlah prangko Andi dan Tono saja?', '["265","270","275","280"]'::jsonb, '"265"'::jsonb, 3, 10, 'Andi = 105+20 = 125. Tono = 125+15 = 140. Andi+Tono = 125+140 = 265.'
),
(
  'k3-mtk-09-01', 'k3-mtk-09', 'choose_correct', 'Pak tani punya 500 bibit. Sebanyak 200 bibit mati karena kering. Kalimat matematika yang tepat adalah...', '["500 + 200 = n","500 - 200 = n","200 - 500 = n","500 x 200 = n"]'::jsonb, '"500 - 200 = n"'::jsonb, 1, 10, 'Bibit mati berarti berkurang (-).'
),
(
  'k3-mtk-09-02', 'k3-mtk-09', 'choose_correct', '150 kelereng. Hilang 50 kelereng. Sisa kelereng adalah...', '["50","100","150","200"]'::jsonb, '"100"'::jsonb, 1, 10, '150 - 50 = 100.'
),
(
  'k3-mtk-09-03', 'k3-mtk-09', 'choose_correct', 'Buku setebal 200 halaman. Sudah dibaca 80 halaman. Belum dibaca...', '["100","120","140","160"]'::jsonb, '"120"'::jsonb, 1, 10, '200 - 80 = 120.'
),
(
  'k3-mtk-09-04', 'k3-mtk-09', 'choose_correct', '350 - n = 200. Berapakah nilai n?', '["50","100","150","200"]'::jsonb, '"150"'::jsonb, 1, 10, '350 - 200 = 150.'
),
(
  'k3-mtk-09-05', 'k3-mtk-09', 'choose_correct', 'Pabrik membuat 400 roti. Terjual 250 roti. Sisa roti adalah...', '["100","150","200","250"]'::jsonb, '"150"'::jsonb, 1, 10, '400 - 250 = 150.'
),
(
  'k3-mtk-09-06', 'k3-mtk-09', 'choose_correct', 'Kakak punya Rp500. Dibelikan permen Rp200. Sisa uang kakak...', '["Rp100","Rp200","Rp300","Rp400"]'::jsonb, '"Rp300"'::jsonb, 1, 10, '500 - 200 = 300.'
),
(
  'k3-mtk-09-07', 'k3-mtk-09', 'choose_correct', 'n - 100 = 150. Nilai n adalah...', '["50","150","200","250"]'::jsonb, '"250"'::jsonb, 1, 10, 'Untuk mencari bilangan yang dikurangi, jumlahkan sisa dan pengurangnya: 150 + 100 = 250.'
),
(
  'k3-mtk-09-08', 'k3-mtk-09', 'choose_correct', 'Di kotak ada 250 paku. Ayah mengambil 100 paku. Sisa paku adalah...', '["50","100","150","200"]'::jsonb, '"150"'::jsonb, 1, 10, '250 - 100 = 150.'
),
(
  'k3-mtk-09-09', 'k3-mtk-09', 'choose_correct', 'Kalimat matematika dari "Selisih 500 dan 300" adalah...', '["500 + 300 = 800","500 - 300 = 200","300 - 500 = 200","500 : 300"]'::jsonb, '"500 - 300 = 200"'::jsonb, 1, 10, 'Selisih berarti bilangan besar dikurangi bilangan kecil.'
),
(
  'k3-mtk-09-10', 'k3-mtk-09', 'choose_correct', 'Berat belanjaan 600 gram. Jika yang 200 gram dikeluarkan, berat sisanya...', '["300 gram","400 gram","500 gram","800 gram"]'::jsonb, '"400 gram"'::jsonb, 1, 10, '600 - 200 = 400.'
),
(
  'k3-mtk-09-11', 'k3-mtk-09', 'choose_correct', 'Di peternakan ada 650 sapi. Sebanyak 275 sapi dijual. Berapa sapi yang tersisa?', '["350","375","400","425"]'::jsonb, '"375"'::jsonb, 2, 10, '650 - 275 = 375.'
),
(
  'k3-mtk-09-12', 'k3-mtk-09', 'choose_correct', 'Jarak rumah Rio ke sekolah adalah 800 meter. Ia sudah berjalan 450 meter. Berapa meter lagi agar sampai sekolah?', '["300","350","400","450"]'::jsonb, '"350"'::jsonb, 2, 10, '800 - 450 = 350.'
),
(
  'k3-mtk-09-13', 'k3-mtk-09', 'choose_correct', 'Ibu membawa uang Rp900. Setelah berbelanja, uang ibu sisa Rp320. Berapa uang yang dihabiskan ibu?', '["550","580","600","680"]'::jsonb, '"580"'::jsonb, 2, 10, '900 - n = 320. Jadi n = 900 - 320 = 580.'
),
(
  'k3-mtk-09-14', 'k3-mtk-09', 'choose_correct', 'Tandon air berisi 750 liter. Digunakan mandi 215 liter. Sisa air...', '["525","535","545","555"]'::jsonb, '"535"'::jsonb, 2, 10, '750 - 215 = 535.'
),
(
  'k3-mtk-09-15', 'k3-mtk-09', 'choose_correct', 'n - 285 = 415. Nilai n adalah...', '["600","650","700","750"]'::jsonb, '"700"'::jsonb, 2, 10, 'n = 415 + 285 = 700.'
),
(
  'k3-mtk-09-16', 'k3-mtk-09', 'choose_correct', 'Ayah perlu memotong bambu sepanjang 850 cm. Ia sudah memotong bagian pertama sepanjang 375 cm. Sisa bambu yang perlu dipotong adalah...', '["475 cm","485 cm","525 cm","575 cm"]'::jsonb, '"475 cm"'::jsonb, 2, 10, '850 - 375 = 475.'
),
(
  'k3-mtk-09-17', 'k3-mtk-09', 'choose_correct', 'Berapakah selisih antara bilangan 912 dan 485?', '["427","437","447","527"]'::jsonb, '"427"'::jsonb, 2, 10, '912 - 485 = 427.'
),
(
  'k3-mtk-09-18', 'k3-mtk-09', 'choose_correct', 'Toko mainan memiliki 500 robot. Hari Senin laku 125 robot. Hari Selasa laku 150 robot. Berapa sisa robot di hari Rabu pagi?', '["200","225","250","275"]'::jsonb, '"225"'::jsonb, 3, 10, 'Terjual = 125 + 150 = 275. Sisa = 500 - 275 = 225.'
),
(
  'k3-mtk-09-19', 'k3-mtk-09', 'choose_correct', 'Budi, Rina, dan Tono menyumbang baju bekas. Budi menyumbang 115 baju. Rina menyumbang 145 baju. Jika total baju yang harus dikumpulkan adalah 400 baju, berapa baju yang harus disumbang Tono?', '["130","140","150","160"]'::jsonb, '"140"'::jsonb, 3, 10, 'Budi + Rina = 260. Tono = 400 - 260 = 140.'
),
(
  'k3-mtk-09-20', 'k3-mtk-09', 'choose_correct', 'Aku adalah sisa kelereng dari 850 kelereng yang diberikan ke orang A sebanyak 275, dan ke orang B sebanyak 315. Berapakah aku?', '["240","250","260","270"]'::jsonb, '"260"'::jsonb, 3, 10, 'Diberikan = 275 + 315 = 590. Sisa = 850 - 590 = 260.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
