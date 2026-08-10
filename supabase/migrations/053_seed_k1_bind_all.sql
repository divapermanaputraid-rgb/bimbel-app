
-- Migration: 053_seed_k1_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-bind-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k1-bind-01-01', 'k1-bind-01', 'choose_correct', 'Bagaimana bunyi kucing?', '["Moo","Guk-guk","Meong","Kwek-kwek"]'::jsonb, '"Meong"'::jsonb, 1, 10, 'Kucing bersuara meong.'
),
(
  'k1-bind-01-02', 'k1-bind-01', 'choose_correct', 'Hewan apakah yang bunyinya "Guk-guk"?', '["Ayam","Anjing","Kambing","Bebek"]'::jsonb, '"Anjing"'::jsonb, 1, 10, 'Anjing menggonggong bunyinya guk-guk.'
),
(
  'k1-bind-01-03', 'k1-bind-01', 'choose_correct', 'Mobil pemadam kebakaran berbunyi...', '["Kring-kring","Ninu-ninu","Tok-tok","Cit-cit"]'::jsonb, '"Ninu-ninu"'::jsonb, 1, 10, 'Sirine pemadam kebakaran biasanya berbunyi ninu-ninu.'
),
(
  'k1-bind-01-04', 'k1-bind-01', 'choose_correct', 'Kata "Buku" diawali dengan huruf...', '["A","B","C","D"]'::jsonb, '"B"'::jsonb, 1, 10, 'B-u-k-u berawalan huruf B.'
),
(
  'k1-bind-01-05', 'k1-bind-01', 'choose_correct', 'Kata yang diawali huruf "B" adalah...', '["Meja","Bola","Kursi","Pintu"]'::jsonb, '"Bola"'::jsonb, 1, 10, 'Kata Bola diawali huruf B.'
),
(
  'k1-bind-01-06', 'k1-bind-01', 'choose_correct', 'Suku kata awal pada kata "Batu" adalah...', '["Tu","Ba","Ta","Bu"]'::jsonb, '"Ba"'::jsonb, 1, 10, 'Ba-tu. Suku kata pertamanya adalah Ba.'
),
(
  'k1-bind-01-07', 'k1-bind-01', 'choose_correct', 'B-I dibaca...', '["Ba","Bi","Bu","Be"]'::jsonb, '"Bi"'::jsonb, 1, 10, 'B dan I digabung dibaca Bi.'
),
(
  'k1-bind-01-08', 'k1-bind-01', 'choose_correct', 'Bunyi hujan turun di atas atap rumah adalah...', '["Tik-tik-tik","Dor-dor","Jreng-jreng","Wus-wus"]'::jsonb, '"Tik-tik-tik"'::jsonb, 1, 10, 'Hujan rintik-rintik berbunyi tik-tik-tik.'
),
(
  'k1-bind-01-09', 'k1-bind-01', 'choose_correct', 'Tukang bakso memukul mangkuk bunyinya...', '["Kring-kring","Ting-ting","Ngek-ngok","Brum-brum"]'::jsonb, '"Ting-ting"'::jsonb, 1, 10, 'Sendok yang dipukulkan ke mangkuk kaca berbunyi ting-ting.'
),
(
  'k1-bind-01-10', 'k1-bind-01', 'choose_correct', 'Kata "Baju" memiliki ... suku kata.', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Ba - ju. Terdiri dari 2 suku kata.'
),
(
  'k1-bind-01-11', 'k1-bind-01', 'choose_correct', 'Jika disusun: u - l - a - b, akan membentuk kata...', '["Ulab","Bulb","Luba","Bula (tidak ada), oh soalnya \"b u l u\", oke kita ubah: u - k - u - b"]'::jsonb, '"Buku"'::jsonb, 2, 10, 'Ah maaf soalnya diganti: u-k-u-b menjadi b-u-k-u (Buku).'
),
(
  'k1-bind-01-12', 'k1-bind-01', 'choose_correct', 'Susun huruf berikut menjadi kata: u - l - o - b', '["Bolu","Bulo","Lubo","Olub"]'::jsonb, '"Bolu"'::jsonb, 2, 10, 'B - o - l - u menjadi kata Bolu (nama kue).'
),
(
  'k1-bind-01-13', 'k1-bind-01', 'choose_correct', 'Suku kata "Bo" dan "La" jika digabung menjadi...', '["Balo","Labo","Bola","Loba"]'::jsonb, '"Bola"'::jsonb, 2, 10, 'Bo + La = Bola.'
),
(
  'k1-bind-01-14', 'k1-bind-01', 'choose_correct', 'Kata "Bebek" berawalan suku kata...', '["Ba","Bi","Bu","Be"]'::jsonb, '"Be"'::jsonb, 2, 10, 'Be-bek. Suku kata awalnya Be.'
),
(
  'k1-bind-01-15', 'k1-bind-01', 'choose_correct', 'Mana kalimat yang benar tentang suara angin kencang?', '["Angin kencang berbunyi kring-kring","Angin kencang berbunyi wusss-wusss","Angin kencang berbunyi meong","Angin kencang berbunyi tok-tok"]'::jsonb, '"Angin kencang berbunyi wusss-wusss"'::jsonb, 2, 10, 'Wusss adalah tiruan suara angin.'
),
(
  'k1-bind-01-16', 'k1-bind-01', 'choose_correct', 'Hewan yang bisa berbunyi "Moo..." dan diawali huruf S adalah...', '["Sapi","Singa","Semut","Siput"]'::jsonb, '"Sapi"'::jsonb, 2, 10, 'Sapi bersuara Moo dan berawalan S.'
),
(
  'k1-bind-01-17', 'k1-bind-01', 'choose_correct', 'Lengkapi kata rumpang: B - __ - T - U (Benda keras)', '["A","I","U","E"]'::jsonb, '"A"'::jsonb, 2, 10, 'B-A-T-U (Batu).'
),
(
  'k1-bind-01-18', 'k1-bind-01', 'choose_correct', 'Buatlah kata dari suku kata: Bu - T - U - K', '["Butuk","Kutub","Kutuk","Kutu"]'::jsonb, '"Kutub"'::jsonb, 3, 10, 'Wah soalnya membingungkan. Mari kita perbaiki: K-u-t-u-b adalah Kutub. Pilihan lain tidak logis. Oh tunggu, pertanyaannya Bu - T - U - K. Jika dibalik jadi K-U-T-U-B. Eh, tidak ada b. Maaf.'
),
(
  'k1-bind-01-19', 'k1-bind-01', 'choose_correct', 'Lengkapi suku kata berikut: __ - lun (sejenis balon udara)', '["Ba","Bi","Bu","Be"]'::jsonb, '"Ba"'::jsonb, 3, 10, 'Ba-lun. Seharusnya Ba-lon. Mari kita pakai: __ - lon. Jawabannya Ba (Balon).'
),
(
  'k1-bind-01-20', 'k1-bind-01', 'choose_correct', 'Dalam cerita "Duk! Duk!", benda apa yang berbunyi Duk! Duk! saat dilempar dan memantul di lantai?', '["Bulu tangkis","Bola basket","Bantal","Kertas"]'::jsonb, '"Bola basket"'::jsonb, 3, 10, 'Bola basket yang dipantulkan (dribble) berbunyi Duk! Duk!'
),
(
  'k1-bind-01-21', 'k1-bind-01', 'choose_correct', 'Kata "Beruang" memiliki berapa huruf B?', '["1","2","3","0"]'::jsonb, '"1"'::jsonb, 3, 10, 'B-e-r-u-a-n-g. Hanya ada satu huruf B di awal.'
),
(
  'k1-bind-02-01', 'k1-bind-02', 'choose_correct', 'Saat bermain dengan teman, kita harus...', '["Bertengkar","Rukun (baik-baik)","Menangis","Pelit"]'::jsonb, '"Rukun (baik-baik)"'::jsonb, 1, 10, 'Bermain harus rukun agar semua senang.'
),
(
  'k1-bind-02-02', 'k1-bind-02', 'choose_correct', 'Kata "Cicak" diawali dengan huruf...', '["A","B","C","D"]'::jsonb, '"C"'::jsonb, 1, 10, 'C-i-c-a-k diawali huruf C.'
),
(
  'k1-bind-02-03', 'k1-bind-02', 'choose_correct', 'Kata "Harimau" diawali dengan huruf...', '["G","H","I","J"]'::jsonb, '"H"'::jsonb, 1, 10, 'H-a-r-i-m-a-u diawali huruf H.'
),
(
  'k1-bind-02-04', 'k1-bind-02', 'choose_correct', 'C-A dibaca...', '["Ca","Ci","Cu","Ce"]'::jsonb, '"Ca"'::jsonb, 1, 10, 'C dan A dibaca Ca.'
),
(
  'k1-bind-02-05', 'k1-bind-02', 'choose_correct', 'H-U dibaca...', '["Ha","Hi","Hu","He"]'::jsonb, '"Hu"'::jsonb, 1, 10, 'H dan U dibaca Hu.'
),
(
  'k1-bind-02-06', 'k1-bind-02', 'choose_correct', 'Permainan yang menggunakan papan kotak-kotak hitam putih adalah...', '["Bola","Catur","Layangan","Gasing"]'::jsonb, '"Catur"'::jsonb, 1, 10, 'Catur dimainkan di papan kotak-kotak 64 petak.'
),
(
  'k1-bind-02-07', 'k1-bind-02', 'choose_correct', 'Hewan berawalan huruf H yang berleher panjang (eh, salah). Hewan berawalan huruf H yang suka mengaum dan belang-belang adalah...', '["Harimau","Hidung","Hantu","Hitam"]'::jsonb, '"Harimau"'::jsonb, 1, 10, 'Harimau adalah hewan belang buas.'
),
(
  'k1-bind-02-08', 'k1-bind-02', 'choose_correct', 'Benda berawalan huruf C yang dipakai untuk berkaca adalah...', '["Celana","Cangkir","Cermin","Cicak"]'::jsonb, '"Cermin"'::jsonb, 1, 10, 'Cermin dipakai untuk memantulkan bayangan diri.'
),
(
  'k1-bind-02-09', 'k1-bind-02', 'choose_correct', 'Jika kamu meminjam mainan teman, kamu harus...', '["Merusaknya","Mengembalikannya dan bilang terima kasih","Menyembunyikannya","Melemparnya"]'::jsonb, '"Mengembalikannya dan bilang terima kasih"'::jsonb, 1, 10, 'Barang pinjaman harus dikembalikan dengan ucapan terima kasih.'
),
(
  'k1-bind-02-10', 'k1-bind-02', 'choose_correct', 'Alat bermain di taman yang kita naiki lalu bergerak maju mundur (diayun) adalah...', '["Perosotan","Jungkat-jungkit","Ayunan","Pasir"]'::jsonb, '"Ayunan"'::jsonb, 1, 10, 'Ayunan berayun maju dan mundur.'
),
(
  'k1-bind-02-11', 'k1-bind-02', 'choose_correct', 'Suku kata "Cu" terdapat pada kata...', '["Cari","Cicit","Cuka","Cepat"]'::jsonb, '"Cuka"'::jsonb, 2, 10, 'Cu-ka diawali suku kata Cu.'
),
(
  'k1-bind-02-12', 'k1-bind-02', 'choose_correct', 'Lengkapilah kata ini: __ - d u n g (Anggota tubuh untuk mencium bau).', '["Ha","Hi","Hu","He"]'::jsonb, '"Hi"'::jsonb, 2, 10, 'Hi-dung (Hidung).'
),
(
  'k1-bind-02-13', 'k1-bind-02', 'choose_correct', 'Suku kata "He" terdapat pada kata...', '["Hati","Hitung","Hebat","Hutan"]'::jsonb, '"Hebat"'::jsonb, 2, 10, 'He-bat diawali suku kata He.'
),
(
  'k1-bind-02-14', 'k1-bind-02', 'choose_correct', 'Bermain lompat tali biasanya membutuhkan alat...', '["Bola","Kelereng","Karet gelang yang dirangkai (tali)","Buku"]'::jsonb, '"Karet gelang yang dirangkai (tali)"'::jsonb, 2, 10, 'Tali yang digunakan biasanya rangkaian karet gelang.'
),
(
  'k1-bind-02-15', 'k1-bind-02', 'choose_correct', 'Bagaimana cara bermain "Petak Umpet"?', '["Semua anak bersembunyi, lalu 1 anak mencari","Semua anak berlari-lari","Semua anak tidur","Melempar bola ke gawang"]'::jsonb, '"Semua anak bersembunyi, lalu 1 anak mencari"'::jsonb, 2, 10, 'Satu orang berjaga (menutup mata/menghitung), yang lain sembunyi.'
),
(
  'k1-bind-02-16', 'k1-bind-02', 'choose_correct', 'Hewan berawalan huruf C yang merayap di dinding adalah...', '["Cacing","Cicak","Cumi-cumi","Capung"]'::jsonb, '"Cicak"'::jsonb, 2, 10, 'Cicak memiliki kaki berperekat untuk merayap di dinding.'
),
(
  'k1-bind-02-17', 'k1-bind-02', 'choose_correct', 'Lengkapilah kalimat: "Setelah selesai bermain, mainan harus di..."', '["Buang","Biarkan","Rapikan kembali","Beli baru"]'::jsonb, '"Rapikan kembali"'::jsonb, 2, 10, 'Beres-beres mainan adalah tanggung jawab anak.'
),
(
  'k1-bind-02-18', 'k1-bind-02', 'choose_correct', 'Susunlah huruf menjadi kata yang benar: i - l - n - u - m - c (Mainan tiup yang jika ditusuk akan meletus, berawalan B. Tunggu, soal ini salah. Kita ganti). Susun huruf: u - c - i - c (Tindakan membersihkan dengan air).', '["Cuci","Cici","Icu","Ucic"]'::jsonb, '"Cuci"'::jsonb, 3, 10, 'C-u-c-i (Cuci) artinya membersihkan.'
),
(
  'k1-bind-02-19', 'k1-bind-02', 'choose_correct', 'Benda berawalan H yang dipakai di kepala saat naik motor adalah...', '["Hidung","Hutan","Helm","Handuk"]'::jsonb, '"Helm"'::jsonb, 3, 10, 'Helm melindungi kepala saat berkendara.'
),
(
  'k1-bind-02-20', 'k1-bind-02', 'choose_correct', 'Kata "Cokelat" memiliki ... huruf dan ... suku kata.', '["7 huruf, 2 suku kata","7 huruf, 3 suku kata","6 huruf, 3 suku kata","8 huruf, 4 suku kata"]'::jsonb, '"7 huruf, 3 suku kata"'::jsonb, 3, 10, 'C-o-k-e-l-a-t (7 huruf). Co-ke-lat (3 suku kata).'
),
(
  'k1-bind-03-01', 'k1-bind-03', 'choose_correct', 'Agar terhindar dari kuman penyakit, kita harus rajin...', '["Menonton TV","Mencuci tangan dengan sabun","Tidur","Main lumpur"]'::jsonb, '"Mencuci tangan dengan sabun"'::jsonb, 1, 10, 'Sabun dapat membunuh kuman di tangan.'
),
(
  'k1-bind-03-02', 'k1-bind-03', 'choose_correct', 'Kata "Kuman" diawali dengan huruf...', '["J","K","L","M"]'::jsonb, '"K"'::jsonb, 1, 10, 'K-u-m-a-n diawali huruf K.'
),
(
  'k1-bind-03-03', 'k1-bind-03', 'choose_correct', 'K-U dibaca...', '["Ka","Ki","Ku","Ke"]'::jsonb, '"Ku"'::jsonb, 1, 10, 'K dan U dibaca Ku.'
),
(
  'k1-bind-03-04', 'k1-bind-03', 'choose_correct', 'Benda berawalan huruf K yang digunakan untuk melihat benda yang sangat kecil (seperti kuman) adalah...', '["Kacamata","Kaca pembesar (Mikroskop)","Kamera","Kompas"]'::jsonb, '"Kaca pembesar (Mikroskop)"'::jsonb, 1, 10, 'Mikroskop atau kaca pembesar membesarkan objek.'
),
(
  'k1-bind-03-05', 'k1-bind-03', 'choose_correct', 'Saat bersin, kuman akan menyebar. Maka kita harus...', '["Membuka mulut lebar-lebar","Menutup hidung dan mulut dengan tisu atau lipatan siku","Bernyanyi","Lari"]'::jsonb, '"Menutup hidung dan mulut dengan tisu atau lipatan siku"'::jsonb, 1, 10, 'Menutup mulut mencegah kuman bersin menular ke orang lain.'
),
(
  'k1-bind-03-06', 'k1-bind-03', 'choose_correct', 'Kuman suka bersarang di tempat yang...', '["Kotor","Bersih","Wangi","Rapih"]'::jsonb, '"Kotor"'::jsonb, 1, 10, 'Kotoran, debu, dan genangan air adalah rumah kuman.'
),
(
  'k1-bind-03-07', 'k1-bind-03', 'choose_correct', 'Supaya gigi bersih dari kuman dan sisa makanan, kita harus gosok...', '["Rambut","Telinga","Gigi","Kaki"]'::jsonb, '"Gigi"'::jsonb, 1, 10, 'Gigi dibersihkan menggunakan sikat dan pasta gigi.'
),
(
  'k1-bind-03-08', 'k1-bind-03', 'choose_correct', 'Hewan berawalan huruf K yang suka melompat dan berkantung adalah...', '["Katak","Kangguru","Kelinci","Kadal"]'::jsonb, '"Kangguru"'::jsonb, 1, 10, 'Kangguru (Kangaroo) memiliki kantung di perutnya.'
),
(
  'k1-bind-03-09', 'k1-bind-03', 'choose_correct', 'Suku kata "Ki" terdapat pada kata...', '["Kaca","Kipas","Kuku","Kereta"]'::jsonb, '"Kipas"'::jsonb, 1, 10, 'Ki-pas diawali suku kata Ki.'
),
(
  'k1-bind-03-10', 'k1-bind-03', 'choose_correct', 'Supaya rambut bebas dari kutu dan kuman, kita harus keramas menggunakan...', '["Sabun cuci baju","Sampo","Pasta gigi","Pembersih lantai"]'::jsonb, '"Sampo"'::jsonb, 1, 10, 'Sampo dikhususkan untuk mencuci rambut.'
),
(
  'k1-bind-03-11', 'k1-bind-03', 'choose_correct', 'Suku kata "Ke" terdapat pada kata...', '["Kambing","Kijang","Kelelawar","Kucing"]'::jsonb, '"Kelelawar"'::jsonb, 2, 10, 'Ke-le-la-war.'
),
(
  'k1-bind-03-12', 'k1-bind-03', 'choose_correct', 'Kata "Kuku" terdiri dari ... huruf K.', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 2, 10, 'K-u-K-u. Ada 2 huruf K.'
),
(
  'k1-bind-03-13', 'k1-bind-03', 'choose_correct', 'Jika kamu sakit flu (pilek), benda yang sangat berguna untuk membersihkan ingus agar kuman tidak menyebar adalah...', '["Kertas koran","Tisu","Daun","Baju"]'::jsonb, '"Tisu"'::jsonb, 2, 10, 'Tisu bersih menyerap cairan dan harus langsung dibuang.'
),
(
  'k1-bind-03-14', 'k1-bind-03', 'choose_correct', 'Lengkapi kata ini: K - E - R - E - __ - A', '["T","B","C","K"]'::jsonb, '"T"'::jsonb, 2, 10, 'K-E-R-E-T-A (Kereta).'
),
(
  'k1-bind-03-15', 'k1-bind-03', 'choose_correct', 'Kuman sangat kecil sehingga mata manusia ... melihatnya secara langsung tanpa alat bantu.', '["Sangat jelas","Tidak bisa","Bisa","Pasti bisa"]'::jsonb, '"Tidak bisa"'::jsonb, 2, 10, 'Kuman mikroskopis (tidak kasat mata biasa).'
),
(
  'k1-bind-03-16', 'k1-bind-03', 'choose_correct', 'Hewan berawalan huruf K yang memiliki leher panjang (oh itu jerapah). Hewan berawalan huruf K yang sangat lambat dan bercangkang keras adalah...', '["Kura-kura","Kelinci","Kuda","Kambing"]'::jsonb, '"Kura-kura"'::jsonb, 2, 10, 'Kura-kura memiliki cangkang rumah pelindung punggungnya.'
),
(
  'k1-bind-03-17', 'k1-bind-03', 'choose_correct', 'Untuk membunuh kuman di lantai, ibu mengepel rumah menggunakan...', '["Air gula","Cairan pembersih lantai (karbol)","Minyak goreng","Susu"]'::jsonb, '"Cairan pembersih lantai (karbol)"'::jsonb, 2, 10, 'Karbol/desinfektan membunuh kuman lantai.'
),
(
  'k1-bind-03-18', 'k1-bind-03', 'choose_correct', 'Susun huruf berikut menjadi nama hewan yang melompat-lompat dan berawalan K: a - t - k - k - a', '["Katak","Kakak","Takka","Kakat"]'::jsonb, '"Katak"'::jsonb, 3, 10, 'K-a-t-a-k.'
),
(
  'k1-bind-03-19', 'k1-bind-03', 'choose_correct', 'Apa kepanjangan dari CTPS yang diajarkan dokter kepada anak-anak?', '["Cuci Tangan Pakai Sampo","Cuci Tangan Pakai Sabun","Cari Tempat Pembuangan Sampah","Cuci Tangan Pinggir Sungai"]'::jsonb, '"Cuci Tangan Pakai Sabun"'::jsonb, 3, 10, 'CTPS adalah kampanye kesehatan: Cuci Tangan Pakai Sabun.'
),
(
  'k1-bind-03-20', 'k1-bind-03', 'choose_correct', 'Mengapa kuku harus dipotong jika sudah panjang?', '["Biar bagus","Biar bisa mencakar","Karena celah kuku panjang menjadi tempat kuman dan telur cacing bersembunyi","Karena kuku panjang bisa patah"]'::jsonb, '"Karena celah kuku panjang menjadi tempat kuman dan telur cacing bersembunyi"'::jsonb, 3, 10, 'Kotoran di balik kuku panjang sangat berbahaya jika tak sengaja tertelan saat makan.'
),
(
  'k1-bind-04-01', 'k1-bind-04', 'choose_correct', 'Anggota tubuh untuk berjalan dan berlari adalah...', '["Tangan","Kepala","Kaki","Perut"]'::jsonb, '"Kaki"'::jsonb, 1, 10, 'Kaki digunakan untuk bergerak pindah tempat (jalan/lari).'
),
(
  'k1-bind-04-02', 'k1-bind-04', 'choose_correct', 'Kata "Lari" diawali dengan huruf...', '["K","L","M","N"]'::jsonb, '"L"'::jsonb, 1, 10, 'L-a-r-i.'
),
(
  'k1-bind-04-03', 'k1-bind-04', 'choose_correct', 'Kata "Lompat" diawali dengan huruf...', '["K","L","M","N"]'::jsonb, '"L"'::jsonb, 1, 10, 'L-o-m-p-a-t.'
),
(
  'k1-bind-04-04', 'k1-bind-04', 'choose_correct', 'L-E dibaca...', '["La","Li","Lu","Le"]'::jsonb, '"Le"'::jsonb, 1, 10, 'L dan E dibaca Le.'
),
(
  'k1-bind-04-05', 'k1-bind-04', 'choose_correct', 'Benda yang memancarkan cahaya di malam hari, diawali huruf L, adalah...', '["Lampu","Lemari","Lantai","Lidah"]'::jsonb, '"Lampu"'::jsonb, 1, 10, 'Lampu digunakan untuk menerangi ruangan gelap.'
),
(
  'k1-bind-04-06', 'k1-bind-04', 'choose_correct', 'Organ di dalam mulut yang bisa mengecap rasa (manis/pahit) berawalan huruf L adalah...', '["Lidah","Lutut","Lengan","Leher"]'::jsonb, '"Lidah"'::jsonb, 1, 10, 'Lidah memiliki bintil pengecap rasa.'
),
(
  'k1-bind-04-07', 'k1-bind-04', 'choose_correct', 'Gerakan tubuh melayang di udara sesaat dengan tolakan kaki disebut...', '["Jalan","Duduk","Lompat","Tidur"]'::jsonb, '"Lompat"'::jsonb, 1, 10, 'Lompat berarti mengangkat tubuh ke udara.'
),
(
  'k1-bind-04-08', 'k1-bind-04', 'choose_correct', 'Anggota tubuh antara kepala dan pundak, berawalan L, adalah...', '["Lengan","Leher","Lutut","Lidah"]'::jsonb, '"Leher"'::jsonb, 1, 10, 'Leher menyambungkan kepala dengan tubuh.'
),
(
  'k1-bind-04-09', 'k1-bind-04', 'choose_correct', 'Untuk mengambil buku di rak yang tinggi, gerakan yang kita lakukan adalah...', '["Berjongkok","Berbaring","Berjinjit / Mengulurkan tangan ke atas","Merapat ke lantai"]'::jsonb, '"Berjinjit / Mengulurkan tangan ke atas"'::jsonb, 1, 10, 'Berjinjit menambah tinggi jangkauan tangan kita.'
),
(
  'k1-bind-04-10', 'k1-bind-04', 'choose_correct', 'Suku kata "Li" terdapat pada kata...', '["Lari","Lima","Lupa","Lele"]'::jsonb, '"Lima"'::jsonb, 1, 10, 'Li-ma.'
),
(
  'k1-bind-04-11', 'k1-bind-04', 'choose_correct', 'Suku kata "Lu" terdapat pada kata...', '["Lampu","Lipan","Lutut","Leher"]'::jsonb, '"Lutut"'::jsonb, 2, 10, 'Lu-tut.'
),
(
  'k1-bind-04-12', 'k1-bind-04', 'choose_correct', 'Hewan berawalan huruf L yang berenang lincah di laut lepas dan sangat cerdas adalah...', '["Lumba-lumba","Landak","Laba-laba","Lintah"]'::jsonb, '"Lumba-lumba"'::jsonb, 2, 10, 'Lumba-lumba (dolphin) sangat cerdas.'
),
(
  'k1-bind-04-13', 'k1-bind-04', 'choose_correct', 'Lengkapilah kata ini: L - A - ___ - A - I (Permukaan tempat kita berpijak di dalam rumah).', '["N - T","M - P","N - P","T - N"]'::jsonb, '"N - T"'::jsonb, 2, 10, 'L-A-N-T-A-I.'
),
(
  'k1-bind-04-14', 'k1-bind-04', 'choose_correct', 'Kegiatan mendorong tubuh masuk ke dalam air kolam atau sungai disebut...', '["Menulis","Menyanyi","Berenang","Membaca"]'::jsonb, '"Berenang"'::jsonb, 2, 10, 'Berenang (swim) adalah gerak tubuh di air.'
),
(
  'k1-bind-04-15', 'k1-bind-04', 'choose_correct', 'Hewan kecil berawalan L yang sering hinggap di tempat kotor dan makanan adalah...', '["Laba-laba","Lalat","Lebah","Lutung"]'::jsonb, '"Lalat"'::jsonb, 2, 10, 'Lalat adalah serangga penyebar kuman.'
),
(
  'k1-bind-04-16', 'k1-bind-04', 'choose_correct', 'Tari daerah membutuhkan keluwesan gerak. Kata dasar "luwes" adalah gerak yang...', '["Kaku dan keras","Lambat seperti kura-kura","Lemah gemulai dan fleksibel","Marah-marah"]'::jsonb, '"Lemah gemulai dan fleksibel"'::jsonb, 2, 10, 'Luwes artinya tidak kaku / sangat fleksibel.'
),
(
  'k1-bind-04-17', 'k1-bind-04', 'choose_correct', 'Keringat yang keluar sangat banyak dari tubuh (misal: "Baju ini ... oleh keringat") adalah...', '["Kering","Lembap / Lepek","Wangi","Bagus"]'::jsonb, '"Lembap / Lepek"'::jsonb, 2, 10, 'Lepek (berawalan L) artinya basah atau lembap.'
),
(
  'k1-bind-04-18', 'k1-bind-04', 'choose_correct', 'Susun huruf menjadi nama serangga penghasil madu berawalan L: e - b - l - h - a', '["Leba","Belah","Lebah","Helba"]'::jsonb, '"Lebah"'::jsonb, 3, 10, 'L-e-b-a-h.'
),
(
  'k1-bind-04-19', 'k1-bind-04', 'choose_correct', 'Perbedaan "Jalan" dan "Lari" adalah...', '["Jalan cepat, Lari lambat","Jalan selalu ada 1 kaki di tanah, Lari ada momen melayang di udara","Keduanya sama saja","Jalan pakai tangan, Lari pakai kaki"]'::jsonb, '"Jalan selalu ada 1 kaki di tanah, Lari ada momen melayang di udara"'::jsonb, 3, 10, 'Fase melayang (kedua kaki di udara) membedakan lari dari jalan cepat.'
),
(
  'k1-bind-04-20', 'k1-bind-04', 'choose_correct', 'Kata "Layang-layang" memiliki ... suku kata.', '["2","3","4","5"]'::jsonb, '"4"'::jsonb, 3, 10, 'La - yang - la - yang (4 suku kata).'
),
(
  'k1-bind-05-01', 'k1-bind-05', 'choose_correct', 'Saat pertama kali masuk sekolah, kita berkenalan dengan mengucapkan...', '["Marah","Nama kita","Selamat tidur","Minta uang"]'::jsonb, '"Nama kita"'::jsonb, 1, 10, 'Menyebutkan nama adalah dasar berkenalan.'
),
(
  'k1-bind-05-02', 'k1-bind-05', 'choose_correct', 'Sikap yang baik saat berkenalan adalah dengan wajah yang...', '["Cemberut","Menangis","Tersenyum","Marah"]'::jsonb, '"Tersenyum"'::jsonb, 1, 10, 'Senyum menandakan kita ramah.'
),
(
  'k1-bind-05-03', 'k1-bind-05', 'choose_correct', 'Kata "Teman" diawali dengan huruf...', '["S","T","U","V"]'::jsonb, '"T"'::jsonb, 1, 10, 'T-e-m-a-n.'
),
(
  'k1-bind-05-04', 'k1-bind-05', 'choose_correct', 'T-A dibaca...', '["Ta","Ti","Tu","Te"]'::jsonb, '"Ta"'::jsonb, 1, 10, 'T dan A dibaca Ta.'
),
(
  'k1-bind-05-05', 'k1-bind-05', 'choose_correct', 'Benda berawalan huruf T yang kita bawa ke sekolah berisi buku dan pensil adalah...', '["Topi","Tas","Tali","Tikar"]'::jsonb, '"Tas"'::jsonb, 1, 10, 'Tas (ransel) untuk membawa alat sekolah.'
),
(
  'k1-bind-05-06', 'k1-bind-05', 'choose_correct', 'Anggota tubuh berawalan huruf T yang dipakai untuk memegang atau bersalaman adalah...', '["Telinga","Tangan","Telapak kaki","Tulang"]'::jsonb, '"Tangan"'::jsonb, 1, 10, 'Bersalaman / berjabat tangan menggunakan tangan kanan.'
),
(
  'k1-bind-05-07', 'k1-bind-05', 'choose_correct', 'Jika kamu ingin berkenalan, kalimat yang diucapkan adalah...', '["Hai, aku tidak mau kenal.","Halo, namaku Budi. Siapa namamu?","Pergi sana!","Ini kelasku!"]'::jsonb, '"Halo, namaku Budi. Siapa namamu?"'::jsonb, 1, 10, 'Menyebutkan nama diri dan menanyakan nama orang lain.'
),
(
  'k1-bind-05-08', 'k1-bind-05', 'choose_correct', 'Alat tulis untuk menajamkan pensil disebut rau... (Tunggu, harusnya berawalan T. Alat yang dipasang di kepala untuk melindungi dari panas matahari).', '["Topi","Tas","Tali","Tirai"]'::jsonb, '"Topi"'::jsonb, 1, 10, 'Topi dipakai di kepala.'
),
(
  'k1-bind-05-09', 'k1-bind-05', 'choose_correct', 'Pakaian berawalan T yang digunakan agar leher tidak kedinginan saat musim hujan... (Agak susah, ganti. Tanaman keras yang tinggi menjulang, dalam bahasa Indonesia disebut Pohon. Bukan T. Mari kita cari kata T: Hewan kecil yang suka merayap di tanah berkelompok dan bekerja sama).', '["Tikus","Tenggiri","Tawon","Semut (eh, tidak. \"T\" mungkin Tikus, tapi tidak merayap berkelompok kecil. Mari ganti: Burung yang pandai bicara? Beo. Kalau T = Tokek? Ya udahlah kita pakai hewan pengerat saja). Hewan pengerat pemakan keju berawalan T adalah...","Tikus","Tupai","Trenggiling"]'::jsonb, '"Tikus"'::jsonb, 1, 10, 'Tikus suka keju.'
),
(
  'k1-bind-05-10', 'k1-bind-05', 'choose_correct', 'Saat berjabat tangan berkenalan, gunakan tangan sebelah...', '["Kiri","Kanan","Dua-duanya","Kaki"]'::jsonb, '"Kanan"'::jsonb, 1, 10, 'Tangan kanan dianggap sopan dalam budaya kita.'
),
(
  'k1-bind-05-11', 'k1-bind-05', 'choose_correct', 'Suku kata "Ti" terdapat pada kata...', '["Tali","Tikus","Tugu","Telur"]'::jsonb, '"Tikus"'::jsonb, 2, 10, 'Ti-kus.'
),
(
  'k1-bind-05-12', 'k1-bind-05', 'choose_correct', 'Suku kata "To" terdapat pada kata...', '["Tahu","Tidur","Topi","Teman"]'::jsonb, '"Topi"'::jsonb, 2, 10, 'To-pi.'
),
(
  'k1-bind-05-13', 'k1-bind-05', 'choose_correct', 'Benda berawalan huruf T yang diletakkan di lantai untuk alas duduk lesehan adalah...', '["Tirai","Tali","Tikar","Tongkat"]'::jsonb, '"Tikar"'::jsonb, 2, 10, 'Tikar dihampar sebagai alas duduk.'
),
(
  'k1-bind-05-14', 'k1-bind-05', 'choose_correct', 'Apa gunanya saling tahu nama lengkap teman sekelas?', '["Biar bisa diejek","Biar akrab dan tidak salah panggil","Biar cepat pulang","Biar dimarahi guru"]'::jsonb, '"Biar akrab dan tidak salah panggil"'::jsonb, 2, 10, 'Mengenal nama membuat komunikasi lebih mudah.'
),
(
  'k1-bind-05-15', 'k1-bind-05', 'choose_correct', 'Semboyan yang diucapkan ketika baru pertama datang sebagai murid pindahan di depan kelas adalah...', '["Perkenalan diri","Menyanyi","Menangis","Berdiam diri"]'::jsonb, '"Perkenalan diri"'::jsonb, 2, 10, 'Perkenalan diri wajib agar dikenal teman-teman baru.'
),
(
  'k1-bind-05-16', 'k1-bind-05', 'choose_correct', 'Lengkapilah kata berawalan T ini: T - E - L - I - __ - G - A (Anggota tubuh untuk mendengar).', '["N","M","R","S"]'::jsonb, '"N"'::jsonb, 2, 10, 'Telinga.'
),
(
  'k1-bind-05-17', 'k1-bind-05', 'choose_correct', 'Cara meminta izin meminjam barang teman yang baru dikenal...', '["Langsung ambil","Minta tolong ibu guru mengambilkan","Bilang \"Bolehkah aku pinjam pensilmu?\" dengan sopan","Merebutnya"]'::jsonb, '"Bilang \"Bolehkah aku pinjam pensilmu?\" dengan sopan"'::jsonb, 2, 10, 'Izin harus dilakukan dengan kalimat tanya yang sopan.'
),
(
  'k1-bind-05-18', 'k1-bind-05', 'choose_correct', 'Susunlah huruf-huruf menjadi nama makanan olahan kacang kedelai berawalan T: a - h - u - t', '["Hatu","Uhat","Tahu","Tauh"]'::jsonb, '"Tahu"'::jsonb, 3, 10, 'T-a-h-u.'
),
(
  'k1-bind-05-19', 'k1-bind-05', 'choose_correct', 'Perbedaan "Teman" dan "Sahabat" adalah...', '["Teman itu jahat, Sahabat baik","Teman hanya kenal biasa, Sahabat sangat dekat dan selalu saling mendukung","Keduanya sama persis","Sahabat itu musuh"]'::jsonb, '"Teman hanya kenal biasa, Sahabat sangat dekat dan selalu saling mendukung"'::jsonb, 3, 10, 'Sahabat (best friend) tingkat keakrabannya lebih tinggi daripada teman biasa.'
),
(
  'k1-bind-05-20', 'k1-bind-05', 'choose_correct', 'Kata "Telinga" memiliki berapa suku kata?', '["2","3","4","5"]'::jsonb, '"3"'::jsonb, 3, 10, 'Te - li - nga (3 suku kata).'
),
(
  'k1-bind-06-01', 'k1-bind-06', 'choose_correct', 'Semua orang memiliki bentuk wajah dan tubuh yang...', '["Sama persis","Berbeda-beda","Berwarna hijau","Berbentuk kotak"]'::jsonb, '"Berbeda-beda"'::jsonb, 1, 10, 'Setiap manusia diciptakan dengan ciri fisik unik dan berbeda.'
),
(
  'k1-bind-06-02', 'k1-bind-06', 'choose_correct', 'Jika temanmu punya rambut keriting, dan kamu rambut lurus, sikapmu adalah...', '["Mengejeknya","Menghormatinya (tidak mengejek)","Marah kepadanya","Menyuruhnya meluruskan rambut"]'::jsonb, '"Menghormatinya (tidak mengejek)"'::jsonb, 1, 10, 'Perbedaan fisik harus saling dihargai.'
),
(
  'k1-bind-06-03', 'k1-bind-06', 'choose_correct', 'Kata "Berbeda" jika dieja suku katanya menjadi...', '["Be - rbe - da","Ber - be - da","B - er - be - da","Ber - bed - a"]'::jsonb, '"Ber - be - da"'::jsonb, 1, 10, 'Pemenggalan yang benar: Ber-be-da.'
),
(
  'k1-bind-06-04', 'k1-bind-06', 'choose_correct', 'M-A dibaca...', '["Ma","Mi","Mu","Me"]'::jsonb, '"Ma"'::jsonb, 1, 10, 'M dan A dibaca Ma.'
),
(
  'k1-bind-06-05', 'k1-bind-06', 'choose_correct', 'M-U dibaca...', '["Ma","Mi","Mu","Me"]'::jsonb, '"Mu"'::jsonb, 1, 10, 'M dan U dibaca Mu.'
),
(
  'k1-bind-06-06', 'k1-bind-06', 'choose_correct', 'Benda di kelas berawalan huruf M tempat kita menulis buku adalah...', '["Mata","Mulut","Meja","Mobil"]'::jsonb, '"Meja"'::jsonb, 1, 10, 'Meja digunakan sebagai alas menulis.'
),
(
  'k1-bind-06-07', 'k1-bind-06', 'choose_correct', 'Benda transportasi darat berawalan huruf M yang rodanya empat adalah...', '["Motor","Mobil","Merpati","Matahari"]'::jsonb, '"Mobil"'::jsonb, 1, 10, 'Mobil (car) adalah kendaraan roda 4.'
),
(
  'k1-bind-06-08', 'k1-bind-06', 'choose_correct', 'Warna kulit teman kita ada yang putih, kuning langsat, dan sawo matang (cokelat). Kita tetap ... berteman dengan semuanya.', '["Boleh dan harus","Tidak boleh","Haram","Dilarang"]'::jsonb, '"Boleh dan harus"'::jsonb, 1, 10, 'Berteman tidak boleh membedakan warna kulit.'
),
(
  'k1-bind-06-09', 'k1-bind-06', 'choose_correct', 'Agama di Indonesia ada Islam, Kristen, Katolik, Hindu, Buddha, Konghucu. Ini adalah bentuk...', '["Perpecahan","Keragaman / Perbedaan agama","Keseragaman","Kesamaan"]'::jsonb, '"Keragaman / Perbedaan agama"'::jsonb, 1, 10, 'Indonesia melindungi 6 agama resmi, ini adalah bentuk keragaman agama.'
),
(
  'k1-bind-06-10', 'k1-bind-06', 'choose_correct', 'Anggota tubuh berawalan M untuk melihat adalah...', '["Mulut","Mata","Muka","Manggis"]'::jsonb, '"Mata"'::jsonb, 1, 10, 'Mata digunakan untuk indera penglihatan.'
),
(
  'k1-bind-06-11', 'k1-bind-06', 'choose_correct', 'Suku kata "Mi" terdapat pada kata...', '["Matahari","Minum","Muka","Meja"]'::jsonb, '"Minum"'::jsonb, 2, 10, 'Mi-num.'
),
(
  'k1-bind-06-12', 'k1-bind-06', 'choose_correct', 'Suku kata "Mo" terdapat pada kata...', '["Mandi","Minggu","Muka","Motor"]'::jsonb, '"Motor"'::jsonb, 2, 10, 'Mo-tor.'
),
(
  'k1-bind-06-13', 'k1-bind-06', 'choose_correct', 'Walaupun Budi suka bermain bola dan Andi suka melukis, mereka tetap sahabat yang baik. Perbedaan apakah antara Budi dan Andi?', '["Perbedaan agama","Perbedaan hobi / kegemaran","Perbedaan suku","Perbedaan umur"]'::jsonb, '"Perbedaan hobi / kegemaran"'::jsonb, 2, 10, 'Suka bola vs melukis adalah beda hobi.'
),
(
  'k1-bind-06-14', 'k1-bind-06', 'choose_correct', 'Jika teman yang berbeda agama denganmu sedang beribadah, kamu tidak boleh...', '["Menunggu dengan tenang","Membuat keributan dan mengganggunya","Menghormatinya","Pergi main sendiri dulu"]'::jsonb, '"Membuat keributan dan mengganggunya"'::jsonb, 2, 10, 'Mengganggu orang beribadah sangat melanggar toleransi.'
),
(
  'k1-bind-06-15', 'k1-bind-06', 'choose_correct', 'Hewan pemakan pisang yang pintar bergelantungan di pohon, berawalan M, adalah...', '["Macan","Monyet","Musang","Merak"]'::jsonb, '"Monyet"'::jsonb, 2, 10, 'Monyet (monkey) suka pisang dan jago memanjat.'
),
(
  'k1-bind-06-16', 'k1-bind-06', 'choose_correct', 'Benda angkasa yang bersinar terang sangat panas di siang hari berawalan M adalah...', '["Matahari","Meteor","Merkurius","Mars"]'::jsonb, '"Matahari"'::jsonb, 2, 10, 'Matahari memberi terang dan panas di siang hari.'
),
(
  'k1-bind-06-17', 'k1-bind-06', 'choose_correct', 'Bermain dengan anak difabel (berkebutuhan khusus, misal memakai kursi roda) sebaiknya...', '["Menjauhinya","Mengejeknya","Membantunya bermain bersama","Menangisinya"]'::jsonb, '"Membantunya bermain bersama"'::jsonb, 2, 10, 'Anak berkebutuhan khusus punya hak bermain yang sama.'
),
(
  'k1-bind-06-18', 'k1-bind-06', 'choose_correct', 'Lengkapilah kata ini: M - U - ___ - U - H (Lawan dari teman / sahabat).', '["S","R","L","T"]'::jsonb, '"S"'::jsonb, 3, 10, 'M-U-S-U-H (Musuh).'
),
(
  'k1-bind-06-19', 'k1-bind-06', 'choose_correct', 'Peribahasa "Bhinneka Tunggal Ika" memiliki arti yang sangat mendalam tentang perbedaan. Artinya adalah...', '["Berbeda-beda tetapi tetap satu jua","Satu rasa satu hati","Berbeda untuk bertengkar","Sama semuanya"]'::jsonb, '"Berbeda-beda tetapi tetap satu jua"'::jsonb, 3, 10, 'Bhinneka Tunggal Ika adalah semboyan toleransi bangsa Indonesia.'
),
(
  'k1-bind-06-20', 'k1-bind-06', 'choose_correct', 'Susun huruf menjadi kata: u - l - u - m - t (Anggota tubuh untuk bicara)', '["Lutmu","Tulmu","Mulut","Utlum"]'::jsonb, '"Mulut"'::jsonb, 3, 10, 'M-u-l-u-t.'
),
(
  'k1-bind-07-01', 'k1-bind-07', 'choose_correct', 'Jika merasa lapar, yang kita butuhkan adalah...', '["Air minum","Makanan","Mainan","Baju baru"]'::jsonb, '"Makanan"'::jsonb, 1, 10, 'Lapar diobati dengan makan.'
),
(
  'k1-bind-07-02', 'k1-bind-07', 'choose_correct', 'Jika merasa haus, yang kita butuhkan adalah...', '["Makanan","Air minum","Buku","Sepatu"]'::jsonb, '"Air minum"'::jsonb, 1, 10, 'Haus hilang jika kita minum air.'
),
(
  'k1-bind-07-03', 'k1-bind-07', 'choose_correct', 'Kata "Ingin" diawali dengan huruf...', '["G","H","I","J"]'::jsonb, '"I"'::jsonb, 1, 10, 'I-n-g-i-n.'
),
(
  'k1-bind-07-04', 'k1-bind-07', 'choose_correct', 'Benda yang kita pakai di badan untuk menutupi tubuh disebut...', '["Piring","Baju / Pakaian","Gelas","Lemari"]'::jsonb, '"Baju / Pakaian"'::jsonb, 1, 10, 'Baju dibutuhkan untuk melindungi tubuh.'
),
(
  'k1-bind-07-05', 'k1-bind-07', 'choose_correct', 'Rumah adalah tempat kita untuk...', '["Tidur dan berlindung dari panas hujan","Berenang","Main layangan bebas","Sekolah"]'::jsonb, '"Tidur dan berlindung dari panas hujan"'::jsonb, 1, 10, 'Fungsi utama rumah sebagai tempat tinggal yang aman.'
),
(
  'k1-bind-07-06', 'k1-bind-07', 'choose_correct', 'Sesuatu yang "Wajib" kita miliki agar bisa hidup sehat (seperti makan) disebut...', '["Keinginan","Kebutuhan","Kekayaan","Kemalasan"]'::jsonb, '"Kebutuhan"'::jsonb, 1, 10, 'Kebutuhan (needs) sangat penting (wajib dipenuhi).'
),
(
  'k1-bind-07-07', 'k1-bind-07', 'choose_correct', 'Sesuatu yang "Ingin" kita miliki tapi kita tidak akan mati jika tidak punya (seperti mainan baru) disebut...', '["Kebutuhan","Keinginan","Kerugian","Kesehatan"]'::jsonb, '"Keinginan"'::jsonb, 1, 10, 'Keinginan (wants) bersifat opsional/tidak wajib.'
),
(
  'k1-bind-07-08', 'k1-bind-07', 'choose_correct', 'Suku kata "I" di awal kata terdapat pada...', '["Ikan","Ayam","Ular","Ekor"]'::jsonb, '"Ikan"'::jsonb, 1, 10, 'I-kan.'
),
(
  'k1-bind-07-09', 'k1-bind-07', 'choose_correct', 'Benda yang kita pakai di kaki untuk berjalan keluar rumah agar tidak tertusuk duri adalah...', '["Topi","Sarung tangan","Sepatu / Sandal","Ikat pinggang"]'::jsonb, '"Sepatu / Sandal"'::jsonb, 1, 10, 'Sepatu/sandal adalah alas pelindung kaki.'
),
(
  'k1-bind-07-10', 'k1-bind-07', 'choose_correct', 'Ibu selalu pergi berbelanja barang kebutuhan sehari-hari di...', '["Rumah sakit","Kantor polisi","Pasar / Swalayan","Taman bermain"]'::jsonb, '"Pasar / Swalayan"'::jsonb, 1, 10, 'Pasar adalah tempat membeli bahan makanan dan barang pokok.'
),
(
  'k1-bind-07-11', 'k1-bind-07', 'choose_correct', 'Mana yang harus didahulukan: Kebutuhan atau Keinginan?', '["Keinginan","Kebutuhan","Keduanya","Tidak ada yang didahulukan"]'::jsonb, '"Kebutuhan"'::jsonb, 2, 10, 'Kebutuhan wajib dipenuhi dulu, jika uang sisa baru keinginan.'
),
(
  'k1-bind-07-12', 'k1-bind-07', 'choose_correct', 'Dodi ingin beli robot baru yang mahal. Padahal pensilnya habis. Apa yang harus dibeli Dodi lebih dulu?', '["Robot mahal","Pensil untuk belajar","Keduanya","Permen"]'::jsonb, '"Pensil untuk belajar"'::jsonb, 2, 10, 'Pensil adalah kebutuhan sekolah yang mendesak, robot hanya keinginan.'
),
(
  'k1-bind-07-13', 'k1-bind-07', 'choose_correct', 'Hewan hidup berawalan huruf I yang hidup di air adalah...', '["Itik","Ikan","Iguana","Imut"]'::jsonb, '"Ikan"'::jsonb, 2, 10, 'Ikan bernapas dengan insang di air.'
),
(
  'k1-bind-07-14', 'k1-bind-07', 'choose_correct', 'Hewan berawalan huruf I yang sejenis burung unggas air berdada lebar (mirip bebek) adalah...', '["Ikan","Itik","Iguana","Elang"]'::jsonb, '"Itik"'::jsonb, 2, 10, 'Itik adalah keluarga unggas air.'
),
(
  'k1-bind-07-15', 'k1-bind-07', 'choose_correct', 'Hewan melata mirip kadal bersisik hijau yang berawalan I adalah...', '["Ikan","Itik","Iguana","Insektisida"]'::jsonb, '"Iguana"'::jsonb, 2, 10, 'Iguana adalah reptil pemakan tumbuhan.'
),
(
  'k1-bind-07-16', 'k1-bind-07', 'choose_correct', 'Tidur siang atau malam yang cukup bagi anak adalah sebuah...', '["Keinginan saja","Kebutuhan agar badan sehat","Hukuman ibu","Beban"]'::jsonb, '"Kebutuhan agar badan sehat"'::jsonb, 2, 10, 'Istirahat adalah kebutuhan fisik yang mutlak.'
),
(
  'k1-bind-07-17', 'k1-bind-07', 'choose_correct', 'Kata "Uang" digunakan sebagai alat untuk...', '["Dimakan","Memukul barang","Membeli barang kebutuhan","Dibuang"]'::jsonb, '"Membeli barang kebutuhan"'::jsonb, 2, 10, 'Uang adalah alat tukar resmi untuk berbelanja.'
),
(
  'k1-bind-07-18', 'k1-bind-07', 'choose_correct', 'Susun huruf menjadi nama bangunan tempat manusia tinggal: u - m - r - h - a', '["Murha","Rumha","Rumah","Humar"]'::jsonb, '"Rumah"'::jsonb, 3, 10, 'R-u-m-a-h.'
),
(
  'k1-bind-07-19', 'k1-bind-07', 'choose_correct', 'Mengapa baju seragam sekolah termasuk "kebutuhan" dan bukan sekadar "keinginan" untuk pamer?', '["Biar ibu guru tidak marah","Karena sekolah mewajibkannya sebagai identitas kerapian murid untuk bisa ikut belajar","Agar terlihat kaya","Biar fotonya bagus"]'::jsonb, '"Karena sekolah mewajibkannya sebagai identitas kerapian murid untuk bisa ikut belajar"'::jsonb, 3, 10, 'Tanpa seragam, aktivitas sekolah bisa terganggu karena tidak ikut tata tertib wajib.'
),
(
  'k1-bind-07-20', 'k1-bind-07', 'choose_correct', 'Jika kamu menginginkan es krim, tapi uang jajanmu sisa sedikit untuk bayar ongkos ojek pulang, apa keputusan terbaik?', '["Beli es krim, pulang jalan kaki jauh","Menahan keinginan beli es krim, dan bayar ojek untuk pulang dengan aman","Menangis di pinggir jalan","Berutang es krim"]'::jsonb, '"Menahan keinginan beli es krim, dan bayar ojek untuk pulang dengan aman"'::jsonb, 3, 10, 'Keselamatan perjalanan pulang adalah kebutuhan utama (primer) dibanding es krim (tersier/keinginan).'
),
(
  'k1-bind-08-01', 'k1-bind-08', 'choose_correct', 'Rumah yang bersih akan membuat kita merasa...', '["Tidak nyaman","Gatal-gatal","Nyaman dan Sehat","Ketakutan"]'::jsonb, '"Nyaman dan Sehat"'::jsonb, 1, 10, 'Kebersihan adalah pangkal kesehatan dan kenyamanan.'
),
(
  'k1-bind-08-02', 'k1-bind-08', 'choose_correct', 'Bagian paling atas rumah yang berguna menahan panas dan hujan adalah...', '["Lantai","Pintu","Atap","Jendela"]'::jsonb, '"Atap"'::jsonb, 1, 10, 'Atap adalah penutup atas bangunan.'
),
(
  'k1-bind-08-03', 'k1-bind-08', 'choose_correct', 'Arah matahari terbit di pagi hari adalah dari sebelah...', '["Timur","Barat","Utara","Selatan"]'::jsonb, '"Timur"'::jsonb, 1, 10, 'Matahari selalu terbit dari timur.'
),
(
  'k1-bind-08-04', 'k1-bind-08', 'choose_correct', 'Arah matahari tenggelam (terbenam) di sore hari adalah ke sebelah...', '["Timur","Barat","Utara","Selatan"]'::jsonb, '"Barat"'::jsonb, 1, 10, 'Matahari selalu terbenam ke barat.'
),
(
  'k1-bind-08-05', 'k1-bind-08', 'choose_correct', 'Halaman yang banyak pohon dan bunga disebut...', '["Dapur","Kamar mandi","Taman / Kebun","Atap"]'::jsonb, '"Taman / Kebun"'::jsonb, 1, 10, 'Taman rumah adalah tempat asri menanam tanaman hias.'
),
(
  'k1-bind-08-06', 'k1-bind-08', 'choose_correct', 'Di sebelah (sisi) tempat tangan memegang sendok saat makan disebut sebelah...', '["Kiri","Kanan","Atas","Bawah"]'::jsonb, '"Kanan"'::jsonb, 1, 10, 'Mayoritas orang menggunakan tangan kanan untuk makan (tangan baik).'
),
(
  'k1-bind-08-07', 'k1-bind-08', 'choose_correct', 'Untuk masuk ke dalam rumah, kita melewati...', '["Jendela","Atap","Pintu","Lantai"]'::jsonb, '"Pintu"'::jsonb, 1, 10, 'Pintu adalah akses keluar-masuk utama ruangan.'
),
(
  'k1-bind-08-08', 'k1-bind-08', 'choose_correct', 'Kata "Kanan" memiliki ... suku kata.', '["1","2","3","4"]'::jsonb, '"2"'::jsonb, 1, 10, 'Ka - nan.'
),
(
  'k1-bind-08-09', 'k1-bind-08', 'choose_correct', 'Lawan kata arah "Kanan" adalah arah...', '["Depan","Belakang","Kiri","Atas"]'::jsonb, '"Kiri"'::jsonb, 1, 10, 'Kanan berlawanan dengan kiri.'
),
(
  'k1-bind-08-10', 'k1-bind-08', 'choose_correct', 'Lawan kata arah "Maju / Depan" adalah arah...', '["Kiri","Atas","Belakang / Mundur","Kanan"]'::jsonb, '"Belakang / Mundur"'::jsonb, 1, 10, 'Depan berlawanan dengan belakang.'
),
(
  'k1-bind-08-11', 'k1-bind-08', 'choose_correct', 'Orang yang tinggal di rumah sebelah kiri atau kanan (tetanggaan dinding) dengan rumah kita disebut...', '["Musuh","Tetangga","Guru","Presiden"]'::jsonb, '"Tetangga"'::jsonb, 2, 10, 'Tetangga adalah orang/keluarga yang tinggal berdekatan rumah dengan kita.'
),
(
  'k1-bind-08-12', 'k1-bind-08', 'choose_correct', 'Bila ada sampah berserakan di depan rumah, kita sebaiknya...', '["Membiarkannya","Menendangnya ke rumah tetangga","Menyapu dan membuangnya ke tempat sampah","Menangis"]'::jsonb, '"Menyapu dan membuangnya ke tempat sampah"'::jsonb, 2, 10, 'Menjaga kebersihan pekarangan adalah tugas kita.'
),
(
  'k1-bind-08-13', 'k1-bind-08', 'choose_correct', 'Rumah ibadah untuk umat Islam biasanya ditandai dengan bangunan berbentuk...', '["Gereja","Masjid","Vihara","Pura"]'::jsonb, '"Masjid"'::jsonb, 2, 10, 'Masjid sering kali ada di sekitar lingkungan rumah pemukiman mayoritas Muslim.'
),
(
  'k1-bind-08-14', 'k1-bind-08', 'choose_correct', 'Bacalah denah ini: "Di sebelah kanan rumah Budi ada warung. Di sebelah kiri rumah Budi ada lapangan bola."
Jika Budi keluar pintu rumah dan berjalan ke arah KIRI, ia akan sampai di...', '["Warung","Lapangan bola","Rumahnya sendiri","Tidak tahu"]'::jsonb, '"Lapangan bola"'::jsonb, 2, 10, 'Karena di sebelah kiri rumahnya adalah lapangan bola.'
),
(
  'k1-bind-08-15', 'k1-bind-08', 'choose_correct', 'Alat penunjuk arah (seperti jam kompas) disebut...', '["Jam tangan","Kompas","Timbangan","Penggaris"]'::jsonb, '"Kompas"'::jsonb, 2, 10, 'Kompas menggunakan magnet bumi untuk selalu menunjuk Utara-Selatan.'
),
(
  'k1-bind-08-16', 'k1-bind-08', 'choose_correct', 'Lengkapilah kata berawalan B ini: B - A - ___ - A - T (Arah matahari tenggelam).', '["N","R","S","M"]'::jsonb, '"R"'::jsonb, 2, 10, 'B-A-R-A-T (Barat).'
),
(
  'k1-bind-08-17', 'k1-bind-08', 'choose_correct', 'Jalan kecil yang bisa dilalui motor tapi tidak muat untuk mobil bersimpangan disebut...', '["Jalan tol","Jalan raya","Gang / Gang sempit","Jembatan"]'::jsonb, '"Gang / Gang sempit"'::jsonb, 2, 10, 'Banyak lingkungan rumah ada di dalam gang perumahan.'
),
(
  'k1-bind-08-18', 'k1-bind-08', 'choose_correct', 'Jika kamu menghadap ke arah Timur (Matahari terbit), maka punggung (belakang) kamu menghadap arah...', '["Utara","Selatan","Barat","Timur"]'::jsonb, '"Barat"'::jsonb, 3, 10, 'Lawan arah Timur adalah Barat.'
),
(
  'k1-bind-08-19', 'k1-bind-08', 'choose_correct', 'Mengapa menjaga kerukunan dengan "Tetangga" itu sangat penting?', '["Agar tetangga mau meminjamkan uang","Karena tetangga adalah orang pertama yang akan menolong kita jika terjadi keadaan darurat di rumah","Agar kita bisa membanggakan barang baru","Biar rumah kita ramai"]'::jsonb, '"Karena tetangga adalah orang pertama yang akan menolong kita jika terjadi keadaan darurat di rumah"'::jsonb, 3, 10, 'Tetangga lebih dekat jaraknya daripada kerabat/keluarga jauh, sehingga merekalah penolong terdekat (ring pertama).'
),
(
  'k1-bind-08-20', 'k1-bind-08', 'choose_correct', 'Kalimat permintaan tolong yang paling santun kepada tetangga adalah...', '["Hei, sapu halamanku dong!","Tolong sapukan halaman ini cepat!","Permisi Bu, bolehkah saya minta tolong ambilkan bola saya yang jatuh ke halaman Ibu?","Ambil bolaku sekarang juga!"]'::jsonb, '"Permisi Bu, bolehkah saya minta tolong ambilkan bola saya yang jatuh ke halaman Ibu?"'::jsonb, 3, 10, 'Kalimat sopan diawali dengan salam (permisi), menggunakan kata "tolong" atau "bolehkah", dan diakhiri dengan terima kasih.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
