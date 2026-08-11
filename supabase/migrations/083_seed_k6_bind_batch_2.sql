
-- Migration: 073_seed_k6_bind_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bind-05 sampai 08 (Batch 2)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-bind-05-01', 'k6-bind-05', 'choose_correct', 'Teks cerita yang merupakan hasil karangan atau khayalan pengarang dan tidak benar-benar terjadi disebut teks...', '["Nonfiksi","Biografi","Fiksi","Sejarah"]'::jsonb, '"Fiksi"'::jsonb, 1, 10, 'Fiksi = fiktif / khayalan.'
  ),
(
    'k6-bind-05-02', 'k6-bind-05', 'choose_correct', 'Contoh teks fiksi adalah...', '["Berita di koran","Dongeng Kancil dan Buaya","Laporan cuaca","Buku panduan"]'::jsonb, '"Dongeng Kancil dan Buaya"'::jsonb, 1, 10, 'Dongeng adalah karangan (fiksi).'
  ),
(
    'k6-bind-05-03', 'k6-bind-05', 'choose_correct', 'Cerita rakyat zaman dahulu yang berhubungan dengan peristiwa sejarah / terjadinya suatu tempat disebut...', '["Fabel","Legenda","Mitos","Novel"]'::jsonb, '"Legenda"'::jsonb, 1, 10, 'Legenda menceritakan asal usul tempat.'
  ),
(
    'k6-bind-05-04', 'k6-bind-05', 'choose_correct', 'Cerita pendek yang tokoh utamanya adalah hewan yang bisa berbicara dan bertingkah laku seperti manusia disebut...', '["Fabel","Legenda","Mite (Mitos)","Sage"]'::jsonb, '"Fabel"'::jsonb, 1, 10, 'Fabel = dongeng binatang.'
  ),
(
    'k6-bind-05-05', 'k6-bind-05', 'choose_correct', 'Tujuan utama dari teks cerita fiksi adalah untuk...', '["Melaporkan kejadian nyata","Memberikan data statistik","Menghibur pembaca","Menjual barang"]'::jsonb, '"Menghibur pembaca"'::jsonb, 1, 10, 'Tujuan fiksi adalah hiburan dan menyampaikan pesan moral.'
  ),
(
    'k6-bind-05-06', 'k6-bind-05', 'choose_correct', 'Perbedaan utama fiksi dan nonfiksi adalah...', '["Fiksi berdasarkan imajinasi, nonfiksi berdasarkan fakta","Fiksi berdasarkan fakta, nonfiksi imajinasi","Fiksi untuk anak-anak, nonfiksi untuk dewasa","Fiksi selalu pendek, nonfiksi selalu panjang"]'::jsonb, '"Fiksi berdasarkan imajinasi, nonfiksi berdasarkan fakta"'::jsonb, 1, 10, 'Fiksi = khayalan, nonfiksi = nyata.'
  ),
(
    'k6-bind-05-07', 'k6-bind-05', 'choose_correct', 'Tokoh utama yang memiliki sifat baik, jujur, dan berani membela kebenaran dalam cerita disebut tokoh...', '["Antagonis","Protagonis","Tritagonis","Figuran"]'::jsonb, '"Protagonis"'::jsonb, 1, 10, 'Protagonis = tokoh baik.'
  ),
(
    'k6-bind-05-08', 'k6-bind-05', 'choose_correct', 'Tokoh yang memiliki sifat jahat dan selalu menentang tokoh utama disebut tokoh...', '["Protagonis","Antagonis","Tritagonis","Figuran"]'::jsonb, '"Antagonis"'::jsonb, 1, 10, 'Antagonis = lawan/musuh protagonis.'
  ),
(
    'k6-bind-05-09', 'k6-bind-05', 'choose_correct', 'Tempat, waktu, dan suasana terjadinya cerita disebut...', '["Latar (Setting)","Alur (Plot)","Tema","Amanat"]'::jsonb, '"Latar (Setting)"'::jsonb, 1, 10, 'Latar = tempat dan waktu.'
  ),
(
    'k6-bind-05-10', 'k6-bind-05', 'choose_correct', 'Pesan moral atau nasihat yang ingin disampaikan pengarang kepada pembaca disebut...', '["Tema","Alur","Amanat","Latar"]'::jsonb, '"Amanat"'::jsonb, 1, 10, 'Amanat = pesan.'
  ),
