
-- Migration: 070_seed_k5_bind_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bind-05 sampai 08 (Total 80 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k5-bind-05-01', 'k5-bind-05', 'choose_correct', 'Sebagai "Warga Dunia", kita harus peduli pada masalah yang terjadi di berbagai negara, contohnya...', '["Pertandingan sepak bola saja","Masalah lingkungan hidup (pemanasan global) dan perdamaian dunia","Jadwal tayang film kartun","Kehidupan artis"]'::jsonb, '"Masalah lingkungan hidup (pemanasan global) dan perdamaian dunia"'::jsonb, 1, 10, 'Isu global mempengaruhi seluruh planet.'
),
(
  'k5-bind-05-02', 'k5-bind-05', 'choose_correct', 'Jika kamu menulis surat untuk sahabat pena (pen pal) di negara lain, kamu sedang melakukan komunikasi...', '["Lokal","Antar RT","Internasional / Lintas negara","Batin"]'::jsonb, '"Internasional / Lintas negara"'::jsonb, 1, 10, 'Komunikasi antarnegara menembus batas geografis (Warga Dunia).'
),
(
  'k5-bind-05-03', 'k5-bind-05', 'choose_correct', 'Kata "Globalisasi" artinya...', '["Proses mendunianya suatu hal (batas antar negara seolah hilang karena teknologi)","Bumi menjadi datar","Perang dunia","Penutupan batas negara"]'::jsonb, '"Proses mendunianya suatu hal (batas antar negara seolah hilang karena teknologi)"'::jsonb, 1, 10, 'Globalisasi menghubungkan seluruh dunia jadi "Desa Global".'
),
(
  'k5-bind-05-04', 'k5-bind-05', 'choose_correct', 'Salah satu alat teknologi yang membuat kita bisa tahu berita di ujung dunia dalam hitungan detik adalah...', '["Kentongan","Surat pos","Internet / Gawai pintar","Burung merpati"]'::jsonb, '"Internet / Gawai pintar"'::jsonb, 1, 10, 'Internet = jaringan global.'
),
(
  'k5-bind-05-05', 'k5-bind-05', 'choose_correct', 'Sinonim dari kata "Mendunia" adalah...', '["Nasional","Lokal","Global","Regional"]'::jsonb, '"Global"'::jsonb, 1, 10, 'Global = seluruh dunia.'
),
(
  'k5-bind-05-06', 'k5-bind-05', 'choose_correct', 'Surat Elektronik (Email) memerlukan ... agar bisa terkirim.', '["Prangko kertas","Tinta emas","Koneksi Internet","Kantor pos terdekat"]'::jsonb, '"Koneksi Internet"'::jsonb, 1, 10, 'Email adalah layanan digital via internet.'
),
(
  'k5-bind-05-07', 'k5-bind-05', 'choose_correct', 'Istilah Bahasa Inggris untuk "Warga Negara" adalah...', '["Netizen","Citizen","Net","City"]'::jsonb, '"Citizen"'::jsonb, 1, 10, 'Citizen = warga.'
),
(
  'k5-bind-05-08', 'k5-bind-05', 'choose_correct', 'Saat berkomunikasi dengan orang dari negara lain di internet, kita harus menggunakan bahasa...', '["Bahasa Daerah","Bahasa Internasional (seperti Bahasa Inggris)","Bahasa Isyarat","Bahasa Sandi"]'::jsonb, '"Bahasa Internasional (seperti Bahasa Inggris)"'::jsonb, 1, 10, 'Bahasa Inggris adalah lingua franca.'
),
(
  'k5-bind-05-09', 'k5-bind-05', 'choose_correct', 'Kata "Internet" kepanjangannya adalah...', '["International Network","Internal Network","Intercom Network","Interview Network"]'::jsonb, '"International Network"'::jsonb, 1, 10, 'Jaringan komputer internasional yang saling terhubung.'
),
(
  'k5-bind-05-10', 'k5-bind-05', 'choose_correct', 'Dalam berinternet (menjadi Netizen), etika (sopan santun) yang harus dijaga adalah...', '["Menyebarkan berita bohong (hoaks)","Memaki orang lain yang tidak dikenal","Berkomentar yang sopan dan tidak menyebarkan kebohongan","Menyebarkan rahasia orang"]'::jsonb, '"Berkomentar yang sopan dan tidak menyebarkan kebohongan"'::jsonb, 1, 10, 'Etika digital (netiquette) wajib dijaga.'
),
(
  'k5-bind-05-11', 'k5-bind-05', 'choose_correct', 'Singkatan dari sebuah organisasi dunia yang menangani urusan anak-anak dan pendidikan (di bawah PBB) adalah...', '["WHO","UNESCO / UNICEF","FIFA","ASEAN"]'::jsonb, '"UNESCO / UNICEF"'::jsonb, 2, 10, 'UNICEF (United Nations Children''s Fund), UNESCO (Pendidikan & Budaya).'
),
(
  'k5-bind-05-12', 'k5-bind-05', 'choose_correct', 'Lengkapilah kalimat majemuk bertingkat (hubungan tujuan) berikut: "Para pemimpin negara berkumpul di PBB ... menyelesaikan masalah konflik perang di suatu negara."', '["Karena","Agar / Supaya (Untuk)","Tetapi","Dan"]'::jsonb, '"Agar / Supaya (Untuk)"'::jsonb, 2, 10, 'Konjungsi tujuan (final).'
),
(
  'k5-bind-05-13', 'k5-bind-05', 'choose_correct', 'Kata serapan dari bahasa asing sering kita temui di era globalisasi. Kata "Download" diserap ke dalam bahasa Indonesia baku menjadi...', '["Unggah","Unduh","Ungkil","Donlot"]'::jsonb, '"Unduh"'::jsonb, 2, 10, 'Download = Unduh. Upload = Unggah.'
),
(
  'k5-bind-05-14', 'k5-bind-05', 'choose_correct', 'Kata serapan "Online" diserap ke dalam bahasa Indonesia menjadi...', '["Luring (Luar jaringan)","Daring (Dalam jaringan)","Onlen","Aktif"]'::jsonb, '"Daring (Dalam jaringan)"'::jsonb, 2, 10, 'Online = Daring.'
),
(
  'k5-bind-05-15', 'k5-bind-05', 'choose_correct', 'Teks yang berisi berita atau informasi penting kejadian terbaru yang disiarkan di media massa (Koran/Internet) disebut teks...', '["Puisi","Dongeng","Berita (News)","Drama"]'::jsonb, '"Berita (News)"'::jsonb, 2, 10, 'Berita memuat fakta aktual.'
),
(
  'k5-bind-05-16', 'k5-bind-05', 'choose_correct', 'Ciri utama teks berita yang baik (5W+1H) adalah memuat unsur "Where", artinya berita tersebut harus menjelaskan...', '["Siapa pelakunya","Di mana lokasi/tempat kejadiannya","Kapan waktunya","Mengapa bisa terjadi"]'::jsonb, '"Di mana lokasi/tempat kejadiannya"'::jsonb, 2, 10, 'Where = Di mana.'
),
(
  'k5-bind-05-17', 'k5-bind-05', 'choose_correct', 'Apa makna dari "Hoaks" (Hoax)?', '["Berita yang sangat akurat","Berita bohong / palsu yang sengaja disebarkan untuk menipu pembaca","Buku dongeng anak","Surat resmi negara"]'::jsonb, '"Berita bohong / palsu yang sengaja disebarkan untuk menipu pembaca"'::jsonb, 2, 10, 'Hoaks merusak tatanan informasi.'
),
(
  'k5-bind-05-18', 'k5-bind-05', 'choose_correct', 'Sebagai Warga Dunia yang kritis, jika mendapat Broadcast (pesan berantai) di grup chat WhatsApp tentang sesuatu yang heboh tapi meragukan, tindakan yang paling bijak adalah...', '["Langsung menyebarkannya lagi ke semua grup agar terlihat paling tahu","Memarahi pengirimnya","Memeriksa (Saring/Tabayyun) dulu kebenaran sumber beritanya sebelum ikut membagikan (Sharing)","Mematikan HP"]'::jsonb, '"Memeriksa (Saring/Tabayyun) dulu kebenaran sumber beritanya sebelum ikut membagikan (Sharing)"'::jsonb, 3, 10, 'Saring sebelum Sharing.'
),
(
  'k5-bind-05-19', 'k5-bind-05', 'choose_correct', 'Manakah penulisan kata baku dari istilah teknologi berikut menurut KBBI?', '["Tehnologi, Sistem, Analisa","Teknologi, Sistem, Analisis","Teknologi, Sistim, Analisa","Tehnologi, Sistim, Analisis"]'::jsonb, '"Teknologi, Sistem, Analisis"'::jsonb, 3, 10, 'Baku: Teknologi, Sistem, Analisis. (Bukan: tehnologi, sistim, analisa).'
),
(
  'k5-bind-05-20', 'k5-bind-05', 'choose_correct', 'Kalimat "Dampak globalisasi ibarat pisau bermata dua." Majas perumpamaan (asosiasi/simile) "pisau bermata dua" bermakna...', '["Memiliki dua mata pisau yang tajam","Membawa satu dampak baik saja","Bisa memberikan dampak sangat positif (memudahkan hidup), tapi sekaligus bisa memberi dampak sangat negatif (misal: penipuan online) jika tidak hati-hati","Hanya membahayakan saja"]'::jsonb, '"Bisa memberikan dampak sangat positif (memudahkan hidup), tapi sekaligus bisa memberi dampak sangat negatif (misal: penipuan online) jika tidak hati-hati"'::jsonb, 3, 10, 'Pisau bermata dua = bisa melukai musuh atau melukai diri sendiri.'
),
(
  'k5-bind-06-01', 'k5-bind-06', 'choose_correct', 'Sikap "Cinta Indonesia" bisa ditunjukkan dengan cara bangga memakai produk...', '["Luar negeri (impor)","Buatan lokal / Dalam Negeri","Bajakan","Negara musuh"]'::jsonb, '"Buatan lokal / Dalam Negeri"'::jsonb, 1, 10, 'Membeli produk lokal memajukan ekonomi bangsa.'
),
(
  'k5-bind-06-02', 'k5-bind-06', 'choose_correct', 'Kain tradisional Indonesia yang coraknya dilukis menggunakan malam (lilin) dan canting, dan telah diakui oleh UNESCO adalah...', '["Kain Songket","Kain Ulos","Batik","Kain Sutra"]'::jsonb, '"Batik"'::jsonb, 1, 10, 'Batik adalah identitas budaya nasional.'
),
(
  'k5-bind-06-03', 'k5-bind-06', 'choose_correct', 'Sebagai pelajar, bentuk nyata cinta tanah air adalah...', '["Ikut tawuran","Bolos sekolah","Belajar dengan sungguh-sungguh untuk mengharumkan nama bangsa","Merusak fasilitas umum"]'::jsonb, '"Belajar dengan sungguh-sungguh untuk mengharumkan nama bangsa"'::jsonb, 1, 10, 'Tugas utama pelajar.'
),
(
  'k5-bind-06-04', 'k5-bind-06', 'choose_correct', 'Menghargai teman yang berasal dari suku daerah lain adalah bentuk pengamalan semboyan...', '["Tut Wuri Handayani","Bhinneka Tunggal Ika","Bersatu kita teguh","Maju tak gentar"]'::jsonb, '"Bhinneka Tunggal Ika"'::jsonb, 1, 10, 'Semboyan toleransi bangsa.'
),
(
  'k5-bind-06-05', 'k5-bind-06', 'choose_correct', 'Puisi yang berisi semangat perjuangan pahlawan membela negara sering disebut puisi...', '["Cinta","Jenaka","Patriotik / Pahlawan","Anak-anak"]'::jsonb, '"Patriotik / Pahlawan"'::jsonb, 1, 10, 'Patriotisme = cinta tanah air.'
),
(
  'k5-bind-06-06', 'k5-bind-06', 'choose_correct', 'Teks yang menceritakan tentang sejarah kemerdekaan Indonesia disebut teks...', '["Sejarah (Fakta)","Fiksi (Khayalan)","Resep makanan","Dongeng hewan"]'::jsonb, '"Sejarah (Fakta)"'::jsonb, 1, 10, 'Sejarah berisi fakta kejadian masa lalu.'
),
(
  'k5-bind-06-07', 'k5-bind-06', 'choose_correct', 'Bapak Proklamator Indonesia yang membacakan teks proklamasi kemerdekaan adalah...', '["B.J. Habibie","Ir. Soekarno dan Drs. Moh. Hatta","Ki Hajar Dewantara","Pangeran Diponegoro"]'::jsonb, '"Ir. Soekarno dan Drs. Moh. Hatta"'::jsonb, 1, 10, 'Mereka berdua adalah dwi tunggal proklamator (17 Agustus 1945).'
),
(
  'k5-bind-06-08', 'k5-bind-06', 'choose_correct', 'Lawan kata dari "Merdeka" adalah...', '["Bebas","Dijajah / Terbelenggu","Kaya","Sombong"]'::jsonb, '"Dijajah / Terbelenggu"'::jsonb, 1, 10, 'Merdeka = bebas dari penjajahan.'
),
(
  'k5-bind-06-09', 'k5-bind-06', 'choose_correct', 'Candi Hindu terbesar di Indonesia yang terletak di Yogyakarta (Klaten) dan menceritakan kisah Ramayana adalah...', '["Candi Borobudur","Candi Prambanan","Candi Mendut","Candi Muara Takus"]'::jsonb, '"Candi Prambanan"'::jsonb, 1, 10, 'Prambanan (Roro Jonggrang) adalah candi Syiwa (Hindu).'
),
(
  'k5-bind-06-10', 'k5-bind-06', 'choose_correct', 'Candi Buddha terbesar di dunia yang berada di Magelang, Jawa Tengah, adalah...', '["Candi Prambanan","Candi Borobudur","Candi Singosari","Candi Penataran"]'::jsonb, '"Candi Borobudur"'::jsonb, 1, 10, 'Borobudur adalah peninggalan wangsa Syailendra.'
),
(
  'k5-bind-06-11', 'k5-bind-06', 'choose_correct', 'Teks Biografi adalah teks yang menceritakan...', '["Jalan cerita sebuah film","Riwayat / Kisah perjalanan hidup seorang tokoh terkenal yang ditulis oleh orang lain","Cara membuat robot","Berita kebakaran"]'::jsonb, '"Riwayat / Kisah perjalanan hidup seorang tokoh terkenal yang ditulis oleh orang lain"'::jsonb, 2, 10, 'Biografi = tulisan hidup tokoh.'
),
(
  'k5-bind-06-12', 'k5-bind-06', 'choose_correct', 'Jika seseorang menulis kisah hidupnya sendiri, teks tersebut dinamakan...', '["Biografi","Autobiografi (Otobiografi)","Demografi","Geografi"]'::jsonb, '"Autobiografi (Otobiografi)"'::jsonb, 2, 10, 'Auto = sendiri.'
),
(
  'k5-bind-06-13', 'k5-bind-06', 'choose_correct', 'Kata hubung (Konjungsi) yang menyatakan urutan waktu kejadian (kronologis) dalam teks sejarah biografi pahlawan adalah...', '["Karena, sebab","Walaupun, meskipun","Selanjutnya, Kemudian, Akhirnya, Setelah itu","Jika, Apabila"]'::jsonb, '"Selanjutnya, Kemudian, Akhirnya, Setelah itu"'::jsonb, 2, 10, 'Membantu merangkai alur masa lalu.'
),
(
  'k5-bind-06-14', 'k5-bind-06', 'choose_correct', 'Penggunaan kata depan "di" dan imbuhan "di-". Mana kalimat yang BENAR dalam sejarah?', '["Ir. Soekarno diasingkan di pulau Ende.","Ir. Soekarno di asingkan dipulau Ende.","Ir. Soekarno diasingkan dipulau Ende.","Ir. Soekarno di asingkan di pulau Ende."]'::jsonb, '"Ir. Soekarno diasingkan di pulau Ende."'::jsonb, 2, 10, 'diasingkan (kerja pasif, sambung). di pulau (tempat, pisah).'
),
(
  'k5-bind-06-15', 'k5-bind-06', 'choose_correct', 'Kalimat majemuk bertingkat perluasan Keterangan Waktu ditandai dengan kata hubung...', '["Ketika, Pada saat, Sebelum","Karena, Sebab","Agar, Untuk","Walaupun, Meskipun"]'::jsonb, '"Ketika, Pada saat, Sebelum"'::jsonb, 2, 10, 'Konjungsi temporal (waktu).'
),
(
  'k5-bind-06-16', 'k5-bind-06', 'choose_correct', 'Bahasa Indonesia berakar dari bahasa Melayu. Bahasa ini dipilih sebagai bahasa pemersatu bangsa karena...', '["Bahasanya paling susah dipelajari","Sudah menjadi lingua franca (bahasa pengantar perdagangan) yang luwes dan diterima seluruh suku nusantara","Disuruh oleh penjajah","Satu-satunya bahasa di Indonesia"]'::jsonb, '"Sudah menjadi lingua franca (bahasa pengantar perdagangan) yang luwes dan diterima seluruh suku nusantara"'::jsonb, 2, 10, 'Bahasa Melayu pasar sudah lama dipakai berdagang antarpulau.'
),
(
  'k5-bind-06-17', 'k5-bind-06', 'choose_correct', 'Gaya bahasa (Majas) Hiperbola pada puisi pahlawan: "Keringat dan darah pahlawan membanjiri bumi pertiwi." Maknanya adalah...', '["Bumi kebanjiran darah sampai tenggelam","Pengorbanan pahlawan (tenaga dan nyawa) sangatlah besar dan tak terhingga","Pahlawan itu keringatnya banyak","Hujan darah terjadi"]'::jsonb, '"Pengorbanan pahlawan (tenaga dan nyawa) sangatlah besar dan tak terhingga"'::jsonb, 2, 10, 'Melebih-lebihkan untuk kesan dramatis.'
),
(
  'k5-bind-06-18', 'k5-bind-06', 'choose_correct', 'Penulisan gelar dan singkatan nama tokoh sejarah yang BENAR sesuai kaidah EBI (Ejaan Bahasa Indonesia) adalah...', '["Jendral Soedirman","Prof. Dr. B.J. Habibie","Ir soekarno","Cut nyak dien"]'::jsonb, '"Prof. Dr. B.J. Habibie"'::jsonb, 3, 10, 'Setiap gelar dan singkatan inisial harus diakhiri titik dan berhuruf kapital (Prof. Dr. B.J. Habibie).'
),
(
  'k5-bind-06-19', 'k5-bind-06', 'choose_correct', 'Teks Deskripsi tentang keindahan alam Indonesia (seperti Raja Ampat) banyak menggunakan kata sifat (adjektiva) dan panca indra (citraan). "Air lautnya yang biru toska seolah memanggilku untuk menyelam." Citraan yang menonjol pada kalimat tersebut adalah...', '["Pendengaran","Penglihatan (Visual)","Penciuman","Perabaan"]'::jsonb, '"Penglihatan (Visual)"'::jsonb, 3, 10, 'Warna "biru toska" ditangkap oleh indera penglihatan (mata).'
),
(
  'k5-bind-06-20', 'k5-bind-06', 'choose_correct', 'Dalam berdebat (berargumen) mempertahankan opini tentang "Pentingnya Cinta Produk Lokal", kalimat penolakan (sanggahan) yang paling SANGAT SOPAN terhadap pendapat orang yang lebih suka barang impor adalah...', '["Pendapatmu salah besar, barang impor itu jelek!","Aku benci orang yang suka barang impor!","Saya mengerti Anda menyukai kualitas barang impor, namun alangkah baiknya jika kita juga mendukung industri lokal agar ekonomi bangsa kita bisa bangkit.","Tutup mulutmu!"]'::jsonb, '"Saya mengerti Anda menyukai kualitas barang impor, namun alangkah baiknya jika kita juga mendukung industri lokal agar ekonomi bangsa kita bisa bangkit."'::jsonb, 3, 10, 'Menolak argumen tanpa menyerang personal (ad hominem), didahului dengan menghargai pendapat lawan.'
),
(
  'k5-bind-07-01', 'k5-bind-07', 'choose_correct', 'Tema "Sayangi Bumi" berkaitan erat dengan masalah...', '["Belanja baju","Kebersihan lingkungan, sampah, dan pelestarian alam","Cara bermain game","Cara memasak"]'::jsonb, '"Kebersihan lingkungan, sampah, dan pelestarian alam"'::jsonb, 1, 10, 'Fokus pada ekologi dan isu lingkungan hidup.'
),
(
  'k5-bind-07-02', 'k5-bind-07', 'choose_correct', 'Poster yang bertuliskan "Buanglah Sampah pada Tempatnya!" bertujuan untuk...', '["Melarang orang membawa sampah","Menyuruh orang memungut sampah","Mengingatkan/Menghimbau orang agar tidak membuang sampah sembarangan","Membuang tong sampah"]'::jsonb, '"Mengingatkan/Menghimbau orang agar tidak membuang sampah sembarangan"'::jsonb, 1, 10, 'Kalimat persuasif untuk kebersihan.'
),
(
  'k5-bind-07-03', 'k5-bind-07', 'choose_correct', 'Kata "Bumi" sering diganti dengan kata kiasan puitis yaitu...', '["Dunia maya","Ibu Pertiwi (Bumi Pertiwi)","Luar angkasa","Galaksi"]'::jsonb, '"Ibu Pertiwi (Bumi Pertiwi)"'::jsonb, 1, 10, 'Ibu pertiwi adalah personifikasi tanah air/bumi.'
),
(
  'k5-bind-07-04', 'k5-bind-07', 'choose_correct', 'Sampah plastik sangat berbahaya bagi bumi karena...', '["Plastik harganya mahal","Plastik tidak bisa hancur (terurai) oleh tanah dalam waktu ratusan tahun","Plastik berbau wangi","Plastik menyerap air"]'::jsonb, '"Plastik tidak bisa hancur (terurai) oleh tanah dalam waktu ratusan tahun"'::jsonb, 1, 10, 'Sifat polimer plastik sulit terurai oleh mikroorganisme (non-biodegradable).'
),
(
  'k5-bind-07-05', 'k5-bind-07', 'choose_correct', 'Lawan kata dari "Tercemar" (kotor) adalah...', '["Polusi","Murni / Bersih / Asri","Rusak","Beracun"]'::jsonb, '"Murni / Bersih / Asri"'::jsonb, 1, 10, 'Lingkungan yang belum kena polusi.'
),
(
  'k5-bind-07-06', 'k5-bind-07', 'choose_correct', 'Menanam kembali pohon-pohon di hutan yang telah gundul akibat penebangan liar disebut...', '["Erosi","Reboisasi / Penghijauan","Deforestasi","Abrasi"]'::jsonb, '"Reboisasi / Penghijauan"'::jsonb, 1, 10, 'Re- (kembali) + boise (hutan).'
),
(
  'k5-bind-07-07', 'k5-bind-07', 'choose_correct', 'Hewan langka (hampir punah) yang dilindungi pemerintah dan habitatnya ada di pulau Komodo adalah...', '["Orang utan","Burung Cenderawasih","Komodo","Harimau"]'::jsonb, '"Komodo"'::jsonb, 1, 10, 'Kadal raksasa endemik pulau Komodo.'
),
(
  'k5-bind-07-08', 'k5-bind-07', 'choose_correct', 'Kegiatan mendaur ulang sampah barang bekas menjadi barang yang bisa dipakai lagi (seperti botol jadi pot) disebut...', '["Reduce","Reuse","Recycle","Repair"]'::jsonb, '"Recycle"'::jsonb, 1, 10, 'Recycle (Daur ulang) mengubah bentuk barang menjadi barang baru.'
),
(
  'k5-bind-07-09', 'k5-bind-07', 'choose_correct', 'Jika melihat teman membuang plastik ke selokan, kalimat larangan yang baik adalah...', '["Tolong jangan buang sampah di situ, nanti bisa banjir.","Awas kamu ya!","Biarin saja.","Bagus, teruskan!"]'::jsonb, '"Tolong jangan buang sampah di situ, nanti bisa banjir."'::jsonb, 1, 10, 'Teguran yang sopan dan memberikan alasan (akibat).'
),
(
  'k5-bind-07-10', 'k5-bind-07', 'choose_correct', 'Kata serapan "Oksigen" (gas yang dihasilkan pohon) ditulis secara baku...', '["Oksigen","Oxigen","Oksidgen","Oxsigen"]'::jsonb, '"Oksigen"'::jsonb, 1, 10, 'Ejaan bahasa Indonesia: Oksigen.'
),
(
  'k5-bind-07-11', 'k5-bind-07', 'choose_correct', 'Teks (Artikel) yang membahas fakta-fakta ilmiah tentang pemanasan global (Global Warming) merupakan jenis karangan...', '["Fiksi (Novel)","Dongeng","Nonfiksi (Esai/Artikel Ilmiah)","Puisi"]'::jsonb, '"Nonfiksi (Esai/Artikel Ilmiah)"'::jsonb, 2, 10, 'Tulisan sains adalah nonfiksi objektif.'
),
(
  'k5-bind-07-12', 'k5-bind-07', 'choose_correct', 'Kalimat "Pemanasan global menyebabkan es di kutub mencair." Kalimat ini menunjukkan hubungan...', '["Sebab - Akibat","Pilihan","Pertentangan","Syarat"]'::jsonb, '"Sebab - Akibat"'::jsonb, 2, 10, 'Penyebab: pemanasan global. Akibat: es mencair.'
),
(
  'k5-bind-07-13', 'k5-bind-07', 'choose_correct', 'Kata "Deforestasi" sering muncul di berita lingkungan hidup. Arti dari deforestasi adalah...', '["Penanaman pohon massal","Penebangan hutan / Penggundulan hutan secara besar-besaran","Pembuatan kebun binatang","Perawatan satwa liar"]'::jsonb, '"Penebangan hutan / Penggundulan hutan secara besar-besaran"'::jsonb, 2, 10, 'De- (menghilangkan) + forest (hutan).'
),
(
  'k5-bind-07-14', 'k5-bind-07', 'choose_correct', 'Dalam menulis teks Persuasi (ajakan) untuk menghemat air, kata kunci (penanda) yang sering digunakan adalah...', '["Dahulu kala","Marilah, Ayo, Sebaiknya","Oleh karena itu","Meskipun demikian"]'::jsonb, '"Marilah, Ayo, Sebaiknya"'::jsonb, 2, 10, 'Kata-kata ajakan / persuasif.'
),
(
  'k5-bind-07-15', 'k5-bind-07', 'choose_correct', 'Majas Personifikasi (mengumpamakan benda mati seolah hidup) terdapat pada kalimat...', '["Langit menangis meneteskan air mata hujannya membasahi bumi yang kekeringan.","Bumi ini bulat seperti bola.","Pohon jati itu sangat tinggi menjulang.","Sampah plastik berserakan di jalan."]'::jsonb, '"Langit menangis meneteskan air mata hujannya membasahi bumi yang kekeringan."'::jsonb, 2, 10, 'Langit tidak bisa "menangis" (hanya manusia).'
),
(
  'k5-bind-07-16', 'k5-bind-07', 'choose_correct', 'Kalimat Aktif dan Pasif. Ubahlah kalimat Aktif ini menjadi Pasif: "Para relawan membersihkan pantai dari sampah plastik."', '["Sampah plastik pantai dibersihkan oleh para relawan.","Para relawan dibersihkan sampah plastik pantai.","Pantai dari sampah plastik membersihkan para relawan.","Sampah plastik membersihkan pantai relawan."]'::jsonb, '"Sampah plastik pantai dibersihkan oleh para relawan."'::jsonb, 2, 10, 'Objek ditarik ke depan, Predikat diberi awalan di-, Subjek menjadi Pelaku (oleh).'
),
(
  'k5-bind-07-17', 'k5-bind-07', 'choose_correct', 'Arti slogan "Satu Pohon untuk Seribu Kehidupan" adalah...', '["Satu pohon bisa dijual mahal kepada seribu orang","Satu pohon yang ditanam akan memberikan manfaat kehidupan (oksigen, air, teduh) bagi banyak makhluk hidup","Seribu orang harus menanam satu pohon","Pohon itu umurnya seribu tahun"]'::jsonb, '"Satu pohon yang ditanam akan memberikan manfaat kehidupan (oksigen, air, teduh) bagi banyak makhluk hidup"'::jsonb, 2, 10, 'Nilai ekologis sebatang pohon sangat luas dampaknya.'
),
(
  'k5-bind-07-18', 'k5-bind-07', 'choose_correct', 'Paragraf Eksposisi sering dipakai untuk menjelaskan fenomena alam. Apa ciri utama dari teks Eksposisi?', '["Memaksa pembaca setuju","Menjelaskan atau memaparkan informasi/pengetahuan secara runtut dan sejelas-jelasnya tanpa bermaksud memaksa (hanya menambah wawasan pembaca)","Menceritakan khayalan penulis","Berdialog dengan alam"]'::jsonb, '"Menjelaskan atau memaparkan informasi/pengetahuan secara runtut dan sejelas-jelasnya tanpa bermaksud memaksa (hanya menambah wawasan pembaca)"'::jsonb, 3, 10, 'Eksposisi = paparan informasi objektif.'
),
(
  'k5-bind-07-19', 'k5-bind-07', 'choose_correct', 'Istilah "Efek Rumah Kaca" (Greenhouse effect) dalam isu lingkungan merupakan sebuah frasa. Secara kebahasaan (bukan sains murni), makna frasa ini adalah...', '["Membuat rumah dari kaca","Suhu bumi terperangkap oleh gas-gas (seperti CO2) layaknya panas yang terkurung di dalam rumah kaca perkebunan","Rumah yang kacanya pecah","Cermin yang memantulkan bumi"]'::jsonb, '"Suhu bumi terperangkap oleh gas-gas (seperti CO2) layaknya panas yang terkurung di dalam rumah kaca perkebunan"'::jsonb, 3, 10, 'Kiasan ilmiah yang diadopsi ke bahasa umum.'
),
(
  'k5-bind-07-20', 'k5-bind-07', 'choose_correct', 'Kritik lingkungan (Kritik Ekologi) sering disampaikan melalui Karikatur. Ciri khas gambar/teks karikatur adalah...', '["Menggambar serealistis mungkin seperti foto","Menggambar dengan menonjolkan (melebih-lebihkan) fitur tertentu (sindiran/satire) untuk menyampaikan pesan kritis secara humoris","Hanya berupa tulisan tanpa gambar","Gambar pemandangan yang indah-indah saja"]'::jsonb, '"Menggambar dengan menonjolkan (melebih-lebihkan) fitur tertentu (sindiran/satire) untuk menyampaikan pesan kritis secara humoris"'::jsonb, 3, 10, 'Karikatur bertujuan menyindir realita sosial/lingkungan dengan gaya komedi.'
),
(
  'k5-bind-08-01', 'k5-bind-08', 'choose_correct', '"Bergerak Bersama" dalam suatu kegiatan masyarakat (seperti kemerdekaan 17 Agustus) mencerminkan sifat...', '["Egois","Gotong Royong / Kekompakan","Malas","Bermusuhan"]'::jsonb, '"Gotong Royong / Kekompakan"'::jsonb, 1, 10, 'Bergerak bersama = kerja tim (teamwork).'
),
(
  'k5-bind-08-02', 'k5-bind-08', 'choose_correct', 'Teks instruksi yang memandu orang banyak (misalnya "Langkah-langkah Lomba Balap Karung") disebut teks...', '["Puisi","Prosedur","Berita","Dongeng"]'::jsonb, '"Prosedur"'::jsonb, 1, 10, 'Prosedur berisi panduan langkah.'
),
(
  'k5-bind-08-03', 'k5-bind-08', 'choose_correct', 'Tanda baca hubung (-) digunakan pada...', '["Akhir kalimat","Pertanyaan","Kata ulang (contoh: anak-anak, bersama-sama)","Awal kalimat"]'::jsonb, '"Kata ulang (contoh: anak-anak, bersama-sama)"'::jsonb, 1, 10, 'Tanda hubung merangkai kata ulang.'
),
(
  'k5-bind-08-04', 'k5-bind-08', 'choose_correct', 'Kata ganti untuk orang banyak (yang sedang kita ajak bicara) adalah...', '["Saya","Kalian / Anda semua","Dia","Beliau"]'::jsonb, '"Kalian / Anda semua"'::jsonb, 1, 10, 'Kalian = plural dari kamu.'
),
(
  'k5-bind-08-05', 'k5-bind-08', 'choose_correct', 'Kata ganti untuk orang banyak (diri kita dan orang yang diajak bicara) adalah...', '["Kami","Mereka","Kita","Dia"]'::jsonb, '"Kita"'::jsonb, 1, 10, 'Kita bersifat inklusif (pembicara + pendengar).'
),
(
  'k5-bind-08-06', 'k5-bind-08', 'choose_correct', 'Kalimat ajakan yang bersifat membakar semangat untuk orang banyak (misalnya saat lomba) adalah...', '["Ayo, kita pasti bisa juara!","Cepatlah, aku mau tidur.","Tolong diam!","Di mana ini?"]'::jsonb, '"Ayo, kita pasti bisa juara!"'::jsonb, 1, 10, 'Ajakan positif / motivasi.'
),
(
  'k5-bind-08-07', 'k5-bind-08', 'choose_correct', 'Lawan kata (antonim) dari "Kompak" adalah...', '["Solid","Rukun","Bercerai-berai / Berantakan","Hebat"]'::jsonb, '"Bercerai-berai / Berantakan"'::jsonb, 1, 10, 'Kompak (bersatu) berlawanan dengan tercerai.'
),
(
  'k5-bind-08-08', 'k5-bind-08', 'choose_correct', 'Pemberitahuan kepada orang banyak (misal ditempel di mading sekolah) tentang akan diadakannya kerja bakti disebut...', '["Surat pribadi","Pengumuman / Pengumuman resmi","Surat wasiat","Resep"]'::jsonb, '"Pengumuman / Pengumuman resmi"'::jsonb, 1, 10, 'Pengumuman ditujukan ke publik.'
),
(
  'k5-bind-08-09', 'k5-bind-08', 'choose_correct', 'Kata "Maju" dan "Mundur" adalah contoh sepasang kata yang saling...', '["Bersinonim (Sama arti)","Berantonim (Berlawanan arah/arti)","Membenci","Melengkapi"]'::jsonb, '"Berantonim (Berlawanan arah/arti)"'::jsonb, 1, 10, 'Maju X Mundur.'
),
(
  'k5-bind-08-10', 'k5-bind-08', 'choose_correct', 'Kalimat majemuk: "Kita harus bersatu, ... kita bisa menjadi pemenang." Konjungsi (kata hubung) yang tepat adalah...', '["Walaupun","Agar / Supaya","Atau","Tetapi"]'::jsonb, '"Agar / Supaya"'::jsonb, 1, 10, 'Tujuan (agar) dari persatuan adalah kemenangan.'
),
(
  'k5-bind-08-11', 'k5-bind-08', 'choose_correct', 'Teks yang dibacakan di depan orang banyak untuk mengajak atau menyampaikan gagasan (seperti amanat pembina upacara) disebut...', '["Berdialog","Berpuisi","Pidato (Orasi)","Menyanyi"]'::jsonb, '"Pidato (Orasi)"'::jsonb, 2, 10, 'Pidato adalah wicara monolog di depan umum.'
),
(
  'k5-bind-08-12', 'k5-bind-08', 'choose_correct', 'Struktur Teks Pidato terdiri dari tiga bagian utama, yaitu...', '["Orientasi, Komplikasi, Resolusi","Pembukaan, Isi, dan Penutup","Judul, Bahan, Langkah-langkah","Bait, Baris, Rima"]'::jsonb, '"Pembukaan, Isi, dan Penutup"'::jsonb, 2, 10, 'Standar struktur naskah pidato/sambutan.'
),
(
  'k5-bind-08-13', 'k5-bind-08', 'choose_correct', 'Bagian "Pembukaan" dalam pidato biasanya berisi...', '["Kesimpulan dan ucapan terima kasih akhir","Inti masalah yang dibahas","Salam pembuka, puji syukur kepada Tuhan, dan sapaan penghormatan kepada hadirin","Daftar nama panitia"]'::jsonb, '"Salam pembuka, puji syukur kepada Tuhan, dan sapaan penghormatan kepada hadirin"'::jsonb, 2, 10, 'Muqaddimah/pembukaan selalu diawali salam.'
),
(
  'k5-bind-08-14', 'k5-bind-08', 'choose_correct', 'Jika kamu menulis pengumuman, 3 unsur WAJIB yang tidak boleh terlewat agar orang tidak bingung adalah...', '["Warna baju, makanan, minuman","Hari/Tanggal acara, Waktu (Jam), dan Tempat pelaksanaan","Silsilah keluarga ketua panitia","Nomor sepatu panitia"]'::jsonb, '"Hari/Tanggal acara, Waktu (Jam), dan Tempat pelaksanaan"'::jsonb, 2, 10, 'Waktu dan lokasi adalah inti pengumuman acara.'
),
(
  'k5-bind-08-15', 'k5-bind-08', 'choose_correct', 'Peribahasa "Ringan sama dijinjing, berat sama dipikul" sangat cocok dengan tema Bergerak Bersama. Makna dari peribahasa tersebut adalah...', '["Pekerjaan berat disuruh ke orang lain","Pekerjaan, baik susah maupun mudah, dikerjakan secara bersama-sama (gotong royong)","Mengangkat barang dengan ringan","Meninggalkan teman yang kesusahan"]'::jsonb, '"Pekerjaan, baik susah maupun mudah, dikerjakan secara bersama-sama (gotong royong)"'::jsonb, 2, 10, 'Solidaritas tim.'
),
(
  'k5-bind-08-16', 'k5-bind-08', 'choose_correct', 'Penggunaan imbuhan "pe-an" pada kata "Satu" menjadi "Persatuan" memiliki makna...', '["Orang yang menyatukan","Alat untuk menyatukan","Hal atau keadaan menjadi satu / ikatan (Kata Benda Abstrak)","Banyak angka satu"]'::jsonb, '"Hal atau keadaan menjadi satu / ikatan (Kata Benda Abstrak)"'::jsonb, 2, 10, 'Imbuhan pe-an / per-an membentuk kata benda (nomina).'
),
(
  'k5-bind-08-17', 'k5-bind-08', 'choose_correct', 'Kata "Aspirasi" yang sering diutarakan oleh masyarakat kepada pemimpinnya bermakna...', '["Harapan, keinginan, atau cita-cita","Kemarahan besar","Uang tunai","Penolakan"]'::jsonb, '"Harapan, keinginan, atau cita-cita"'::jsonb, 2, 10, 'Menyampaikan aspirasi = menyampaikan harapan rakyat.'
),
(
  'k5-bind-08-18', 'k5-bind-08', 'choose_correct', 'Dalam naskah pidato persuasif kampanye Pemilihan Ketua OSIS, kalimat mana yang paling efektif memancing simpati audiens?', '["Pilih saya, kalau tidak awas ya!","Saya adalah orang paling pintar di sekolah ini.","Mari bersama-sama kita wujudkan sekolah yang lebih bersih, kreatif, dan berprestasi. Suara kalian adalah perubahan!","Terserah kalian mau pilih siapa."]'::jsonb, '"Mari bersama-sama kita wujudkan sekolah yang lebih bersih, kreatif, dan berprestasi. Suara kalian adalah perubahan!"'::jsonb, 3, 10, 'Ajakan inklusif (kita) yang membawa visi/harapan positif sangat efektif.'
),
(
  'k5-bind-08-19', 'k5-bind-08', 'choose_correct', 'Kalimat Aktif Intransitif adalah kalimat yang subjeknya melakukan pekerjaan tapi TIDAK butuh Objek. Manakah contoh kalimat Aktif Intransitif pada kegiatan massal?', '["Warga desa mengecat gapura.","Seluruh siswa kelas 5 berkumpul di lapangan.","Ibu guru membagikan piala penghargaan.","Budi memukul beduk kemerdekaan."]'::jsonb, '"Seluruh siswa kelas 5 berkumpul di lapangan."'::jsonb, 3, 10, 'Kata "berkumpul" merupakan kata kerja intransitif (tidak memerlukan objek pelengkap).'
),
(
  'k5-bind-08-20', 'k5-bind-08', 'choose_correct', 'Majas Metonimia adalah majas yang menggunakan nama merk/label untuk merujuk pada benda umum (misal: "Ibu mencuci baju dengan Rinso" padahal merknya Daia). Dalam kegiatan "Bergerak Bersama" membersihkan lingkungan, manakah yang mengandung Metonimia?', '["Budi menyapu lantai.","Warga menyemprotkan cairan pembasmi kuman.","Pak RT meminta warga membeli Aqua untuk minum para relawan pekerja bakti.","Air sungai mengalir deras."]'::jsonb, '"Pak RT meminta warga membeli Aqua untuk minum para relawan pekerja bakti."'::jsonb, 3, 10, '"Aqua" digunakan untuk menyebut "air mineral kemasan", padahal bisa merk apa saja.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
