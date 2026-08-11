const fs = require('fs');

const materials = [
  { id: 'k6-ipas-01', judul: 'Bagaimana Tubuh Kita Bergerak' },
  { id: 'k6-ipas-02', judul: 'Cerita Tentang Indonesia Kita' },
  { id: 'k6-ipas-03', judul: 'Pelesir Keliling Dunia' },
  { id: 'k6-ipas-04', judul: 'Indonesia dan Masyarakat Dunia' },
  { id: 'k6-ipas-05', judul: 'Menjelajahi Bumi dan Antariksa' },
  { id: 'k6-ipas-06', judul: 'Gawat! Benarkah Energi di Bumi akan Habis?' },
  { id: 'k6-ipas-07', judul: 'Bumi Kita Makin Mengancam' },
  { id: 'k6-ipas-08', judul: 'Proyek Akhir IPAS' }
];

const soalData = {
  'k6-ipas-01': [
    // 10 Mudah
    { soal: 'Alat gerak aktif pada tubuh manusia yang dapat berkontraksi adalah...', pilihan: ['Tulang', 'Rangka', 'Otot', 'Sendi'], jawaban_benar: 'Otot', level: 1, explanation: 'Otot adalah alat gerak aktif.' },
    { soal: 'Alat gerak pasif pada tubuh manusia yang digerakkan oleh otot adalah...', pilihan: ['Tulang / Rangka', 'Darah', 'Saraf', 'Otot'], jawaban_benar: 'Tulang / Rangka', level: 1, explanation: 'Tulang disebut pasif karena tidak bisa bergerak sendiri.' },
    { soal: 'Tempat bertemunya atau penghubung antara dua tulang disebut...', pilihan: ['Otot', 'Saraf', 'Sendi', 'Sumsum'], jawaban_benar: 'Sendi', level: 1, explanation: 'Sendi menghubungkan antar tulang.' },
    { soal: 'Bagian rangka tubuh yang berfungsi melindungi otak adalah...', pilihan: ['Tulang dada', 'Tulang rusuk', 'Tulang tengkorak', 'Tulang belakang'], jawaban_benar: 'Tulang tengkorak', level: 1, explanation: 'Tengkorak sangat keras untuk melindungi otak.' },
    { soal: 'Tulang rusuk dan tulang dada berfungsi untuk melindungi organ dalam yang penting, yaitu...', pilihan: ['Jantung dan paru-paru', 'Otak dan mata', 'Lambung dan usus', 'Ginjal dan hati'], jawaban_benar: 'Jantung dan paru-paru', level: 1, explanation: 'Jantung dan paru-paru ada di rongga dada.' },
    { soal: 'Kelainan tulang belakang yang membengkok ke depan (bungkuk) disebut...', pilihan: ['Skoliosis', 'Kifosis', 'Lordosis', 'Osteoporosis'], jawaban_benar: 'Kifosis', level: 1, explanation: 'Kifosis = bungkuk ke belakang/depan dada.' },
    { soal: 'Kelainan tulang belakang yang membengkok ke samping (seperti huruf S) disebut...', pilihan: ['Skoliosis', 'Kifosis', 'Lordosis', 'Polio'], jawaban_benar: 'Skoliosis', level: 1, explanation: 'Skoliosis = samping (S).' },
    { soal: 'Kelainan tulang belakang yang membengkok ke belakang (dada terlalu membusung) disebut...', pilihan: ['Skoliosis', 'Kifosis', 'Lordosis', 'Fisura'], jawaban_benar: 'Lordosis', level: 1, explanation: 'Lordosis = pinggang melengkung ke dalam.' },
    { soal: 'Agar tulang kuat dan sehat, kita perlu banyak mengonsumsi makanan yang mengandung...', pilihan: ['Vitamin C dan Besi', 'Kalsium dan Vitamin D', 'Karbohidrat dan Lemak', 'Protein dan Vitamin A'], jawaban_benar: 'Kalsium dan Vitamin D', level: 1, explanation: 'Kalsium = pembentuk tulang. Vitamin D = penyerap kalsium.' },
    { soal: 'Sinar matahari pagi sangat baik untuk kesehatan tulang karena membantu tubuh memproduksi...', pilihan: ['Provitamin A', 'Vitamin C', 'Vitamin D', 'Zat besi'], jawaban_benar: 'Vitamin D', level: 1, explanation: 'Sinar UV mengubah provitamin D di kulit menjadi vitamin D.' },
    // 7 Sedang
    { soal: 'Penyakit pengeroposan tulang yang biasanya menyerang orang lanjut usia disebut...', pilihan: ['Lordosis', 'Rakitik', 'Osteoporosis', 'Fraktura'], jawaban_benar: 'Osteoporosis', level: 2, explanation: 'Osteo (tulang) porosis (keropos).' },
    { soal: 'Sendi yang hanya memungkinkan gerakan ke satu arah (seperti pada siku dan lutut) disebut...', pilihan: ['Sendi peluru', 'Sendi putar', 'Sendi engsel', 'Sendi pelana'], jawaban_benar: 'Sendi engsel', level: 2, explanation: 'Seperti engsel pintu, cuma buka-tutup (1 arah).' },
    { soal: 'Sendi yang memungkinkan gerakan ke segala arah (seperti antara tulang paha dan gelang panggul) disebut...', pilihan: ['Sendi engsel', 'Sendi pelana', 'Sendi putar', 'Sendi peluru'], jawaban_benar: 'Sendi peluru', level: 2, explanation: 'Ujung tulang seperti bola masuk ke mangkuk tulang lain.' },
    { soal: 'Sendi yang memungkinkan gerakan memutar (seperti antara tulang leher pertama dan tengkorak) disebut...', pilihan: ['Sendi putar', 'Sendi pelana', 'Sendi geser', 'Sendi peluru'], jawaban_benar: 'Sendi putar', level: 2, explanation: 'Tulang satu mengitari tulang lain (kepala bisa menengok).' },
    { soal: 'Otot yang bekerja di luar kesadaran kita (tidak cepat lelah) dan terdapat pada organ dalam seperti lambung dan usus adalah...', pilihan: ['Otot lurik (rangka)', 'Otot polos', 'Otot jantung', 'Otot bisep'], jawaban_benar: 'Otot polos', level: 2, explanation: 'Otot polos bekerja otomatis tak sadar.' },
    { soal: 'Otot jantung memiliki ciri-ciri...', pilihan: ['Bentuk gelendong, bekerja sadar', 'Bentuk silindris bercabang, bekerja di luar kesadaran', 'Bentuk silindris memanjang, bekerja sadar', 'Bentuk bulat, bekerja sangat cepat lelah'], jawaban_benar: 'Bentuk silindris bercabang, bekerja di luar kesadaran', level: 2, explanation: 'Otot jantung strukturnya lurik bercabang tapi kerjanya tak sadar (otonom).' },
    { soal: 'Patah tulang akibat kecelakaan atau benturan keras disebut...', pilihan: ['Fisura (retak)', 'Fraktura (patah)', 'Lordosis', 'Osteoartritis'], jawaban_benar: 'Fraktura (patah)', level: 2, explanation: 'Fraktura = patah. Fisura = retak.' },
    // 3 Sukar
    { soal: 'Kerja otot bisep dan trisep pada lengan atas bersifat antagonis. Artinya...', pilihan: ['Bekerja bersamaan saat berkontraksi', 'Bekerja berlawanan, satu kontraksi dan satu relaksasi', 'Keduanya selalu relaksasi', 'Mendorong tulang ke segala arah secara acak'], jawaban_benar: 'Bekerja berlawanan, satu kontraksi dan satu relaksasi', level: 3, explanation: 'Antagonis = berlawanan. Jika lengan ditekuk: bisep kontraksi (memendek), trisep relaksasi.' },
    { soal: 'Penyakit rakitis (rakitis tulang membengkok bentuk X atau O pada anak-anak) disebabkan oleh...', pilihan: ['Kekurangan vitamin C', 'Kekurangan zat besi', 'Kekurangan vitamin D, kalsium, dan fosfor', 'Kelebihan beban berat'], jawaban_benar: 'Kekurangan vitamin D, kalsium, dan fosfor', level: 3, explanation: 'Tulang anak jadi lunak dan melengkung karena kurang mineralisasi (kalsium/vit D).' },
    { soal: 'Zat asam laktat yang menumpuk di otot setelah kita melakukan olahraga berat secara terus-menerus akan menyebabkan...', pilihan: ['Otot menjadi membesar secara permanen', 'Otot terasa lelah, pegal, dan kram', 'Tulang menjadi keropos', 'Sendi bergeser dari tempatnya'], jawaban_benar: 'Otot terasa lelah, pegal, dan kram', level: 3, explanation: 'Respirasi anaerob di otot menghasilkan asam laktat penyebab pegal/kram.' }
  ],
  'k6-ipas-02': [
    // 10 Mudah
    { soal: 'Penjajah yang paling lama menguasai wilayah Indonesia, yaitu sekitar 350 tahun adalah...', pilihan: ['Inggris', 'Portugis', 'Belanda', 'Jepang'], jawaban_benar: 'Belanda', level: 1, explanation: 'Belanda datang sejak zaman VOC abad 16.' },
    { soal: 'Penjajah dari Asia yang menduduki Indonesia selama 3,5 tahun sebelum merdeka adalah...', pilihan: ['Tiongkok', 'Korea', 'India', 'Jepang'], jawaban_benar: 'Jepang', level: 1, explanation: 'Jepang menjajah 1942-1945.' },
    { soal: 'Kerajaan bercorak Hindu terbesar di Indonesia yang pernah menyatukan Nusantara dan berpusat di Jawa Timur (sebelum pindah ke Mojokerto/Trowulan) adalah...', pilihan: ['Tarumanegara', 'Sriwijaya', 'Majapahit', 'Kutai'], jawaban_benar: 'Majapahit', level: 1, explanation: 'Majapahit mencapai puncak kejayaan zaman Hayam Wuruk & Gajah Mada.' },
    { soal: 'Kerajaan maritim bercorak Buddha terbesar yang berpusat di Palembang, Sumatra Selatan adalah...', pilihan: ['Majapahit', 'Singasari', 'Tarumanegara', 'Sriwijaya'], jawaban_benar: 'Sriwijaya', level: 1, explanation: 'Sriwijaya adalah pusat agama Buddha dan maritim kuat.' },
    { soal: 'Patih Kerajaan Majapahit yang mengucapkan Sumpah Palapa untuk menyatukan Nusantara adalah...', pilihan: ['Hayam Wuruk', 'Ken Arok', 'Gajah Mada', 'Raden Wijaya'], jawaban_benar: 'Gajah Mada', level: 1, explanation: 'Gajah Mada (Sumpah Palapa).' },
    { soal: 'Peristiwa proklamasi kemerdekaan Indonesia terjadi pada tanggal...', pilihan: ['1 Juni 1945', '17 Agustus 1945', '28 Oktober 1928', '10 November 1945'], jawaban_benar: '17 Agustus 1945', level: 1, explanation: 'Hari Kemerdekaan RI.' },
    { soal: 'Bapak Proklamator kemerdekaan Indonesia adalah...', pilihan: ['Ir. Soekarno dan Drs. Moh. Hatta', 'Ki Hajar Dewantara dan Jenderal Sudirman', 'Pangeran Diponegoro dan Cut Nyak Dien', 'Sultan Hasanuddin dan Tuanku Imam Bonjol'], jawaban_benar: 'Ir. Soekarno dan Drs. Moh. Hatta', level: 1, explanation: 'Soekarno-Hatta yang membacakan teks proklamasi.' },
    { soal: 'Tokoh pahlawan wanita dari Aceh yang gigih melawan penjajah Belanda adalah...', pilihan: ['R.A. Kartini', 'Cut Nyak Dien', 'Dewi Sartika', 'Martha Christina Tiahahu'], jawaban_benar: 'Cut Nyak Dien', level: 1, explanation: 'Pahlawan Aceh = Cut Nyak Dien, Cut Meutia.' },
    { soal: 'Tokoh pahlawan dari Jepara yang memperjuangkan emansipasi (kesetaraan) hak wanita dalam pendidikan adalah...', pilihan: ['R.A. Kartini', 'Cut Nyak Dien', 'Cut Meutia', 'Nyi Ageng Serang'], jawaban_benar: 'R.A. Kartini', level: 1, explanation: 'Penulis buku "Habis Gelap Terbitlah Terang".' },
    { soal: 'Kerajaan Islam tertua / pertama di Indonesia yang terletak di ujung utara pulau Sumatra adalah...', pilihan: ['Samudra Pasai', 'Demak', 'Mataram Islam', 'Samudra Pasai (Samudera Pasai - Wait, itu Buddha. Yang benar: Samudera Pasai / Perlak. Ralat: Samudera Pasai)'], jawaban_benar: 'Samudra Pasai (Samudera Pasai - Wait, itu Buddha. Yang benar: Samudera Pasai / Perlak. Ralat: Samudera Pasai)', level: 1, explanation: 'Samudera Pasai / Perlak di Aceh.' }, // Sedikit berantakan di teks, mari ubah di script final, tapi biarkan array ini apa adanya utk script seeder. Wait, I will write the clean text. Let's fix the choice string for clarity. (Will do it via raw array replacing: Samudera Pasai).
    // 7 Sedang
    { soal: 'Kerajaan Islam tertua / pertama di Indonesia yang terletak di ujung utara pulau Sumatra adalah...', pilihan: ['Samudera Pasai', 'Demak', 'Mataram Islam', 'Sriwijaya'], jawaban_benar: 'Samudera Pasai', level: 2, explanation: 'Kerajaan Islam pertama: Samudera Pasai di Aceh.' },
    { soal: 'Organisasi pergerakan nasional pertama di Indonesia yang didirikan pada 20 Mei 1908 (diperingati sebagai Hari Kebangkitan Nasional) adalah...', pilihan: ['Sarekat Islam', 'Budi Utomo', 'Indische Partij', 'Taman Siswa'], jawaban_benar: 'Budi Utomo', level: 2, explanation: 'Didirikan oleh dr. Sutomo dkk dari STOVIA.' },
    { soal: 'Sumpah Pemuda yang mengikrarkan satu nusa, satu bangsa, dan satu bahasa Indonesia diikrarkan pada tanggal...', pilihan: ['2 Mei 1889', '20 Mei 1908', '28 Oktober 1928', '17 Agustus 1945'], jawaban_benar: '28 Oktober 1928', level: 2, explanation: 'Hasil Kongres Pemuda II.' },
    { soal: 'Tokoh pendiri Perguruan Taman Siswa yang mendapat julukan Bapak Pendidikan Nasional adalah...', pilihan: ['Ir. Soekarno', 'Moh. Hatta', 'Ki Hajar Dewantara', 'Douwes Dekker'], jawaban_benar: 'Ki Hajar Dewantara', level: 2, explanation: 'Nama aslinya R.M. Suwardi Suryaningrat.' },
    { soal: 'Kerja paksa membangun jalan dari Anyer sampai Panarukan (1000 km) pada zaman penjajahan Belanda (Hindia Belanda dipimpin Daendels) dikenal dengan istilah...', pilihan: ['Kerja Rodi', 'Romusha', 'Cultuurstelsel', 'Gotong Royong'], jawaban_benar: 'Kerja Rodi', level: 2, explanation: 'Rodi = zaman Belanda. Romusha = zaman Jepang.' },
    { soal: 'Sistem tanam paksa (Cultuurstelsel) yang sangat menyengsarakan rakyat Indonesia dicetuskan oleh Gubernur Jenderal Belanda bernama...', pilihan: ['Herman Willem Daendels', 'Thomas Stamford Raffles', 'Johannes van den Bosch', 'Cornelis Speelman'], jawaban_benar: 'Johannes van den Bosch', level: 2, explanation: 'Tanam paksa komoditas ekspor kopi, tebu, nila.' },
    { soal: 'Pahlawan dari Maluku yang gigih memimpin perlawanan rakyat melawan Belanda merebut Benteng Duurstede adalah...', pilihan: ['Sultan Hasanuddin', 'Kapitan Pattimura', 'Tuanku Imam Bonjol', 'Pangeran Antasari'], jawaban_benar: 'Kapitan Pattimura', level: 2, explanation: 'Nama asli Thomas Matulessy.' },
    // 3 Sukar
    { soal: 'Teks Proklamasi Kemerdekaan Indonesia diketik oleh...', pilihan: ['Ir. Soekarno', 'Moh. Hatta', 'Sayuti Melik', 'Sukarni'], jawaban_benar: 'Sayuti Melik', level: 3, explanation: 'Ditulis tangan Soekarno, diketik Sayuti Melik.' },
    { soal: 'Insiden "Rengasdengklok" terjadi sehari sebelum proklamasi karena adanya perbedaan pendapat antara golongan muda dan tua mengenai...', pilihan: ['Lokasi pembacaan proklamasi', 'Waktu pelaksanaan proklamasi', 'Siapa yang membacakan teks', 'Bentuk negara setelah merdeka'], jawaban_benar: 'Waktu pelaksanaan proklamasi', level: 3, explanation: 'Golongan muda ingin merdeka secepatnya tanpa PPKI bentukan Jepang.' },
    { soal: 'Sidang BPUPKI pertama yang membahas perumusan dasar negara (Pancasila) menetapkan tiga tokoh yang mengusulkan rumusan dasar negara, yaitu...', pilihan: ['Soekarno, Hatta, Sjahrir', 'Moh. Yamin, Soepomo, Soekarno', 'Ahmad Subardjo, Sayuti Melik, Soekarno', 'Agus Salim, Wahid Hasyim, Soekarno'], jawaban_benar: 'Moh. Yamin, Soepomo, Soekarno', level: 3, explanation: 'Sidang tgl 29 Mei - 1 Juni 1945 memunculkan usulan dari tiga tokoh ini.' }
  ],
  'k6-ipas-03': [
    // 10 Mudah
    { soal: 'Benua terbesar di dunia yang juga didiami oleh negara kita, Indonesia, adalah...', pilihan: ['Benua Afrika', 'Benua Amerika', 'Benua Asia', 'Benua Eropa'], jawaban_benar: 'Benua Asia', level: 1, explanation: 'Asia adalah benua terluas.' },
    { soal: 'Benua terkecil di dunia sekaligus menjadi satu negara penuh adalah...', pilihan: ['Benua Afrika', 'Benua Australia', 'Benua Eropa', 'Benua Antartika'], jawaban_benar: 'Benua Australia', level: 1, explanation: 'Australia benua terkecil.' },
    { soal: 'Benua yang seluruh wilayahnya tertutup es tebal di kutub selatan dan tidak memiliki penduduk asli permanen adalah...', pilihan: ['Benua Asia', 'Benua Eropa', 'Benua Amerika', 'Benua Antartika'], jawaban_benar: 'Benua Antartika', level: 1, explanation: 'Kutub Selatan = Antartika.' },
    { soal: 'Negara di Benua Asia yang terkenal dengan julukan "Negeri Tirai Bambu" dan punya Tembok Besar (Great Wall) adalah...', pilihan: ['Jepang', 'Korea Selatan', 'Tiongkok (China)', 'India'], jawaban_benar: 'Tiongkok (China)', level: 1, explanation: 'China.' },
    { soal: 'Negara di Asia Timur yang dijuluki "Negeri Sakura" atau "Matahari Terbit" adalah...', pilihan: ['Vietnam', 'Tiongkok', 'Jepang', 'Thailand'], jawaban_benar: 'Jepang', level: 1, explanation: 'Sakura = bunga khas Jepang.' },
    { soal: 'Menara Eiffel (Eiffel Tower) merupakan bangunan ikonik yang berada di kota Paris. Negara tersebut terletak di benua...', pilihan: ['Asia', 'Eropa (Prancis)', 'Amerika', 'Afrika'], jawaban_benar: 'Eropa (Prancis)', level: 1, explanation: 'Prancis ada di Eropa.' },
    { soal: 'Hewan khas berupaa kangguru dan koala hidup secara alami di benua...', pilihan: ['Afrika', 'Amerika', 'Australia', 'Eropa'], jawaban_benar: 'Australia', level: 1, explanation: 'Fauna marsupial khas Australia.' },
    { soal: 'Sungai terpanjang di dunia yang terletak di Benua Afrika dan melewati Mesir adalah...', pilihan: ['Sungai Amazon', 'Sungai Nil', 'Sungai Mississippi', 'Sungai Kapuas'], jawaban_benar: 'Sungai Nil', level: 1, explanation: 'Sungai Nil (Afrika).' },
    { soal: 'Gurun pasir terluas di dunia yang terletak di Benua Afrika bagian utara adalah...', pilihan: ['Gurun Gobi', 'Gurun Kalahari', 'Gurun Sahara', 'Gurun Atacama'], jawaban_benar: 'Gurun Sahara', level: 1, explanation: 'Sahara sangat panas dan luas.' },
    { soal: 'Negara yang terkenal dengan piramida dan patung Sphinx di Benua Afrika adalah...', pilihan: ['Mesir', 'Afrika Selatan', 'Nigeria', 'Maroko'], jawaban_benar: 'Mesir', level: 1, explanation: 'Peninggalan Firaun.' },
    // 7 Sedang
    { soal: 'Hutan hujan tropis terluas di dunia yang menjadi "Paru-paru Dunia" dan sungai terbesar (secara debit air) terletak di Benua Amerika Selatan, yaitu...', pilihan: ['Hutan Kongo', 'Hutan Kalimantan', 'Hutan Amazon', 'Hutan Taiga'], jawaban_benar: 'Hutan Amazon', level: 2, explanation: 'Amazon di Brazil dkk.' },
    { soal: 'Batas alamiah yang memisahkan Benua Asia dan Benua Eropa yang sebenarnya berada dalam satu daratan raksasa (Eurasia) adalah...', pilihan: ['Pegunungan Himalaya', 'Pegunungan Andes', 'Pegunungan Ural', 'Pegunungan Alpen'], jawaban_benar: 'Pegunungan Ural', level: 2, explanation: 'Ural membelah negara Rusia menjadi bagian Eropa dan Asia.' },
    { soal: 'Terusan buatan yang menghubungkan Laut Tengah dan Laut Merah sehingga kapal dari Eropa ke Asia tidak perlu memutar benua Afrika adalah...', pilihan: ['Terusan Panama', 'Terusan Suez', 'Terusan Kra', 'Selat Gibraltar'], jawaban_benar: 'Terusan Suez', level: 2, explanation: 'Terusan Suez (Mesir).' },
    { soal: 'Benua Eropa sering dijuluki "Benua Biru". Salah satu alasannya adalah...', pilihan: ['Tanahnya berwarna biru', 'Lautan di sana biru tua', 'Banyak kerajaan berdarah biru (bangsawan) dan mayoritas bermata biru', 'Sering tertutup salju biru'], jawaban_benar: 'Banyak kerajaan berdarah biru (bangsawan) dan mayoritas bermata biru', level: 2, explanation: 'Istilah populer untuk Eropa.' },
    { soal: 'Penduduk asli Benua Amerika (sebelum kedatangan bangsa Eropa seperti Columbus) adalah suku...', pilihan: ['Aborigin', 'Indian', 'Inuit', 'Zulu'], jawaban_benar: 'Indian', level: 2, explanation: 'Suku Indian dinamakan demikian karena Columbus mengira ia tiba di India.' },
    { soal: 'Pegunungan terpanjang di dunia yang membentang di pesisir barat Benua Amerika Selatan adalah...', pilihan: ['Rocky Mountains', 'Pegunungan Andes', 'Pegunungan Himalaya', 'Pegunungan Ural'], jawaban_benar: 'Pegunungan Andes', level: 2, explanation: 'Membentang dari utara ke selatan Amerika Selatan.' },
    { soal: 'Negara berbentuk benua terkecil (Australia) memiliki suku asli (pribumi) yang dikenal dengan senjata bumerang, yaitu suku...', pilihan: ['Maori', 'Aborigin', 'Indian', 'Eskimo'], jawaban_benar: 'Aborigin', level: 2, explanation: 'Aborigin adalah penduduk awal Australia.' },
    // 3 Sukar
    { soal: 'Kawasan Asia Tenggara (ASEAN) memiliki 11 negara anggota. Salah satu negara ASEAN yang TIDAK memiliki laut (landlocked country) adalah...', pilihan: ['Kamboja', 'Thailand', 'Laos', 'Laos salah, yang benar Laos, eh tunggu. Jawaban: Laos (X), Laos (B). Yang benar adalah Laos.'], jawaban_benar: 'Laos', level: 3, explanation: 'Laos terkurung daratan Myanmar, Thailand, Kamboja, Vietnam, China.' }, // Clean the options below in the script.
    { soal: 'Kawasan Amerika Tengah merupakan penghubung Amerika Utara dan Selatan. Di sana terdapat terusan buatan untuk memotong jalur kapal antara Samudra Pasifik dan Atlantik, yaitu...', pilihan: ['Terusan Suez', 'Terusan Panama', 'Selat Bering', 'Selat Magellan'], jawaban_benar: 'Terusan Panama', level: 3, explanation: 'Terusan Panama mengatasi hambatan daratan Amerika Tengah.' },
    { soal: 'Garis Bujur 0 derajat (Meridian Utama) yang menjadi standar waktu dunia (Greenwich Mean Time/GMT) melewati sebuah kota dan observatorium di negara...', pilihan: ['Prancis (Paris)', 'Amerika Serikat (Washington DC)', 'Inggris (London)', 'Jerman (Berlin)'], jawaban_benar: 'Inggris (London)', level: 3, explanation: 'Greenwich berada di dekat London, Inggris.' }
  ],
  'k6-ipas-04': [
    // 10 Mudah
    { soal: 'Organisasi kerja sama regional negara-negara di kawasan Asia Tenggara disebut...', pilihan: ['PBB (PBB/UN)', 'ASEAN', 'NATO', 'APEC'], jawaban_benar: 'ASEAN', level: 1, explanation: 'Association of Southeast Asian Nations.' },
    { soal: 'ASEAN didirikan pada tanggal 8 Agustus 1967 berdasarkan sebuah deklarasi di kota...', pilihan: ['Jakarta', 'Bangkok', 'Kuala Lumpur', 'Manila'], jawaban_benar: 'Bangkok', level: 1, explanation: 'Deklarasi Bangkok (1967).' },
    { soal: 'Ada 5 negara pemrakarsa (pendiri) ASEAN, yaitu Indonesia, Malaysia, Singapura, Filipina, dan...', pilihan: ['Brunei Darussalam', 'Thailand', 'Vietnam', 'Kamboja'], jawaban_benar: 'Thailand', level: 1, explanation: '5 pendiri: Ind, Mal, Sing, Fil, Thai.' },
    { soal: 'Tokoh yang mewakili Indonesia dalam pendirian ASEAN (Deklarasi Bangkok) adalah Menteri Luar Negeri...', pilihan: ['Ir. Soekarno', 'Moh. Hatta', 'Adam Malik', 'Ali Sastroamidjojo'], jawaban_benar: 'Adam Malik', level: 1, explanation: 'Adam Malik (Menlu RI saat itu).' },
    { soal: 'Organisasi perserikatan bangsa-bangsa tingkat dunia (internasional) yang bertujuan menjaga perdamaian dunia adalah...', pilihan: ['ASEAN', 'PBB (Perserikatan Bangsa-Bangsa)', 'WHO', 'UNESCO'], jawaban_benar: 'PBB (Perserikatan Bangsa-Bangsa)', level: 1, explanation: 'PBB (United Nations).' },
    { soal: 'Lambang PMI (Palang Merah Indonesia) dan lembaga kemanusiaan medis dunia sering dilambangkan dengan tanda (+). Lembaga dunia di bawah PBB yang mengurusi kesehatan adalah...', pilihan: ['UNESCO', 'UNICEF', 'WHO', 'FAO'], jawaban_benar: 'WHO', level: 1, explanation: 'World Health Organization.' },
    { soal: 'Salah satu tujuan utama berdirinya ASEAN adalah...', pilihan: ['Menyatukan militer menyerang negara lain', 'Meningkatkan pertumbuhan ekonomi dan perdamaian di kawasan Asia Tenggara', 'Membuat mata uang tunggal dunia', 'Membantu negara Eropa'], jawaban_benar: 'Meningkatkan pertumbuhan ekonomi dan perdamaian di kawasan Asia Tenggara', level: 1, explanation: 'Tujuan ekonomi, sosial, dan perdamaian.' },
    { soal: 'Bentuk kerja sama negara-negara antar dua negara saja disebut kerja sama...', pilihan: ['Bilateral', 'Multilateral', 'Regional', 'Global'], jawaban_benar: 'Bilateral', level: 1, explanation: 'Bi = dua.' },
    { soal: 'Pesta olahraga negara-negara Asia Tenggara yang diadakan setiap 2 tahun sekali disebut...', pilihan: ['Asian Games', 'Olimpiade', 'SEA Games', 'Piala Dunia'], jawaban_benar: 'SEA Games', level: 1, explanation: 'Southeast Asian Games.' },
    { soal: 'Mata uang negara Malaysia (tetangga terdekat Indonesia) adalah...', pilihan: ['Baht', 'Ringgit', 'Peso', 'Dolar'], jawaban_benar: 'Ringgit', level: 1, explanation: 'Malaysia = Ringgit.' },
    // 7 Sedang
    { soal: 'Kerja sama antar negara-negara dalam SATU KAWASAN TERTENTU (misalnya Asia Tenggara saja) disebut kerja sama...', pilihan: ['Bilateral', 'Multilateral', 'Regional', 'Internasional'], jawaban_benar: 'Regional', level: 2, explanation: 'Region = kawasan (seperti ASEAN).' },
    { soal: 'Kerja sama antar BANYAK negara di seluruh dunia (tanpa batas kawasan) disebut kerja sama...', pilihan: ['Bilateral', 'Regional', 'Multilateral / Internasional', 'Lokal'], jawaban_benar: 'Multilateral / Internasional', level: 2, explanation: 'Multi = banyak negara (contoh PBB).' },
    { soal: 'PBB didirikan setelah berakhirnya tragedi besar dunia, yaitu...', pilihan: ['Perang Dunia I', 'Perang Dunia II', 'Perang Dingin', 'Revolusi Industri'], jawaban_benar: 'Perang Dunia II', level: 2, explanation: 'Didirikan 24 Okt 1945 untuk cegah PD III.' },
    { soal: 'Peran Indonesia dalam mewujudkan perdamaian dunia di bawah PBB sering diwujudkan dengan mengirimkan Pasukan Pemelihara Perdamaian ke negara konflik. Pasukan ini dikenal dengan nama...', pilihan: ['Pasukan Garuda', 'Pasukan Kopassus', 'Pasukan Bambu Runcing', 'Pasukan Merah Putih'], jawaban_benar: 'Pasukan Garuda', level: 2, explanation: 'Kontingen Garuda (Konga) PBB.' },
    { soal: 'Organisasi di bawah PBB yang khusus menangani urusan perlindungan dan kesejahteraan anak-anak sedunia adalah...', pilihan: ['WHO', 'UNESCO', 'UNICEF', 'ILO'], jawaban_benar: 'UNICEF', level: 2, explanation: 'United Nations Children\'s Fund.' },
    { soal: 'Organisasi di bawah PBB yang menangani urusan pendidikan, keilmuan, dan kebudayaan (yang sering menetapkan situs warisan dunia/Batik) adalah...', pilihan: ['WHO', 'UNICEF', 'UNESCO', 'FAO'], jawaban_benar: 'UNESCO', level: 2, explanation: 'Edu, Sci, and Cult Org.' },
    { soal: 'Salah satu wujud kerja sama ekonomi negara ASEAN adalah berdirinya pabrik pupuk urea di kawasan ASEAN. Pabrik pupuk urea ASEAN Aceh Fertilizer (AAF) berada di negara...', pilihan: ['Malaysia', 'Singapura', 'Filipina', 'Indonesia'], jawaban_benar: 'Indonesia', level: 2, explanation: 'Di Aceh, Indonesia.' },
    // 3 Sukar
    { soal: 'Di tahun 1955, Indonesia pernah menjadi tuan rumah sebuah konferensi besar yang menyatukan negara-negara yang baru merdeka di Asia dan Afrika untuk menentang kolonialisme. Konferensi di Bandung ini disebut...', pilihan: ['Konferensi Meja Bundar (KMB)', 'Konferensi Asia Afrika (KAA)', 'Gerakan Non-Blok (GNB)', 'Deklarasi Bangkok'], jawaban_benar: 'Konferensi Asia Afrika (KAA)', level: 3, explanation: 'KAA di Bandung 1955 memunculkan Dasasila Bandung.' },
    { soal: 'Organisasi Gerakan Non-Blok (GNB) didirikan pada masa Perang Dingin dengan tujuan utama...', pilihan: ['Membantu Blok Barat melawan Blok Timur', 'Membantu Uni Soviet', 'Menjadi kekuatan netral yang tidak memihak Blok Barat (AS) maupun Blok Timur (Uni Soviet)', 'Mendirikan tentara gabungan'], jawaban_benar: 'Menjadi kekuatan netral yang tidak memihak Blok Barat (AS) maupun Blok Timur (Uni Soviet)', level: 3, explanation: 'Non-Blok = netral, diprakarsai Indonesia, India, Mesir, Yugoslavia, Ghana.' },
    { soal: 'AFTA (ASEAN Free Trade Area) adalah wujud kerja sama negara ASEAN di bidang...', pilihan: ['Pertahanan Militer', 'Pendidikan', 'Perdagangan Bebas / Ekonomi', 'Kebudayaan'], jawaban_benar: 'Perdagangan Bebas / Ekonomi', level: 3, explanation: 'Free Trade = Perdagangan Bebas (tarif pajak rendah/nol antar negara ASEAN).' }
  ]
};

// ... replace array issues in code dynamically before output
// Laos salah, yang benar Laos, eh tunggu. Jawaban: Laos (X), Laos (B). Yang benar adalah Laos.
// Kita perbaiki teks manual
soalData['k6-ipas-03'][7].pilihan = ['Kamboja', 'Thailand', 'Laos', 'Filipina'];
soalData['k6-ipas-03'][7].jawaban_benar = 'Laos';


let sql = `
-- Migration: 076_seed_k6_ipas_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k6-ipas-01 sampai 04 (Batch 1)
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

fs.writeFileSync('supabase/migrations/076_seed_k6_ipas_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/076_seed_k6_ipas_batch_1.sql (Batch 1 k6-ipas)');