(
    'k6-bind-05-11', 'k6-bind-05', 'choose_correct', 'Rangkaian peristiwa dalam sebuah cerita dari awal hingga akhir disebut...', '["Tema","Latar","Alur (Plot)","Amanat"]'::jsonb, '"Alur (Plot)"'::jsonb, 2, 10, 'Alur adalah jalan cerita.'
  ),
(
    'k6-bind-05-12', 'k6-bind-05', 'choose_correct', 'Alur cerita yang menceritakan peristiwa dari awal sampai akhir secara berurutan disebut alur...', '["Maju","Mundur (Flashback)","Campuran","Ganda"]'::jsonb, '"Maju"'::jsonb, 2, 10, 'Alur maju berjalan lurus ke depan.'
  ),
(
    'k6-bind-05-13', 'k6-bind-05', 'choose_correct', 'Jika sebuah cerita diawali dengan adegan kakek menceritakan masa mudanya kepada cucunya, lalu cerita beralih ke zaman kakek masih muda, maka cerita ini menggunakan alur...', '["Maju","Mundur (Flashback)","Campuran","Lurus"]'::jsonb, '"Mundur (Flashback)"'::jsonb, 2, 10, 'Mundur = menceritakan masa lalu.'
  ),
(
    'k6-bind-05-14', 'k6-bind-05', 'choose_correct', 'Cerita "Sangkuriang" atau "Bawang Merah Bawang Putih" termasuk jenis cerita...', '["Fiksi","Nonfiksi","Biografi","Berita"]'::jsonb, '"Fiksi"'::jsonb, 2, 10, 'Merupakan dongeng/legenda khayalan.'
  ),
(
    'k6-bind-05-15', 'k6-bind-05', 'choose_correct', 'Dalam cerita "Malin Kundang", Malin Kundang adalah tokoh yang durhaka kepada ibunya. Malin Kundang berperan sebagai tokoh...', '["Protagonis","Antagonis","Tritagonis","Pahlawan"]'::jsonb, '"Antagonis"'::jsonb, 2, 10, 'Antagonis karena memiliki sifat buruk/jahat.'
  ),
(
    'k6-bind-05-16', 'k6-bind-05', 'choose_correct', 'Gagasan utama atau pokok pikiran yang mendasari keseluruhan cerita disebut...', '["Amanat","Latar","Tema","Alur"]'::jsonb, '"Tema"'::jsonb, 2, 10, 'Tema adalah roh/dasar ceritanya.'
  ),
(
    'k6-bind-05-17', 'k6-bind-05', 'choose_correct', 'Tokoh penengah atau pelerai antara tokoh protagonis dan antagonis disebut tokoh...', '["Protagonis","Tritagonis","Antagonis","Figuran"]'::jsonb, '"Tritagonis"'::jsonb, 2, 10, 'Tritagonis = pihak ketiga (penengah).'
  ),
(
    'k6-bind-05-18', 'k6-bind-05', 'choose_correct', 'Cara pengarang menggambarkan watak tokoh secara langsung (misalnya: "Budi adalah anak yang malas dan sombong") disebut teknik...', '["Analitik","Dramatik","Dialog","Monolog"]'::jsonb, '"Analitik"'::jsonb, 3, 10, 'Analitik = disebutkan langsung wataknya.'
  ),
(
    'k6-bind-05-19', 'k6-bind-05', 'choose_correct', 'Cara pengarang menggambarkan watak tokoh secara TIDAK langsung (melalui tingkah laku, dialog antar tokoh, atau lingkungan tokoh) disebut teknik...', '["Analitik","Dramatik","Ekspresif","Narasi"]'::jsonb, '"Dramatik"'::jsonb, 3, 10, 'Dramatik = pembaca menyimpulkan sendiri dari tingkah laku tokoh.'
  ),
(
    'k6-bind-05-20', 'k6-bind-05', 'choose_correct', 'Sudut pandang di mana pengarang berada di luar cerita dan menyebut tokoh utamanya dengan nama atau kata ganti "Dia/Mereka", disebut sudut pandang orang ke-...', '["Pertama","Kedua","Ketiga","Keempat"]'::jsonb, '"Ketiga"'::jsonb, 3, 10, 'Orang ketiga menggunakan "dia" atau nama.'
  ),
