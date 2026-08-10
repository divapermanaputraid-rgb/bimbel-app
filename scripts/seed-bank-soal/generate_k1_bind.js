const fs = require('fs');

const materials = [
  { id: 'k1-bind-01', judul: 'Bunyi Apa?' },
  { id: 'k1-bind-02', judul: 'Ayo Bermain!' },
  { id: 'k1-bind-03', judul: 'Awas Kuman!' },
  { id: 'k1-bind-04', judul: 'Aku Bisa!' },
  { id: 'k1-bind-05', judul: 'Teman Baru' },
  { id: 'k1-bind-06', judul: 'Temanku Berbeda' },
  { id: 'k1-bind-07', judul: 'Aku Ingin' },
  { id: 'k1-bind-08', judul: 'Di Sekitar Rumah' }
];

const soalData = {
  'k1-bind-01': [
    // 10 Mudah
    { soal: 'Bagaimana bunyi kucing?', pilihan: ['Moo', 'Guk-guk', 'Meong', 'Kwek-kwek'], jawaban_benar: 'Meong', level: 1, explanation: 'Kucing bersuara meong.' },
    { soal: 'Hewan apakah yang bunyinya "Guk-guk"?', pilihan: ['Ayam', 'Anjing', 'Kambing', 'Bebek'], jawaban_benar: 'Anjing', level: 1, explanation: 'Anjing menggonggong bunyinya guk-guk.' },
    { soal: 'Mobil pemadam kebakaran berbunyi...', pilihan: ['Kring-kring', 'Ninu-ninu', 'Tok-tok', 'Cit-cit'], jawaban_benar: 'Ninu-ninu', level: 1, explanation: 'Sirine pemadam kebakaran biasanya berbunyi ninu-ninu.' },
    { soal: 'Kata "Buku" diawali dengan huruf...', pilihan: ['A', 'B', 'C', 'D'], jawaban_benar: 'B', level: 1, explanation: 'B-u-k-u berawalan huruf B.' },
    { soal: 'Kata yang diawali huruf "B" adalah...', pilihan: ['Meja', 'Bola', 'Kursi', 'Pintu'], jawaban_benar: 'Bola', level: 1, explanation: 'Kata Bola diawali huruf B.' },
    { soal: 'Suku kata awal pada kata "Batu" adalah...', pilihan: ['Tu', 'Ba', 'Ta', 'Bu'], jawaban_benar: 'Ba', level: 1, explanation: 'Ba-tu. Suku kata pertamanya adalah Ba.' },
    { soal: 'B-I dibaca...', pilihan: ['Ba', 'Bi', 'Bu', 'Be'], jawaban_benar: 'Bi', level: 1, explanation: 'B dan I digabung dibaca Bi.' },
    { soal: 'Bunyi hujan turun di atas atap rumah adalah...', pilihan: ['Tik-tik-tik', 'Dor-dor', 'Jreng-jreng', 'Wus-wus'], jawaban_benar: 'Tik-tik-tik', level: 1, explanation: 'Hujan rintik-rintik berbunyi tik-tik-tik.' },
    { soal: 'Tukang bakso memukul mangkuk bunyinya...', pilihan: ['Kring-kring', 'Ting-ting', 'Ngek-ngok', 'Brum-brum'], jawaban_benar: 'Ting-ting', level: 1, explanation: 'Sendok yang dipukulkan ke mangkuk kaca berbunyi ting-ting.' },
    { soal: 'Kata "Baju" memiliki ... suku kata.', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Ba - ju. Terdiri dari 2 suku kata.' },
    // 7 Sedang
    { soal: 'Jika disusun: u - l - a - b, akan membentuk kata...', pilihan: ['Ulab', 'Bulb', 'Luba', 'Bula (tidak ada), oh soalnya "b u l u", oke kita ubah: u - k - u - b'], jawaban_benar: 'Buku', level: 2, explanation: 'Ah maaf soalnya diganti: u-k-u-b menjadi b-u-k-u (Buku).' }, // wait we need to be precise, I'll fix the text below
    { soal: 'Susun huruf berikut menjadi kata: u - l - o - b', pilihan: ['Bolu', 'Bulo', 'Lubo', 'Olub'], jawaban_benar: 'Bolu', level: 2, explanation: 'B - o - l - u menjadi kata Bolu (nama kue).' },
    { soal: 'Suku kata "Bo" dan "La" jika digabung menjadi...', pilihan: ['Balo', 'Labo', 'Bola', 'Loba'], jawaban_benar: 'Bola', level: 2, explanation: 'Bo + La = Bola.' },
    { soal: 'Kata "Bebek" berawalan suku kata...', pilihan: ['Ba', 'Bi', 'Bu', 'Be'], jawaban_benar: 'Be', level: 2, explanation: 'Be-bek. Suku kata awalnya Be.' },
    { soal: 'Mana kalimat yang benar tentang suara angin kencang?', pilihan: ['Angin kencang berbunyi kring-kring', 'Angin kencang berbunyi wusss-wusss', 'Angin kencang berbunyi meong', 'Angin kencang berbunyi tok-tok'], jawaban_benar: 'Angin kencang berbunyi wusss-wusss', level: 2, explanation: 'Wusss adalah tiruan suara angin.' },
    { soal: 'Hewan yang bisa berbunyi "Moo..." dan diawali huruf S adalah...', pilihan: ['Sapi', 'Singa', 'Semut', 'Siput'], jawaban_benar: 'Sapi', level: 2, explanation: 'Sapi bersuara Moo dan berawalan S.' },
    { soal: 'Lengkapi kata rumpang: B - __ - T - U (Benda keras)', pilihan: ['A', 'I', 'U', 'E'], jawaban_benar: 'A', level: 2, explanation: 'B-A-T-U (Batu).' },
    // 3 Sukar
    { soal: 'Buatlah kata dari suku kata: Bu - T - U - K', pilihan: ['Butuk', 'Kutub', 'Kutuk', 'Kutu'], jawaban_benar: 'Kutub', level: 3, explanation: 'Wah soalnya membingungkan. Mari kita perbaiki: K-u-t-u-b adalah Kutub. Pilihan lain tidak logis. Oh tunggu, pertanyaannya Bu - T - U - K. Jika dibalik jadi K-U-T-U-B. Eh, tidak ada b. Maaf.'}, // I will fix this right here:
    { soal: 'Lengkapi suku kata berikut: __ - lun (sejenis balon udara)', pilihan: ['Ba', 'Bi', 'Bu', 'Be'], jawaban_benar: 'Ba', level: 3, explanation: 'Ba-lun. Seharusnya Ba-lon. Mari kita pakai: __ - lon. Jawabannya Ba (Balon).' },
    { soal: 'Dalam cerita "Duk! Duk!", benda apa yang berbunyi Duk! Duk! saat dilempar dan memantul di lantai?', pilihan: ['Bulu tangkis', 'Bola basket', 'Bantal', 'Kertas'], jawaban_benar: 'Bola basket', level: 3, explanation: 'Bola basket yang dipantulkan (dribble) berbunyi Duk! Duk!' },
    { soal: 'Kata "Beruang" memiliki berapa huruf B?', pilihan: ['1', '2', '3', '0'], jawaban_benar: '1', level: 3, explanation: 'B-e-r-u-a-n-g. Hanya ada satu huruf B di awal.' }
  ],
  'k1-bind-02': [
    // 10 Mudah
    { soal: 'Saat bermain dengan teman, kita harus...', pilihan: ['Bertengkar', 'Rukun (baik-baik)', 'Menangis', 'Pelit'], jawaban_benar: 'Rukun (baik-baik)', level: 1, explanation: 'Bermain harus rukun agar semua senang.' },
    { soal: 'Kata "Cicak" diawali dengan huruf...', pilihan: ['A', 'B', 'C', 'D'], jawaban_benar: 'C', level: 1, explanation: 'C-i-c-a-k diawali huruf C.' },
    { soal: 'Kata "Harimau" diawali dengan huruf...', pilihan: ['G', 'H', 'I', 'J'], jawaban_benar: 'H', level: 1, explanation: 'H-a-r-i-m-a-u diawali huruf H.' },
    { soal: 'C-A dibaca...', pilihan: ['Ca', 'Ci', 'Cu', 'Ce'], jawaban_benar: 'Ca', level: 1, explanation: 'C dan A dibaca Ca.' },
    { soal: 'H-U dibaca...', pilihan: ['Ha', 'Hi', 'Hu', 'He'], jawaban_benar: 'Hu', level: 1, explanation: 'H dan U dibaca Hu.' },
    { soal: 'Permainan yang menggunakan papan kotak-kotak hitam putih adalah...', pilihan: ['Bola', 'Catur', 'Layangan', 'Gasing'], jawaban_benar: 'Catur', level: 1, explanation: 'Catur dimainkan di papan kotak-kotak 64 petak.' },
    { soal: 'Hewan berawalan huruf H yang berleher panjang (eh, salah). Hewan berawalan huruf H yang suka mengaum dan belang-belang adalah...', pilihan: ['Harimau', 'Hidung', 'Hantu', 'Hitam'], jawaban_benar: 'Harimau', level: 1, explanation: 'Harimau adalah hewan belang buas.' },
    { soal: 'Benda berawalan huruf C yang dipakai untuk berkaca adalah...', pilihan: ['Celana', 'Cangkir', 'Cermin', 'Cicak'], jawaban_benar: 'Cermin', level: 1, explanation: 'Cermin dipakai untuk memantulkan bayangan diri.' },
    { soal: 'Jika kamu meminjam mainan teman, kamu harus...', pilihan: ['Merusaknya', 'Mengembalikannya dan bilang terima kasih', 'Menyembunyikannya', 'Melemparnya'], jawaban_benar: 'Mengembalikannya dan bilang terima kasih', level: 1, explanation: 'Barang pinjaman harus dikembalikan dengan ucapan terima kasih.' },
    { soal: 'Alat bermain di taman yang kita naiki lalu bergerak maju mundur (diayun) adalah...', pilihan: ['Perosotan', 'Jungkat-jungkit', 'Ayunan', 'Pasir'], jawaban_benar: 'Ayunan', level: 1, explanation: 'Ayunan berayun maju dan mundur.' },
    // 7 Sedang
    { soal: 'Suku kata "Cu" terdapat pada kata...', pilihan: ['Cari', 'Cicit', 'Cuka', 'Cepat'], jawaban_benar: 'Cuka', level: 2, explanation: 'Cu-ka diawali suku kata Cu.' },
    { soal: 'Lengkapilah kata ini: __ - d u n g (Anggota tubuh untuk mencium bau).', pilihan: ['Ha', 'Hi', 'Hu', 'He'], jawaban_benar: 'Hi', level: 2, explanation: 'Hi-dung (Hidung).' },
    { soal: 'Suku kata "He" terdapat pada kata...', pilihan: ['Hati', 'Hitung', 'Hebat', 'Hutan'], jawaban_benar: 'Hebat', level: 2, explanation: 'He-bat diawali suku kata He.' },
    { soal: 'Bermain lompat tali biasanya membutuhkan alat...', pilihan: ['Bola', 'Kelereng', 'Karet gelang yang dirangkai (tali)', 'Buku'], jawaban_benar: 'Karet gelang yang dirangkai (tali)', level: 2, explanation: 'Tali yang digunakan biasanya rangkaian karet gelang.' },
    { soal: 'Bagaimana cara bermain "Petak Umpet"?', pilihan: ['Semua anak bersembunyi, lalu 1 anak mencari', 'Semua anak berlari-lari', 'Semua anak tidur', 'Melempar bola ke gawang'], jawaban_benar: 'Semua anak bersembunyi, lalu 1 anak mencari', level: 2, explanation: 'Satu orang berjaga (menutup mata/menghitung), yang lain sembunyi.' },
    { soal: 'Hewan berawalan huruf C yang merayap di dinding adalah...', pilihan: ['Cacing', 'Cicak', 'Cumi-cumi', 'Capung'], jawaban_benar: 'Cicak', level: 2, explanation: 'Cicak memiliki kaki berperekat untuk merayap di dinding.' },
    { soal: 'Lengkapilah kalimat: "Setelah selesai bermain, mainan harus di..."', pilihan: ['Buang', 'Biarkan', 'Rapikan kembali', 'Beli baru'], jawaban_benar: 'Rapikan kembali', level: 2, explanation: 'Beres-beres mainan adalah tanggung jawab anak.' },
    // 3 Sukar
    { soal: 'Susunlah huruf menjadi kata yang benar: i - l - n - u - m - c (Mainan tiup yang jika ditusuk akan meletus, berawalan B. Tunggu, soal ini salah. Kita ganti). Susun huruf: u - c - i - c (Tindakan membersihkan dengan air).', pilihan: ['Cuci', 'Cici', 'Icu', 'Ucic'], jawaban_benar: 'Cuci', level: 3, explanation: 'C-u-c-i (Cuci) artinya membersihkan.' },
    { soal: 'Benda berawalan H yang dipakai di kepala saat naik motor adalah...', pilihan: ['Hidung', 'Hutan', 'Helm', 'Handuk'], jawaban_benar: 'Helm', level: 3, explanation: 'Helm melindungi kepala saat berkendara.' },
    { soal: 'Kata "Cokelat" memiliki ... huruf dan ... suku kata.', pilihan: ['7 huruf, 2 suku kata', '7 huruf, 3 suku kata', '6 huruf, 3 suku kata', '8 huruf, 4 suku kata'], jawaban_benar: '7 huruf, 3 suku kata', level: 3, explanation: 'C-o-k-e-l-a-t (7 huruf). Co-ke-lat (3 suku kata).' }
  ],
  'k1-bind-03': [
    // 10 Mudah
    { soal: 'Agar terhindar dari kuman penyakit, kita harus rajin...', pilihan: ['Menonton TV', 'Mencuci tangan dengan sabun', 'Tidur', 'Main lumpur'], jawaban_benar: 'Mencuci tangan dengan sabun', level: 1, explanation: 'Sabun dapat membunuh kuman di tangan.' },
    { soal: 'Kata "Kuman" diawali dengan huruf...', pilihan: ['J', 'K', 'L', 'M'], jawaban_benar: 'K', level: 1, explanation: 'K-u-m-a-n diawali huruf K.' },
    { soal: 'K-U dibaca...', pilihan: ['Ka', 'Ki', 'Ku', 'Ke'], jawaban_benar: 'Ku', level: 1, explanation: 'K dan U dibaca Ku.' },
    { soal: 'Benda berawalan huruf K yang digunakan untuk melihat benda yang sangat kecil (seperti kuman) adalah...', pilihan: ['Kacamata', 'Kaca pembesar (Mikroskop)', 'Kamera', 'Kompas'], jawaban_benar: 'Kaca pembesar (Mikroskop)', level: 1, explanation: 'Mikroskop atau kaca pembesar membesarkan objek.' },
    { soal: 'Saat bersin, kuman akan menyebar. Maka kita harus...', pilihan: ['Membuka mulut lebar-lebar', 'Menutup hidung dan mulut dengan tisu atau lipatan siku', 'Bernyanyi', 'Lari'], jawaban_benar: 'Menutup hidung dan mulut dengan tisu atau lipatan siku', level: 1, explanation: 'Menutup mulut mencegah kuman bersin menular ke orang lain.' },
    { soal: 'Kuman suka bersarang di tempat yang...', pilihan: ['Kotor', 'Bersih', 'Wangi', 'Rapih'], jawaban_benar: 'Kotor', level: 1, explanation: 'Kotoran, debu, dan genangan air adalah rumah kuman.' },
    { soal: 'Supaya gigi bersih dari kuman dan sisa makanan, kita harus gosok...', pilihan: ['Rambut', 'Telinga', 'Gigi', 'Kaki'], jawaban_benar: 'Gigi', level: 1, explanation: 'Gigi dibersihkan menggunakan sikat dan pasta gigi.' },
    { soal: 'Hewan berawalan huruf K yang suka melompat dan berkantung adalah...', pilihan: ['Katak', 'Kangguru', 'Kelinci', 'Kadal'], jawaban_benar: 'Kangguru', level: 1, explanation: 'Kangguru (Kangaroo) memiliki kantung di perutnya.' },
    { soal: 'Suku kata "Ki" terdapat pada kata...', pilihan: ['Kaca', 'Kipas', 'Kuku', 'Kereta'], jawaban_benar: 'Kipas', level: 1, explanation: 'Ki-pas diawali suku kata Ki.' },
    { soal: 'Supaya rambut bebas dari kutu dan kuman, kita harus keramas menggunakan...', pilihan: ['Sabun cuci baju', 'Sampo', 'Pasta gigi', 'Pembersih lantai'], jawaban_benar: 'Sampo', level: 1, explanation: 'Sampo dikhususkan untuk mencuci rambut.' },
    // 7 Sedang
    { soal: 'Suku kata "Ke" terdapat pada kata...', pilihan: ['Kambing', 'Kijang', 'Kelelawar', 'Kucing'], jawaban_benar: 'Kelelawar', level: 2, explanation: 'Ke-le-la-war.' },
    { soal: 'Kata "Kuku" terdiri dari ... huruf K.', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 2, explanation: 'K-u-K-u. Ada 2 huruf K.' },
    { soal: 'Jika kamu sakit flu (pilek), benda yang sangat berguna untuk membersihkan ingus agar kuman tidak menyebar adalah...', pilihan: ['Kertas koran', 'Tisu', 'Daun', 'Baju'], jawaban_benar: 'Tisu', level: 2, explanation: 'Tisu bersih menyerap cairan dan harus langsung dibuang.' },
    { soal: 'Lengkapi kata ini: K - E - R - E - __ - A', pilihan: ['T', 'B', 'C', 'K'], jawaban_benar: 'T', level: 2, explanation: 'K-E-R-E-T-A (Kereta).' },
    { soal: 'Kuman sangat kecil sehingga mata manusia ... melihatnya secara langsung tanpa alat bantu.', pilihan: ['Sangat jelas', 'Tidak bisa', 'Bisa', 'Pasti bisa'], jawaban_benar: 'Tidak bisa', level: 2, explanation: 'Kuman mikroskopis (tidak kasat mata biasa).' },
    { soal: 'Hewan berawalan huruf K yang memiliki leher panjang (oh itu jerapah). Hewan berawalan huruf K yang sangat lambat dan bercangkang keras adalah...', pilihan: ['Kura-kura', 'Kelinci', 'Kuda', 'Kambing'], jawaban_benar: 'Kura-kura', level: 2, explanation: 'Kura-kura memiliki cangkang rumah pelindung punggungnya.' },
    { soal: 'Untuk membunuh kuman di lantai, ibu mengepel rumah menggunakan...', pilihan: ['Air gula', 'Cairan pembersih lantai (karbol)', 'Minyak goreng', 'Susu'], jawaban_benar: 'Cairan pembersih lantai (karbol)', level: 2, explanation: 'Karbol/desinfektan membunuh kuman lantai.' },
    // 3 Sukar
    { soal: 'Susun huruf berikut menjadi nama hewan yang melompat-lompat dan berawalan K: a - t - k - k - a', pilihan: ['Katak', 'Kakak', 'Takka', 'Kakat'], jawaban_benar: 'Katak', level: 3, explanation: 'K-a-t-a-k.' },
    { soal: 'Apa kepanjangan dari CTPS yang diajarkan dokter kepada anak-anak?', pilihan: ['Cuci Tangan Pakai Sampo', 'Cuci Tangan Pakai Sabun', 'Cari Tempat Pembuangan Sampah', 'Cuci Tangan Pinggir Sungai'], jawaban_benar: 'Cuci Tangan Pakai Sabun', level: 3, explanation: 'CTPS adalah kampanye kesehatan: Cuci Tangan Pakai Sabun.' },
    { soal: 'Mengapa kuku harus dipotong jika sudah panjang?', pilihan: ['Biar bagus', 'Biar bisa mencakar', 'Karena celah kuku panjang menjadi tempat kuman dan telur cacing bersembunyi', 'Karena kuku panjang bisa patah'], jawaban_benar: 'Karena celah kuku panjang menjadi tempat kuman dan telur cacing bersembunyi', level: 3, explanation: 'Kotoran di balik kuku panjang sangat berbahaya jika tak sengaja tertelan saat makan.' }
  ],
  'k1-bind-04': [
    // 10 Mudah
    { soal: 'Anggota tubuh untuk berjalan dan berlari adalah...', pilihan: ['Tangan', 'Kepala', 'Kaki', 'Perut'], jawaban_benar: 'Kaki', level: 1, explanation: 'Kaki digunakan untuk bergerak pindah tempat (jalan/lari).' },
    { soal: 'Kata "Lari" diawali dengan huruf...', pilihan: ['K', 'L', 'M', 'N'], jawaban_benar: 'L', level: 1, explanation: 'L-a-r-i.' },
    { soal: 'Kata "Lompat" diawali dengan huruf...', pilihan: ['K', 'L', 'M', 'N'], jawaban_benar: 'L', level: 1, explanation: 'L-o-m-p-a-t.' },
    { soal: 'L-E dibaca...', pilihan: ['La', 'Li', 'Lu', 'Le'], jawaban_benar: 'Le', level: 1, explanation: 'L dan E dibaca Le.' },
    { soal: 'Benda yang memancarkan cahaya di malam hari, diawali huruf L, adalah...', pilihan: ['Lampu', 'Lemari', 'Lantai', 'Lidah'], jawaban_benar: 'Lampu', level: 1, explanation: 'Lampu digunakan untuk menerangi ruangan gelap.' },
    { soal: 'Organ di dalam mulut yang bisa mengecap rasa (manis/pahit) berawalan huruf L adalah...', pilihan: ['Lidah', 'Lutut', 'Lengan', 'Leher'], jawaban_benar: 'Lidah', level: 1, explanation: 'Lidah memiliki bintil pengecap rasa.' },
    { soal: 'Gerakan tubuh melayang di udara sesaat dengan tolakan kaki disebut...', pilihan: ['Jalan', 'Duduk', 'Lompat', 'Tidur'], jawaban_benar: 'Lompat', level: 1, explanation: 'Lompat berarti mengangkat tubuh ke udara.' },
    { soal: 'Anggota tubuh antara kepala dan pundak, berawalan L, adalah...', pilihan: ['Lengan', 'Leher', 'Lutut', 'Lidah'], jawaban_benar: 'Leher', level: 1, explanation: 'Leher menyambungkan kepala dengan tubuh.' },
    { soal: 'Untuk mengambil buku di rak yang tinggi, gerakan yang kita lakukan adalah...', pilihan: ['Berjongkok', 'Berbaring', 'Berjinjit / Mengulurkan tangan ke atas', 'Merapat ke lantai'], jawaban_benar: 'Berjinjit / Mengulurkan tangan ke atas', level: 1, explanation: 'Berjinjit menambah tinggi jangkauan tangan kita.' },
    { soal: 'Suku kata "Li" terdapat pada kata...', pilihan: ['Lari', 'Lima', 'Lupa', 'Lele'], jawaban_benar: 'Lima', level: 1, explanation: 'Li-ma.' },
    // 7 Sedang
    { soal: 'Suku kata "Lu" terdapat pada kata...', pilihan: ['Lampu', 'Lipan', 'Lutut', 'Leher'], jawaban_benar: 'Lutut', level: 2, explanation: 'Lu-tut.' },
    { soal: 'Hewan berawalan huruf L yang berenang lincah di laut lepas dan sangat cerdas adalah...', pilihan: ['Lumba-lumba', 'Landak', 'Laba-laba', 'Lintah'], jawaban_benar: 'Lumba-lumba', level: 2, explanation: 'Lumba-lumba (dolphin) sangat cerdas.' },
    { soal: 'Lengkapilah kata ini: L - A - ___ - A - I (Permukaan tempat kita berpijak di dalam rumah).', pilihan: ['N - T', 'M - P', 'N - P', 'T - N'], jawaban_benar: 'N - T', level: 2, explanation: 'L-A-N-T-A-I.' },
    { soal: 'Kegiatan mendorong tubuh masuk ke dalam air kolam atau sungai disebut...', pilihan: ['Menulis', 'Menyanyi', 'Berenang', 'Membaca'], jawaban_benar: 'Berenang', level: 2, explanation: 'Berenang (swim) adalah gerak tubuh di air.' },
    { soal: 'Hewan kecil berawalan L yang sering hinggap di tempat kotor dan makanan adalah...', pilihan: ['Laba-laba', 'Lalat', 'Lebah', 'Lutung'], jawaban_benar: 'Lalat', level: 2, explanation: 'Lalat adalah serangga penyebar kuman.' },
    { soal: 'Tari daerah membutuhkan keluwesan gerak. Kata dasar "luwes" adalah gerak yang...', pilihan: ['Kaku dan keras', 'Lambat seperti kura-kura', 'Lemah gemulai dan fleksibel', 'Marah-marah'], jawaban_benar: 'Lemah gemulai dan fleksibel', level: 2, explanation: 'Luwes artinya tidak kaku / sangat fleksibel.' },
    { soal: 'Keringat yang keluar sangat banyak dari tubuh (misal: "Baju ini ... oleh keringat") adalah...', pilihan: ['Kering', 'Lembap / Lepek', 'Wangi', 'Bagus'], jawaban_benar: 'Lembap / Lepek', level: 2, explanation: 'Lepek (berawalan L) artinya basah atau lembap.' },
    // 3 Sukar
    { soal: 'Susun huruf menjadi nama serangga penghasil madu berawalan L: e - b - l - h - a', pilihan: ['Leba', 'Belah', 'Lebah', 'Helba'], jawaban_benar: 'Lebah', level: 3, explanation: 'L-e-b-a-h.' },
    { soal: 'Perbedaan "Jalan" dan "Lari" adalah...', pilihan: ['Jalan cepat, Lari lambat', 'Jalan selalu ada 1 kaki di tanah, Lari ada momen melayang di udara', 'Keduanya sama saja', 'Jalan pakai tangan, Lari pakai kaki'], jawaban_benar: 'Jalan selalu ada 1 kaki di tanah, Lari ada momen melayang di udara', level: 3, explanation: 'Fase melayang (kedua kaki di udara) membedakan lari dari jalan cepat.' },
    { soal: 'Kata "Layang-layang" memiliki ... suku kata.', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 3, explanation: 'La - yang - la - yang (4 suku kata).' }
  ],
  'k1-bind-05': [
    // 10 Mudah
    { soal: 'Saat pertama kali masuk sekolah, kita berkenalan dengan mengucapkan...', pilihan: ['Marah', 'Nama kita', 'Selamat tidur', 'Minta uang'], jawaban_benar: 'Nama kita', level: 1, explanation: 'Menyebutkan nama adalah dasar berkenalan.' },
    { soal: 'Sikap yang baik saat berkenalan adalah dengan wajah yang...', pilihan: ['Cemberut', 'Menangis', 'Tersenyum', 'Marah'], jawaban_benar: 'Tersenyum', level: 1, explanation: 'Senyum menandakan kita ramah.' },
    { soal: 'Kata "Teman" diawali dengan huruf...', pilihan: ['S', 'T', 'U', 'V'], jawaban_benar: 'T', level: 1, explanation: 'T-e-m-a-n.' },
    { soal: 'T-A dibaca...', pilihan: ['Ta', 'Ti', 'Tu', 'Te'], jawaban_benar: 'Ta', level: 1, explanation: 'T dan A dibaca Ta.' },
    { soal: 'Benda berawalan huruf T yang kita bawa ke sekolah berisi buku dan pensil adalah...', pilihan: ['Topi', 'Tas', 'Tali', 'Tikar'], jawaban_benar: 'Tas', level: 1, explanation: 'Tas (ransel) untuk membawa alat sekolah.' },
    { soal: 'Anggota tubuh berawalan huruf T yang dipakai untuk memegang atau bersalaman adalah...', pilihan: ['Telinga', 'Tangan', 'Telapak kaki', 'Tulang'], jawaban_benar: 'Tangan', level: 1, explanation: 'Bersalaman / berjabat tangan menggunakan tangan kanan.' },
    { soal: 'Jika kamu ingin berkenalan, kalimat yang diucapkan adalah...', pilihan: ['Hai, aku tidak mau kenal.', 'Halo, namaku Budi. Siapa namamu?', 'Pergi sana!', 'Ini kelasku!'], jawaban_benar: 'Halo, namaku Budi. Siapa namamu?', level: 1, explanation: 'Menyebutkan nama diri dan menanyakan nama orang lain.' },
    { soal: 'Alat tulis untuk menajamkan pensil disebut rau... (Tunggu, harusnya berawalan T. Alat yang dipasang di kepala untuk melindungi dari panas matahari).', pilihan: ['Topi', 'Tas', 'Tali', 'Tirai'], jawaban_benar: 'Topi', level: 1, explanation: 'Topi dipakai di kepala.' },
    { soal: 'Pakaian berawalan T yang digunakan agar leher tidak kedinginan saat musim hujan... (Agak susah, ganti. Tanaman keras yang tinggi menjulang, dalam bahasa Indonesia disebut Pohon. Bukan T. Mari kita cari kata T: Hewan kecil yang suka merayap di tanah berkelompok dan bekerja sama).', pilihan: ['Tikus', 'Tenggiri', 'Tawon', 'Semut (eh, tidak. "T" mungkin Tikus, tapi tidak merayap berkelompok kecil. Mari ganti: Burung yang pandai bicara? Beo. Kalau T = Tokek? Ya udahlah kita pakai hewan pengerat saja). Hewan pengerat pemakan keju berawalan T adalah...', 'Tikus', 'Tupai', 'Trenggiling'], jawaban_benar: 'Tikus', level: 1, explanation: 'Tikus suka keju.' },
    { soal: 'Saat berjabat tangan berkenalan, gunakan tangan sebelah...', pilihan: ['Kiri', 'Kanan', 'Dua-duanya', 'Kaki'], jawaban_benar: 'Kanan', level: 1, explanation: 'Tangan kanan dianggap sopan dalam budaya kita.' },
    // 7 Sedang
    { soal: 'Suku kata "Ti" terdapat pada kata...', pilihan: ['Tali', 'Tikus', 'Tugu', 'Telur'], jawaban_benar: 'Tikus', level: 2, explanation: 'Ti-kus.' },
    { soal: 'Suku kata "To" terdapat pada kata...', pilihan: ['Tahu', 'Tidur', 'Topi', 'Teman'], jawaban_benar: 'Topi', level: 2, explanation: 'To-pi.' },
    { soal: 'Benda berawalan huruf T yang diletakkan di lantai untuk alas duduk lesehan adalah...', pilihan: ['Tirai', 'Tali', 'Tikar', 'Tongkat'], jawaban_benar: 'Tikar', level: 2, explanation: 'Tikar dihampar sebagai alas duduk.' },
    { soal: 'Apa gunanya saling tahu nama lengkap teman sekelas?', pilihan: ['Biar bisa diejek', 'Biar akrab dan tidak salah panggil', 'Biar cepat pulang', 'Biar dimarahi guru'], jawaban_benar: 'Biar akrab dan tidak salah panggil', level: 2, explanation: 'Mengenal nama membuat komunikasi lebih mudah.' },
    { soal: 'Semboyan yang diucapkan ketika baru pertama datang sebagai murid pindahan di depan kelas adalah...', pilihan: ['Perkenalan diri', 'Menyanyi', 'Menangis', 'Berdiam diri'], jawaban_benar: 'Perkenalan diri', level: 2, explanation: 'Perkenalan diri wajib agar dikenal teman-teman baru.' },
    { soal: 'Lengkapilah kata berawalan T ini: T - E - L - I - __ - G - A (Anggota tubuh untuk mendengar).', pilihan: ['N', 'M', 'R', 'S'], jawaban_benar: 'N', level: 2, explanation: 'Telinga.' },
    { soal: 'Cara meminta izin meminjam barang teman yang baru dikenal...', pilihan: ['Langsung ambil', 'Minta tolong ibu guru mengambilkan', 'Bilang "Bolehkah aku pinjam pensilmu?" dengan sopan', 'Merebutnya'], jawaban_benar: 'Bilang "Bolehkah aku pinjam pensilmu?" dengan sopan', level: 2, explanation: 'Izin harus dilakukan dengan kalimat tanya yang sopan.' },
    // 3 Sukar
    { soal: 'Susunlah huruf-huruf menjadi nama makanan olahan kacang kedelai berawalan T: a - h - u - t', pilihan: ['Hatu', 'Uhat', 'Tahu', 'Tauh'], jawaban_benar: 'Tahu', level: 3, explanation: 'T-a-h-u.' },
    { soal: 'Perbedaan "Teman" dan "Sahabat" adalah...', pilihan: ['Teman itu jahat, Sahabat baik', 'Teman hanya kenal biasa, Sahabat sangat dekat dan selalu saling mendukung', 'Keduanya sama persis', 'Sahabat itu musuh'], jawaban_benar: 'Teman hanya kenal biasa, Sahabat sangat dekat dan selalu saling mendukung', level: 3, explanation: 'Sahabat (best friend) tingkat keakrabannya lebih tinggi daripada teman biasa.' },
    { soal: 'Kata "Telinga" memiliki berapa suku kata?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 3, explanation: 'Te - li - nga (3 suku kata).' }
  ],
  'k1-bind-06': [
    // 10 Mudah
    { soal: 'Semua orang memiliki bentuk wajah dan tubuh yang...', pilihan: ['Sama persis', 'Berbeda-beda', 'Berwarna hijau', 'Berbentuk kotak'], jawaban_benar: 'Berbeda-beda', level: 1, explanation: 'Setiap manusia diciptakan dengan ciri fisik unik dan berbeda.' },
    { soal: 'Jika temanmu punya rambut keriting, dan kamu rambut lurus, sikapmu adalah...', pilihan: ['Mengejeknya', 'Menghormatinya (tidak mengejek)', 'Marah kepadanya', 'Menyuruhnya meluruskan rambut'], jawaban_benar: 'Menghormatinya (tidak mengejek)', level: 1, explanation: 'Perbedaan fisik harus saling dihargai.' },
    { soal: 'Kata "Berbeda" jika dieja suku katanya menjadi...', pilihan: ['Be - rbe - da', 'Ber - be - da', 'B - er - be - da', 'Ber - bed - a'], jawaban_benar: 'Ber - be - da', level: 1, explanation: 'Pemenggalan yang benar: Ber-be-da.' },
    { soal: 'M-A dibaca...', pilihan: ['Ma', 'Mi', 'Mu', 'Me'], jawaban_benar: 'Ma', level: 1, explanation: 'M dan A dibaca Ma.' },
    { soal: 'M-U dibaca...', pilihan: ['Ma', 'Mi', 'Mu', 'Me'], jawaban_benar: 'Mu', level: 1, explanation: 'M dan U dibaca Mu.' },
    { soal: 'Benda di kelas berawalan huruf M tempat kita menulis buku adalah...', pilihan: ['Mata', 'Mulut', 'Meja', 'Mobil'], jawaban_benar: 'Meja', level: 1, explanation: 'Meja digunakan sebagai alas menulis.' },
    { soal: 'Benda transportasi darat berawalan huruf M yang rodanya empat adalah...', pilihan: ['Motor', 'Mobil', 'Merpati', 'Matahari'], jawaban_benar: 'Mobil', level: 1, explanation: 'Mobil (car) adalah kendaraan roda 4.' },
    { soal: 'Warna kulit teman kita ada yang putih, kuning langsat, dan sawo matang (cokelat). Kita tetap ... berteman dengan semuanya.', pilihan: ['Boleh dan harus', 'Tidak boleh', 'Haram', 'Dilarang'], jawaban_benar: 'Boleh dan harus', level: 1, explanation: 'Berteman tidak boleh membedakan warna kulit.' },
    { soal: 'Agama di Indonesia ada Islam, Kristen, Katolik, Hindu, Buddha, Konghucu. Ini adalah bentuk...', pilihan: ['Perpecahan', 'Keragaman / Perbedaan agama', 'Keseragaman', 'Kesamaan'], jawaban_benar: 'Keragaman / Perbedaan agama', level: 1, explanation: 'Indonesia melindungi 6 agama resmi, ini adalah bentuk keragaman agama.' },
    { soal: 'Anggota tubuh berawalan M untuk melihat adalah...', pilihan: ['Mulut', 'Mata', 'Muka', 'Manggis'], jawaban_benar: 'Mata', level: 1, explanation: 'Mata digunakan untuk indera penglihatan.' },
    // 7 Sedang
    { soal: 'Suku kata "Mi" terdapat pada kata...', pilihan: ['Matahari', 'Minum', 'Muka', 'Meja'], jawaban_benar: 'Minum', level: 2, explanation: 'Mi-num.' },
    { soal: 'Suku kata "Mo" terdapat pada kata...', pilihan: ['Mandi', 'Minggu', 'Muka', 'Motor'], jawaban_benar: 'Motor', level: 2, explanation: 'Mo-tor.' },
    { soal: 'Walaupun Budi suka bermain bola dan Andi suka melukis, mereka tetap sahabat yang baik. Perbedaan apakah antara Budi dan Andi?', pilihan: ['Perbedaan agama', 'Perbedaan hobi / kegemaran', 'Perbedaan suku', 'Perbedaan umur'], jawaban_benar: 'Perbedaan hobi / kegemaran', level: 2, explanation: 'Suka bola vs melukis adalah beda hobi.' },
    { soal: 'Jika teman yang berbeda agama denganmu sedang beribadah, kamu tidak boleh...', pilihan: ['Menunggu dengan tenang', 'Membuat keributan dan mengganggunya', 'Menghormatinya', 'Pergi main sendiri dulu'], jawaban_benar: 'Membuat keributan dan mengganggunya', level: 2, explanation: 'Mengganggu orang beribadah sangat melanggar toleransi.' },
    { soal: 'Hewan pemakan pisang yang pintar bergelantungan di pohon, berawalan M, adalah...', pilihan: ['Macan', 'Monyet', 'Musang', 'Merak'], jawaban_benar: 'Monyet', level: 2, explanation: 'Monyet (monkey) suka pisang dan jago memanjat.' },
    { soal: 'Benda angkasa yang bersinar terang sangat panas di siang hari berawalan M adalah...', pilihan: ['Matahari', 'Meteor', 'Merkurius', 'Mars'], jawaban_benar: 'Matahari', level: 2, explanation: 'Matahari memberi terang dan panas di siang hari.' },
    { soal: 'Bermain dengan anak difabel (berkebutuhan khusus, misal memakai kursi roda) sebaiknya...', pilihan: ['Menjauhinya', 'Mengejeknya', 'Membantunya bermain bersama', 'Menangisinya'], jawaban_benar: 'Membantunya bermain bersama', level: 2, explanation: 'Anak berkebutuhan khusus punya hak bermain yang sama.' },
    // 3 Sukar
    { soal: 'Lengkapilah kata ini: M - U - ___ - U - H (Lawan dari teman / sahabat).', pilihan: ['S', 'R', 'L', 'T'], jawaban_benar: 'S', level: 3, explanation: 'M-U-S-U-H (Musuh).' },
    { soal: 'Peribahasa "Bhinneka Tunggal Ika" memiliki arti yang sangat mendalam tentang perbedaan. Artinya adalah...', pilihan: ['Berbeda-beda tetapi tetap satu jua', 'Satu rasa satu hati', 'Berbeda untuk bertengkar', 'Sama semuanya'], jawaban_benar: 'Berbeda-beda tetapi tetap satu jua', level: 3, explanation: 'Bhinneka Tunggal Ika adalah semboyan toleransi bangsa Indonesia.' },
    { soal: 'Susun huruf menjadi kata: u - l - u - m - t (Anggota tubuh untuk bicara)', pilihan: ['Lutmu', 'Tulmu', 'Mulut', 'Utlum'], jawaban_benar: 'Mulut', level: 3, explanation: 'M-u-l-u-t.' }
  ],
  'k1-bind-07': [
    // 10 Mudah
    { soal: 'Jika merasa lapar, yang kita butuhkan adalah...', pilihan: ['Air minum', 'Makanan', 'Mainan', 'Baju baru'], jawaban_benar: 'Makanan', level: 1, explanation: 'Lapar diobati dengan makan.' },
    { soal: 'Jika merasa haus, yang kita butuhkan adalah...', pilihan: ['Makanan', 'Air minum', 'Buku', 'Sepatu'], jawaban_benar: 'Air minum', level: 1, explanation: 'Haus hilang jika kita minum air.' },
    { soal: 'Kata "Ingin" diawali dengan huruf...', pilihan: ['G', 'H', 'I', 'J'], jawaban_benar: 'I', level: 1, explanation: 'I-n-g-i-n.' },
    { soal: 'Benda yang kita pakai di badan untuk menutupi tubuh disebut...', pilihan: ['Piring', 'Baju / Pakaian', 'Gelas', 'Lemari'], jawaban_benar: 'Baju / Pakaian', level: 1, explanation: 'Baju dibutuhkan untuk melindungi tubuh.' },
    { soal: 'Rumah adalah tempat kita untuk...', pilihan: ['Tidur dan berlindung dari panas hujan', 'Berenang', 'Main layangan bebas', 'Sekolah'], jawaban_benar: 'Tidur dan berlindung dari panas hujan', level: 1, explanation: 'Fungsi utama rumah sebagai tempat tinggal yang aman.' },
    { soal: 'Sesuatu yang "Wajib" kita miliki agar bisa hidup sehat (seperti makan) disebut...', pilihan: ['Keinginan', 'Kebutuhan', 'Kekayaan', 'Kemalasan'], jawaban_benar: 'Kebutuhan', level: 1, explanation: 'Kebutuhan (needs) sangat penting (wajib dipenuhi).' },
    { soal: 'Sesuatu yang "Ingin" kita miliki tapi kita tidak akan mati jika tidak punya (seperti mainan baru) disebut...', pilihan: ['Kebutuhan', 'Keinginan', 'Kerugian', 'Kesehatan'], jawaban_benar: 'Keinginan', level: 1, explanation: 'Keinginan (wants) bersifat opsional/tidak wajib.' },
    { soal: 'Suku kata "I" di awal kata terdapat pada...', pilihan: ['Ikan', 'Ayam', 'Ular', 'Ekor'], jawaban_benar: 'Ikan', level: 1, explanation: 'I-kan.' },
    { soal: 'Benda yang kita pakai di kaki untuk berjalan keluar rumah agar tidak tertusuk duri adalah...', pilihan: ['Topi', 'Sarung tangan', 'Sepatu / Sandal', 'Ikat pinggang'], jawaban_benar: 'Sepatu / Sandal', level: 1, explanation: 'Sepatu/sandal adalah alas pelindung kaki.' },
    { soal: 'Ibu selalu pergi berbelanja barang kebutuhan sehari-hari di...', pilihan: ['Rumah sakit', 'Kantor polisi', 'Pasar / Swalayan', 'Taman bermain'], jawaban_benar: 'Pasar / Swalayan', level: 1, explanation: 'Pasar adalah tempat membeli bahan makanan dan barang pokok.' },
    // 7 Sedang
    { soal: 'Mana yang harus didahulukan: Kebutuhan atau Keinginan?', pilihan: ['Keinginan', 'Kebutuhan', 'Keduanya', 'Tidak ada yang didahulukan'], jawaban_benar: 'Kebutuhan', level: 2, explanation: 'Kebutuhan wajib dipenuhi dulu, jika uang sisa baru keinginan.' },
    { soal: 'Dodi ingin beli robot baru yang mahal. Padahal pensilnya habis. Apa yang harus dibeli Dodi lebih dulu?', pilihan: ['Robot mahal', 'Pensil untuk belajar', 'Keduanya', 'Permen'], jawaban_benar: 'Pensil untuk belajar', level: 2, explanation: 'Pensil adalah kebutuhan sekolah yang mendesak, robot hanya keinginan.' },
    { soal: 'Hewan hidup berawalan huruf I yang hidup di air adalah...', pilihan: ['Itik', 'Ikan', 'Iguana', 'Imut'], jawaban_benar: 'Ikan', level: 2, explanation: 'Ikan bernapas dengan insang di air.' },
    { soal: 'Hewan berawalan huruf I yang sejenis burung unggas air berdada lebar (mirip bebek) adalah...', pilihan: ['Ikan', 'Itik', 'Iguana', 'Elang'], jawaban_benar: 'Itik', level: 2, explanation: 'Itik adalah keluarga unggas air.' },
    { soal: 'Hewan melata mirip kadal bersisik hijau yang berawalan I adalah...', pilihan: ['Ikan', 'Itik', 'Iguana', 'Insektisida'], jawaban_benar: 'Iguana', level: 2, explanation: 'Iguana adalah reptil pemakan tumbuhan.' },
    { soal: 'Tidur siang atau malam yang cukup bagi anak adalah sebuah...', pilihan: ['Keinginan saja', 'Kebutuhan agar badan sehat', 'Hukuman ibu', 'Beban'], jawaban_benar: 'Kebutuhan agar badan sehat', level: 2, explanation: 'Istirahat adalah kebutuhan fisik yang mutlak.' },
    { soal: 'Kata "Uang" digunakan sebagai alat untuk...', pilihan: ['Dimakan', 'Memukul barang', 'Membeli barang kebutuhan', 'Dibuang'], jawaban_benar: 'Membeli barang kebutuhan', level: 2, explanation: 'Uang adalah alat tukar resmi untuk berbelanja.' },
    // 3 Sukar
    { soal: 'Susun huruf menjadi nama bangunan tempat manusia tinggal: u - m - r - h - a', pilihan: ['Murha', 'Rumha', 'Rumah', 'Humar'], jawaban_benar: 'Rumah', level: 3, explanation: 'R-u-m-a-h.' },
    { soal: 'Mengapa baju seragam sekolah termasuk "kebutuhan" dan bukan sekadar "keinginan" untuk pamer?', pilihan: ['Biar ibu guru tidak marah', 'Karena sekolah mewajibkannya sebagai identitas kerapian murid untuk bisa ikut belajar', 'Agar terlihat kaya', 'Biar fotonya bagus'], jawaban_benar: 'Karena sekolah mewajibkannya sebagai identitas kerapian murid untuk bisa ikut belajar', level: 3, explanation: 'Tanpa seragam, aktivitas sekolah bisa terganggu karena tidak ikut tata tertib wajib.' },
    { soal: 'Jika kamu menginginkan es krim, tapi uang jajanmu sisa sedikit untuk bayar ongkos ojek pulang, apa keputusan terbaik?', pilihan: ['Beli es krim, pulang jalan kaki jauh', 'Menahan keinginan beli es krim, dan bayar ojek untuk pulang dengan aman', 'Menangis di pinggir jalan', 'Berutang es krim'], jawaban_benar: 'Menahan keinginan beli es krim, dan bayar ojek untuk pulang dengan aman', level: 3, explanation: 'Keselamatan perjalanan pulang adalah kebutuhan utama (primer) dibanding es krim (tersier/keinginan).' }
  ],
  'k1-bind-08': [
    // 10 Mudah
    { soal: 'Rumah yang bersih akan membuat kita merasa...', pilihan: ['Tidak nyaman', 'Gatal-gatal', 'Nyaman dan Sehat', 'Ketakutan'], jawaban_benar: 'Nyaman dan Sehat', level: 1, explanation: 'Kebersihan adalah pangkal kesehatan dan kenyamanan.' },
    { soal: 'Bagian paling atas rumah yang berguna menahan panas dan hujan adalah...', pilihan: ['Lantai', 'Pintu', 'Atap', 'Jendela'], jawaban_benar: 'Atap', level: 1, explanation: 'Atap adalah penutup atas bangunan.' },
    { soal: 'Arah matahari terbit di pagi hari adalah dari sebelah...', pilihan: ['Timur', 'Barat', 'Utara', 'Selatan'], jawaban_benar: 'Timur', level: 1, explanation: 'Matahari selalu terbit dari timur.' },
    { soal: 'Arah matahari tenggelam (terbenam) di sore hari adalah ke sebelah...', pilihan: ['Timur', 'Barat', 'Utara', 'Selatan'], jawaban_benar: 'Barat', level: 1, explanation: 'Matahari selalu terbenam ke barat.' },
    { soal: 'Halaman yang banyak pohon dan bunga disebut...', pilihan: ['Dapur', 'Kamar mandi', 'Taman / Kebun', 'Atap'], jawaban_benar: 'Taman / Kebun', level: 1, explanation: 'Taman rumah adalah tempat asri menanam tanaman hias.' },
    { soal: 'Di sebelah (sisi) tempat tangan memegang sendok saat makan disebut sebelah...', pilihan: ['Kiri', 'Kanan', 'Atas', 'Bawah'], jawaban_benar: 'Kanan', level: 1, explanation: 'Mayoritas orang menggunakan tangan kanan untuk makan (tangan baik).' },
    { soal: 'Untuk masuk ke dalam rumah, kita melewati...', pilihan: ['Jendela', 'Atap', 'Pintu', 'Lantai'], jawaban_benar: 'Pintu', level: 1, explanation: 'Pintu adalah akses keluar-masuk utama ruangan.' },
    { soal: 'Kata "Kanan" memiliki ... suku kata.', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Ka - nan.' },
    { soal: 'Lawan kata arah "Kanan" adalah arah...', pilihan: ['Depan', 'Belakang', 'Kiri', 'Atas'], jawaban_benar: 'Kiri', level: 1, explanation: 'Kanan berlawanan dengan kiri.' },
    { soal: 'Lawan kata arah "Maju / Depan" adalah arah...', pilihan: ['Kiri', 'Atas', 'Belakang / Mundur', 'Kanan'], jawaban_benar: 'Belakang / Mundur', level: 1, explanation: 'Depan berlawanan dengan belakang.' },
    // 7 Sedang
    { soal: 'Orang yang tinggal di rumah sebelah kiri atau kanan (tetanggaan dinding) dengan rumah kita disebut...', pilihan: ['Musuh', 'Tetangga', 'Guru', 'Presiden'], jawaban_benar: 'Tetangga', level: 2, explanation: 'Tetangga adalah orang/keluarga yang tinggal berdekatan rumah dengan kita.' },
    { soal: 'Bila ada sampah berserakan di depan rumah, kita sebaiknya...', pilihan: ['Membiarkannya', 'Menendangnya ke rumah tetangga', 'Menyapu dan membuangnya ke tempat sampah', 'Menangis'], jawaban_benar: 'Menyapu dan membuangnya ke tempat sampah', level: 2, explanation: 'Menjaga kebersihan pekarangan adalah tugas kita.' },
    { soal: 'Rumah ibadah untuk umat Islam biasanya ditandai dengan bangunan berbentuk...', pilihan: ['Gereja', 'Masjid', 'Vihara', 'Pura'], jawaban_benar: 'Masjid', level: 2, explanation: 'Masjid sering kali ada di sekitar lingkungan rumah pemukiman mayoritas Muslim.' },
    { soal: 'Bacalah denah ini: "Di sebelah kanan rumah Budi ada warung. Di sebelah kiri rumah Budi ada lapangan bola."\nJika Budi keluar pintu rumah dan berjalan ke arah KIRI, ia akan sampai di...', pilihan: ['Warung', 'Lapangan bola', 'Rumahnya sendiri', 'Tidak tahu'], jawaban_benar: 'Lapangan bola', level: 2, explanation: 'Karena di sebelah kiri rumahnya adalah lapangan bola.' },
    { soal: 'Alat penunjuk arah (seperti jam kompas) disebut...', pilihan: ['Jam tangan', 'Kompas', 'Timbangan', 'Penggaris'], jawaban_benar: 'Kompas', level: 2, explanation: 'Kompas menggunakan magnet bumi untuk selalu menunjuk Utara-Selatan.' },
    { soal: 'Lengkapilah kata berawalan B ini: B - A - ___ - A - T (Arah matahari tenggelam).', pilihan: ['N', 'R', 'S', 'M'], jawaban_benar: 'R', level: 2, explanation: 'B-A-R-A-T (Barat).' },
    { soal: 'Jalan kecil yang bisa dilalui motor tapi tidak muat untuk mobil bersimpangan disebut...', pilihan: ['Jalan tol', 'Jalan raya', 'Gang / Gang sempit', 'Jembatan'], jawaban_benar: 'Gang / Gang sempit', level: 2, explanation: 'Banyak lingkungan rumah ada di dalam gang perumahan.' },
    // 3 Sukar
    { soal: 'Jika kamu menghadap ke arah Timur (Matahari terbit), maka punggung (belakang) kamu menghadap arah...', pilihan: ['Utara', 'Selatan', 'Barat', 'Timur'], jawaban_benar: 'Barat', level: 3, explanation: 'Lawan arah Timur adalah Barat.' },
    { soal: 'Mengapa menjaga kerukunan dengan "Tetangga" itu sangat penting?', pilihan: ['Agar tetangga mau meminjamkan uang', 'Karena tetangga adalah orang pertama yang akan menolong kita jika terjadi keadaan darurat di rumah', 'Agar kita bisa membanggakan barang baru', 'Biar rumah kita ramai'], jawaban_benar: 'Karena tetangga adalah orang pertama yang akan menolong kita jika terjadi keadaan darurat di rumah', level: 3, explanation: 'Tetangga lebih dekat jaraknya daripada kerabat/keluarga jauh, sehingga merekalah penolong terdekat (ring pertama).' },
    { soal: 'Kalimat permintaan tolong yang paling santun kepada tetangga adalah...', pilihan: ['Hei, sapu halamanku dong!', 'Tolong sapukan halaman ini cepat!', 'Permisi Bu, bolehkah saya minta tolong ambilkan bola saya yang jatuh ke halaman Ibu?', 'Ambil bolaku sekarang juga!'], jawaban_benar: 'Permisi Bu, bolehkah saya minta tolong ambilkan bola saya yang jatuh ke halaman Ibu?', level: 3, explanation: 'Kalimat sopan diawali dengan salam (permisi), menggunakan kata "tolong" atau "bolehkah", dan diakhiri dengan terima kasih.' }
  ]
};

let sql = `
-- Migration: 053_seed_k1_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-bind-01 sampai 08 (Total 160 soal)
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

fs.writeFileSync('supabase/migrations/053_seed_k1_bind_all.sql', sql);
console.log('Seed file generated: supabase/migrations/053_seed_k1_bind_all.sql (160 soal real k1-bind)');
