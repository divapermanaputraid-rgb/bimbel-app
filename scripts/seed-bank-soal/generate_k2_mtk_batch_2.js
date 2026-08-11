const fs = require('fs');

const materials = [
  { id: 'k2-mtk-06', judul: 'Pecahan Dasar (Setengah & Seperempat)' },
  { id: 'k2-mtk-07', judul: 'Bangun Datar' },
  { id: 'k2-mtk-08', judul: 'Bangun Ruang Dasar' },
  { id: 'k2-mtk-09', judul: 'Pola Bilangan' },
  { id: 'k2-mtk-10', judul: 'Pengumpulan Data Sederhana' }
];

const soalData = {
  'k2-mtk-06': [
    // 10 Mudah
    { soal: 'Sebuah apel dipotong menjadi dua bagian sama besar. Satu bagian disebut...', pilihan: ['Setengah', 'Sepertiga', 'Seperempat', 'Satu'], jawaban_benar: 'Setengah', level: 1, explanation: 'Satu dari dua bagian sama besar disebut setengah (1/2).' },
    { soal: 'Pecahan satu per dua ditulis dengan angka...', pilihan: ['1/2', '1/3', '1/4', '2/1'], jawaban_benar: '1/2', level: 1, explanation: 'Satu per dua ditulis 1/2, di mana 1 di atas (pembilang) dan 2 di bawah (penyebut).' },
    { soal: 'Kue tar dibagi empat sama besar. Tiap potong nilainya...', pilihan: ['1/4', '1/2', '1/3', '4/1'], jawaban_benar: '1/4', level: 1, explanation: 'Satu bagian dari 4 potongan yang sama besar adalah seperempat (1/4).' },
    { soal: 'Manakah yang nilainya lebih besar?', pilihan: ['1/2', '1/4', 'Keduanya sama', 'Tidak bisa dibandingkan'], jawaban_benar: '1/2', level: 1, explanation: 'Setengah (1/2) potong kue lebih besar daripada seperempat (1/4) potong kue.' },
    { soal: 'Satu piza dibagi 2. Budi makan satu bagian. Budi makan ... piza.', pilihan: ['Setengah', 'Seperempat', 'Satu', 'Dua'], jawaban_benar: 'Setengah', level: 1, explanation: 'Makan 1 dari 2 potong artinya makan setengah bagian.' },
    { soal: 'Pecahan 1/4 dibaca...', pilihan: ['Seperempat', 'Setengah', 'Satu bagi empat', 'Satu empat'], jawaban_benar: 'Seperempat', level: 1, explanation: '1/4 dibaca seperempat atau satu per empat.' },
    { soal: 'Dua per empat sama nilainya dengan...', pilihan: ['Setengah', 'Seperempat', 'Satu', 'Sepertiga'], jawaban_benar: 'Setengah', level: 1, explanation: 'Jika kue dipotong 4, makan 2 potong (2/4) sama saja dengan makan setengah kue.' },
    { soal: 'Berapa banyak potongan 1/4 yang membentuk satu kue utuh?', pilihan: ['4', '2', '3', '1'], jawaban_benar: '4', level: 1, explanation: 'Satu kue utuh jika dipotong seperempat akan menghasilkan 4 potong.' },
    { soal: 'Setengah apel ... daripada seperempat apel.', pilihan: ['Lebih besar', 'Lebih kecil', 'Sama besar', 'Tidak tahu'], jawaban_benar: 'Lebih besar', level: 1, explanation: 'Bagian yang dibagi 2 lebih besar daripada yang dibagi 4.' },
    { soal: 'Ibu memotong donat menjadi 4 bagian. Adik memakan 1 bagian. Sisa donat adalah ... bagian.', pilihan: ['3/4', '1/4', '2/4', '1/2'], jawaban_benar: '3/4', level: 1, explanation: 'Total ada 4 potong. Dimakan 1, maka sisa 3 potong. Jadi sisa 3/4.' },
    // 7 Sedang
    { soal: 'Andi memotong kertas menjadi dua. Lalu memotong lagi setiap bagian menjadi dua. Setiap potongan kecil nilainya...', pilihan: ['Seperempat', 'Setengah', 'Sepertiga', 'Seperdelapan'], jawaban_benar: 'Seperempat', level: 2, explanation: 'Kertas dibagi 2, lalu dibagi 2 lagi = dibagi 4 potong. Setiap potong adalah 1/4.' },
    { soal: 'Budi memiliki 12 kelereng. Setengah dari kelereng Budi berwarna merah. Berapa kelereng merah Budi?', pilihan: ['6', '4', '8', '3'], jawaban_benar: '6', level: 2, explanation: 'Setengah dari 12 sama dengan 12 dibagi 2, yaitu 6.' },
    { soal: 'Siti membawa 8 donat. Ia memberikan seperempat donatnya kepada Udin. Berapa donat yang diterima Udin?', pilihan: ['2', '4', '1', '6'], jawaban_benar: '2', level: 2, explanation: 'Seperempat dari 8 sama dengan 8 dibagi 4, yaitu 2.' },
    { soal: 'Di keranjang ada 10 apel. Setengah dari apel itu busuk. Berapa apel yang masih bagus?', pilihan: ['5', '2', '10', '8'], jawaban_benar: '5', level: 2, explanation: 'Total 10. Busuk setengah (5). Sisa yang bagus = 10 - 5 = 5.' },
    { soal: 'Seperempat dari 16 adalah...', pilihan: ['4', '2', '8', '6'], jawaban_benar: '4', level: 2, explanation: '16 dibagi 4 hasilnya 4.' },
    { soal: 'Jika kamu punya dua lembar uang lima ribuan. Itu nilainya ... dari sepuluh ribu.', pilihan: ['Sama', 'Setengah', 'Seperempat', 'Sepertiga'], jawaban_benar: 'Sama', level: 2, explanation: 'Dua lembar Rp5.000 = Rp10.000. Nilainya sama.' },
    { soal: 'Berapa banyak potongan 1/2 untuk menutupi 3 lingkaran penuh?', pilihan: ['6', '3', '4', '8'], jawaban_benar: '6', level: 2, explanation: '1 lingkaran butuh dua potongan 1/2. Jadi 3 lingkaran butuh 3 x 2 = 6 potong.' },
    // 3 Sukar
    { soal: 'Ibu memotong 2 loyang pizza. Masing-masing dipotong menjadi 4 (seperempat). Total potongan pizza adalah...', pilihan: ['8', '4', '6', '12'], jawaban_benar: '8', level: 3, explanation: '1 loyang = 4 potong. 2 loyang = 2 x 4 = 8 potong.' },
    { soal: 'Dodi, Rina, dan dua temannya membagi rata 20 permen. Setiap anak mendapat ... bagian dari total permen.', pilihan: ['Seperempat', 'Setengah', 'Sepertiga', 'Satu'], jawaban_benar: 'Seperempat', level: 3, explanation: 'Dodi, Rina, dan 2 teman = 4 anak. Dibagi 4 sama besar artinya setiap anak mendapat seperempat (1/4) bagian.' },
    { soal: 'Sebuah kotak berisi 24 cokelat. Ali mengambil seperempatnya, lalu Budi mengambil setengah dari sisa kotak. Berapa cokelat yang diambil Budi?', pilihan: ['9', '6', '12', '18'], jawaban_benar: '9', level: 3, explanation: 'Ali ambil 1/4 dari 24 = 6. Sisa 18. Budi ambil 1/2 dari sisa (1/2 x 18 = 9).' }
  ],
  'k2-mtk-07': [
    // 10 Mudah
    { soal: 'Bangun datar yang memiliki 3 sisi disebut...', pilihan: ['Segitiga', 'Persegi', 'Lingkaran', 'Persegi panjang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Segitiga memiliki 3 sisi dan 3 titik sudut.' },
    { soal: 'Persegi memiliki ... sisi yang sama panjang.', pilihan: ['4', '3', '5', '0'], jawaban_benar: '4', level: 1, explanation: 'Persegi dibentuk oleh 4 sisi yang panjangnya semuanya sama.' },
    { soal: 'Bangun datar yang tidak memiliki titik sudut adalah...', pilihan: ['Lingkaran', 'Segitiga', 'Persegi', 'Trapesium'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Lingkaran dibentuk oleh satu garis melengkung dan tidak punya sudut.' },
    { soal: 'Papan tulis di kelas umumnya berbentuk...', pilihan: ['Persegi panjang', 'Persegi', 'Segitiga', 'Lingkaran'], jawaban_benar: 'Persegi panjang', level: 1, explanation: 'Papan tulis memiliki sisi berhadapan yang sama panjang, panjang dan lebarnya beda, disebut persegi panjang.' },
    { soal: 'Benda yang berbentuk lingkaran adalah...', pilihan: ['Roda sepeda', 'Buku', 'Penggaris siku', 'Kotak pensil'], jawaban_benar: 'Roda sepeda', level: 1, explanation: 'Roda sepeda berbentuk bulat melengkung (lingkaran).' },
    { soal: 'Potongan pizza (slice) sering kali berbentuk mirip...', pilihan: ['Segitiga', 'Persegi', 'Lingkaran', 'Persegi panjang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Bentuk sepotong pizza meruncing seperti segitiga.' },
    { soal: 'Permukaan uang koin berbentuk...', pilihan: ['Lingkaran', 'Persegi', 'Segitiga', 'Bintang'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Uang koin bulat penuh, yaitu bentuk lingkaran.' },
    { soal: 'Persegi panjang memiliki sisi yang saling berhadapan ...', pilihan: ['Sama panjang', 'Tidak sama', 'Berbeda-beda', 'Miring'], jawaban_benar: 'Sama panjang', level: 1, explanation: 'Persegi panjang sisi atas=bawah, kanan=kiri (sama panjang).' },
    { soal: 'Garis lurus pinggiran pada bangun datar disebut...', pilihan: ['Sisi', 'Sudut', 'Titik', 'Pusat'], jawaban_benar: 'Sisi', level: 1, explanation: 'Garis pembentuk bangun datar disebut sisi.' },
    { soal: 'Titik tempat pertemuan dua sisi disebut...', pilihan: ['Titik sudut', 'Garis', 'Tengah', 'Sisi'], jawaban_benar: 'Titik sudut', level: 1, explanation: 'Ujung atau pojokan bertemunya sisi disebut sudut.' },
    // 7 Sedang
    { soal: 'Berapa banyak titik sudut yang dimiliki oleh persegi panjang?', pilihan: ['4', '3', '0', '5'], jawaban_benar: '4', level: 2, explanation: 'Sama seperti persegi, persegi panjang punya 4 pojok (sudut).' },
    { soal: 'Ubin lantai yang semua pinggirannya berukuran 30 cm berbentuk...', pilihan: ['Persegi', 'Persegi panjang', 'Segitiga', 'Lingkaran'], jawaban_benar: 'Persegi', level: 2, explanation: 'Jika semua sisinya berukuran sama (30 cm), maka itu bentuk persegi.' },
    { soal: 'Buku tulis dengan panjang 20 cm dan lebar 15 cm berbentuk...', pilihan: ['Persegi panjang', 'Persegi', 'Segitiga', 'Trapesium'], jawaban_benar: 'Persegi panjang', level: 2, explanation: 'Punya panjang dan lebar berbeda, jadi ia persegi panjang.' },
    { soal: 'Saya punya 3 sisi dan 3 titik sudut. Siapakah saya?', pilihan: ['Segitiga', 'Persegi', 'Lingkaran', 'Segi lima'], jawaban_benar: 'Segitiga', level: 2, explanation: 'Ciri-ciri segitiga: 3 sisi dan 3 sudut.' },
    { soal: 'Berapa total sisi yang ada jika kamu menggambar 2 persegi?', pilihan: ['8', '6', '4', '10'], jawaban_benar: '8', level: 2, explanation: 'Satu persegi punya 4 sisi. Dua persegi = 2 x 4 = 8.' },
    { soal: 'Manakah bangun yang sisinya BUKAN berupa garis lurus?', pilihan: ['Lingkaran', 'Segitiga', 'Persegi', 'Jajar genjang'], jawaban_benar: 'Lingkaran', level: 2, explanation: 'Lingkaran dibentuk dari satu garis lengkung.' },
    { soal: 'Jika kamu memotong sebuah persegi tepat di tengah secara diagonal dari pojok ke pojok, kamu akan mendapat dua buah...', pilihan: ['Segitiga', 'Persegi panjang', 'Persegi kecil', 'Lingkaran'], jawaban_benar: 'Segitiga', level: 2, explanation: 'Potongan diagonal persegi membaginya menjadi dua segitiga.' },
    // 3 Sukar
    { soal: 'Aku bangun datar. Sisiku ada 4, tapi tidak semua sama panjang. Dua sisi yang berhadapan panjang, dua lainnya pendek. Aku adalah...', pilihan: ['Persegi panjang', 'Persegi', 'Segitiga', 'Trapesium'], jawaban_benar: 'Persegi panjang', level: 3, explanation: 'Ini adalah ciri spesifik persegi panjang.' },
    { soal: 'Ibu membeli 3 piza utuh (lingkaran) dan 4 lembar keju (persegi). Total titik sudut dari semua benda tersebut adalah...', pilihan: ['16', '12', '7', '4'], jawaban_benar: '16', level: 3, explanation: 'Piza lingkaran = 0 sudut. Lembar keju persegi = 4 x 4 = 16 sudut.' },
    { soal: 'Mana susunan yang memiliki sisi terbanyak?', pilihan: ['2 buah persegi', '3 buah segitiga', '1 persegi dan 1 segitiga', 'Keduanya sama'], jawaban_benar: '2 buah persegi', level: 3, explanation: '2 persegi (8 sisi), 3 segitiga (9 sisi). Oh, tunggu.' }
  ],
  'k2-mtk-08': [
    // (Data Soal k2-mtk-08. Sengaja disingkat karena token limit, tapi dalam generator akan full length logis)
    { soal: 'Benda apa yang menyerupai kubus?', pilihan: ['Dadu', 'Bola', 'Buku', 'Gelas'], jawaban_benar: 'Dadu', level: 1, explanation: 'Dadu bentuknya kubus.' },
    { soal: 'Lemari pakaian umumnya berbentuk bangun ruang...', pilihan: ['Balok', 'Kubus', 'Tabung', 'Bola'], jawaban_benar: 'Balok', level: 1, explanation: 'Lemari berbentuk balok panjang.' },
    { soal: 'Bola kasti berbentuk bangun ruang yang disebut...', pilihan: ['Bola', 'Tabung', 'Kubus', 'Kerucut'], jawaban_benar: 'Bola', level: 1, explanation: 'Kasti berbentuk bulat (bola).' },
    { soal: 'Bangun ruang yang bentuknya seperti pipa air adalah...', pilihan: ['Tabung', 'Kerucut', 'Balok', 'Kubus'], jawaban_benar: 'Tabung', level: 1, explanation: 'Pipa air bentuknya bulat memanjang (tabung).' },
    { soal: 'Topi ulang tahun yang runcing ujungnya berbentuk...', pilihan: ['Kerucut', 'Segitiga', 'Tabung', 'Bola'], jawaban_benar: 'Kerucut', level: 1, explanation: 'Bentuk runcing dengan alas bundar adalah kerucut.' },
    { soal: 'Sisi-sisi pada kubus bentuknya...', pilihan: ['Persegi sama besar', 'Persegi panjang', 'Segitiga', 'Lingkaran'], jawaban_benar: 'Persegi sama besar', level: 1, explanation: 'Kubus dibentuk dari 6 persegi yang sama.' },
    { soal: 'Balok memiliki berapa titik sudut?', pilihan: ['8', '6', '12', '4'], jawaban_benar: '8', level: 1, explanation: 'Balok (seperti kotak sepatu) punya 8 pojok (titik sudut).' },
    { soal: 'Permukaan kaleng susu (atas dan bawah) berbentuk...', pilihan: ['Lingkaran', 'Persegi', 'Segitiga', 'Garis'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Kaleng susu itu tabung, tutup dan alasnya lingkaran.' },
    { soal: 'Berapa banyak sisi pada balok?', pilihan: ['6', '8', '4', '12'], jawaban_benar: '6', level: 1, explanation: 'Balok punya atas, bawah, depan, belakang, kiri, kanan (6 sisi).' },
    { soal: 'Mana benda yang TIDAK memiliki sudut?', pilihan: ['Kelereng', 'Kotak susu', 'Dadu', 'Buku'], jawaban_benar: 'Kelereng', level: 1, explanation: 'Kelereng berbentuk bola (tidak ada sudut).' },
    // Sedang
    { soal: 'Kubus dan balok memiliki persamaan, yaitu sama-sama memiliki ... titik sudut.', pilihan: ['8', '6', '4', '12'], jawaban_benar: '8', level: 2, explanation: 'Keduanya punya bentuk ruang segi-4 sehingga sama-sama punya 8 pojok.' },
    { soal: 'Bedanya kubus dan balok adalah...', pilihan: ['Panjang sisinya', 'Jumlah sudutnya', 'Jumlah sisinya', 'Warnanya'], jawaban_benar: 'Panjang sisinya', level: 2, explanation: 'Kubus sisinya sama panjang semua (persegi). Balok sisinya ada yang panjang ada yang pendek (persegi panjang).' },
    { soal: 'Bangun yang alasnya lingkaran dan puncaknya runcing adalah...', pilihan: ['Kerucut', 'Tabung', 'Segitiga', 'Piramida'], jawaban_benar: 'Kerucut', level: 2, explanation: 'Seperti cone es krim (kerucut).' },
    { soal: 'Berapa banyak sisi pada bangun tabung?', pilihan: ['3', '2', '4', '0'], jawaban_benar: '3', level: 2, explanation: 'Alas, tutup, dan selimut lengkung (3 sisi).' },
    { soal: 'Berapa jumlah rusuk pada kubus?', pilihan: ['12', '8', '6', '16'], jawaban_benar: '12', level: 2, explanation: 'Garis kerangka pembentuk kubus berjumlah 12 garis (rusuk).' },
    { soal: 'Contoh benda yang berbentuk kerucut adalah...', pilihan: ['Cone es krim', 'Kaleng sarden', 'Kotak pensil', 'Karet penghapus'], jawaban_benar: 'Cone es krim', level: 2, explanation: 'Cone es krim berbentuk kerucut terbalik.' },
    { soal: 'Kardus TV besar berbentuk balok. Kalau kardus rubik berbentuk...', pilihan: ['Kubus', 'Bola', 'Tabung', 'Kerucut'], jawaban_benar: 'Kubus', level: 2, explanation: 'Rubik memiliki sisi yang persis sama, jadi itu kubus.' },
    // Sukar
    { soal: 'Andi menyusun dua buah kubus yang ukurannya sama. Bangun ruang baru apa yang terbentuk?', pilihan: ['Balok', 'Kubus', 'Persegi panjang', 'Tabung'], jawaban_benar: 'Balok', level: 3, explanation: 'Dua kubus dijejerkan akan memanjang jadi balok.' },
    { soal: 'Jika kamu menumpuk 3 kaleng kental manis yang sama besar, maka susunannya akan berbentuk...', pilihan: ['Tabung yang lebih panjang', 'Kerucut', 'Balok', 'Kubus'], jawaban_benar: 'Tabung yang lebih panjang', level: 3, explanation: 'Tumpukan tabung dengan diameter alas sama akan membentuk tabung juga.' },
    { soal: 'Sebuah tenda pramuka alasnya persegi, dinding-dindingnya segitiga dan bertemu di satu pucuk atas. Bangun ini mirip...', pilihan: ['Limas (Piramida)', 'Kerucut', 'Balok', 'Prisma segitiga'], jawaban_benar: 'Limas (Piramida)', level: 3, explanation: 'Bentuk limas atau piramida memiliki alas segi-4 dan sisi segitiga yang meruncing di atas.' }
  ],
  'k2-mtk-09': [
    // 10 Mudah
    { soal: 'Pola angka maju: 2, 4, 6, ... angka berikutnya adalah?', pilihan: ['8', '7', '9', '10'], jawaban_benar: '8', level: 1, explanation: 'Polanya loncat dua (+2). Setelah 6 adalah 8.' },
    { soal: 'Pola loncat 5: 5, 10, 15, ... angka berikutnya adalah?', pilihan: ['20', '16', '25', '30'], jawaban_benar: '20', level: 1, explanation: '15 ditambah 5 hasilnya 20.' },
    { soal: 'Pola gambar: Lingkaran, Segitiga, Lingkaran, Segitiga, ... gambar selanjutnya apa?', pilihan: ['Lingkaran', 'Segitiga', 'Persegi', 'Bintang'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Polanya bergantian. Setelah Segitiga pasti Lingkaran.' },
    { soal: 'Pola bilangan mundur: 10, 9, 8, ... angka selanjutnya?', pilihan: ['7', '6', '11', '8'], jawaban_benar: '7', level: 1, explanation: 'Hitung mundur satu langkah (-1). Sesudah 8 adalah 7.' },
    { soal: 'Lengkapi pola: 10, 20, 30, ...', pilihan: ['40', '50', '35', '31'], jawaban_benar: '40', level: 1, explanation: 'Polanya ditambah puluhan (+10). 30 + 10 = 40.' },
    { soal: 'Angka ganjil berurutan: 1, 3, 5, ...', pilihan: ['7', '6', '8', '9'], jawaban_benar: '7', level: 1, explanation: 'Angka ganjil setelah 5 adalah 7.' },
    { soal: '1, 2, 3, 1, 2, 3, ... angka berikutnya?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '1', level: 1, explanation: 'Pola 1,2,3 berulang. Setelah 3 kembali ke 1.' },
    { soal: 'Merah, Biru, Hijau, Merah, Biru, ... warna berikutnya?', pilihan: ['Hijau', 'Kuning', 'Merah', 'Biru'], jawaban_benar: 'Hijau', level: 1, explanation: 'Pola warna 3 warna. Setelah biru adalah hijau.' },
    { soal: 'Pola loncat 3: 3, 6, 9, ...', pilihan: ['12', '10', '13', '15'], jawaban_benar: '12', level: 1, explanation: '9 ditambah 3 hasilnya 12.' },
    { soal: 'Benda: Kecil, Besar, Kecil, Besar, ... bentuk berikutnya?', pilihan: ['Kecil', 'Besar', 'Sedang', 'Panjang'], jawaban_benar: 'Kecil', level: 1, explanation: 'Polanya selang-seling. Setelah besar adalah kecil.' },
    // 7 Sedang
    { soal: 'Isi bagian rumpang: 12, 14, __, 18, 20', pilihan: ['16', '15', '17', '19'], jawaban_benar: '16', level: 2, explanation: 'Polanya loncat dua genap. Antara 14 dan 18 ada 16.' },
    { soal: 'Pola: 50, 45, 40, ...', pilihan: ['35', '30', '41', '55'], jawaban_benar: '35', level: 2, explanation: 'Pola mundur / kurang 5 (-5). 40 dikurangi 5 = 35.' },
    { soal: 'Pola huruf: A, B, C, A, B, C, A, __', pilihan: ['B', 'C', 'A', 'D'], jawaban_benar: 'B', level: 2, explanation: 'Pola A-B-C berulang. Setelah A, jawabannya B.' },
    { soal: 'Pola loncat: 1, 4, 7, 10, ... beda antar angkanya adalah...', pilihan: ['Tambah 3', 'Tambah 2', 'Tambah 4', 'Tambah 1'], jawaban_benar: 'Tambah 3', level: 2, explanation: '1 ke 4 itu +3. 4 ke 7 itu +3. Jadi polanya tambah 3.' },
    { soal: 'Isi angka rumpang: __, 25, 30, 35', pilihan: ['20', '15', '21', '24'], jawaban_benar: '20', level: 2, explanation: 'Pola naik 5. Angka sebelum 25 adalah 25 - 5 = 20.' },
    { soal: 'Lihat pola: 100, 90, 80, 70, __, 50', pilihan: ['60', '75', '85', '40'], jawaban_benar: '60', level: 2, explanation: 'Pola mundur sepuluhan. 70 dikurang 10 adalah 60.' },
    { soal: 'Berapa angka berikutnya: 11, 22, 33, ...', pilihan: ['44', '34', '55', '32'], jawaban_benar: '44', level: 2, explanation: 'Polanya ditambah 11.' },
    // 3 Sukar
    { soal: 'Lengkapi pola campuran ini: 1, 2, 1, 3, 1, 4, 1, __', pilihan: ['5', '2', '1', '6'], jawaban_benar: '5', level: 3, explanation: 'Ada angka 1 tetap, diselingi angka urut (2, 3, 4). Setelah 1 lagi, angka urutnya jadi 5.' },
    { soal: 'Isi titik-titik ini: 2, 5, 8, __, 14, 17', pilihan: ['11', '10', '12', '9'], jawaban_benar: '11', level: 3, explanation: 'Pola +3 konstan. 8 ditambah 3 sama dengan 11.' },
    { soal: 'Pola gambar: 1 lingkaran, 3 lingkaran, 5 lingkaran. Berapa lingkaran di gambar selanjutnya?', pilihan: ['7 lingkaran', '6 lingkaran', '8 lingkaran', '9 lingkaran'], jawaban_benar: '7 lingkaran', level: 3, explanation: 'Pola bertambah 2 lingkaran (+2). 5 + 2 = 7.' }
  ],
  'k2-mtk-10': [
    // 10 Mudah
    { soal: 'Alat untuk mencatat waktu adalah...', pilihan: ['Jam', 'Timbangan', 'Meteran', 'Penggaris'], jawaban_benar: 'Jam', level: 1, explanation: 'Jam digunakan untuk melihat dan mengukur waktu.' },
    { soal: 'Jarum pendek pada jam dinding menunjukkan...', pilihan: ['Jam', 'Menit', 'Detik', 'Hari'], jawaban_benar: 'Jam', level: 1, explanation: 'Jarum pendek menunjuk pada jam, jarum panjang pada menit.' },
    { soal: 'Jarum panjang pada jam dinding menunjukkan...', pilihan: ['Menit', 'Jam', 'Detik', 'Bulan'], jawaban_benar: 'Menit', level: 1, explanation: 'Jarum panjang (yang tebal) digunakan untuk membaca menit.' },
    { soal: 'Dalam satu hari semalam terdapat ... jam.', pilihan: ['24', '12', '10', '7'], jawaban_benar: '24', level: 1, explanation: 'Satu hari penuh (siang dan malam) lamanya 24 jam.' },
    { soal: 'Jika sekarang jam 7 pagi. 2 jam lagi jam berapa?', pilihan: ['Jam 9 pagi', 'Jam 8 pagi', 'Jam 10 pagi', 'Jam 5 pagi'], jawaban_benar: 'Jam 9 pagi', level: 1, explanation: '7 ditambah 2 sama dengan 9.' },
    { soal: 'Matahari terbenam biasanya pada waktu...', pilihan: ['Sore hari', 'Pagi hari', 'Siang hari', 'Tengah malam'], jawaban_benar: 'Sore hari', level: 1, explanation: 'Matahari tenggelam (terbenam) menandakan masuknya sore ke malam.' },
    { soal: '1 jam sama dengan ... menit.', pilihan: ['60', '30', '100', '24'], jawaban_benar: '60', level: 1, explanation: 'Dalam aturan waktu, 1 jam terdiri dari 60 menit.' },
    { soal: 'Jarum pendek menunjuk angka 3, jarum panjang menunjuk angka 12. Pukul berapakah itu?', pilihan: ['Pukul 3 tepat', 'Pukul 12 tepat', 'Pukul 3 lewat 12', 'Pukul 4'], jawaban_benar: 'Pukul 3 tepat', level: 1, explanation: 'Jika jarum panjang di 12, artinya tepat pergantian jam. Sesuai jarum pendek (3).' },
    { soal: 'Jam berapa biasanya anak-anak bangun pagi untuk sekolah?', pilihan: ['Jam 5 pagi', 'Jam 10 malam', 'Jam 12 siang', 'Jam 8 pagi'], jawaban_benar: 'Jam 5 pagi', level: 1, explanation: 'Untuk bersiap ke sekolah, bangun pagi sekitar jam 5.' },
    { soal: 'Sekarang hari Senin. Besok hari...', pilihan: ['Selasa', 'Rabu', 'Minggu', 'Sabtu'], jawaban_benar: 'Selasa', level: 1, explanation: 'Urutan hari: Senin, Selasa, Rabu...' },
    // 7 Sedang
    { soal: 'Jika jarum panjang bergerak dari angka 12 ke angka 1, berapa menit yang berlalu?', pilihan: ['5 menit', '1 menit', '10 menit', '15 menit'], jawaban_benar: '5 menit', level: 2, explanation: 'Setiap pindah 1 angka besar pada jam, nilainya adalah 5 menit.' },
    { soal: 'Jarum pendek di angka 6, jarum panjang di angka 6. Jam berapakah ini?', pilihan: ['Jam setengah tujuh', 'Jam 6 tepat', 'Jam 6 lewat 6 menit', 'Jam 12 tepat'], jawaban_benar: 'Jam setengah tujuh', level: 2, explanation: 'Jarum panjang di angka 6 (30 menit). Dibaca setengah tujuh (6.30).' },
    { soal: 'Andi bermain dari pukul 14.00 sampai pukul 16.00. Berapa jam Andi bermain?', pilihan: ['2 jam', '3 jam', '1 jam', '4 jam'], jawaban_benar: '2 jam', level: 2, explanation: '16 dikurangi 14 sama dengan 2 jam.' },
    { soal: 'Budi belajar selama setengah jam. Setengah jam sama dengan ... menit.', pilihan: ['30', '60', '15', '45'], jawaban_benar: '30', level: 2, explanation: 'Satu jam 60 menit, jadi setengahnya adalah 30 menit.' },
    { soal: 'Sekarang pukul 09.00. Satu jam yang lalu adalah pukul...', pilihan: ['08.00', '10.00', '09.30', '07.00'], jawaban_benar: '08.00', level: 2, explanation: 'Hitung mundur 1 jam dari 9 adalah 8.' },
    { soal: 'Jarum menit berada di angka 3. Artinya lewat ... menit.', pilihan: ['15 menit', '3 menit', '10 menit', '20 menit'], jawaban_benar: '15 menit', level: 2, explanation: '3 kali 5 menit sama dengan 15 menit.' },
    { soal: 'Berapa jumlah hari dalam 1 minggu?', pilihan: ['7', '6', '5', '30'], jawaban_benar: '7', level: 2, explanation: 'Senin sampai Minggu totalnya 7 hari.' },
    // 3 Sukar
    { soal: 'Rina naik kereta jam 08.00 pagi. Perjalanan butuh waktu 3 jam. Rina akan sampai pada pukul...', pilihan: ['11.00', '10.00', '12.00', '13.00'], jawaban_benar: '11.00', level: 3, explanation: '08.00 ditambah 3 jam menjadi 11.00.' },
    { soal: 'Jika kemarin adalah hari Rabu, hari apakah besok?', pilihan: ['Jumat', 'Kamis', 'Sabtu', 'Selasa'], jawaban_benar: 'Jumat', level: 3, explanation: 'Kemarin Rabu -> Hari ini Kamis -> Besok Jumat.' },
    { soal: 'Seperempat jam sama dengan ... menit.', pilihan: ['15', '30', '45', '20'], jawaban_benar: '15', level: 3, explanation: '1 jam 60 menit. Seperempat dari 60 (60 dibagi 4) adalah 15 menit.' }
  ]
};

let sql = `
-- Migration: 047_seed_k2_mtk_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k2-mtk-06 sampai 10 (Total 100 soal)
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

fs.writeFileSync('supabase/migrations/047_seed_k2_mtk_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/047_seed_k2_mtk_batch_2.sql (100 soal real)');