(
    'k6-bind-06-01', 'k6-bind-06', 'choose_correct', 'Surat yang berisi ajakan atau permohonan agar seseorang hadir pada suatu acara disebut...', '["Surat pribadi","Surat undangan","Surat dinas","Surat lamaran kerja"]'::jsonb, '"Surat undangan"'::jsonb, 1, 10, 'Definisi surat undangan.'
  ),
(
    'k6-bind-06-02', 'k6-bind-06', 'choose_correct', 'Surat undangan yang mengatasnamakan instansi, organisasi, atau sekolah disebut surat undangan...', '["Resmi / Dinas","Setengah resmi","Tidak resmi","Pribadi"]'::jsonb, '"Resmi / Dinas"'::jsonb, 1, 10, 'Undangan resmi berasal dari instansi resmi.'
  ),
(
    'k6-bind-06-03', 'k6-bind-06', 'choose_correct', 'Surat undangan ulang tahun atau pernikahan termasuk jenis surat undangan...', '["Resmi","Dinas","Tidak resmi / Pribadi","Negara"]'::jsonb, '"Tidak resmi / Pribadi"'::jsonb, 1, 10, 'Dari individu untuk individu.'
  ),
(
    'k6-bind-06-04', 'k6-bind-06', 'choose_correct', 'Surat undangan resmi selalu dilengkapi dengan... di bagian paling atas.', '["Kop surat (Kepala surat)","Gambar lucu","Tanda tangan RT","Prangko"]'::jsonb, '"Kop surat (Kepala surat)"'::jsonb, 1, 10, 'Ciri khas surat resmi instansi.'
  ),
(
    'k6-bind-06-05', 'k6-bind-06', 'choose_correct', 'Bagian kop surat (kepala surat) berisi...', '["Nama dan tanda tangan","Nama instansi, alamat, dan nomor telepon","Isi acara","Tanggal acara"]'::jsonb, '"Nama instansi, alamat, dan nomor telepon"'::jsonb, 1, 10, 'Kop berisi identitas instansi pengirim.'
  ),
(
    'k6-bind-06-06', 'k6-bind-06', 'choose_correct', 'Kalimat yang tepat untuk bagian pembuka surat undangan adalah...', '["Dengan hormat,","Demikian surat ini saya buat.","Tolong datang ya!","Cepat datang ke rumah."]'::jsonb, '"Dengan hormat,"'::jsonb, 1, 10, 'Salam pembuka yang sopan dan resmi.'
  ),
(
    'k6-bind-06-07', 'k6-bind-06', 'choose_correct', 'Inti dari sebuah surat undangan berada pada bagian...', '["Kepala surat","Isi surat","Penutup","Tembusan"]'::jsonb, '"Isi surat"'::jsonb, 1, 10, 'Berisi hari, tanggal, waktu, dan tempat acara.'
  ),
(
    'k6-bind-06-08', 'k6-bind-06', 'choose_correct', 'Informasi HARUS ada pada bagian isi surat undangan adalah...', '["Harga tiket pesawat","Hari, tanggal, waktu, dan tempat","Cuaca hari itu","Silsilah keluarga"]'::jsonb, '"Hari, tanggal, waktu, dan tempat"'::jsonb, 1, 10, 'Wajib ada agar tamu tahu kapan dan di mana.'
  ),
(
    'k6-bind-06-09', 'k6-bind-06', 'choose_correct', 'Kalimat penutup surat undangan yang sopan adalah...', '["Demikian undangan ini, atas perhatiannya kami ucapkan terima kasih.","Kalau tidak datang awas ya.","Sekian dan harus datang.","Cepat kumpul."]'::jsonb, '"Demikian undangan ini, atas perhatiannya kami ucapkan terima kasih."'::jsonb, 1, 10, 'Sopan dan resmi.'
  ),
(
    'k6-bind-06-10', 'k6-bind-06', 'choose_correct', 'Tanda bukti bahwa surat resmi tersebut sah dikeluarkan oleh suatu instansi adalah adanya...', '["Gambar warna-warni","Cap / Stempel instansi dan tanda tangan pimpinan","Materai","Kwitansi"]'::jsonb, '"Cap / Stempel instansi dan tanda tangan pimpinan"'::jsonb, 1, 10, 'Stempel adalah bukti keabsahan surat dinas.'
  ),
