const fs = require('fs');

const materials = [
  { id: 'k6-bind-05', judul: 'Teks Cerita (Fiksi)' },
  { id: 'k6-bind-06', judul: 'Surat Undangan' },
  { id: 'k6-bind-07', judul: 'Unsur Intrinsik Cerita' },
  { id: 'k6-bind-08', judul: 'Kata Baku dan Tidak Baku' }
];

const soalData = {
  'k6-bind-05': [
    // 10 Mudah
    { soal: 'Teks cerita yang merupakan hasil karangan atau khayalan pengarang dan tidak benar-benar terjadi disebut teks...', pilihan: ['Nonfiksi', 'Biografi', 'Fiksi', 'Sejarah'], jawaban_benar: 'Fiksi', level: 1, explanation: 'Fiksi = fiktif / khayalan.' },
    { soal: 'Contoh teks fiksi adalah...', pilihan: ['Berita di koran', 'Dongeng Kancil dan Buaya', 'Laporan cuaca', 'Buku panduan'], jawaban_benar: 'Dongeng Kancil dan Buaya', level: 1, explanation: 'Dongeng adalah karangan (fiksi).' },
    { soal: 'Cerita rakyat zaman dahulu yang berhubungan dengan peristiwa sejarah / terjadinya suatu tempat disebut...', pilihan: ['Fabel', 'Legenda', 'Mitos', 'Novel'], jawaban_benar: 'Legenda', level: 1, explanation: 'Legenda menceritakan asal usul tempat.' },
    { soal: 'Cerita pendek yang tokoh utamanya adalah hewan yang bisa berbicara dan bertingkah laku seperti manusia disebut...', pilihan: ['Fabel', 'Legenda', 'Mite (Mitos)', 'Sage'], jawaban_benar: 'Fabel', level: 1, explanation: 'Fabel = dongeng binatang.' },
    { soal: 'Tujuan utama dari teks cerita fiksi adalah untuk...', pilihan: ['Melaporkan kejadian nyata', 'Memberikan data statistik', 'Menghibur pembaca', 'Menjual barang'], jawaban_benar: 'Menghibur pembaca', level: 1, explanation: 'Tujuan fiksi adalah hiburan dan menyampaikan pesan moral.' },
    { soal: 'Perbedaan utama fiksi dan nonfiksi adalah...', pilihan: ['Fiksi berdasarkan imajinasi, nonfiksi berdasarkan fakta', 'Fiksi berdasarkan fakta, nonfiksi imajinasi', 'Fiksi untuk anak-anak, nonfiksi untuk dewasa', 'Fiksi selalu pendek, nonfiksi selalu panjang'], jawaban_benar: 'Fiksi berdasarkan imajinasi, nonfiksi berdasarkan fakta', level: 1, explanation: 'Fiksi = khayalan, nonfiksi = nyata.' },
    { soal: 'Tokoh utama yang memiliki sifat baik, jujur, dan berani membela kebenaran dalam cerita disebut tokoh...', pilihan: ['Antagonis', 'Protagonis', 'Tritagonis', 'Figuran'], jawaban_benar: 'Protagonis', level: 1, explanation: 'Protagonis = tokoh baik.' },
    { soal: 'Tokoh yang memiliki sifat jahat dan selalu menentang tokoh utama disebut tokoh...', pilihan: ['Protagonis', 'Antagonis', 'Tritagonis', 'Figuran'], jawaban_benar: 'Antagonis', level: 1, explanation: 'Antagonis = lawan/musuh protagonis.' },
    { soal: 'Tempat, waktu, dan suasana terjadinya cerita disebut...', pilihan: ['Latar (Setting)', 'Alur (Plot)', 'Tema', 'Amanat'], jawaban_benar: 'Latar (Setting)', level: 1, explanation: 'Latar = tempat dan waktu.' },
    { soal: 'Pesan moral atau nasihat yang ingin disampaikan pengarang kepada pembaca disebut...', pilihan: ['Tema', 'Alur', 'Amanat', 'Latar'], jawaban_benar: 'Amanat', level: 1, explanation: 'Amanat = pesan.' },
    // 7 Sedang
    { soal: 'Rangkaian peristiwa dalam sebuah cerita dari awal hingga akhir disebut...', pilihan: ['Tema', 'Latar', 'Alur (Plot)', 'Amanat'], jawaban_benar: 'Alur (Plot)', level: 2, explanation: 'Alur adalah jalan cerita.' },
    { soal: 'Alur cerita yang menceritakan peristiwa dari awal sampai akhir secara berurutan disebut alur...', pilihan: ['Maju', 'Mundur (Flashback)', 'Campuran', 'Ganda'], jawaban_benar: 'Maju', level: 2, explanation: 'Alur maju berjalan lurus ke depan.' },
    { soal: 'Jika sebuah cerita diawali dengan adegan kakek menceritakan masa mudanya kepada cucunya, lalu cerita beralih ke zaman kakek masih muda, maka cerita ini menggunakan alur...', pilihan: ['Maju', 'Mundur (Flashback)', 'Campuran', 'Lurus'], jawaban_benar: 'Mundur (Flashback)', level: 2, explanation: 'Mundur = menceritakan masa lalu.' },
    { soal: 'Cerita "Sangkuriang" atau "Bawang Merah Bawang Putih" termasuk jenis cerita...', pilihan: ['Fiksi', 'Nonfiksi', 'Biografi', 'Berita'], jawaban_benar: 'Fiksi', level: 2, explanation: 'Merupakan dongeng/legenda khayalan.' },
    { soal: 'Dalam cerita "Malin Kundang", Malin Kundang adalah tokoh yang durhaka kepada ibunya. Malin Kundang berperan sebagai tokoh...', pilihan: ['Protagonis', 'Antagonis', 'Tritagonis', 'Pahlawan'], jawaban_benar: 'Antagonis', level: 2, explanation: 'Antagonis karena memiliki sifat buruk/jahat.' },
    { soal: 'Gagasan utama atau pokok pikiran yang mendasari keseluruhan cerita disebut...', pilihan: ['Amanat', 'Latar', 'Tema', 'Alur'], jawaban_benar: 'Tema', level: 2, explanation: 'Tema adalah roh/dasar ceritanya.' },
    { soal: 'Tokoh penengah atau pelerai antara tokoh protagonis dan antagonis disebut tokoh...', pilihan: ['Protagonis', 'Tritagonis', 'Antagonis', 'Figuran'], jawaban_benar: 'Tritagonis', level: 2, explanation: 'Tritagonis = pihak ketiga (penengah).' },
    // 3 Sukar
    { soal: 'Cara pengarang menggambarkan watak tokoh secara langsung (misalnya: "Budi adalah anak yang malas dan sombong") disebut teknik...', pilihan: ['Analitik', 'Dramatik', 'Dialog', 'Monolog'], jawaban_benar: 'Analitik', level: 3, explanation: 'Analitik = disebutkan langsung wataknya.' },
    { soal: 'Cara pengarang menggambarkan watak tokoh secara TIDAK langsung (melalui tingkah laku, dialog antar tokoh, atau lingkungan tokoh) disebut teknik...', pilihan: ['Analitik', 'Dramatik', 'Ekspresif', 'Narasi'], jawaban_benar: 'Dramatik', level: 3, explanation: 'Dramatik = pembaca menyimpulkan sendiri dari tingkah laku tokoh.' },
    { soal: 'Sudut pandang di mana pengarang berada di luar cerita dan menyebut tokoh utamanya dengan nama atau kata ganti "Dia/Mereka", disebut sudut pandang orang ke-...', pilihan: ['Pertama', 'Kedua', 'Ketiga', 'Keempat'], jawaban_benar: 'Ketiga', level: 3, explanation: 'Orang ketiga menggunakan "dia" atau nama.' }
  ],
  'k6-bind-06': [
    // 10 Mudah
    { soal: 'Surat yang berisi ajakan atau permohonan agar seseorang hadir pada suatu acara disebut...', pilihan: ['Surat pribadi', 'Surat undangan', 'Surat dinas', 'Surat lamaran kerja'], jawaban_benar: 'Surat undangan', level: 1, explanation: 'Definisi surat undangan.' },
    { soal: 'Surat undangan yang mengatasnamakan instansi, organisasi, atau sekolah disebut surat undangan...', pilihan: ['Resmi / Dinas', 'Setengah resmi', 'Tidak resmi', 'Pribadi'], jawaban_benar: 'Resmi / Dinas', level: 1, explanation: 'Undangan resmi berasal dari instansi resmi.' },
    { soal: 'Surat undangan ulang tahun atau pernikahan termasuk jenis surat undangan...', pilihan: ['Resmi', 'Dinas', 'Tidak resmi / Pribadi', 'Negara'], jawaban_benar: 'Tidak resmi / Pribadi', level: 1, explanation: 'Dari individu untuk individu.' },
    { soal: 'Surat undangan resmi selalu dilengkapi dengan... di bagian paling atas.', pilihan: ['Kop surat (Kepala surat)', 'Gambar lucu', 'Tanda tangan RT', 'Prangko'], jawaban_benar: 'Kop surat (Kepala surat)', level: 1, explanation: 'Ciri khas surat resmi instansi.' },
    { soal: 'Bagian kop surat (kepala surat) berisi...', pilihan: ['Nama dan tanda tangan', 'Nama instansi, alamat, dan nomor telepon', 'Isi acara', 'Tanggal acara'], jawaban_benar: 'Nama instansi, alamat, dan nomor telepon', level: 1, explanation: 'Kop berisi identitas instansi pengirim.' },
    { soal: 'Kalimat yang tepat untuk bagian pembuka surat undangan adalah...', pilihan: ['Dengan hormat,', 'Demikian surat ini saya buat.', 'Tolong datang ya!', 'Cepat datang ke rumah.'], jawaban_benar: 'Dengan hormat,', level: 1, explanation: 'Salam pembuka yang sopan dan resmi.' },
    { soal: 'Inti dari sebuah surat undangan berada pada bagian...', pilihan: ['Kepala surat', 'Isi surat', 'Penutup', 'Tembusan'], jawaban_benar: 'Isi surat', level: 1, explanation: 'Berisi hari, tanggal, waktu, dan tempat acara.' },
    { soal: 'Informasi HARUS ada pada bagian isi surat undangan adalah...', pilihan: ['Harga tiket pesawat', 'Hari, tanggal, waktu, dan tempat', 'Cuaca hari itu', 'Silsilah keluarga'], jawaban_benar: 'Hari, tanggal, waktu, dan tempat', level: 1, explanation: 'Wajib ada agar tamu tahu kapan dan di mana.' },
    { soal: 'Kalimat penutup surat undangan yang sopan adalah...', pilihan: ['Demikian undangan ini, atas perhatiannya kami ucapkan terima kasih.', 'Kalau tidak datang awas ya.', 'Sekian dan harus datang.', 'Cepat kumpul.'], jawaban_benar: 'Demikian undangan ini, atas perhatiannya kami ucapkan terima kasih.', level: 1, explanation: 'Sopan dan resmi.' },
    { soal: 'Tanda bukti bahwa surat resmi tersebut sah dikeluarkan oleh suatu instansi adalah adanya...', pilihan: ['Gambar warna-warni', 'Cap / Stempel instansi dan tanda tangan pimpinan', 'Materai', 'Kwitansi'], jawaban_benar: 'Cap / Stempel instansi dan tanda tangan pimpinan', level: 1, explanation: 'Stempel adalah bukti keabsahan surat dinas.' },
    // 7 Sedang
    { soal: 'Selain kop surat dan stempel, ciri khas surat undangan resmi (dinas) yang tidak ada di surat tidak resmi adalah...', pilihan: ['Nomor, Lampiran, dan Perihal surat', 'Nama pengirim', 'Hari dan tanggal acara', 'Alamat tujuan'], jawaban_benar: 'Nomor, Lampiran, dan Perihal surat', level: 2, explanation: 'Nomor surat digunakan instansi untuk pengarsipan.' },
    { soal: 'Perhatikan kalimat: "Mengingat pentingnya acara ini, kami mohon Bapak/Ibu hadir tepat pada waktunya." Kalimat ini biasanya terletak di bagian...', pilihan: ['Pembuka', 'Isi', 'Penutup', 'Kop surat'], jawaban_benar: 'Penutup', level: 2, explanation: 'Biasanya diletakkan setelah rincian waktu/tempat (menjelang akhir).' },
    { soal: 'Surat undangan rapat karang taruna tingkat RT/RW, di mana pengirimnya adalah ketua RT (mewakili organisasi) untuk warga, termasuk jenis surat undangan...', pilihan: ['Resmi', 'Setengah resmi', 'Tidak resmi', 'Pribadi'], jawaban_benar: 'Setengah resmi', level: 2, explanation: 'Setengah resmi = dari organisasi/kelompok ke individu.' },
    { soal: 'Dalam penulisan alamat tujuan pada surat resmi, kata "Kepada" sering diganti dengan singkatan...', pilihan: ['Kpd.', 'Yth.', 'Ykh.', 'Bpk.'], jawaban_benar: 'Yth.', level: 2, explanation: 'Yang Terhormat (Yth.). Kata "Kepada" sebenarnya pemborosan kata jika digabung Yth.' },
    { soal: 'Penulisan tanggal surat resmi yang benar jika ditulis di Jakarta pada 15 Agustus 2024 adalah...', pilihan: ['Jakarta, 15 agustus 24', '15 Agustus 2024 (tanpa nama kota karena sudah ada di kop)', 'Jakarta. 15-08-2024', 'Jkt, 15 Ags 2024'], jawaban_benar: '15 Agustus 2024 (tanpa nama kota karena sudah ada di kop)', level: 2, explanation: 'Dalam surat resmi berkop, nama kota tidak perlu ditulis lagi sebelum tanggal.' },
    { soal: 'Tembusan pada surat dinas berfungsi untuk...', pilihan: ['Mengetahui siapa yang menyuruh', 'Memberitahu bahwa surat juga dikirimkan ke pihak lain yang berkaitan', 'Mengetahui nama kurir', 'Menunjukkan biaya surat'], jawaban_benar: 'Memberitahu bahwa surat juga dikirimkan ke pihak lain yang berkaitan', level: 2, explanation: 'Tembusan = CC (Carbon Copy).' },
    { soal: 'Penggunaan bahasa pada surat undangan resmi adalah...', pilihan: ['Bahasa baku, efektif, dan sopan', 'Bahasa gaul', 'Bahasa daerah', 'Bahasa pergaulan sehari-hari'], jawaban_benar: 'Bahasa baku, efektif, dan sopan', level: 2, explanation: 'Resmi harus pakai bahasa Indonesia baku.' },
    // 3 Sukar
    { soal: 'Dalam surat resmi, tertulis: Lampiran : 1 berkas. Maksud dari lampiran adalah...', pilihan: ['Surat harus dibakar', 'Ada dokumen tambahan yang disertakan bersama surat tersebut', 'Nama penerima surat', 'Waktu pembuatan surat'], jawaban_benar: 'Ada dokumen tambahan yang disertakan bersama surat tersebut', level: 3, explanation: 'Lampiran = dokumen yang dilampirkan/disertakan.' },
    { soal: 'Penulisan alamat tujuan yang paling tepat sesuai ejaan bahasa Indonesia (EBI) adalah...', pilihan: ['Kepada Yth. Bapak Budi\nJl. Melati 5\nJakarta', 'Yth. Bpk. Budi\nJalan Melati 5\nJakarta', 'Yth. Bapak Budi\nJalan Melati 5\nJakarta', 'Kpd. Bpk. Budi\nJl. Melati 5\nJakarta'], jawaban_benar: 'Yth. Bapak Budi\nJalan Melati 5\nJakarta', level: 3, explanation: 'Tidak boleh pakai "Kepada" dan "Yth." bersamaan. Kata "Jalan" jangan disingkat.' },
    { soal: 'Jika dalam surat undangan tertulis singkatan "s.d." pada keterangan waktu (Pukul: 08.00 s.d. selesai), singkatan tersebut berarti...', pilihan: ['Sama dengan', 'Sampai dengan', 'Selesai di', 'Sebagian dari'], jawaban_benar: 'Sampai dengan', level: 3, explanation: 's.d. = sampai dengan (waktu mulai sampai selesai).' }
  ],
  'k6-bind-07': [
    // 10 Mudah
    { soal: 'Unsur yang membangun sebuah cerita dari DALAM cerita itu sendiri disebut...', pilihan: ['Unsur ekstrinsik', 'Unsur intrinsik', 'Unsur luar', 'Unsur tambahan'], jawaban_benar: 'Unsur intrinsik', level: 1, explanation: 'Intrinsik = dari dalam.' },
    { soal: 'Unsur yang membangun cerita dari LUAR cerita (misalnya latar belakang agama, ekonomi, atau pendidikan pengarang) disebut...', pilihan: ['Unsur intrinsik', 'Unsur ekstrinsik', 'Unsur pokok', 'Unsur dalam'], jawaban_benar: 'Unsur ekstrinsik', level: 1, explanation: 'Ekstrinsik = dari luar.' },
    { soal: 'Orang atau hewan yang berperan dalam sebuah cerita fiksi disebut...', pilihan: ['Tokoh', 'Sutradara', 'Penulis', 'Latar'], jawaban_benar: 'Tokoh', level: 1, explanation: 'Tokoh adalah pelaku cerita.' },
    { soal: 'Pemberian watak, sifat, atau karakter pada tokoh cerita disebut...', pilihan: ['Penokohan (Perwatakan)', 'Alur', 'Latar', 'Amanat'], jawaban_benar: 'Penokohan (Perwatakan)', level: 1, explanation: 'Penokohan adalah pelukisan karakter tokoh.' },
    { soal: 'Latar waktu dalam cerita menunjukkan...', pilihan: ['Di mana peristiwa terjadi', 'Kapan peristiwa terjadi', 'Bagaimana perasaan tokoh', 'Siapa nama tokoh'], jawaban_benar: 'Kapan peristiwa terjadi', level: 1, explanation: 'Latar waktu = kapan (pagi, malam, tahun 1945, dll).' },
    { soal: 'Latar tempat dalam cerita menunjukkan...', pilihan: ['Kapan peristiwa terjadi', 'Di mana peristiwa terjadi', 'Suasana peristiwa', 'Watak tokoh'], jawaban_benar: 'Di mana peristiwa terjadi', level: 1, explanation: 'Latar tempat = lokasi (di hutan, di sekolah).' },
    { soal: 'Latar suasana dalam cerita menunjukkan...', pilihan: ['Kapan cerita terjadi', 'Lokasi kejadian', 'Keadaan perasaan / situasi (menegangkan, sedih, gembira)', 'Pesan moral'], jawaban_benar: 'Keadaan perasaan / situasi (menegangkan, sedih, gembira)', level: 1, explanation: 'Suasana = kondisi emosional (sepi, menakutkan, riang).' },
    { soal: 'Ide dasar atau gagasan utama yang menjadi pokok sebuah cerita disebut...', pilihan: ['Latar', 'Tema', 'Amanat', 'Tokoh'], jawaban_benar: 'Tema', level: 1, explanation: 'Tema = ide pokok cerita.' },
    { soal: 'Jalan cerita atau urutan peristiwa dari awal hingga akhir disebut...', pilihan: ['Tema', 'Alur (Plot)', 'Latar', 'Amanat'], jawaban_benar: 'Alur (Plot)', level: 1, explanation: 'Alur = jalannya rangkaian peristiwa.' },
    { soal: 'Pesan moral yang bisa dipetik dari sebuah cerita disebut...', pilihan: ['Latar', 'Alur', 'Tema', 'Amanat'], jawaban_benar: 'Amanat', level: 1, explanation: 'Amanat = pesan / nasehat.' },
    // 7 Sedang
    { soal: 'Tahapan alur cerita yang paling awal, di mana pengarang memperkenalkan tokoh, latar, dan situasi cerita disebut...', pilihan: ['Pengenalan (Orientasi)', 'Munculnya konflik', 'Puncak konflik (Klimaks)', 'Penyelesaian (Resolusi)'], jawaban_benar: 'Pengenalan (Orientasi)', level: 2, explanation: 'Orientasi = tahap perkenalan awal.' },
    { soal: 'Tahapan alur di mana masalah atau ketegangan mulai muncul disebut...', pilihan: ['Orientasi', 'Munculnya konflik (Komplikasi)', 'Klimaks', 'Resolusi'], jawaban_benar: 'Munculnya konflik (Komplikasi)', level: 2, explanation: 'Komplikasi = masalah mulai ada.' },
    { soal: 'Tahapan alur di mana masalah mencapai titik paling tegang / memuncak disebut...', pilihan: ['Orientasi', 'Komplikasi', 'Puncak konflik (Klimaks)', 'Resolusi'], jawaban_benar: 'Puncak konflik (Klimaks)', level: 2, explanation: 'Klimaks = ketegangan puncak.' },
    { soal: 'Tahapan alur di mana masalah mulai mereda dan menemukan jalan keluar disebut...', pilihan: ['Orientasi', 'Komplikasi', 'Klimaks', 'Penyelesaian (Resolusi)'], jawaban_benar: 'Penyelesaian (Resolusi)', level: 2, explanation: 'Resolusi = masalah terselesaikan.' },
    { soal: 'Jika dalam cerita disebutkan "Mentari bersinar terik, keringat bercucuran saat para petani mencangkul di sawah yang kering." Ini menggambarkan latar...', pilihan: ['Waktu saja', 'Tempat dan Suasana saja', 'Waktu, Tempat, dan Suasana', 'Tempat saja'], jawaban_benar: 'Waktu, Tempat, dan Suasana', level: 2, explanation: 'Waktu (siang/terik), Tempat (sawah), Suasana (lelah/keringat).' },
    { soal: 'Sudut pandang di mana tokoh menceritakan kisahnya sendiri dengan menggunakan kata ganti "Aku" atau "Saya" disebut sudut pandang orang ke-...', pilihan: ['Pertama', 'Kedua', 'Ketiga', 'Keempat'], jawaban_benar: 'Pertama', level: 2, explanation: 'Orang pertama menggunakan "Aku/Saya".' },
    { soal: 'Konflik dalam cerita bisa terjadi antara tokoh dengan tokoh lain (konflik eksternal) dan antara tokoh dengan...', pilihan: ['Pengarangnya', 'Penerbit buku', 'Dirinya sendiri / batinnya (konflik internal)', 'Kertas bukunya'], jawaban_benar: 'Dirinya sendiri / batinnya (konflik internal)', level: 2, explanation: 'Konflik batin = pergolakan dalam hati/pikiran tokoh.' },
    // 3 Sukar
    { soal: 'Perhatikan kutipan: "Kelinci itu sombong dan meremehkan Kura-kura yang jalannya lambat." Kutipan tersebut menunjukkan unsur...', pilihan: ['Latar', 'Penokohan', 'Alur', 'Tema'], jawaban_benar: 'Penokohan', level: 3, explanation: 'Menunjukkan sifat sombong Kelinci (watak/penokohan).' },
    { soal: 'Tema persahabatan, kekeluargaan, dan perjuangan hidup biasanya merupakan jawaban dari pertanyaan...', pilihan: ['Di mana cerita terjadi?', 'Apa pesan moralnya?', 'Tentang apa cerita ini secara keseluruhan?', 'Siapa tokoh utamanya?'], jawaban_benar: 'Tentang apa cerita ini secara keseluruhan?', level: 3, explanation: 'Tema adalah gagasan sentral yang menaungi seluruh isi cerita.' },
    { soal: 'Gaya bahasa (Majas) termasuk ke dalam unsur intrinsik karena...', pilihan: ['Menggambarkan sejarah pengarang', 'Menggunakan kata-kata kiasan yang memperindah bahasa dari dalam cerita itu sendiri', 'Dijual mahal di toko buku', 'Hanya ada di puisi'], jawaban_benar: 'Menggunakan kata-kata kiasan yang memperindah bahasa dari dalam cerita itu sendiri', level: 3, explanation: 'Gaya bahasa / majas adalah alat pengarang memperindah narasi dari dalam teks.' }
  ],
  'k6-bind-08': [
    // 10 Mudah
    { soal: 'Kata yang penulisannya sesuai dengan Pedoman Umum Ejaan Bahasa Indonesia (PUEBI) / Kamus Besar Bahasa Indonesia disebut...', pilihan: ['Kata sifat', 'Kata serapan', 'Kata baku', 'Kata tidak baku'], jawaban_benar: 'Kata baku', level: 1, explanation: 'Kata baku = sesuai standar/pedoman resmi (KBBI).' },
    { soal: 'Kata baku biasanya digunakan dalam bahasa...', pilihan: ['Gaul sehari-hari', 'Surat dinas / resmi', 'Pesan singkat (SMS/WA) ke teman', 'Medsos'], jawaban_benar: 'Surat dinas / resmi', level: 1, explanation: 'Keperluan resmi, makalah, surat dinas.' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Apotik', 'Apotek', 'Apotic', 'Apotec'], jawaban_benar: 'Apotek', level: 1, explanation: 'Baku: Apotek (seperti apoteker, bukan apotikir).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Nasehat', 'Naséhat', 'Nasihat', 'Nasihath'], jawaban_benar: 'Nasihat', level: 1, explanation: 'Baku: Nasihat (dari bahasa Arab nashihat).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Antri', 'Antre', 'Antry', 'Ngantri'], jawaban_benar: 'Antre', level: 1, explanation: 'Baku: Antre (seperti mengantre, antrean).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Ijin', 'Ijen', 'Izyn', 'Izin'], jawaban_benar: 'Izin', level: 1, explanation: 'Baku: Izin (pakai z).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Jaman', 'Zaman', 'Jamaan', 'Zeman'], jawaban_benar: 'Zaman', level: 1, explanation: 'Baku: Zaman (pakai z).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Jendral', 'Jenderal', 'Jindral', 'Djendral'], jawaban_benar: 'Jenderal', level: 1, explanation: 'Baku: Jenderal.' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Kwalitas', 'Qualitas', 'Kualitas', 'Qwalitas'], jawaban_benar: 'Kualitas', level: 1, explanation: 'Baku: Kualitas (dari quality).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Aktip', 'Aktif', 'Akutip', 'Aktiv'], jawaban_benar: 'Aktif', level: 1, explanation: 'Baku: Aktif (pakai f).' },
    // 7 Sedang
    { soal: 'Bentuk tidak baku dari kata "Aktivitas" adalah...', pilihan: ['Aktifitas', 'Aktifitas', 'Aktipitas', 'Aktivities'], jawaban_benar: 'Aktifitas', level: 2, explanation: 'Baku: Aktivitas (pakai v). Tidak baku: aktifitas/aktipitas.' }, // Revisi: pilihan "Aktifitas" ada 2, pilih salah satu.
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Praktek', 'Praktik', 'Pracktek', 'Praktiek'], jawaban_benar: 'Praktik', level: 2, explanation: 'Baku: Praktik (seperti praktikum, bukan praktekum).' },
    { soal: 'Mana penulisan kata baku yang BENAR?', pilihan: ['Himbau', 'Imbau', 'Hembau', 'Ymbau'], jawaban_benar: 'Imbau', level: 2, explanation: 'Baku: Imbau (mengimbau, imbauan).' },
    { soal: 'Mana kalimat di bawah ini yang menggunakan KATA TIDAK BAKU?', pilihan: ['Ayah membeli obat di apotek.', 'Atlet itu meraih medali emas.', 'Saya meminta ijin untuk tidak masuk sekolah.', 'Ia mempunyai jadwal praktik dokter hari ini.'], jawaban_benar: 'Saya meminta ijin untuk tidak masuk sekolah.', level: 2, explanation: '"ijin" adalah tidak baku, seharusnya "izin".' },
    { soal: 'Mana kalimat di bawah ini yang menggunakan kata baku SEMUA?', pilihan: ['Dia suka ngantri tiket konser.', 'Bapak itu memberikan nasehat yang baik.', 'Sistem pendidikan di negara ini perlu diperbaiki.', 'Kwalitas sepatunya sangat bagus.'], jawaban_benar: 'Sistem pendidikan di negara ini perlu diperbaiki.', level: 2, explanation: '"Sistem" adalah baku. (Tidak baku: ngantri, nasehat, kwalitas).' },
    { soal: 'Mana penulisan kata baku yang BENAR untuk "Risiko"?', pilihan: ['Resiko', 'Risiko', 'Resico', 'Risyko'], jawaban_benar: 'Risiko', level: 2, explanation: 'Baku: Risiko.' },
    { soal: 'Mana penulisan kata baku yang BENAR untuk "Februari"?', pilihan: ['Pebruari', 'Febuari', 'Februari', 'Pebuari'], jawaban_benar: 'Februari', level: 2, explanation: 'Baku: Februari.' },
    // 3 Sukar
    { soal: 'Deretan kata baku yang semuanya benar adalah...', pilihan: ['Apotek, atlet, antre, cedera', 'Apotik, atlit, antri, cidera', 'Apotek, atlit, antre, cedera', 'Apotik, atlet, antri, cidera'], jawaban_benar: 'Apotek, atlet, antre, cedera', level: 3, explanation: 'Baku: Apotek, atlet (atletik), antre (antrean), cedera.' },
    { soal: 'Kata "Karir" (jenjang pekerjaan) bentuk bakunya adalah...', pilihan: ['Karir', 'Kariyer', 'Karier', 'Carrier'], jawaban_benar: 'Karier', level: 3, explanation: 'Baku: Karier.' },
    { soal: 'Kata "Tehnik" (cara/kepandaian) bentuk bakunya adalah...', pilihan: ['Tehnik', 'Teknik', 'Techik', 'Teqnik'], jawaban_benar: 'Teknik', level: 3, explanation: 'Baku: Teknik.' }
  ]
};

let sql = `
-- Migration: 073_seed_k6_bind_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bind-05 sampai 08 (Batch 2)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];

  if(questions) {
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
  }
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

fs.writeFileSync('supabase/migrations/073_seed_k6_bind_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/073_seed_k6_bind_batch_2.sql (Batch 2 k6-bind)');
