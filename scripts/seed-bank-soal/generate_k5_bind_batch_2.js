const fs = require('fs');

const materials = [
  { id: 'k5-bind-05', judul: 'Menjadi Warga Dunia' },
  { id: 'k5-bind-06', judul: 'Cinta Indonesia' },
  { id: 'k5-bind-07', judul: 'Sayangi Bumi' },
  { id: 'k5-bind-08', judul: 'Bergerak Bersama' }
];

const soalData = {
  'k5-bind-05': [
    // 10 Mudah
    { soal: 'Sebagai "Warga Dunia", kita harus peduli pada masalah yang terjadi di berbagai negara, contohnya...', pilihan: ['Pertandingan sepak bola saja', 'Masalah lingkungan hidup (pemanasan global) dan perdamaian dunia', 'Jadwal tayang film kartun', 'Kehidupan artis'], jawaban_benar: 'Masalah lingkungan hidup (pemanasan global) dan perdamaian dunia', level: 1, explanation: 'Isu global mempengaruhi seluruh planet.' },
    { soal: 'Jika kamu menulis surat untuk sahabat pena (pen pal) di negara lain, kamu sedang melakukan komunikasi...', pilihan: ['Lokal', 'Antar RT', 'Internasional / Lintas negara', 'Batin'], jawaban_benar: 'Internasional / Lintas negara', level: 1, explanation: 'Komunikasi antarnegara menembus batas geografis (Warga Dunia).' },
    { soal: 'Kata "Globalisasi" artinya...', pilihan: ['Proses mendunianya suatu hal (batas antar negara seolah hilang karena teknologi)', 'Bumi menjadi datar', 'Perang dunia', 'Penutupan batas negara'], jawaban_benar: 'Proses mendunianya suatu hal (batas antar negara seolah hilang karena teknologi)', level: 1, explanation: 'Globalisasi menghubungkan seluruh dunia jadi "Desa Global".' },
    { soal: 'Salah satu alat teknologi yang membuat kita bisa tahu berita di ujung dunia dalam hitungan detik adalah...', pilihan: ['Kentongan', 'Surat pos', 'Internet / Gawai pintar', 'Burung merpati'], jawaban_benar: 'Internet / Gawai pintar', level: 1, explanation: 'Internet = jaringan global.' },
    { soal: 'Sinonim dari kata "Mendunia" adalah...', pilihan: ['Nasional', 'Lokal', 'Global', 'Regional'], jawaban_benar: 'Global', level: 1, explanation: 'Global = seluruh dunia.' },
    { soal: 'Surat Elektronik (Email) memerlukan ... agar bisa terkirim.', pilihan: ['Prangko kertas', 'Tinta emas', 'Koneksi Internet', 'Kantor pos terdekat'], jawaban_benar: 'Koneksi Internet', level: 1, explanation: 'Email adalah layanan digital via internet.' },
    { soal: 'Istilah Bahasa Inggris untuk "Warga Negara" adalah...', pilihan: ['Netizen', 'Citizen', 'Net', 'City'], jawaban_benar: 'Citizen', level: 1, explanation: 'Citizen = warga.' },
    { soal: 'Saat berkomunikasi dengan orang dari negara lain di internet, kita harus menggunakan bahasa...', pilihan: ['Bahasa Daerah', 'Bahasa Internasional (seperti Bahasa Inggris)', 'Bahasa Isyarat', 'Bahasa Sandi'], jawaban_benar: 'Bahasa Internasional (seperti Bahasa Inggris)', level: 1, explanation: 'Bahasa Inggris adalah lingua franca.' },
    { soal: 'Kata "Internet" kepanjangannya adalah...', pilihan: ['International Network', 'Internal Network', 'Intercom Network', 'Interview Network'], jawaban_benar: 'International Network', level: 1, explanation: 'Jaringan komputer internasional yang saling terhubung.' },
    { soal: 'Dalam berinternet (menjadi Netizen), etika (sopan santun) yang harus dijaga adalah...', pilihan: ['Menyebarkan berita bohong (hoaks)', 'Memaki orang lain yang tidak dikenal', 'Berkomentar yang sopan dan tidak menyebarkan kebohongan', 'Menyebarkan rahasia orang'], jawaban_benar: 'Berkomentar yang sopan dan tidak menyebarkan kebohongan', level: 1, explanation: 'Etika digital (netiquette) wajib dijaga.' },
    // 7 Sedang
    { soal: 'Singkatan dari sebuah organisasi dunia yang menangani urusan anak-anak dan pendidikan (di bawah PBB) adalah...', pilihan: ['WHO', 'UNESCO / UNICEF', 'FIFA', 'ASEAN'], jawaban_benar: 'UNESCO / UNICEF', level: 2, explanation: 'UNICEF (United Nations Children\'s Fund), UNESCO (Pendidikan & Budaya).' },
    { soal: 'Lengkapilah kalimat majemuk bertingkat (hubungan tujuan) berikut: "Para pemimpin negara berkumpul di PBB ... menyelesaikan masalah konflik perang di suatu negara."', pilihan: ['Karena', 'Agar / Supaya (Untuk)', 'Tetapi', 'Dan'], jawaban_benar: 'Agar / Supaya (Untuk)', level: 2, explanation: 'Konjungsi tujuan (final).' },
    { soal: 'Kata serapan dari bahasa asing sering kita temui di era globalisasi. Kata "Download" diserap ke dalam bahasa Indonesia baku menjadi...', pilihan: ['Unggah', 'Unduh', 'Ungkil', 'Donlot'], jawaban_benar: 'Unduh', level: 2, explanation: 'Download = Unduh. Upload = Unggah.' },
    { soal: 'Kata serapan "Online" diserap ke dalam bahasa Indonesia menjadi...', pilihan: ['Luring (Luar jaringan)', 'Daring (Dalam jaringan)', 'Onlen', 'Aktif'], jawaban_benar: 'Daring (Dalam jaringan)', level: 2, explanation: 'Online = Daring.' },
    { soal: 'Teks yang berisi berita atau informasi penting kejadian terbaru yang disiarkan di media massa (Koran/Internet) disebut teks...', pilihan: ['Puisi', 'Dongeng', 'Berita (News)', 'Drama'], jawaban_benar: 'Berita (News)', level: 2, explanation: 'Berita memuat fakta aktual.' },
    { soal: 'Ciri utama teks berita yang baik (5W+1H) adalah memuat unsur "Where", artinya berita tersebut harus menjelaskan...', pilihan: ['Siapa pelakunya', 'Di mana lokasi/tempat kejadiannya', 'Kapan waktunya', 'Mengapa bisa terjadi'], jawaban_benar: 'Di mana lokasi/tempat kejadiannya', level: 2, explanation: 'Where = Di mana.' },
    { soal: 'Apa makna dari "Hoaks" (Hoax)?', pilihan: ['Berita yang sangat akurat', 'Berita bohong / palsu yang sengaja disebarkan untuk menipu pembaca', 'Buku dongeng anak', 'Surat resmi negara'], jawaban_benar: 'Berita bohong / palsu yang sengaja disebarkan untuk menipu pembaca', level: 2, explanation: 'Hoaks merusak tatanan informasi.' },
    // 3 Sukar
    { soal: 'Sebagai Warga Dunia yang kritis, jika mendapat Broadcast (pesan berantai) di grup chat WhatsApp tentang sesuatu yang heboh tapi meragukan, tindakan yang paling bijak adalah...', pilihan: ['Langsung menyebarkannya lagi ke semua grup agar terlihat paling tahu', 'Memarahi pengirimnya', 'Memeriksa (Saring/Tabayyun) dulu kebenaran sumber beritanya sebelum ikut membagikan (Sharing)', 'Mematikan HP'], jawaban_benar: 'Memeriksa (Saring/Tabayyun) dulu kebenaran sumber beritanya sebelum ikut membagikan (Sharing)', level: 3, explanation: 'Saring sebelum Sharing.' },
    { soal: 'Manakah penulisan kata baku dari istilah teknologi berikut menurut KBBI?', pilihan: ['Tehnologi, Sistem, Analisa', 'Teknologi, Sistem, Analisis', 'Teknologi, Sistim, Analisa', 'Tehnologi, Sistim, Analisis'], jawaban_benar: 'Teknologi, Sistem, Analisis', level: 3, explanation: 'Baku: Teknologi, Sistem, Analisis. (Bukan: tehnologi, sistim, analisa).' },
    { soal: 'Kalimat "Dampak globalisasi ibarat pisau bermata dua." Majas perumpamaan (asosiasi/simile) "pisau bermata dua" bermakna...', pilihan: ['Memiliki dua mata pisau yang tajam', 'Membawa satu dampak baik saja', 'Bisa memberikan dampak sangat positif (memudahkan hidup), tapi sekaligus bisa memberi dampak sangat negatif (misal: penipuan online) jika tidak hati-hati', 'Hanya membahayakan saja'], jawaban_benar: 'Bisa memberikan dampak sangat positif (memudahkan hidup), tapi sekaligus bisa memberi dampak sangat negatif (misal: penipuan online) jika tidak hati-hati', level: 3, explanation: 'Pisau bermata dua = bisa melukai musuh atau melukai diri sendiri.' }
  ],
  'k5-bind-06': [
    // 10 Mudah
    { soal: 'Sikap "Cinta Indonesia" bisa ditunjukkan dengan cara bangga memakai produk...', pilihan: ['Luar negeri (impor)', 'Buatan lokal / Dalam Negeri', 'Bajakan', 'Negara musuh'], jawaban_benar: 'Buatan lokal / Dalam Negeri', level: 1, explanation: 'Membeli produk lokal memajukan ekonomi bangsa.' },
    { soal: 'Kain tradisional Indonesia yang coraknya dilukis menggunakan malam (lilin) dan canting, dan telah diakui oleh UNESCO adalah...', pilihan: ['Kain Songket', 'Kain Ulos', 'Batik', 'Kain Sutra'], jawaban_benar: 'Batik', level: 1, explanation: 'Batik adalah identitas budaya nasional.' },
    { soal: 'Sebagai pelajar, bentuk nyata cinta tanah air adalah...', pilihan: ['Ikut tawuran', 'Bolos sekolah', 'Belajar dengan sungguh-sungguh untuk mengharumkan nama bangsa', 'Merusak fasilitas umum'], jawaban_benar: 'Belajar dengan sungguh-sungguh untuk mengharumkan nama bangsa', level: 1, explanation: 'Tugas utama pelajar.' },
    { soal: 'Menghargai teman yang berasal dari suku daerah lain adalah bentuk pengamalan semboyan...', pilihan: ['Tut Wuri Handayani', 'Bhinneka Tunggal Ika', 'Bersatu kita teguh', 'Maju tak gentar'], jawaban_benar: 'Bhinneka Tunggal Ika', level: 1, explanation: 'Semboyan toleransi bangsa.' },
    { soal: 'Puisi yang berisi semangat perjuangan pahlawan membela negara sering disebut puisi...', pilihan: ['Cinta', 'Jenaka', 'Patriotik / Pahlawan', 'Anak-anak'], jawaban_benar: 'Patriotik / Pahlawan', level: 1, explanation: 'Patriotisme = cinta tanah air.' },
    { soal: 'Teks yang menceritakan tentang sejarah kemerdekaan Indonesia disebut teks...', pilihan: ['Sejarah (Fakta)', 'Fiksi (Khayalan)', 'Resep makanan', 'Dongeng hewan'], jawaban_benar: 'Sejarah (Fakta)', level: 1, explanation: 'Sejarah berisi fakta kejadian masa lalu.' },
    { soal: 'Bapak Proklamator Indonesia yang membacakan teks proklamasi kemerdekaan adalah...', pilihan: ['B.J. Habibie', 'Ir. Soekarno dan Drs. Moh. Hatta', 'Ki Hajar Dewantara', 'Pangeran Diponegoro'], jawaban_benar: 'Ir. Soekarno dan Drs. Moh. Hatta', level: 1, explanation: 'Mereka berdua adalah dwi tunggal proklamator (17 Agustus 1945).' },
    { soal: 'Lawan kata dari "Merdeka" adalah...', pilihan: ['Bebas', 'Dijajah / Terbelenggu', 'Kaya', 'Sombong'], jawaban_benar: 'Dijajah / Terbelenggu', level: 1, explanation: 'Merdeka = bebas dari penjajahan.' },
    { soal: 'Candi Hindu terbesar di Indonesia yang terletak di Yogyakarta (Klaten) dan menceritakan kisah Ramayana adalah...', pilihan: ['Candi Borobudur', 'Candi Prambanan', 'Candi Mendut', 'Candi Muara Takus'], jawaban_benar: 'Candi Prambanan', level: 1, explanation: 'Prambanan (Roro Jonggrang) adalah candi Syiwa (Hindu).' },
    { soal: 'Candi Buddha terbesar di dunia yang berada di Magelang, Jawa Tengah, adalah...', pilihan: ['Candi Prambanan', 'Candi Borobudur', 'Candi Singosari', 'Candi Penataran'], jawaban_benar: 'Candi Borobudur', level: 1, explanation: 'Borobudur adalah peninggalan wangsa Syailendra.' },
    // 7 Sedang
    { soal: 'Teks Biografi adalah teks yang menceritakan...', pilihan: ['Jalan cerita sebuah film', 'Riwayat / Kisah perjalanan hidup seorang tokoh terkenal yang ditulis oleh orang lain', 'Cara membuat robot', 'Berita kebakaran'], jawaban_benar: 'Riwayat / Kisah perjalanan hidup seorang tokoh terkenal yang ditulis oleh orang lain', level: 2, explanation: 'Biografi = tulisan hidup tokoh.' },
    { soal: 'Jika seseorang menulis kisah hidupnya sendiri, teks tersebut dinamakan...', pilihan: ['Biografi', 'Autobiografi (Otobiografi)', 'Demografi', 'Geografi'], jawaban_benar: 'Autobiografi (Otobiografi)', level: 2, explanation: 'Auto = sendiri.' },
    { soal: 'Kata hubung (Konjungsi) yang menyatakan urutan waktu kejadian (kronologis) dalam teks sejarah biografi pahlawan adalah...', pilihan: ['Karena, sebab', 'Walaupun, meskipun', 'Selanjutnya, Kemudian, Akhirnya, Setelah itu', 'Jika, Apabila'], jawaban_benar: 'Selanjutnya, Kemudian, Akhirnya, Setelah itu', level: 2, explanation: 'Membantu merangkai alur masa lalu.' },
    { soal: 'Penggunaan kata depan "di" dan imbuhan "di-". Mana kalimat yang BENAR dalam sejarah?', pilihan: ['Ir. Soekarno diasingkan di pulau Ende.', 'Ir. Soekarno di asingkan dipulau Ende.', 'Ir. Soekarno diasingkan dipulau Ende.', 'Ir. Soekarno di asingkan di pulau Ende.'], jawaban_benar: 'Ir. Soekarno diasingkan di pulau Ende.', level: 2, explanation: 'diasingkan (kerja pasif, sambung). di pulau (tempat, pisah).' },
    { soal: 'Kalimat majemuk bertingkat perluasan Keterangan Waktu ditandai dengan kata hubung...', pilihan: ['Ketika, Pada saat, Sebelum', 'Karena, Sebab', 'Agar, Untuk', 'Walaupun, Meskipun'], jawaban_benar: 'Ketika, Pada saat, Sebelum', level: 2, explanation: 'Konjungsi temporal (waktu).' },
    { soal: 'Bahasa Indonesia berakar dari bahasa Melayu. Bahasa ini dipilih sebagai bahasa pemersatu bangsa karena...', pilihan: ['Bahasanya paling susah dipelajari', 'Sudah menjadi lingua franca (bahasa pengantar perdagangan) yang luwes dan diterima seluruh suku nusantara', 'Disuruh oleh penjajah', 'Satu-satunya bahasa di Indonesia'], jawaban_benar: 'Sudah menjadi lingua franca (bahasa pengantar perdagangan) yang luwes dan diterima seluruh suku nusantara', level: 2, explanation: 'Bahasa Melayu pasar sudah lama dipakai berdagang antarpulau.' },
    { soal: 'Gaya bahasa (Majas) Hiperbola pada puisi pahlawan: "Keringat dan darah pahlawan membanjiri bumi pertiwi." Maknanya adalah...', pilihan: ['Bumi kebanjiran darah sampai tenggelam', 'Pengorbanan pahlawan (tenaga dan nyawa) sangatlah besar dan tak terhingga', 'Pahlawan itu keringatnya banyak', 'Hujan darah terjadi'], jawaban_benar: 'Pengorbanan pahlawan (tenaga dan nyawa) sangatlah besar dan tak terhingga', level: 2, explanation: 'Melebih-lebihkan untuk kesan dramatis.' },
    // 3 Sukar
    { soal: 'Penulisan gelar dan singkatan nama tokoh sejarah yang BENAR sesuai kaidah EBI (Ejaan Bahasa Indonesia) adalah...', pilihan: ['Jendral Soedirman', 'Prof. Dr. B.J. Habibie', 'Ir soekarno', 'Cut nyak dien'], jawaban_benar: 'Prof. Dr. B.J. Habibie', level: 3, explanation: 'Setiap gelar dan singkatan inisial harus diakhiri titik dan berhuruf kapital (Prof. Dr. B.J. Habibie).' },
    { soal: 'Teks Deskripsi tentang keindahan alam Indonesia (seperti Raja Ampat) banyak menggunakan kata sifat (adjektiva) dan panca indra (citraan). "Air lautnya yang biru toska seolah memanggilku untuk menyelam." Citraan yang menonjol pada kalimat tersebut adalah...', pilihan: ['Pendengaran', 'Penglihatan (Visual)', 'Penciuman', 'Perabaan'], jawaban_benar: 'Penglihatan (Visual)', level: 3, explanation: 'Warna "biru toska" ditangkap oleh indera penglihatan (mata).' },
    { soal: 'Dalam berdebat (berargumen) mempertahankan opini tentang "Pentingnya Cinta Produk Lokal", kalimat penolakan (sanggahan) yang paling SANGAT SOPAN terhadap pendapat orang yang lebih suka barang impor adalah...', pilihan: ['Pendapatmu salah besar, barang impor itu jelek!', 'Aku benci orang yang suka barang impor!', 'Saya mengerti Anda menyukai kualitas barang impor, namun alangkah baiknya jika kita juga mendukung industri lokal agar ekonomi bangsa kita bisa bangkit.', 'Tutup mulutmu!'], jawaban_benar: 'Saya mengerti Anda menyukai kualitas barang impor, namun alangkah baiknya jika kita juga mendukung industri lokal agar ekonomi bangsa kita bisa bangkit.', level: 3, explanation: 'Menolak argumen tanpa menyerang personal (ad hominem), didahului dengan menghargai pendapat lawan.' }
  ],
  'k5-bind-07': [
    // 10 Mudah
    { soal: 'Tema "Sayangi Bumi" berkaitan erat dengan masalah...', pilihan: ['Belanja baju', 'Kebersihan lingkungan, sampah, dan pelestarian alam', 'Cara bermain game', 'Cara memasak'], jawaban_benar: 'Kebersihan lingkungan, sampah, dan pelestarian alam', level: 1, explanation: 'Fokus pada ekologi dan isu lingkungan hidup.' },
    { soal: 'Poster yang bertuliskan "Buanglah Sampah pada Tempatnya!" bertujuan untuk...', pilihan: ['Melarang orang membawa sampah', 'Menyuruh orang memungut sampah', 'Mengingatkan/Menghimbau orang agar tidak membuang sampah sembarangan', 'Membuang tong sampah'], jawaban_benar: 'Mengingatkan/Menghimbau orang agar tidak membuang sampah sembarangan', level: 1, explanation: 'Kalimat persuasif untuk kebersihan.' },
    { soal: 'Kata "Bumi" sering diganti dengan kata kiasan puitis yaitu...', pilihan: ['Dunia maya', 'Ibu Pertiwi (Bumi Pertiwi)', 'Luar angkasa', 'Galaksi'], jawaban_benar: 'Ibu Pertiwi (Bumi Pertiwi)', level: 1, explanation: 'Ibu pertiwi adalah personifikasi tanah air/bumi.' },
    { soal: 'Sampah plastik sangat berbahaya bagi bumi karena...', pilihan: ['Plastik harganya mahal', 'Plastik tidak bisa hancur (terurai) oleh tanah dalam waktu ratusan tahun', 'Plastik berbau wangi', 'Plastik menyerap air'], jawaban_benar: 'Plastik tidak bisa hancur (terurai) oleh tanah dalam waktu ratusan tahun', level: 1, explanation: 'Sifat polimer plastik sulit terurai oleh mikroorganisme (non-biodegradable).' },
    { soal: 'Lawan kata dari "Tercemar" (kotor) adalah...', pilihan: ['Polusi', 'Murni / Bersih / Asri', 'Rusak', 'Beracun'], jawaban_benar: 'Murni / Bersih / Asri', level: 1, explanation: 'Lingkungan yang belum kena polusi.' },
    { soal: 'Menanam kembali pohon-pohon di hutan yang telah gundul akibat penebangan liar disebut...', pilihan: ['Erosi', 'Reboisasi / Penghijauan', 'Deforestasi', 'Abrasi'], jawaban_benar: 'Reboisasi / Penghijauan', level: 1, explanation: 'Re- (kembali) + boise (hutan).' },
    { soal: 'Hewan langka (hampir punah) yang dilindungi pemerintah dan habitatnya ada di pulau Komodo adalah...', pilihan: ['Orang utan', 'Burung Cenderawasih', 'Komodo', 'Harimau'], jawaban_benar: 'Komodo', level: 1, explanation: 'Kadal raksasa endemik pulau Komodo.' },
    { soal: 'Kegiatan mendaur ulang sampah barang bekas menjadi barang yang bisa dipakai lagi (seperti botol jadi pot) disebut...', pilihan: ['Reduce', 'Reuse', 'Recycle', 'Repair'], jawaban_benar: 'Recycle', level: 1, explanation: 'Recycle (Daur ulang) mengubah bentuk barang menjadi barang baru.' },
    { soal: 'Jika melihat teman membuang plastik ke selokan, kalimat larangan yang baik adalah...', pilihan: ['Tolong jangan buang sampah di situ, nanti bisa banjir.', 'Awas kamu ya!', 'Biarin saja.', 'Bagus, teruskan!'], jawaban_benar: 'Tolong jangan buang sampah di situ, nanti bisa banjir.', level: 1, explanation: 'Teguran yang sopan dan memberikan alasan (akibat).' },
    { soal: 'Kata serapan "Oksigen" (gas yang dihasilkan pohon) ditulis secara baku...', pilihan: ['Oksigen', 'Oxigen', 'Oksidgen', 'Oxsigen'], jawaban_benar: 'Oksigen', level: 1, explanation: 'Ejaan bahasa Indonesia: Oksigen.' },
    // 7 Sedang
    { soal: 'Teks (Artikel) yang membahas fakta-fakta ilmiah tentang pemanasan global (Global Warming) merupakan jenis karangan...', pilihan: ['Fiksi (Novel)', 'Dongeng', 'Nonfiksi (Esai/Artikel Ilmiah)', 'Puisi'], jawaban_benar: 'Nonfiksi (Esai/Artikel Ilmiah)', level: 2, explanation: 'Tulisan sains adalah nonfiksi objektif.' },
    { soal: 'Kalimat "Pemanasan global menyebabkan es di kutub mencair." Kalimat ini menunjukkan hubungan...', pilihan: ['Sebab - Akibat', 'Pilihan', 'Pertentangan', 'Syarat'], jawaban_benar: 'Sebab - Akibat', level: 2, explanation: 'Penyebab: pemanasan global. Akibat: es mencair.' },
    { soal: 'Kata "Deforestasi" sering muncul di berita lingkungan hidup. Arti dari deforestasi adalah...', pilihan: ['Penanaman pohon massal', 'Penebangan hutan / Penggundulan hutan secara besar-besaran', 'Pembuatan kebun binatang', 'Perawatan satwa liar'], jawaban_benar: 'Penebangan hutan / Penggundulan hutan secara besar-besaran', level: 2, explanation: 'De- (menghilangkan) + forest (hutan).' },
    { soal: 'Dalam menulis teks Persuasi (ajakan) untuk menghemat air, kata kunci (penanda) yang sering digunakan adalah...', pilihan: ['Dahulu kala', 'Marilah, Ayo, Sebaiknya', 'Oleh karena itu', 'Meskipun demikian'], jawaban_benar: 'Marilah, Ayo, Sebaiknya', level: 2, explanation: 'Kata-kata ajakan / persuasif.' },
    { soal: 'Majas Personifikasi (mengumpamakan benda mati seolah hidup) terdapat pada kalimat...', pilihan: ['Langit menangis meneteskan air mata hujannya membasahi bumi yang kekeringan.', 'Bumi ini bulat seperti bola.', 'Pohon jati itu sangat tinggi menjulang.', 'Sampah plastik berserakan di jalan.'], jawaban_benar: 'Langit menangis meneteskan air mata hujannya membasahi bumi yang kekeringan.', level: 2, explanation: 'Langit tidak bisa "menangis" (hanya manusia).' },
    { soal: 'Kalimat Aktif dan Pasif. Ubahlah kalimat Aktif ini menjadi Pasif: "Para relawan membersihkan pantai dari sampah plastik."', pilihan: ['Sampah plastik pantai dibersihkan oleh para relawan.', 'Para relawan dibersihkan sampah plastik pantai.', 'Pantai dari sampah plastik membersihkan para relawan.', 'Sampah plastik membersihkan pantai relawan.'], jawaban_benar: 'Sampah plastik pantai dibersihkan oleh para relawan.', level: 2, explanation: 'Objek ditarik ke depan, Predikat diberi awalan di-, Subjek menjadi Pelaku (oleh).' },
    { soal: 'Arti slogan "Satu Pohon untuk Seribu Kehidupan" adalah...', pilihan: ['Satu pohon bisa dijual mahal kepada seribu orang', 'Satu pohon yang ditanam akan memberikan manfaat kehidupan (oksigen, air, teduh) bagi banyak makhluk hidup', 'Seribu orang harus menanam satu pohon', 'Pohon itu umurnya seribu tahun'], jawaban_benar: 'Satu pohon yang ditanam akan memberikan manfaat kehidupan (oksigen, air, teduh) bagi banyak makhluk hidup', level: 2, explanation: 'Nilai ekologis sebatang pohon sangat luas dampaknya.' },
    // 3 Sukar
    { soal: 'Paragraf Eksposisi sering dipakai untuk menjelaskan fenomena alam. Apa ciri utama dari teks Eksposisi?', pilihan: ['Memaksa pembaca setuju', 'Menjelaskan atau memaparkan informasi/pengetahuan secara runtut dan sejelas-jelasnya tanpa bermaksud memaksa (hanya menambah wawasan pembaca)', 'Menceritakan khayalan penulis', 'Berdialog dengan alam'], jawaban_benar: 'Menjelaskan atau memaparkan informasi/pengetahuan secara runtut dan sejelas-jelasnya tanpa bermaksud memaksa (hanya menambah wawasan pembaca)', level: 3, explanation: 'Eksposisi = paparan informasi objektif.' },
    { soal: 'Istilah "Efek Rumah Kaca" (Greenhouse effect) dalam isu lingkungan merupakan sebuah frasa. Secara kebahasaan (bukan sains murni), makna frasa ini adalah...', pilihan: ['Membuat rumah dari kaca', 'Suhu bumi terperangkap oleh gas-gas (seperti CO2) layaknya panas yang terkurung di dalam rumah kaca perkebunan', 'Rumah yang kacanya pecah', 'Cermin yang memantulkan bumi'], jawaban_benar: 'Suhu bumi terperangkap oleh gas-gas (seperti CO2) layaknya panas yang terkurung di dalam rumah kaca perkebunan', level: 3, explanation: 'Kiasan ilmiah yang diadopsi ke bahasa umum.' },
    { soal: 'Kritik lingkungan (Kritik Ekologi) sering disampaikan melalui Karikatur. Ciri khas gambar/teks karikatur adalah...', pilihan: ['Menggambar serealistis mungkin seperti foto', 'Menggambar dengan menonjolkan (melebih-lebihkan) fitur tertentu (sindiran/satire) untuk menyampaikan pesan kritis secara humoris', 'Hanya berupa tulisan tanpa gambar', 'Gambar pemandangan yang indah-indah saja'], jawaban_benar: 'Menggambar dengan menonjolkan (melebih-lebihkan) fitur tertentu (sindiran/satire) untuk menyampaikan pesan kritis secara humoris', level: 3, explanation: 'Karikatur bertujuan menyindir realita sosial/lingkungan dengan gaya komedi.' }
  ],
  'k5-bind-08': [
    // 10 Mudah
    { soal: '"Bergerak Bersama" dalam suatu kegiatan masyarakat (seperti kemerdekaan 17 Agustus) mencerminkan sifat...', pilihan: ['Egois', 'Gotong Royong / Kekompakan', 'Malas', 'Bermusuhan'], jawaban_benar: 'Gotong Royong / Kekompakan', level: 1, explanation: 'Bergerak bersama = kerja tim (teamwork).' },
    { soal: 'Teks instruksi yang memandu orang banyak (misalnya "Langkah-langkah Lomba Balap Karung") disebut teks...', pilihan: ['Puisi', 'Prosedur', 'Berita', 'Dongeng'], jawaban_benar: 'Prosedur', level: 1, explanation: 'Prosedur berisi panduan langkah.' },
    { soal: 'Tanda baca hubung (-) digunakan pada...', pilihan: ['Akhir kalimat', 'Pertanyaan', 'Kata ulang (contoh: anak-anak, bersama-sama)', 'Awal kalimat'], jawaban_benar: 'Kata ulang (contoh: anak-anak, bersama-sama)', level: 1, explanation: 'Tanda hubung merangkai kata ulang.' },
    { soal: 'Kata ganti untuk orang banyak (yang sedang kita ajak bicara) adalah...', pilihan: ['Saya', 'Kalian / Anda semua', 'Dia', 'Beliau'], jawaban_benar: 'Kalian / Anda semua', level: 1, explanation: 'Kalian = plural dari kamu.' },
    { soal: 'Kata ganti untuk orang banyak (diri kita dan orang yang diajak bicara) adalah...', pilihan: ['Kami', 'Mereka', 'Kita', 'Dia'], jawaban_benar: 'Kita', level: 1, explanation: 'Kita bersifat inklusif (pembicara + pendengar).' },
    { soal: 'Kalimat ajakan yang bersifat membakar semangat untuk orang banyak (misalnya saat lomba) adalah...', pilihan: ['Ayo, kita pasti bisa juara!', 'Cepatlah, aku mau tidur.', 'Tolong diam!', 'Di mana ini?'], jawaban_benar: 'Ayo, kita pasti bisa juara!', level: 1, explanation: 'Ajakan positif / motivasi.' },
    { soal: 'Lawan kata (antonim) dari "Kompak" adalah...', pilihan: ['Solid', 'Rukun', 'Bercerai-berai / Berantakan', 'Hebat'], jawaban_benar: 'Bercerai-berai / Berantakan', level: 1, explanation: 'Kompak (bersatu) berlawanan dengan tercerai.' },
    { soal: 'Pemberitahuan kepada orang banyak (misal ditempel di mading sekolah) tentang akan diadakannya kerja bakti disebut...', pilihan: ['Surat pribadi', 'Pengumuman / Pengumuman resmi', 'Surat wasiat', 'Resep'], jawaban_benar: 'Pengumuman / Pengumuman resmi', level: 1, explanation: 'Pengumuman ditujukan ke publik.' },
    { soal: 'Kata "Maju" dan "Mundur" adalah contoh sepasang kata yang saling...', pilihan: ['Bersinonim (Sama arti)', 'Berantonim (Berlawanan arah/arti)', 'Membenci', 'Melengkapi'], jawaban_benar: 'Berantonim (Berlawanan arah/arti)', level: 1, explanation: 'Maju X Mundur.' },
    { soal: 'Kalimat majemuk: "Kita harus bersatu, ... kita bisa menjadi pemenang." Konjungsi (kata hubung) yang tepat adalah...', pilihan: ['Walaupun', 'Agar / Supaya', 'Atau', 'Tetapi'], jawaban_benar: 'Agar / Supaya', level: 1, explanation: 'Tujuan (agar) dari persatuan adalah kemenangan.' },
    // 7 Sedang
    { soal: 'Teks yang dibacakan di depan orang banyak untuk mengajak atau menyampaikan gagasan (seperti amanat pembina upacara) disebut...', pilihan: ['Berdialog', 'Berpuisi', 'Pidato (Orasi)', 'Menyanyi'], jawaban_benar: 'Pidato (Orasi)', level: 2, explanation: 'Pidato adalah wicara monolog di depan umum.' },
    { soal: 'Struktur Teks Pidato terdiri dari tiga bagian utama, yaitu...', pilihan: ['Orientasi, Komplikasi, Resolusi', 'Pembukaan, Isi, dan Penutup', 'Judul, Bahan, Langkah-langkah', 'Bait, Baris, Rima'], jawaban_benar: 'Pembukaan, Isi, dan Penutup', level: 2, explanation: 'Standar struktur naskah pidato/sambutan.' },
    { soal: 'Bagian "Pembukaan" dalam pidato biasanya berisi...', pilihan: ['Kesimpulan dan ucapan terima kasih akhir', 'Inti masalah yang dibahas', 'Salam pembuka, puji syukur kepada Tuhan, dan sapaan penghormatan kepada hadirin', 'Daftar nama panitia'], jawaban_benar: 'Salam pembuka, puji syukur kepada Tuhan, dan sapaan penghormatan kepada hadirin', level: 2, explanation: 'Muqaddimah/pembukaan selalu diawali salam.' },
    { soal: 'Jika kamu menulis pengumuman, 3 unsur WAJIB yang tidak boleh terlewat agar orang tidak bingung adalah...', pilihan: ['Warna baju, makanan, minuman', 'Hari/Tanggal acara, Waktu (Jam), dan Tempat pelaksanaan', 'Silsilah keluarga ketua panitia', 'Nomor sepatu panitia'], jawaban_benar: 'Hari/Tanggal acara, Waktu (Jam), dan Tempat pelaksanaan', level: 2, explanation: 'Waktu dan lokasi adalah inti pengumuman acara.' },
    { soal: 'Peribahasa "Ringan sama dijinjing, berat sama dipikul" sangat cocok dengan tema Bergerak Bersama. Makna dari peribahasa tersebut adalah...', pilihan: ['Pekerjaan berat disuruh ke orang lain', 'Pekerjaan, baik susah maupun mudah, dikerjakan secara bersama-sama (gotong royong)', 'Mengangkat barang dengan ringan', 'Meninggalkan teman yang kesusahan'], jawaban_benar: 'Pekerjaan, baik susah maupun mudah, dikerjakan secara bersama-sama (gotong royong)', level: 2, explanation: 'Solidaritas tim.' },
    { soal: 'Penggunaan imbuhan "pe-an" pada kata "Satu" menjadi "Persatuan" memiliki makna...', pilihan: ['Orang yang menyatukan', 'Alat untuk menyatukan', 'Hal atau keadaan menjadi satu / ikatan (Kata Benda Abstrak)', 'Banyak angka satu'], jawaban_benar: 'Hal atau keadaan menjadi satu / ikatan (Kata Benda Abstrak)', level: 2, explanation: 'Imbuhan pe-an / per-an membentuk kata benda (nomina).' },
    { soal: 'Kata "Aspirasi" yang sering diutarakan oleh masyarakat kepada pemimpinnya bermakna...', pilihan: ['Harapan, keinginan, atau cita-cita', 'Kemarahan besar', 'Uang tunai', 'Penolakan'], jawaban_benar: 'Harapan, keinginan, atau cita-cita', level: 2, explanation: 'Menyampaikan aspirasi = menyampaikan harapan rakyat.' },
    // 3 Sukar
    { soal: 'Dalam naskah pidato persuasif kampanye Pemilihan Ketua OSIS, kalimat mana yang paling efektif memancing simpati audiens?', pilihan: ['Pilih saya, kalau tidak awas ya!', 'Saya adalah orang paling pintar di sekolah ini.', 'Mari bersama-sama kita wujudkan sekolah yang lebih bersih, kreatif, dan berprestasi. Suara kalian adalah perubahan!', 'Terserah kalian mau pilih siapa.'], jawaban_benar: 'Mari bersama-sama kita wujudkan sekolah yang lebih bersih, kreatif, dan berprestasi. Suara kalian adalah perubahan!', level: 3, explanation: 'Ajakan inklusif (kita) yang membawa visi/harapan positif sangat efektif.' },
    { soal: 'Kalimat Aktif Intransitif adalah kalimat yang subjeknya melakukan pekerjaan tapi TIDAK butuh Objek. Manakah contoh kalimat Aktif Intransitif pada kegiatan massal?', pilihan: ['Warga desa mengecat gapura 17-an.', 'Seluruh siswa kelas 5 berkumpul di lapangan.', 'Ibu guru membagikan piala penghargaan.', 'Budi memukul beduk kemerdekaan.'], jawaban_benar: 'Selalu siswa kelas 5 berkumpul di lapangan.', level: 3, explanation: 'Maaf, jawabannya "Seluruh siswa kelas 5 berkumpul di lapangan." Kata "berkumpul" tidak butuh objek.' }, // Let's correct text in actual export
    { soal: 'Majas Metonimia adalah majas yang menggunakan nama merk/label untuk merujuk pada benda umum (misal: "Ibu mencuci baju dengan Rinso" padahal merknya Daia). Dalam kegiatan "Bergerak Bersama" membersihkan lingkungan, manakah yang mengandung Metonimia?', pilihan: ['Budi menyapu lantai.', 'Warga menyemprotkan cairan pembasmi kuman.', 'Pak RT meminta warga membeli Aqua untuk minum para relawan pekerja bakti.', 'Air sungai mengalir deras.'], jawaban_benar: 'Pak RT meminta warga membeli Aqua untuk minum para relawan pekerja bakti.', level: 3, explanation: '"Aqua" digunakan untuk menyebut "air mineral kemasan", padahal bisa merk apa saja.' }
  ]
};

// Perbaikan kecil di soal no 9 (Sedang) k5-bind-08
soalData['k5-bind-08'][18] = { 
  soal: 'Kalimat Aktif Intransitif adalah kalimat yang subjeknya melakukan pekerjaan tapi TIDAK butuh Objek. Manakah contoh kalimat Aktif Intransitif pada kegiatan massal?', 
  pilihan: ['Warga desa mengecat gapura.', 'Seluruh siswa kelas 5 berkumpul di lapangan.', 'Ibu guru membagikan piala penghargaan.', 'Budi memukul beduk kemerdekaan.'], 
  jawaban_benar: 'Seluruh siswa kelas 5 berkumpul di lapangan.', 
  level: 3, 
  explanation: 'Kata "berkumpul" merupakan kata kerja intransitif (tidak memerlukan objek pelengkap).' 
};

let sql = `
-- Migration: 070_seed_k5_bind_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bind-05 sampai 08 (Total 80 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];
  if(!questions) return;
  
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

fs.writeFileSync('supabase/migrations/070_seed_k5_bind_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/070_seed_k5_bind_batch_2.sql (80 soal real k5-bind batch 2)');