(
    'k6-bind-06-11', 'k6-bind-06', 'choose_correct', 'Selain kop surat dan stempel, ciri khas surat undangan resmi (dinas) yang tidak ada di surat tidak resmi adalah...', '["Nomor, Lampiran, dan Perihal surat","Nama pengirim","Hari dan tanggal acara","Alamat tujuan"]'::jsonb, '"Nomor, Lampiran, dan Perihal surat"'::jsonb, 2, 10, 'Nomor surat digunakan instansi untuk pengarsipan.'
  ),
(
    'k6-bind-06-12', 'k6-bind-06', 'choose_correct', 'Perhatikan kalimat: "Mengingat pentingnya acara ini, kami mohon Bapak/Ibu hadir tepat pada waktunya." Kalimat ini biasanya terletak di bagian...', '["Pembuka","Isi","Penutup","Kop surat"]'::jsonb, '"Penutup"'::jsonb, 2, 10, 'Biasanya diletakkan setelah rincian waktu/tempat (menjelang akhir).'
  ),
(
    'k6-bind-06-13', 'k6-bind-06', 'choose_correct', 'Surat undangan rapat karang taruna tingkat RT/RW, di mana pengirimnya adalah ketua RT (mewakili organisasi) untuk warga, termasuk jenis surat undangan...', '["Resmi","Setengah resmi","Tidak resmi","Pribadi"]'::jsonb, '"Setengah resmi"'::jsonb, 2, 10, 'Setengah resmi = dari organisasi/kelompok ke individu.'
  ),
(
    'k6-bind-06-14', 'k6-bind-06', 'choose_correct', 'Dalam penulisan alamat tujuan pada surat resmi, kata "Kepada" sering diganti dengan singkatan...', '["Kpd.","Yth.","Ykh.","Bpk."]'::jsonb, '"Yth."'::jsonb, 2, 10, 'Yang Terhormat (Yth.). Kata "Kepada" sebenarnya pemborosan kata jika digabung Yth.'
  ),
(
    'k6-bind-06-15', 'k6-bind-06', 'choose_correct', 'Penulisan tanggal surat resmi yang benar jika ditulis di Jakarta pada 15 Agustus 2024 adalah...', '["Jakarta, 15 agustus 24","15 Agustus 2024 (tanpa nama kota karena sudah ada di kop)","Jakarta. 15-08-2024","Jkt, 15 Ags 2024"]'::jsonb, '"15 Agustus 2024 (tanpa nama kota karena sudah ada di kop)"'::jsonb, 2, 10, 'Dalam surat resmi berkop, nama kota tidak perlu ditulis lagi sebelum tanggal.'
  ),
(
    'k6-bind-06-16', 'k6-bind-06', 'choose_correct', 'Tembusan pada surat dinas berfungsi untuk...', '["Mengetahui siapa yang menyuruh","Memberitahu bahwa surat juga dikirimkan ke pihak lain yang berkaitan","Mengetahui nama kurir","Menunjukkan biaya surat"]'::jsonb, '"Memberitahu bahwa surat juga dikirimkan ke pihak lain yang berkaitan"'::jsonb, 2, 10, 'Tembusan = CC (Carbon Copy).'
  ),
(
    'k6-bind-06-17', 'k6-bind-06', 'choose_correct', 'Penggunaan bahasa pada surat undangan resmi adalah...', '["Bahasa baku, efektif, dan sopan","Bahasa gaul","Bahasa daerah","Bahasa pergaulan sehari-hari"]'::jsonb, '"Bahasa baku, efektif, dan sopan"'::jsonb, 2, 10, 'Resmi harus pakai bahasa Indonesia baku.'
  ),
(
    'k6-bind-06-18', 'k6-bind-06', 'choose_correct', 'Dalam surat resmi, tertulis: Lampiran : 1 berkas. Maksud dari lampiran adalah...', '["Surat harus dibakar","Ada dokumen tambahan yang disertakan bersama surat tersebut","Nama penerima surat","Waktu pembuatan surat"]'::jsonb, '"Ada dokumen tambahan yang disertakan bersama surat tersebut"'::jsonb, 3, 10, 'Lampiran = dokumen yang dilampirkan/disertakan.'
  ),
