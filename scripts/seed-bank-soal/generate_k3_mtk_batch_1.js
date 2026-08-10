const fs = require('fs');

const materials = [
  { id: 'k3-mtk-01', judul: 'Membaca & Menulis Bilangan sampai 1.000' },
  { id: 'k3-mtk-02', judul: 'Nilai Tempat: Ratusan, Puluhan, Satuan' },
  { id: 'k3-mtk-03', judul: 'Membandingkan & Mengurutkan Bilangan' },
  { id: 'k3-mtk-04', judul: 'Penjumlahan sampai 1.000' },
  { id: 'k3-mtk-05', judul: 'Pengurangan sampai 1.000' },
  { id: 'k3-mtk-06', judul: 'Perkalian Bilangan Cacah' },
  { id: 'k3-mtk-07', judul: 'Pembagian Bilangan Cacah' },
  { id: 'k3-mtk-08', judul: 'Kalimat Matematika: Penjumlahan' },
  { id: 'k3-mtk-09', judul: 'Kalimat Matematika: Pengurangan' }
];

const soalData = {
  'k3-mtk-01': [
    // 10 Mudah
    { soal: 'Bilangan 234 dibaca...', pilihan: ['Dua ratus tiga puluh empat', 'Dua tiga empat', 'Dua ratus empat puluh tiga', 'Dua ratus tiga empat'], jawaban_benar: 'Dua ratus tiga puluh empat', level: 1, explanation: '234 dibaca Dua ratus tiga puluh empat.' },
    { soal: 'Lambang bilangan "Lima ratus enam belas" adalah...', pilihan: ['506', '516', '560', '561'], jawaban_benar: '516', level: 1, explanation: 'Lima ratus (500) enam belas (16) ditulis 516.' },
    { soal: 'Bilangan 705 dibaca...', pilihan: ['Tujuh ratus lima puluh', 'Tujuh ratus lima', 'Tujuh lima', 'Tujuh ratus lima belas'], jawaban_benar: 'Tujuh ratus lima', level: 1, explanation: 'Tidak ada angka di tempat puluhan, jadi dibaca Tujuh ratus lima.' },
    { soal: 'Lambang bilangan "Delapan ratus dua puluh" adalah...', pilihan: ['802', '820', '812', '280'], jawaban_benar: '820', level: 1, explanation: 'Delapan ratus (800) dua puluh (20) ditulis 820.' },
    { soal: 'Setelah bilangan 499 adalah bilangan...', pilihan: ['498', '500', '490', '501'], jawaban_benar: '500', level: 1, explanation: 'Setelah 499 adalah 500.' },
    { soal: 'Sebelum bilangan 300 adalah bilangan...', pilihan: ['301', '299', '200', '290'], jawaban_benar: '299', level: 1, explanation: 'Satu angka sebelum 300 adalah 299.' },
    { soal: 'Lengkapilah urutan berikut: 120, 121, ___, 123.', pilihan: ['124', '122', '125', '130'], jawaban_benar: '122', level: 1, explanation: 'Setelah 121 adalah 122.' },
    { soal: 'Lengkapilah urutan mundur berikut: 500, 499, ___, 497.', pilihan: ['498', '501', '496', '490'], jawaban_benar: '498', level: 1, explanation: 'Sebelum 499 adalah 498.' },
    { soal: 'Bilangan ganjil setelah 101 adalah...', pilihan: ['102', '103', '104', '105'], jawaban_benar: '103', level: 1, explanation: '102 itu genap. Ganjil berikutnya adalah 103.' },
    { soal: 'Bilangan genap sebelum 250 adalah...', pilihan: ['248', '249', '251', '252'], jawaban_benar: '248', level: 1, explanation: '249 itu ganjil. Genap sebelumnya adalah 248.' },
    // 7 Sedang
    { soal: 'Lengkapi deret lompat dua: 110, 112, 114, ___, 118.', pilihan: ['115', '116', '117', '120'], jawaban_benar: '116', level: 2, explanation: '114 + 2 = 116.' },
    { soal: 'Lengkapi deret lompat lima: 320, 325, ___, 335.', pilihan: ['326', '330', '340', '328'], jawaban_benar: '330', level: 2, explanation: '325 + 5 = 330.' },
    { soal: 'Lengkapi deret lompat sepuluh: 450, 460, 470, ___, 490.', pilihan: ['475', '480', '500', '485'], jawaban_benar: '480', level: 2, explanation: '470 + 10 = 480.' },
    { soal: 'Lambang bilangan "Sembilan ratus sembilan" adalah...', pilihan: ['900', '909', '990', '999'], jawaban_benar: '909', level: 2, explanation: '9 di ratusan, 0 di puluhan, 9 di satuan.' },
    { soal: 'Bilangan kelipatan 5 yang berada di antara 201 dan 209 adalah...', pilihan: ['202', '205', '208', '210'], jawaban_benar: '205', level: 2, explanation: 'Kelipatan 5 selalu berakhiran 0 atau 5. Angka di antaranya adalah 205.' },
    { soal: 'Tono menulis angka "tiga ratus empat belas" menjadi 341. Apakah Tono benar?', pilihan: ['Benar', 'Salah, seharusnya 314', 'Salah, seharusnya 304', 'Salah, seharusnya 340'], jawaban_benar: 'Salah, seharusnya 314', level: 2, explanation: 'Tiga ratus empat belas ditulis 314.' },
    { soal: 'Bilangan 654 dibaca...', pilihan: ['Enam ratus lima empat', 'Enam ratus lima puluh empat', 'Enam lima empat', 'Enam ratus empat puluh lima'], jawaban_benar: 'Enam ratus lima puluh empat', level: 2, explanation: '600 (enam ratus) 50 (lima puluh) 4 (empat).' },
    // 3 Sukar
    { soal: 'Berapa banyak bilangan genap antara 100 dan 110?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 3, explanation: 'Di antara 100 dan 110 ada: 102, 104, 106, 108. Total 4 bilangan.' },
    { soal: 'Aku adalah bilangan 3 angka. Angka ratusanku 7. Angka puluhanku kurang 2 dari angka ratusanku. Angka satuanku 0. Berapakah aku?', pilihan: ['720', '750', '790', '702'], jawaban_benar: '750', level: 3, explanation: 'Ratusan = 7. Puluhan = 7 - 2 = 5. Satuan = 0. Jadi 750.' },
    { soal: 'Dalam hitung mundur lompat tiga: 300, 297, 294, ___, 288. Angka yang hilang adalah...', pilihan: ['290', '291', '292', '293'], jawaban_benar: '291', level: 3, explanation: '294 - 3 = 291.' }
  ],
  'k3-mtk-02': [
    // 10 Mudah
    { soal: 'Pada bilangan 456, angka 5 menempati tempat...', pilihan: ['Satuan', 'Puluhan', 'Ratusan', 'Ribuan'], jawaban_benar: 'Puluhan', level: 1, explanation: '4 (Ratusan), 5 (Puluhan), 6 (Satuan).' },
    { soal: 'Pada bilangan 812, angka 8 menempati tempat...', pilihan: ['Satuan', 'Puluhan', 'Ratusan', 'Ribuan'], jawaban_benar: 'Ratusan', level: 1, explanation: 'Angka terdepan dari 3 digit adalah ratusan.' },
    { soal: 'Nilai angka 7 pada bilangan 379 adalah...', pilihan: ['7', '70', '700', '7.000'], jawaban_benar: '70', level: 1, explanation: 'Angka 7 berada di tempat puluhan, nilainya 70.' },
    { soal: 'Nilai angka 9 pada bilangan 905 adalah...', pilihan: ['9', '90', '900', '9.000'], jawaban_benar: '900', level: 1, explanation: 'Angka 9 berada di tempat ratusan, nilainya 900.' },
    { soal: 'Bentuk panjang dari bilangan 234 adalah...', pilihan: ['200 + 30 + 4', '20 + 30 + 4', '200 + 3 + 4', '2 + 3 + 4'], jawaban_benar: '200 + 30 + 4', level: 1, explanation: 'Dua ratus ditambah tiga puluh ditambah empat.' },
    { soal: '600 + 50 + 2 = ...', pilihan: ['652', '625', '562', '256'], jawaban_benar: '652', level: 1, explanation: 'Gabungan dari nilai ratusan, puluhan, dan satuan tersebut adalah 652.' },
    { soal: 'Angka yang menempati tempat satuan pada bilangan 780 adalah...', pilihan: ['7', '8', '0', '78'], jawaban_benar: '0', level: 1, explanation: 'Digit terakhir di sebelah kanan adalah satuan, yaitu 0.' },
    { soal: 'Pada bilangan 199, angka yang bernilai 100 adalah angka...', pilihan: ['1', '9', 'Kedua 9', 'Tidak ada'], jawaban_benar: '1', level: 1, explanation: 'Angka 1 berada di posisi ratusan.' },
    { soal: 'Bentuk panjang dari 507 adalah...', pilihan: ['500 + 70', '500 + 7', '50 + 7', '5 + 0 + 7'], jawaban_benar: '500 + 7', level: 1, explanation: '5 ratusan, 0 puluhan, 7 satuan.' },
    { soal: '8 ratusan + 3 puluhan + 0 satuan = ...', pilihan: ['803', '830', '380', '83'], jawaban_benar: '830', level: 1, explanation: 'Membentuk angka 830.' },
    // 7 Sedang
    { soal: 'Selisih nilai angka 6 dan 2 pada bilangan 652 adalah...', pilihan: ['4', '598', '602', '650'], jawaban_benar: '598', level: 2, explanation: 'Nilai 6 = 600. Nilai 2 = 2. Selisih = 600 - 2 = 598.' },
    { soal: 'Pada bilangan 444, nilai angka 4 yang terletak di tengah adalah...', pilihan: ['4', '40', '400', '44'], jawaban_benar: '40', level: 2, explanation: 'Angka di tengah adalah posisi puluhan, nilainya 40.' },
    { soal: 'Jumlah nilai angka 3 dan 5 pada bilangan 315 adalah...', pilihan: ['8', '350', '305', '35'], jawaban_benar: '305', level: 2, explanation: 'Nilai 3 = 300. Nilai 5 = 5. Jumlah = 300 + 5 = 305.' },
    { soal: 'Jika kamu menukar posisi angka ratusan dan satuan pada bilangan 257, bilangan baru yang terbentuk adalah...', pilihan: ['752', '527', '275', '725'], jawaban_benar: '752', level: 2, explanation: '2 di ratusan ditukar dengan 7 di satuan menjadi 752.' },
    { soal: 'Aku bilangan 3 angka. Nilai ratusanku sama dengan 4 + 4. Nilai puluhanku 0. Nilai satuanku sama dengan nilai ratusanku dikurangi 3. Aku adalah...', pilihan: ['805', '850', '508', '803'], jawaban_benar: '805', level: 2, explanation: 'Ratusan = 8. Puluhan = 0. Satuan = 8 - 3 = 5. Jadi 805.' },
    { soal: 'Bilangan 7 ratusan + 15 puluhan + 3 satuan sama dengan...', pilihan: ['7153', '718', '853', '753'], jawaban_benar: '853', level: 2, explanation: '700 + 150 + 3 = 853.' },
    { soal: 'Manakah bentuk panjang yang SALAH?', pilihan: ['345 = 300 + 40 + 5', '602 = 600 + 20', '910 = 900 + 10', '111 = 100 + 10 + 1'], jawaban_benar: '602 = 600 + 20', level: 2, explanation: 'Seharusnya 602 = 600 + 2 (bukan 20).' },
    // 3 Sukar
    { soal: 'Andi memiliki bilangan 568. Jika angka puluhannya ditambah 2 dan angka satuannya dikurangi 4, bilangan tersebut menjadi...', pilihan: ['584', '544', '764', '582'], jawaban_benar: '584', level: 3, explanation: 'Puluhan 6+2=8. Satuan 8-4=4. Jadi 584.' },
    { soal: 'Bilangan terbesar yang dapat dibentuk dari angka 2, 8, dan 5 tanpa pengulangan adalah...', pilihan: ['258', '825', '852', '582'], jawaban_benar: '852', level: 3, explanation: 'Susun angka dari yang terbesar ke terkecil: 8, 5, 2.' },
    { soal: 'Bilangan terkecil ganjil yang dapat dibentuk dari angka 4, 7, dan 6 tanpa pengulangan adalah...', pilihan: ['467', '476', '647', '746'], jawaban_benar: '467', level: 3, explanation: 'Terkecil = angka depan 4. Sisa 6,7. Karena harus ganjil, belakangnya harus 7. Jadi 467.' }
  ],
  'k3-mtk-03': [
    // 10 Mudah
    { soal: 'Bandingkan: 350 ... 305', pilihan: ['< (Kurang dari)', '> (Lebih dari)', '= (Sama dengan)', '+'], jawaban_benar: '> (Lebih dari)', level: 1, explanation: '350 lebih besar daripada 305.' },
    { soal: 'Bandingkan: 125 ... 215', pilihan: ['< (Kurang dari)', '> (Lebih dari)', '= (Sama dengan)', '+'], jawaban_benar: '< (Kurang dari)', level: 1, explanation: 'Ratusan 1 lebih kecil daripada ratusan 2.' },
    { soal: 'Bilangan mana yang paling besar di antara 450, 405, 540?', pilihan: ['450', '405', '540', 'Semua sama'], jawaban_benar: '540', level: 1, explanation: 'Angka ratusan 5 paling besar.' },
    { soal: 'Bilangan mana yang paling kecil di antara 870, 780, 807?', pilihan: ['870', '780', '807', 'Semua sama'], jawaban_benar: '780', level: 1, explanation: 'Angka ratusan 7 paling kecil.' },
    { soal: 'Urutkan dari yang terkecil: 230, 210, 250', pilihan: ['210, 230, 250', '250, 230, 210', '210, 250, 230', '230, 210, 250'], jawaban_benar: '210, 230, 250', level: 1, explanation: '210 < 230 < 250.' },
    { soal: 'Urutkan dari yang terbesar: 600, 800, 700', pilihan: ['600, 700, 800', '800, 700, 600', '800, 600, 700', '700, 800, 600'], jawaban_benar: '800, 700, 600', level: 1, explanation: '800 > 700 > 600.' },
    { soal: '345 ... 345', pilihan: ['<', '>', '=', '+'], jawaban_benar: '=', level: 1, explanation: 'Kedua angka sama besar.' },
    { soal: 'Manakah pernyataan yang BENAR?', pilihan: ['150 > 200', '320 < 302', '450 = 405', '510 > 501'], jawaban_benar: '510 > 501', level: 1, explanation: '510 memang lebih besar dari 501.' },
    { soal: 'Angka ratusannya sama (4). Angka puluhannya sama (2). Satuan A adalah 5, satuan B adalah 8. Maka A ... B', pilihan: ['Lebih besar', 'Lebih kecil', 'Sama dengan', 'Tidak tahu'], jawaban_benar: 'Lebih kecil', level: 1, explanation: '425 < 428.' },
    { soal: 'Manakah yang lebih besar: 999 atau 1.000?', pilihan: ['999', '1.000', 'Sama besar', 'Tidak bisa dibandingkan'], jawaban_benar: '1.000', level: 1, explanation: '1.000 memiliki 4 digit, lebih besar dari 3 digit.' },
    // 7 Sedang
    { soal: 'Urutkan bilangan berikut dari yang terkecil: 567, 576, 657, 675', pilihan: ['567, 576, 657, 675', '675, 657, 576, 567', '576, 567, 657, 675', '567, 657, 576, 675'], jawaban_benar: '567, 576, 657, 675', level: 2, explanation: 'Lihat ratusan: 5 lalu 6. Pada ratusan 5, puluhan 6 < 7. Pada ratusan 6, puluhan 5 < 7.' },
    { soal: 'Aku berada di antara 340 dan 350. Aku bilangan ganjil. Angka satuanku lebih dari 7. Siapakah aku?', pilihan: ['347', '348', '349', '345'], jawaban_benar: '349', level: 2, explanation: 'Ganjil antara 340-350: 341, 343, 345, 347, 349. Satuan > 7 adalah 349.' },
    { soal: 'Ibu membeli tepung 250 gram, gula 205 gram, dan margarin 255 gram. Barang apakah yang paling berat?', pilihan: ['Tepung', 'Gula', 'Margarin', 'Sama semua'], jawaban_benar: 'Margarin', level: 2, explanation: '255 > 250 > 205.' },
    { soal: 'Jika kamu melompat mundur sebanyak 10 dari 405, kamu akan berada pada angka...', pilihan: ['415', '395', '390', '400'], jawaban_benar: '395', level: 2, explanation: '405 - 10 = 395.' },
    { soal: 'Manakah yang salah urutannya (dari kecil ke besar)?', pilihan: ['110, 120, 130', '405, 415, 425', '760, 750, 740', '890, 891, 892'], jawaban_benar: '760, 750, 740', level: 2, explanation: '760, 750, 740 adalah urutan dari besar ke kecil (menurun).' },
    { soal: 'Bilangan kelipatan 10 yang kurang dari 320 tetapi lebih dari 290 adalah...', pilihan: ['300 dan 310', '290 dan 300', '310 dan 320', '290, 300, 310'], jawaban_benar: '300 dan 310', level: 2, explanation: 'Di antara 290 dan 320 adalah 300 dan 310.' },
    { soal: 'Berapakah selisih (beda) antara bilangan terbesar dan terkecil dari: 105, 510, 150?', pilihan: ['405', '50', '360', '450'], jawaban_benar: '405', level: 2, explanation: 'Terbesar 510, terkecil 105. 510 - 105 = 405.' },
    // 3 Sukar
    { soal: 'Budi menyusun 4 bilangan ganjil berurutan mulai dari 401. Bilangan ke-4 dalam barisan tersebut adalah...', pilihan: ['405', '407', '409', '411'], jawaban_benar: '407', level: 3, explanation: '401, 403, 405, 407. Bilangan ke-4 adalah 407.' },
    { soal: 'Tono membandingkan bilangan: A = 8 ratusan + 15 puluhan; B = 9 ratusan + 4 satuan. Manakah pernyataan yang benar?', pilihan: ['A > B', 'A < B', 'A = B', 'Tidak bisa dibandingkan'], jawaban_benar: 'A > B', level: 3, explanation: 'A = 800 + 150 = 950. B = 900 + 4 = 904. 950 > 904.' },
    { soal: 'Ada 5 bilangan berurutan. Bilangan ketiganya (yang di tengah) adalah 250. Berapa jumlah bilangan pertama dan bilangan terakhir?', pilihan: ['498', '500', '502', '450'], jawaban_benar: '500', level: 3, explanation: 'Deret: 248, 249, 250, 251, 252. Awal 248 + Akhir 252 = 500.' }
  ],
  'k3-mtk-04': [
    // 10 Mudah
    { soal: '120 + 200 = ...', pilihan: ['320', '300', '220', '420'], jawaban_benar: '320', level: 1, explanation: '100 + 200 = 300, tambah 20 jadi 320.' },
    { soal: '345 + 10 = ...', pilihan: ['350', '355', '345', '445'], jawaban_benar: '355', level: 1, explanation: 'Hanya angka puluhannya bertambah 1.' },
    { soal: '150 + 150 = ...', pilihan: ['200', '250', '300', '350'], jawaban_benar: '300', level: 1, explanation: '100+100=200, 50+50=100. Total 300.' },
    { soal: '215 + 102 = ...', pilihan: ['317', '327', '307', '417'], jawaban_benar: '317', level: 1, explanation: '200+100=300, 15+2=17. Jadi 317.' },
    { soal: '600 + 250 = ...', pilihan: ['800', '850', '750', '950'], jawaban_benar: '850', level: 1, explanation: '600 + 200 = 800, ditambah 50 jadi 850.' },
    { soal: '400 + 400 = ...', pilihan: ['600', '700', '800', '900'], jawaban_benar: '800', level: 1, explanation: 'Empat ditambah empat adalah delapan.' },
    { soal: 'Hitung bersusun: 123 + 234 = ...', pilihan: ['347', '357', '457', '367'], jawaban_benar: '357', level: 1, explanation: '1+2=3, 2+3=5, 3+4=7. Jadi 357.' },
    { soal: 'Budi punya 100 kelereng. Diberi ayah 150 kelereng. Jumlah kelereng Budi...', pilihan: ['200', '250', '300', '150'], jawaban_benar: '250', level: 1, explanation: '100 + 150 = 250.' },
    { soal: '205 + 50 = ...', pilihan: ['250', '255', '305', '355'], jawaban_benar: '255', level: 1, explanation: '205 ditambah 50 jadi 255.' },
    { soal: '500 + 321 = ...', pilihan: ['821', '801', '721', '831'], jawaban_benar: '821', level: 1, explanation: '500 + 300 = 800, ditambah 21 jadi 821.' },
    // 7 Sedang
    { soal: '275 + 135 = ...', pilihan: ['310', '400', '410', '420'], jawaban_benar: '410', level: 2, explanation: '5+5=10 (simpan 1). 1+7+3=11 (simpan 1). 1+2+1=4. Jadi 410.' },
    { soal: 'Ibu panen 345 buah mangga pada hari Senin, dan 280 buah pada hari Selasa. Total mangga ibu adalah...', pilihan: ['625', '615', '525', '635'], jawaban_benar: '625', level: 2, explanation: '345 + 280 = 625.' },
    { soal: 'Angka 450 jika ditambah 260 hasilnya adalah...', pilihan: ['610', '710', '700', '810'], jawaban_benar: '710', level: 2, explanation: '400+200=600. 50+60=110. 600+110=710.' },
    { soal: '199 + 199 = ...', pilihan: ['398', '388', '400', '298'], jawaban_benar: '398', level: 2, explanation: '(200-1) + (200-1) = 400 - 2 = 398.' },
    { soal: 'Berapakah hasil dari 250 + 175 + 125?', pilihan: ['450', '500', '550', '600'], jawaban_benar: '550', level: 2, explanation: '175 + 125 = 300. Lalu 250 + 300 = 550.' },
    { soal: '... + 350 = 800. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['400', '450', '500', '550'], jawaban_benar: '450', level: 2, explanation: '800 - 350 = 450.' },
    { soal: 'Peternak memiliki 516 ayam betina dan 294 ayam jantan. Total ayam seluruhnya...', pilihan: ['710', '800', '810', '820'], jawaban_benar: '810', level: 2, explanation: '516 + 294 = 810.' },
    // 3 Sukar
    { soal: 'Tono menambahkan 3 bilangan: 105, 235, dan sebuah bilangan misteri. Hasilnya 500. Berapakah bilangan misteri tersebut?', pilihan: ['150', '160', '170', '180'], jawaban_benar: '160', level: 3, explanation: '105 + 235 = 340. 500 - 340 = 160.' },
    { soal: 'Jumlah uang Beni Rp450. Uang Susi lebih banyak Rp175 dari uang Beni. Berapa jumlah uang mereka berdua?', pilihan: ['625', '1.075', '800', '1.050'], jawaban_benar: '1.075', level: 3, explanation: 'Uang Susi = 450 + 175 = 625. Jumlah berdua = 450 + 625 = 1.075.' },
    { soal: 'Dua buah bilangan berurutan jika dijumlahkan hasilnya 241. Kedua bilangan itu adalah...', pilihan: ['110 dan 111', '120 dan 121', '130 dan 131', '115 dan 116'], jawaban_benar: '120 dan 121', level: 3, explanation: '120 + 121 = 241.' }
  ],
  'k3-mtk-05': [
    // 10 Mudah
    { soal: '300 - 100 = ...', pilihan: ['100', '200', '300', '400'], jawaban_benar: '200', level: 1, explanation: '3 - 1 = 2, ditambah ratusan jadi 200.' },
    { soal: '450 - 50 = ...', pilihan: ['400', '410', '350', '500'], jawaban_benar: '400', level: 1, explanation: '450 dikurangi puluhannya jadi 400.' },
    { soal: '250 - 150 = ...', pilihan: ['50', '100', '150', '200'], jawaban_benar: '100', level: 1, explanation: '250 - 150 = 100.' },
    { soal: '500 - 200 = ...', pilihan: ['100', '200', '300', '400'], jawaban_benar: '300', level: 1, explanation: '5 - 2 = 3.' },
    { soal: '175 - 75 = ...', pilihan: ['75', '100', '125', '150'], jawaban_benar: '100', level: 1, explanation: 'Sisa nilai ratusannya saja yaitu 100.' },
    { soal: '780 - 80 = ...', pilihan: ['600', '700', '800', '780'], jawaban_benar: '700', level: 1, explanation: 'Sisa nilai ratusannya yaitu 700.' },
    { soal: 'Ada 350 lembar kertas. Dipakai 120 lembar. Sisanya adalah...', pilihan: ['210', '220', '230', '240'], jawaban_benar: '230', level: 1, explanation: '300-100=200, 50-20=30. Jadi 230.' },
    { soal: '689 - 345 = ...', pilihan: ['334', '344', '354', '364'], jawaban_benar: '344', level: 1, explanation: 'Tanpa meminjam: 6-3=3, 8-4=4, 9-5=4. Jadi 344.' },
    { soal: '856 - 450 = ...', pilihan: ['406', '416', '306', '316'], jawaban_benar: '406', level: 1, explanation: '800-400=400, 56-50=6. Jadi 406.' },
    { soal: '990 - 900 = ...', pilihan: ['0', '90', '9', '99'], jawaban_benar: '90', level: 1, explanation: 'Hanya sisa puluhannya yaitu 90.' },
    // 7 Sedang
    { soal: '425 - 150 = ...', pilihan: ['250', '275', '300', '325'], jawaban_benar: '275', level: 2, explanation: 'Karena 25 < 50, pinjam dari ratusan. 425 - 150 = 275.' },
    { soal: '500 - 125 = ...', pilihan: ['350', '375', '425', '475'], jawaban_benar: '375', level: 2, explanation: 'Pinjam berantai. 500 - 100 = 400. 400 - 25 = 375.' },
    { soal: 'Budi memiliki 810 kelereng. Ia kalah 345 kelereng. Sisa kelereng Budi...', pilihan: ['465', '455', '565', '555'], jawaban_benar: '465', level: 2, explanation: '810 - 345 = 465.' },
    { soal: '805 - 296 = ...', pilihan: ['509', '519', '609', '619'], jawaban_benar: '509', level: 2, explanation: 'Satuan 5-6 pinjam puluhan, puluhan 0 pinjam ratusan. 805 - 296 = 509.' },
    { soal: 'Selisih antara 900 dan 455 adalah...', pilihan: ['435', '445', '455', '545'], jawaban_benar: '445', level: 2, explanation: '900 - 455 = 445.' },
    { soal: '800 - ... = 350. Angka di titik-titik adalah...', pilihan: ['400', '450', '500', '550'], jawaban_benar: '450', level: 2, explanation: '800 - 350 = 450.' },
    { soal: 'Pak Budi memanen 735 buah apel. Sebanyak 280 buah dijual ke pasar. Berapa buah apel yang tersisa?', pilihan: ['455', '465', '555', '565'], jawaban_benar: '455', level: 2, explanation: '735 - 280 = 455.' },
    // 3 Sukar
    { soal: 'Ani punya 500 manik-manik. Ia memakai 175 manik-manik untuk kalung, dan 150 manik-manik untuk gelang. Sisa manik-manik Ani adalah...', pilihan: ['150', '175', '200', '225'], jawaban_benar: '175', level: 3, explanation: 'Yang dipakai: 175 + 150 = 325. Sisanya: 500 - 325 = 175.' },
    { soal: 'Bilangan A adalah 650. Bilangan B lebih kecil 275 dari bilangan A. Berapakah jumlah bilangan A dan B?', pilihan: ['375', '925', '1.025', '1.125'], jawaban_benar: '1.025', level: 3, explanation: 'B = 650 - 275 = 375. A + B = 650 + 375 = 1.025.' },
    { soal: 'Aku adalah sisa dari pengurangan 1.000 dengan jumlah (345 + 455). Berapakah aku?', pilihan: ['100', '200', '300', '400'], jawaban_benar: '200', level: 3, explanation: '345 + 455 = 800. 1.000 - 800 = 200.' }
  ],
  'k3-mtk-06': [
    // 10 Mudah
    { soal: 'Bentuk perkalian dari 3 + 3 + 3 + 3 adalah...', pilihan: ['3 x 3', '4 x 3', '3 x 4', '4 x 4'], jawaban_benar: '4 x 3', level: 1, explanation: 'Angka 3 diulang 4 kali, maka ditulis 4 x 3.' },
    { soal: 'Bentuk perkalian dari 5 + 5 + 5 adalah...', pilihan: ['3 x 5', '5 x 3', '5 x 5', '3 x 3'], jawaban_benar: '3 x 5', level: 1, explanation: 'Angka 5 diulang 3 kali, maka ditulis 3 x 5.' },
    { soal: 'Hasil dari 4 x 2 adalah...', pilihan: ['6', '8', '10', '12'], jawaban_benar: '8', level: 1, explanation: '2 + 2 + 2 + 2 = 8.' },
    { soal: 'Hasil dari 3 x 5 adalah...', pilihan: ['8', '12', '15', '18'], jawaban_benar: '15', level: 1, explanation: '5 + 5 + 5 = 15.' },
    { soal: '2 x 8 = ...', pilihan: ['10', '14', '16', '18'], jawaban_benar: '16', level: 1, explanation: '8 + 8 = 16.' },
    { soal: 'Semua bilangan jika dikalikan 0 hasilnya adalah...', pilihan: ['1', '0', 'Bilangan itu sendiri', '10'], jawaban_benar: '0', level: 1, explanation: 'Sifat perkalian dengan 0 selalu menghasilkan 0.' },
    { soal: '5 x 1 = ...', pilihan: ['1', '5', '6', '0'], jawaban_benar: '5', level: 1, explanation: 'Perkalian dengan 1 menghasilkan bilangan itu sendiri.' },
    { soal: '3 x 10 = ...', pilihan: ['13', '30', '300', '0'], jawaban_benar: '30', level: 1, explanation: '10 + 10 + 10 = 30.' },
    { soal: 'Ibu membeli 3 kotak pensil. Setiap kotak berisi 6 pensil. Berapa jumlah semua pensil?', pilihan: ['9', '12', '15', '18'], jawaban_benar: '18', level: 1, explanation: '3 x 6 = 18.' },
    { soal: 'Ada 4 ekor sapi. Berapa jumlah seluruh kaki mereka?', pilihan: ['8', '12', '16', '20'], jawaban_benar: '16', level: 1, explanation: '4 sapi x 4 kaki = 16.' },
    // 7 Sedang
    { soal: 'Sifat pertukaran pada perkalian ditunjukkan oleh...', pilihan: ['2 x 3 = 3 x 2', '2 + 3 = 5', '2 x 0 = 0', '4 x 1 = 4'], jawaban_benar: '2 x 3 = 3 x 2', level: 2, explanation: 'Sifat komutatif (pertukaran) posisi a x b = b x a.' },
    { soal: 'Hasil dari 6 x 7 adalah...', pilihan: ['42', '45', '48', '49'], jawaban_benar: '42', level: 2, explanation: '6 kali 7 = 42.' },
    { soal: 'Hasil dari 8 x 9 adalah...', pilihan: ['64', '72', '81', '70'], jawaban_benar: '72', level: 2, explanation: '8 kali 9 = 72.' },
    { soal: 'Sebuah gedung memiliki 5 lantai. Setiap lantai ada 8 kamar. Berapa jumlah semua kamar?', pilihan: ['13', '35', '40', '45'], jawaban_benar: '40', level: 2, explanation: '5 x 8 = 40 kamar.' },
    { soal: '4 x ... = 36. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 2, explanation: '4 x 9 = 36.' },
    { soal: '12 x 3 = ...', pilihan: ['24', '36', '48', '60'], jawaban_benar: '36', level: 2, explanation: '12 + 12 + 12 = 36.' },
    { soal: 'Dalam sepekan ada 7 hari. Berapa hari dalam 4 pekan?', pilihan: ['21', '24', '28', '35'], jawaban_benar: '28', level: 2, explanation: '4 x 7 = 28.' },
    // 3 Sukar
    { soal: 'Pak Budi mempunyai 5 keranjang mangga dan 3 keranjang jeruk. Tiap keranjang berisi 10 buah. Berapa jumlah seluruh buah Pak Budi?', pilihan: ['50', '60', '70', '80'], jawaban_benar: '80', level: 3, explanation: 'Total keranjang 5 + 3 = 8. Lalu 8 x 10 = 80 buah.' },
    { soal: 'Hasil dari (4 x 5) + (3 x 6) adalah...', pilihan: ['30', '35', '38', '40'], jawaban_benar: '38', level: 3, explanation: '4x5 = 20. 3x6 = 18. Lalu 20 + 18 = 38.' },
    { soal: 'Aku bilangan hasil dari 15 dikalikan 4. Jika dibagi 2, berapakah aku?', pilihan: ['20', '30', '40', '60'], jawaban_benar: '30', level: 3, explanation: '15 x 4 = 60. Lalu setengah dari 60 adalah 30.' }
  ],
  'k3-mtk-07': [
    // 10 Mudah
    { soal: '10 : 2 = ...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '10 dibagi 2 sama dengan 5 (karena 2 x 5 = 10).' },
    { soal: '15 : 3 = ...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '15 dibagi 3 sama dengan 5.' },
    { soal: 'Bentuk pengurangan berulang dari 8 : 2 adalah...', pilihan: ['8-2=6', '8-2-2-2=2', '8-2-2-2-2=0', '8-4-4=0'], jawaban_benar: '8-2-2-2-2=0', level: 1, explanation: '8 dikurangi 2 sebanyak 4 kali sampai habis.' },
    { soal: 'Ada 12 permen dibagikan kepada 4 anak sama banyak. Berapa permen yang didapat setiap anak?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: '12 : 4 = 3.' },
    { soal: '20 : 5 = ...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: '20 dibagi 5 sama dengan 4.' },
    { soal: 'Sebuah bilangan dibagi 1 hasilnya adalah...', pilihan: ['0', '1', 'Bilangan itu sendiri', '10'], jawaban_benar: 'Bilangan itu sendiri', level: 1, explanation: 'Sifat pembagian dengan angka 1 (misal 5 : 1 = 5).' },
    { soal: '16 : 4 = ...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: '4 x 4 = 16.' },
    { soal: 'Ibu punya 14 donat. Dimasukkan ke dalam 2 kotak sama banyak. Isi tiap kotak adalah...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 1, explanation: '14 : 2 = 7.' },
    { soal: '25 : 5 = ...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 1, explanation: '5 x 5 = 25.' },
    { soal: '9 : 3 = ...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: '3 x 3 = 9.' },
    // 7 Sedang
    { soal: 'Pembagian adalah kebalikan dari operasi...', pilihan: ['Penjumlahan', 'Pengurangan', 'Perkalian', 'Campuran'], jawaban_benar: 'Perkalian', level: 2, explanation: 'Jika 3 x 4 = 12, maka 12 : 4 = 3.' },
    { soal: '42 : 6 = ...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 2, explanation: '6 x 7 = 42.' },
    { soal: '56 : 8 = ...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 2, explanation: '8 x 7 = 56.' },
    { soal: 'Pak Budi memanen 45 buah melon. Ia memasukkannya ke dalam keranjang. Tiap keranjang diisi 9 melon. Berapa keranjang yang dibutuhkan?', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 2, explanation: '45 : 9 = 5.' },
    { soal: '... : 7 = 8. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['48', '54', '56', '64'], jawaban_benar: '56', level: 2, explanation: '7 x 8 = 56.' },
    { soal: 'Satu bulan ada 4 minggu. Jika ada 36 minggu, berapa bulankah itu?', pilihan: ['8', '9', '10', '12'], jawaban_benar: '9', level: 2, explanation: '36 : 4 = 9.' },
    { soal: 'Hitunglah: (24 : 4) : 2 = ...', pilihan: ['2', '3', '4', '6'], jawaban_benar: '3', level: 2, explanation: '24 : 4 = 6. Lalu 6 : 2 = 3.' },
    // 3 Sukar
    { soal: 'Di sekolah ada 72 kursi yang akan dibagikan rata ke 8 kelas. Berapa kursi untuk tiap kelas?', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 3, explanation: '72 : 8 = 9.' },
    { soal: 'Rina punya 50 kelereng. Ia memberikan 10 kelereng kepada adiknya. Sisa kelereng Rina dibagikan rata kepada 5 temannya. Berapa kelereng yang diterima tiap teman Rina?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 3, explanation: 'Sisa kelereng 50 - 10 = 40. Lalu 40 : 5 = 8.' },
    { soal: 'Berapakah nilai N jika N : 6 = 12?', pilihan: ['60', '66', '72', '78'], jawaban_benar: '72', level: 3, explanation: 'N = 6 x 12 = 72.' }
  ],
  'k3-mtk-08': [
    // 10 Mudah
    { soal: 'Ayu memiliki 15 stiker. Dina memiliki 20 stiker. Kalimat matematika untuk menghitung total stiker mereka adalah...', pilihan: ['15 - 20 = n', '15 + 20 = n', '20 - 15 = n', '15 x 20 = n'], jawaban_benar: '15 + 20 = n', level: 1, explanation: 'Kata "total" menunjukkan operasi penjumlahan (+).' },
    { soal: 'Di perpustakaan ada 100 buku cerita dan 120 buku pelajaran. Kalimat matematikanya adalah...', pilihan: ['100 + 120 = n', '120 - 100 = n', '100 - 120 = n', '100 : 120 = n'], jawaban_benar: '100 + 120 = n', level: 1, explanation: 'Menjumlahkan dua jenis buku.' },
    { soal: 'Ayah memelihara 45 ayam jantan dan 55 ayam betina. Jumlah ayam ayah seluruhnya adalah...', pilihan: ['90', '100', '110', '120'], jawaban_benar: '100', level: 1, explanation: '45 + 55 = 100.' },
    { soal: 'Kalimat matematika: 150 + n = 200. Berapakah nilai n?', pilihan: ['40', '50', '60', '70'], jawaban_benar: '50', level: 1, explanation: '200 - 150 = 50.' },
    { soal: 'Ibu memanggang 30 kue donat, lalu memanggang lagi 25 kue donat. Total kuenya adalah...', pilihan: ['45', '50', '55', '60'], jawaban_benar: '55', level: 1, explanation: '30 + 25 = 55.' },
    { soal: 'Kalimat yang berarti penjumlahan ditandai dengan kata-kata...', pilihan: ['Sisa, hilang, pecah', 'Diberikan, diambil, dipinjam', 'Total, gabungan, dibelikan lagi', 'Dibagi rata'], jawaban_benar: 'Total, gabungan, dibelikan lagi', level: 1, explanation: 'Kata kunci penjumlahan.' },
    { soal: 'Sebuah toko menjual 125 pensil pada hari Senin dan 110 pensil pada hari Selasa. Total terjual adalah...', pilihan: ['225', '235', '245', '255'], jawaban_benar: '235', level: 1, explanation: '125 + 110 = 235.' },
    { soal: 'n + 45 = 100. Berapa nilai n?', pilihan: ['45', '50', '55', '65'], jawaban_benar: '55', level: 1, explanation: '100 - 45 = 55.' },
    { soal: 'Untuk merayakan ulang tahun, Riko mengundang 20 teman sekelas dan 15 teman mengaji. Berapa total temannya?', pilihan: ['30', '35', '40', '45'], jawaban_benar: '35', level: 1, explanation: '20 + 15 = 35.' },
    { soal: '210 + 105 = n. Nilai n adalah...', pilihan: ['305', '315', '325', '415'], jawaban_benar: '315', level: 1, explanation: '210 + 105 = 315.' },
    // 7 Sedang
    { soal: 'Siti menabung Rp500, lalu besoknya ia menabung lagi sejumlah uang misteri. Kini uangnya Rp850. Kalimat matematika yang tepat adalah...', pilihan: ['500 + n = 850', '850 + 500 = n', 'n - 500 = 850', '500 - n = 850'], jawaban_benar: '500 + n = 850', level: 2, explanation: 'Uang awal + tabungan baru (n) = total uang.' },
    { soal: 'Nilai n pada kalimat "n + 125 = 300" adalah...', pilihan: ['125', '150', '175', '225'], jawaban_benar: '175', level: 2, explanation: '300 - 125 = 175.' },
    { soal: 'Di gerbong pertama ada 134 penumpang. Di gerbong kedua ada 146 penumpang. Total penumpang kereta tersebut...', pilihan: ['270', '280', '290', '300'], jawaban_benar: '280', level: 2, explanation: '134 + 146 = 280.' },
    { soal: 'Tono berjalan 250 meter ke taman, lalu berjalan 185 meter ke toko buku. Berapa total jarak yang ia tempuh?', pilihan: ['425 meter', '435 meter', '445 meter', '450 meter'], jawaban_benar: '435 meter', level: 2, explanation: '250 + 185 = 435.' },
    { soal: 'Ibu memiliki dua gulung pita. Pita biru panjangnya 175 cm. Pita merah lebih panjang 50 cm dari pita biru. Berapa panjang pita merah?', pilihan: ['125 cm', '200 cm', '225 cm', '250 cm'], jawaban_benar: '225 cm', level: 2, explanation: '175 + 50 = 225 cm.' },
    { soal: 'Peternakan A menghasilkan 450 telur. Peternakan B menghasilkan 375 telur. Kalimat untuk mencari total telur adalah 450 + 375 = n. Nilai n adalah...', pilihan: ['725', '825', '715', '815'], jawaban_benar: '825', level: 2, explanation: '450 + 375 = 825.' },
    { soal: 'Kakak membaca buku setebal 250 halaman. Ia sudah membaca 115 halaman. Kalimat matematika untuk sisa halaman adalah...', pilihan: ['115 + n = 250 (atau 250 - 115 = n)', '250 + 115 = n', 'n - 115 = 250', 'n + 250 = 115'], jawaban_benar: '115 + n = 250 (atau 250 - 115 = n)', level: 2, explanation: 'Telah dibaca + Sisa = Total.' },
    // 3 Sukar
    { soal: 'Jumlah siswa di SD Melati adalah 425 orang. Jumlah siswa perempuan 215 orang. Berapa jumlah siswa laki-laki?', pilihan: ['200', '210', '220', '230'], jawaban_benar: '210', level: 3, explanation: '215 + Laki = 425. Jadi Laki = 425 - 215 = 210.' },
    { soal: 'Ayah memanen 3 keranjang mangga. Keranjang pertama berisi 115 buah. Keranjang kedua berisi 125 buah. Keranjang ketiga berisi 150 buah. Total mangga ayah...', pilihan: ['380', '390', '400', '410'], jawaban_benar: '390', level: 3, explanation: '115 + 125 + 150 = 240 + 150 = 390.' },
    { soal: 'Budi, Andi, dan Tono mengumpulkan prangko. Budi punya 105 prangko. Andi punya 20 lebih banyak dari Budi. Tono punya 15 lebih banyak dari Andi. Berapa jumlah prangko Andi dan Tono saja?', pilihan: ['265', '270', '275', '280'], jawaban_benar: '265', level: 3, explanation: 'Andi = 105+20 = 125. Tono = 125+15 = 140. Andi+Tono = 125+140 = 265.' }
  ],
  'k3-mtk-09': [
    // 10 Mudah
    { soal: 'Pak tani punya 500 bibit. Sebanyak 200 bibit mati karena kering. Kalimat matematika yang tepat adalah...', pilihan: ['500 + 200 = n', '500 - 200 = n', '200 - 500 = n', '500 x 200 = n'], jawaban_benar: '500 - 200 = n', level: 1, explanation: 'Bibit mati berarti berkurang (-).' },
    { soal: '150 kelereng. Hilang 50 kelereng. Sisa kelereng adalah...', pilihan: ['50', '100', '150', '200'], jawaban_benar: '100', level: 1, explanation: '150 - 50 = 100.' },
    { soal: 'Buku setebal 200 halaman. Sudah dibaca 80 halaman. Belum dibaca...', pilihan: ['100', '120', '140', '160'], jawaban_benar: '120', level: 1, explanation: '200 - 80 = 120.' },
    { soal: '350 - n = 200. Berapakah nilai n?', pilihan: ['50', '100', '150', '200'], jawaban_benar: '150', level: 1, explanation: '350 - 200 = 150.' },
    { soal: 'Pabrik membuat 400 roti. Terjual 250 roti. Sisa roti adalah...', pilihan: ['100', '150', '200', '250'], jawaban_benar: '150', level: 1, explanation: '400 - 250 = 150.' },
    { soal: 'Kakak punya Rp500. Dibelikan permen Rp200. Sisa uang kakak...', pilihan: ['Rp100', 'Rp200', 'Rp300', 'Rp400'], jawaban_benar: 'Rp300', level: 1, explanation: '500 - 200 = 300.' },
    { soal: 'n - 100 = 150. Nilai n adalah...', pilihan: ['50', '150', '200', '250'], jawaban_benar: '250', level: 1, explanation: 'Untuk mencari bilangan yang dikurangi, jumlahkan sisa dan pengurangnya: 150 + 100 = 250.' },
    { soal: 'Di kotak ada 250 paku. Ayah mengambil 100 paku. Sisa paku adalah...', pilihan: ['50', '100', '150', '200'], jawaban_benar: '150', level: 1, explanation: '250 - 100 = 150.' },
    { soal: 'Kalimat matematika dari "Selisih 500 dan 300" adalah...', pilihan: ['500 + 300 = 800', '500 - 300 = 200', '300 - 500 = 200', '500 : 300'], jawaban_benar: '500 - 300 = 200', level: 1, explanation: 'Selisih berarti bilangan besar dikurangi bilangan kecil.' },
    { soal: 'Berat belanjaan 600 gram. Jika yang 200 gram dikeluarkan, berat sisanya...', pilihan: ['300 gram', '400 gram', '500 gram', '800 gram'], jawaban_benar: '400 gram', level: 1, explanation: '600 - 200 = 400.' },
    // 7 Sedang
    { soal: 'Di peternakan ada 650 sapi. Sebanyak 275 sapi dijual. Berapa sapi yang tersisa?', pilihan: ['350', '375', '400', '425'], jawaban_benar: '375', level: 2, explanation: '650 - 275 = 375.' },
    { soal: 'Jarak rumah Rio ke sekolah adalah 800 meter. Ia sudah berjalan 450 meter. Berapa meter lagi agar sampai sekolah?', pilihan: ['300', '350', '400', '450'], jawaban_benar: '350', level: 2, explanation: '800 - 450 = 350.' },
    { soal: 'Ibu membawa uang Rp900. Setelah berbelanja, uang ibu sisa Rp320. Berapa uang yang dihabiskan ibu?', pilihan: ['550', '580', '600', '680'], jawaban_benar: '580', level: 2, explanation: '900 - n = 320. Jadi n = 900 - 320 = 580.' },
    { soal: 'Tandon air berisi 750 liter. Digunakan mandi 215 liter. Sisa air...', pilihan: ['525', '535', '545', '555'], jawaban_benar: '535', level: 2, explanation: '750 - 215 = 535.' },
    { soal: 'n - 285 = 415. Nilai n adalah...', pilihan: ['600', '650', '700', '750'], jawaban_benar: '700', level: 2, explanation: 'n = 415 + 285 = 700.' },
    { soal: 'Ayah perlu memotong bambu sepanjang 850 cm. Ia sudah memotong bagian pertama sepanjang 375 cm. Sisa bambu yang perlu dipotong adalah...', pilihan: ['475 cm', '485 cm', '525 cm', '575 cm'], jawaban_benar: '475 cm', level: 2, explanation: '850 - 375 = 475.' },
    { soal: 'Berapakah selisih antara bilangan 912 dan 485?', pilihan: ['427', '437', '447', '527'], jawaban_benar: '427', level: 2, explanation: '912 - 485 = 427.' },
    // 3 Sukar
    { soal: 'Toko mainan memiliki 500 robot. Hari Senin laku 125 robot. Hari Selasa laku 150 robot. Berapa sisa robot di hari Rabu pagi?', pilihan: ['200', '225', '250', '275'], jawaban_benar: '225', level: 3, explanation: 'Terjual = 125 + 150 = 275. Sisa = 500 - 275 = 225.' },
    { soal: 'Budi, Rina, dan Tono menyumbang baju bekas. Budi menyumbang 115 baju. Rina menyumbang 145 baju. Jika total baju yang harus dikumpulkan adalah 400 baju, berapa baju yang harus disumbang Tono?', pilihan: ['130', '140', '150', '160'], jawaban_benar: '140', level: 3, explanation: 'Budi + Rina = 260. Tono = 400 - 260 = 140.' },
    { soal: 'Aku adalah sisa kelereng dari 850 kelereng yang diberikan ke orang A sebanyak 275, dan ke orang B sebanyak 315. Berapakah aku?', pilihan: ['240', '250', '260', '270'], jawaban_benar: '260', level: 3, explanation: 'Diberikan = 275 + 315 = 590. Sisa = 850 - 590 = 260.' }
  ]
};

let sql = `
-- Migration: 055_seed_k3_mtk_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k3-mtk-01 sampai 09 (Total 180 soal)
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

fs.writeFileSync('supabase/migrations/055_seed_k3_mtk_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/055_seed_k3_mtk_batch_1.sql (180 soal real k3-mtk batch 1)');