(
    'k6-bind-06-19', 'k6-bind-06', 'choose_correct', 'Penulisan alamat tujuan yang paling tepat sesuai ejaan bahasa Indonesia (EBI) adalah...', '["Kepada Yth. Bapak Budi\nJl. Melati 5\nJakarta","Yth. Bpk. Budi\nJalan Melati 5\nJakarta","Yth. Bapak Budi\nJalan Melati 5\nJakarta","Kpd. Bpk. Budi\nJl. Melati 5\nJakarta"]'::jsonb, '"Yth. Bapak Budi\nJalan Melati 5\nJakarta"'::jsonb, 3, 10, 'Tidak boleh pakai "Kepada" dan "Yth." bersamaan. Kata "Jalan" jangan disingkat.'
  ),
(
    'k6-bind-06-20', 'k6-bind-06', 'choose_correct', 'Jika dalam surat undangan tertulis singkatan "s.d." pada keterangan waktu (Pukul: 08.00 s.d. selesai), singkatan tersebut berarti...', '["Sama dengan","Sampai dengan","Selesai di","Sebagian dari"]'::jsonb, '"Sampai dengan"'::jsonb, 3, 10, 's.d. = sampai dengan (waktu mulai sampai selesai).'
  ),
(
    'k6-bind-07-01', 'k6-bind-07', 'choose_correct', 'Unsur yang membangun sebuah cerita dari DALAM cerita itu sendiri disebut...', '["Unsur ekstrinsik","Unsur intrinsik","Unsur luar","Unsur tambahan"]'::jsonb, '"Unsur intrinsik"'::jsonb, 1, 10, 'Intrinsik = dari dalam.'
  ),
(
    'k6-bind-07-02', 'k6-bind-07', 'choose_correct', 'Unsur yang membangun cerita dari LUAR cerita (misalnya latar belakang agama, ekonomi, atau pendidikan pengarang) disebut...', '["Unsur intrinsik","Unsur ekstrinsik","Unsur pokok","Unsur dalam"]'::jsonb, '"Unsur ekstrinsik"'::jsonb, 1, 10, 'Ekstrinsik = dari luar.'
  ),
(
    'k6-bind-07-03', 'k6-bind-07', 'choose_correct', 'Orang atau hewan yang berperan dalam sebuah cerita fiksi disebut...', '["Tokoh","Sutradara","Penulis","Latar"]'::jsonb, '"Tokoh"'::jsonb, 1, 10, 'Tokoh adalah pelaku cerita.'
  ),
(
    'k6-bind-07-04', 'k6-bind-07', 'choose_correct', 'Pemberian watak, sifat, atau karakter pada tokoh cerita disebut...', '["Penokohan (Perwatakan)","Alur","Latar","Amanat"]'::jsonb, '"Penokohan (Perwatakan)"'::jsonb, 1, 10, 'Penokohan adalah pelukisan karakter tokoh.'
  ),
(
    'k6-bind-07-05', 'k6-bind-07', 'choose_correct', 'Latar waktu dalam cerita menunjukkan...', '["Di mana peristiwa terjadi","Kapan peristiwa terjadi","Bagaimana perasaan tokoh","Siapa nama tokoh"]'::jsonb, '"Kapan peristiwa terjadi"'::jsonb, 1, 10, 'Latar waktu = kapan (pagi, malam, tahun 1945, dll).'
  ),
(
    'k6-bind-07-06', 'k6-bind-07', 'choose_correct', 'Latar tempat dalam cerita menunjukkan...', '["Kapan peristiwa terjadi","Di mana peristiwa terjadi","Suasana peristiwa","Watak tokoh"]'::jsonb, '"Di mana peristiwa terjadi"'::jsonb, 1, 10, 'Latar tempat = lokasi (di hutan, di sekolah).'
  ),
(
    'k6-bind-07-07', 'k6-bind-07', 'choose_correct', 'Latar suasana dalam cerita menunjukkan...', '["Kapan cerita terjadi","Lokasi kejadian","Keadaan perasaan / situasi (menegangkan, sedih, gembira)","Pesan moral"]'::jsonb, '"Keadaan perasaan / situasi (menegangkan, sedih, gembira)"'::jsonb, 1, 10, 'Suasana = kondisi emosional (sepi, menakutkan, riang).'
  ),
(
    'k6-bind-07-08', 'k6-bind-07', 'choose_correct', 'Ide dasar atau gagasan utama yang menjadi pokok sebuah cerita disebut...', '["Latar","Tema","Amanat","Tokoh"]'::jsonb, '"Tema"'::jsonb, 1, 10, 'Tema = ide pokok cerita.'
  ),
(
    'k6-bind-07-09', 'k6-bind-07', 'choose_correct', 'Jalan cerita atau urutan peristiwa dari awal hingga akhir disebut...', '["Tema","Alur (Plot)","Latar","Amanat"]'::jsonb, '"Alur (Plot)"'::jsonb, 1, 10, 'Alur = jalannya rangkaian peristiwa.'
  ),
(
    'k6-bind-07-10', 'k6-bind-07', 'choose_correct', 'Pesan moral yang bisa dipetik dari sebuah cerita disebut...', '["Latar","Alur","Tema","Amanat"]'::jsonb, '"Amanat"'::jsonb, 1, 10, 'Amanat = pesan / nasehat.'
  ),
(
    'k6-bind-07-11', 'k6-bind-07', 'choose_correct', 'Tahapan alur cerita yang paling awal, di mana pengarang memperkenalkan tokoh, latar, dan situasi cerita disebut...', '["Pengenalan (Orientasi)","Munculnya konflik","Puncak konflik (Klimaks)","Penyelesaian (Resolusi)"]'::jsonb, '"Pengenalan (Orientasi)"'::jsonb, 2, 10, 'Orientasi = tahap perkenalan awal.'
  ),
(
    'k6-bind-07-12', 'k6-bind-07', 'choose_correct', 'Tahapan alur di mana masalah atau ketegangan mulai muncul disebut...', '["Orientasi","Munculnya konflik (Komplikasi)","Klimaks","Resolusi"]'::jsonb, '"Munculnya konflik (Komplikasi)"'::jsonb, 2, 10, 'Komplikasi = masalah mulai ada.'
  ),
(
    'k6-bind-07-13', 'k6-bind-07', 'choose_correct', 'Tahapan alur di mana masalah mencapai titik paling tegang / memuncak disebut...', '["Orientasi","Komplikasi","Puncak konflik (Klimaks)","Resolusi"]'::jsonb, '"Puncak konflik (Klimaks)"'::jsonb, 2, 10, 'Klimaks = ketegangan puncak.'
  ),
(
    'k6-bind-07-14', 'k6-bind-07', 'choose_correct', 'Tahapan alur di mana masalah mulai mereda dan menemukan jalan keluar disebut...', '["Orientasi","Komplikasi","Klimaks","Penyelesaian (Resolusi)"]'::jsonb, '"Penyelesaian (Resolusi)"'::jsonb, 2, 10, 'Resolusi = masalah terselesaikan.'
  ),
(
    'k6-bind-07-15', 'k6-bind-07', 'choose_correct', 'Jika dalam cerita disebutkan "Mentari bersinar terik, keringat bercucuran saat para petani mencangkul di sawah yang kering." Ini menggambarkan latar...', '["Waktu saja","Tempat dan Suasana saja","Waktu, Tempat, dan Suasana","Tempat saja"]'::jsonb, '"Waktu, Tempat, dan Suasana"'::jsonb, 2, 10, 'Waktu (siang/terik), Tempat (sawah), Suasana (lelah/keringat).'
  ),
(
    'k6-bind-07-16', 'k6-bind-07', 'choose_correct', 'Sudut pandang di mana tokoh menceritakan kisahnya sendiri dengan menggunakan kata ganti "Aku" atau "Saya" disebut sudut pandang orang ke-...', '["Pertama","Kedua","Ketiga","Keempat"]'::jsonb, '"Pertama"'::jsonb, 2, 10, 'Orang pertama menggunakan "Aku/Saya".'
  ),
(
    'k6-bind-07-17', 'k6-bind-07', 'choose_correct', 'Konflik dalam cerita bisa terjadi antara tokoh dengan tokoh lain (konflik eksternal) dan antara tokoh dengan...', '["Pengarangnya","Penerbit buku","Dirinya sendiri / batinnya (konflik internal)","Kertas bukunya"]'::jsonb, '"Dirinya sendiri / batinnya (konflik internal)"'::jsonb, 2, 10, 'Konflik batin = pergolakan dalam hati/pikiran tokoh.'
  ),
(
    'k6-bind-07-18', 'k6-bind-07', 'choose_correct', 'Perhatikan kutipan: "Kelinci itu sombong dan meremehkan Kura-kura yang jalannya lambat." Kutipan tersebut menunjukkan unsur...', '["Latar","Penokohan","Alur","Tema"]'::jsonb, '"Penokohan"'::jsonb, 3, 10, 'Menunjukkan sifat sombong Kelinci (watak/penokohan).'
  ),
(
    'k6-bind-07-19', 'k6-bind-07', 'choose_correct', 'Tema persahabatan, kekeluargaan, dan perjuangan hidup biasanya merupakan jawaban dari pertanyaan...', '["Di mana cerita terjadi?","Apa pesan moralnya?","Tentang apa cerita ini secara keseluruhan?","Siapa tokoh utamanya?"]'::jsonb, '"Tentang apa cerita ini secara keseluruhan?"'::jsonb, 3, 10, 'Tema adalah gagasan sentral yang menaungi seluruh isi cerita.'
  ),
(
    'k6-bind-07-20', 'k6-bind-07', 'choose_correct', 'Gaya bahasa (Majas) termasuk ke dalam unsur intrinsik karena...', '["Menggambarkan sejarah pengarang","Menggunakan kata-kata kiasan yang memperindah bahasa dari dalam cerita itu sendiri","Dijual mahal di toko buku","Hanya ada di puisi"]'::jsonb, '"Menggunakan kata-kata kiasan yang memperindah bahasa dari dalam cerita itu sendiri"'::jsonb, 3, 10, 'Gaya bahasa / majas adalah alat pengarang memperindah narasi dari dalam teks.'
  ),
(
    'k6-bind-08-01', 'k6-bind-08', 'choose_correct', 'Kata yang penulisannya sesuai dengan Pedoman Umum Ejaan Bahasa Indonesia (PUEBI) / Kamus Besar Bahasa Indonesia disebut...', '["Kata sifat","Kata serapan","Kata baku","Kata tidak baku"]'::jsonb, '"Kata baku"'::jsonb, 1, 10, 'Kata baku = sesuai standar/pedoman resmi (KBBI).'
  ),
(
    'k6-bind-08-02', 'k6-bind-08', 'choose_correct', 'Kata baku biasanya digunakan dalam bahasa...', '["Gaul sehari-hari","Surat dinas / resmi","Pesan singkat (SMS/WA) ke teman","Medsos"]'::jsonb, '"Surat dinas / resmi"'::jsonb, 1, 10, 'Keperluan resmi, makalah, surat dinas.'
  ),
(
    'k6-bind-08-03', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Apotik","Apotek","Apotic","Apotec"]'::jsonb, '"Apotek"'::jsonb, 1, 10, 'Baku: Apotek (seperti apoteker, bukan apotikir).'
  ),
(
    'k6-bind-08-04', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Nasehat","Naséhat","Nasihat","Nasihath"]'::jsonb, '"Nasihat"'::jsonb, 1, 10, 'Baku: Nasihat (dari bahasa Arab nashihat).'
  ),
(
    'k6-bind-08-05', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Antri","Antre","Antry","Ngantri"]'::jsonb, '"Antre"'::jsonb, 1, 10, 'Baku: Antre (seperti mengantre, antrean).'
  ),
(
    'k6-bind-08-06', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Ijin","Ijen","Izyn","Izin"]'::jsonb, '"Izin"'::jsonb, 1, 10, 'Baku: Izin (pakai z).'
  ),
(
    'k6-bind-08-07', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Jaman","Zaman","Jamaan","Zeman"]'::jsonb, '"Zaman"'::jsonb, 1, 10, 'Baku: Zaman (pakai z).'
  ),
(
    'k6-bind-08-08', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Jendral","Jenderal","Jindral","Djendral"]'::jsonb, '"Jenderal"'::jsonb, 1, 10, 'Baku: Jenderal.'
  ),
(
    'k6-bind-08-09', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Kwalitas","Qualitas","Kualitas","Qwalitas"]'::jsonb, '"Kualitas"'::jsonb, 1, 10, 'Baku: Kualitas (dari quality).'
  ),
(
    'k6-bind-08-10', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Aktip","Aktif","Akutip","Aktiv"]'::jsonb, '"Aktif"'::jsonb, 1, 10, 'Baku: Aktif (pakai f).'
  ),
(
    'k6-bind-08-11', 'k6-bind-08', 'choose_correct', 'Bentuk tidak baku dari kata "Aktivitas" adalah...', '["Aktifitas","Aktifitas","Aktipitas","Aktivities"]'::jsonb, '"Aktifitas"'::jsonb, 2, 10, 'Baku: Aktivitas (pakai v). Tidak baku: aktifitas/aktipitas.'
  ),
(
    'k6-bind-08-12', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Praktek","Praktik","Pracktek","Praktiek"]'::jsonb, '"Praktik"'::jsonb, 2, 10, 'Baku: Praktik (seperti praktikum, bukan praktekum).'
  ),
(
    'k6-bind-08-13', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR?', '["Himbau","Imbau","Hembau","Ymbau"]'::jsonb, '"Imbau"'::jsonb, 2, 10, 'Baku: Imbau (mengimbau, imbauan).'
  ),
(
    'k6-bind-08-14', 'k6-bind-08', 'choose_correct', 'Mana kalimat di bawah ini yang menggunakan KATA TIDAK BAKU?', '["Ayah membeli obat di apotek.","Atlet itu meraih medali emas.","Saya meminta ijin untuk tidak masuk sekolah.","Ia mempunyai jadwal praktik dokter hari ini."]'::jsonb, '"Saya meminta ijin untuk tidak masuk sekolah."'::jsonb, 2, 10, '"ijin" adalah tidak baku, seharusnya "izin".'
  ),
(
    'k6-bind-08-15', 'k6-bind-08', 'choose_correct', 'Mana kalimat di bawah ini yang menggunakan kata baku SEMUA?', '["Dia suka ngantri tiket konser.","Bapak itu memberikan nasehat yang baik.","Sistem pendidikan di negara ini perlu diperbaiki.","Kwalitas sepatunya sangat bagus."]'::jsonb, '"Sistem pendidikan di negara ini perlu diperbaiki."'::jsonb, 2, 10, '"Sistem" adalah baku. (Tidak baku: ngantri, nasehat, kwalitas).'
  ),
(
    'k6-bind-08-16', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR untuk "Risiko"?', '["Resiko","Risiko","Resico","Risyko"]'::jsonb, '"Risiko"'::jsonb, 2, 10, 'Baku: Risiko.'
  ),
(
    'k6-bind-08-17', 'k6-bind-08', 'choose_correct', 'Mana penulisan kata baku yang BENAR untuk "Februari"?', '["Pebruari","Febuari","Februari","Pebuari"]'::jsonb, '"Februari"'::jsonb, 2, 10, 'Baku: Februari.'
  ),
(
    'k6-bind-08-18', 'k6-bind-08', 'choose_correct', 'Deretan kata baku yang semuanya benar adalah...', '["Apotek, atlet, antre, cedera","Apotik, atlit, antri, cidera","Apotek, atlit, antre, cedera","Apotik, atlet, antri, cidera"]'::jsonb, '"Apotek, atlet, antre, cedera"'::jsonb, 3, 10, 'Baku: Apotek, atlet (atletik), antre (antrean), cedera.'
  ),
(
    'k6-bind-08-19', 'k6-bind-08', 'choose_correct', 'Kata "Karir" (jenjang pekerjaan) bentuk bakunya adalah...', '["Karir","Kariyer","Karier","Carrier"]'::jsonb, '"Karier"'::jsonb, 3, 10, 'Baku: Karier.'
  ),
(
    'k6-bind-08-20', 'k6-bind-08', 'choose_correct', 'Kata "Tehnik" (cara/kepandaian) bentuk bakunya adalah...', '["Tehnik","Teknik","Techik","Teqnik"]'::jsonb, '"Teknik"'::jsonb, 3, 10, 'Baku: Teknik.'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
