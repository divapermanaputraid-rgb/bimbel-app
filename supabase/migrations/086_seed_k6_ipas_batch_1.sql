
-- Migration: 076_seed_k6_ipas_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k6-ipas-01 sampai 04 (Batch 1)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-ipas-01-01', 'k6-ipas-01', 'choose_correct', 'Alat gerak aktif pada tubuh manusia yang dapat berkontraksi adalah...', '["Tulang","Rangka","Otot","Sendi"]'::jsonb, '"Otot"'::jsonb, 1, 10, 'Otot adalah alat gerak aktif.'
  ),
(
    'k6-ipas-01-02', 'k6-ipas-01', 'choose_correct', 'Alat gerak pasif pada tubuh manusia yang digerakkan oleh otot adalah...', '["Tulang / Rangka","Darah","Saraf","Otot"]'::jsonb, '"Tulang / Rangka"'::jsonb, 1, 10, 'Tulang disebut pasif karena tidak bisa bergerak sendiri.'
  ),
(
    'k6-ipas-01-03', 'k6-ipas-01', 'choose_correct', 'Tempat bertemunya atau penghubung antara dua tulang disebut...', '["Otot","Saraf","Sendi","Sumsum"]'::jsonb, '"Sendi"'::jsonb, 1, 10, 'Sendi menghubungkan antar tulang.'
  ),
(
    'k6-ipas-01-04', 'k6-ipas-01', 'choose_correct', 'Bagian rangka tubuh yang berfungsi melindungi otak adalah...', '["Tulang dada","Tulang rusuk","Tulang tengkorak","Tulang belakang"]'::jsonb, '"Tulang tengkorak"'::jsonb, 1, 10, 'Tengkorak sangat keras untuk melindungi otak.'
  ),
(
    'k6-ipas-01-05', 'k6-ipas-01', 'choose_correct', 'Tulang rusuk dan tulang dada berfungsi untuk melindungi organ dalam yang penting, yaitu...', '["Jantung dan paru-paru","Otak dan mata","Lambung dan usus","Ginjal dan hati"]'::jsonb, '"Jantung dan paru-paru"'::jsonb, 1, 10, 'Jantung dan paru-paru ada di rongga dada.'
  ),
(
    'k6-ipas-01-06', 'k6-ipas-01', 'choose_correct', 'Kelainan tulang belakang yang membengkok ke depan (bungkuk) disebut...', '["Skoliosis","Kifosis","Lordosis","Osteoporosis"]'::jsonb, '"Kifosis"'::jsonb, 1, 10, 'Kifosis = bungkuk ke belakang/depan dada.'
  ),
(
    'k6-ipas-01-07', 'k6-ipas-01', 'choose_correct', 'Kelainan tulang belakang yang membengkok ke samping (seperti huruf S) disebut...', '["Skoliosis","Kifosis","Lordosis","Polio"]'::jsonb, '"Skoliosis"'::jsonb, 1, 10, 'Skoliosis = samping (S).'
  ),
(
    'k6-ipas-01-08', 'k6-ipas-01', 'choose_correct', 'Kelainan tulang belakang yang membengkok ke belakang (dada terlalu membusung) disebut...', '["Skoliosis","Kifosis","Lordosis","Fisura"]'::jsonb, '"Lordosis"'::jsonb, 1, 10, 'Lordosis = pinggang melengkung ke dalam.'
  ),
(
    'k6-ipas-01-09', 'k6-ipas-01', 'choose_correct', 'Agar tulang kuat dan sehat, kita perlu banyak mengonsumsi makanan yang mengandung...', '["Vitamin C dan Besi","Kalsium dan Vitamin D","Karbohidrat dan Lemak","Protein dan Vitamin A"]'::jsonb, '"Kalsium dan Vitamin D"'::jsonb, 1, 10, 'Kalsium = pembentuk tulang. Vitamin D = penyerap kalsium.'
  ),
(
    'k6-ipas-01-10', 'k6-ipas-01', 'choose_correct', 'Sinar matahari pagi sangat baik untuk kesehatan tulang karena membantu tubuh memproduksi...', '["Provitamin A","Vitamin C","Vitamin D","Zat besi"]'::jsonb, '"Vitamin D"'::jsonb, 1, 10, 'Sinar UV mengubah provitamin D di kulit menjadi vitamin D.'
  ),
(
    'k6-ipas-01-11', 'k6-ipas-01', 'choose_correct', 'Penyakit pengeroposan tulang yang biasanya menyerang orang lanjut usia disebut...', '["Lordosis","Rakitik","Osteoporosis","Fraktura"]'::jsonb, '"Osteoporosis"'::jsonb, 2, 10, 'Osteo (tulang) porosis (keropos).'
  ),
(
    'k6-ipas-01-12', 'k6-ipas-01', 'choose_correct', 'Sendi yang hanya memungkinkan gerakan ke satu arah (seperti pada siku dan lutut) disebut...', '["Sendi peluru","Sendi putar","Sendi engsel","Sendi pelana"]'::jsonb, '"Sendi engsel"'::jsonb, 2, 10, 'Seperti engsel pintu, cuma buka-tutup (1 arah).'
  ),
(
    'k6-ipas-01-13', 'k6-ipas-01', 'choose_correct', 'Sendi yang memungkinkan gerakan ke segala arah (seperti antara tulang paha dan gelang panggul) disebut...', '["Sendi engsel","Sendi pelana","Sendi putar","Sendi peluru"]'::jsonb, '"Sendi peluru"'::jsonb, 2, 10, 'Ujung tulang seperti bola masuk ke mangkuk tulang lain.'
  ),
(
    'k6-ipas-01-14', 'k6-ipas-01', 'choose_correct', 'Sendi yang memungkinkan gerakan memutar (seperti antara tulang leher pertama dan tengkorak) disebut...', '["Sendi putar","Sendi pelana","Sendi geser","Sendi peluru"]'::jsonb, '"Sendi putar"'::jsonb, 2, 10, 'Tulang satu mengitari tulang lain (kepala bisa menengok).'
  ),
(
    'k6-ipas-01-15', 'k6-ipas-01', 'choose_correct', 'Otot yang bekerja di luar kesadaran kita (tidak cepat lelah) dan terdapat pada organ dalam seperti lambung dan usus adalah...', '["Otot lurik (rangka)","Otot polos","Otot jantung","Otot bisep"]'::jsonb, '"Otot polos"'::jsonb, 2, 10, 'Otot polos bekerja otomatis tak sadar.'
  ),
(
    'k6-ipas-01-16', 'k6-ipas-01', 'choose_correct', 'Otot jantung memiliki ciri-ciri...', '["Bentuk gelendong, bekerja sadar","Bentuk silindris bercabang, bekerja di luar kesadaran","Bentuk silindris memanjang, bekerja sadar","Bentuk bulat, bekerja sangat cepat lelah"]'::jsonb, '"Bentuk silindris bercabang, bekerja di luar kesadaran"'::jsonb, 2, 10, 'Otot jantung strukturnya lurik bercabang tapi kerjanya tak sadar (otonom).'
  ),
(
    'k6-ipas-01-17', 'k6-ipas-01', 'choose_correct', 'Patah tulang akibat kecelakaan atau benturan keras disebut...', '["Fisura (retak)","Fraktura (patah)","Lordosis","Osteoartritis"]'::jsonb, '"Fraktura (patah)"'::jsonb, 2, 10, 'Fraktura = patah. Fisura = retak.'
  ),
(
    'k6-ipas-01-18', 'k6-ipas-01', 'choose_correct', 'Kerja otot bisep dan trisep pada lengan atas bersifat antagonis. Artinya...', '["Bekerja bersamaan saat berkontraksi","Bekerja berlawanan, satu kontraksi dan satu relaksasi","Keduanya selalu relaksasi","Mendorong tulang ke segala arah secara acak"]'::jsonb, '"Bekerja berlawanan, satu kontraksi dan satu relaksasi"'::jsonb, 3, 10, 'Antagonis = berlawanan. Jika lengan ditekuk: bisep kontraksi (memendek), trisep relaksasi.'
  ),
(
    'k6-ipas-01-19', 'k6-ipas-01', 'choose_correct', 'Penyakit rakitis (rakitis tulang membengkok bentuk X atau O pada anak-anak) disebabkan oleh...', '["Kekurangan vitamin C","Kekurangan zat besi","Kekurangan vitamin D, kalsium, dan fosfor","Kelebihan beban berat"]'::jsonb, '"Kekurangan vitamin D, kalsium, dan fosfor"'::jsonb, 3, 10, 'Tulang anak jadi lunak dan melengkung karena kurang mineralisasi (kalsium/vit D).'
  ),
(
    'k6-ipas-01-20', 'k6-ipas-01', 'choose_correct', 'Zat asam laktat yang menumpuk di otot setelah kita melakukan olahraga berat secara terus-menerus akan menyebabkan...', '["Otot menjadi membesar secara permanen","Otot terasa lelah, pegal, dan kram","Tulang menjadi keropos","Sendi bergeser dari tempatnya"]'::jsonb, '"Otot terasa lelah, pegal, dan kram"'::jsonb, 3, 10, 'Respirasi anaerob di otot menghasilkan asam laktat penyebab pegal/kram.'
  ),
(
    'k6-ipas-02-01', 'k6-ipas-02', 'choose_correct', 'Penjajah yang paling lama menguasai wilayah Indonesia, yaitu sekitar 350 tahun adalah...', '["Inggris","Portugis","Belanda","Jepang"]'::jsonb, '"Belanda"'::jsonb, 1, 10, 'Belanda datang sejak zaman VOC abad 16.'
  ),
(
    'k6-ipas-02-02', 'k6-ipas-02', 'choose_correct', 'Penjajah dari Asia yang menduduki Indonesia selama 3,5 tahun sebelum merdeka adalah...', '["Tiongkok","Korea","India","Jepang"]'::jsonb, '"Jepang"'::jsonb, 1, 10, 'Jepang menjajah 1942-1945.'
  ),
(
    'k6-ipas-02-03', 'k6-ipas-02', 'choose_correct', 'Kerajaan bercorak Hindu terbesar di Indonesia yang pernah menyatukan Nusantara dan berpusat di Jawa Timur (sebelum pindah ke Mojokerto/Trowulan) adalah...', '["Tarumanegara","Sriwijaya","Majapahit","Kutai"]'::jsonb, '"Majapahit"'::jsonb, 1, 10, 'Majapahit mencapai puncak kejayaan zaman Hayam Wuruk & Gajah Mada.'
  ),
(
    'k6-ipas-02-04', 'k6-ipas-02', 'choose_correct', 'Kerajaan maritim bercorak Buddha terbesar yang berpusat di Palembang, Sumatra Selatan adalah...', '["Majapahit","Singasari","Tarumanegara","Sriwijaya"]'::jsonb, '"Sriwijaya"'::jsonb, 1, 10, 'Sriwijaya adalah pusat agama Buddha dan maritim kuat.'
  ),
(
    'k6-ipas-02-05', 'k6-ipas-02', 'choose_correct', 'Patih Kerajaan Majapahit yang mengucapkan Sumpah Palapa untuk menyatukan Nusantara adalah...', '["Hayam Wuruk","Ken Arok","Gajah Mada","Raden Wijaya"]'::jsonb, '"Gajah Mada"'::jsonb, 1, 10, 'Gajah Mada (Sumpah Palapa).'
  ),
(
    'k6-ipas-02-06', 'k6-ipas-02', 'choose_correct', 'Peristiwa proklamasi kemerdekaan Indonesia terjadi pada tanggal...', '["1 Juni 1945","17 Agustus 1945","28 Oktober 1928","10 November 1945"]'::jsonb, '"17 Agustus 1945"'::jsonb, 1, 10, 'Hari Kemerdekaan RI.'
  ),
(
    'k6-ipas-02-07', 'k6-ipas-02', 'choose_correct', 'Bapak Proklamator kemerdekaan Indonesia adalah...', '["Ir. Soekarno dan Drs. Moh. Hatta","Ki Hajar Dewantara dan Jenderal Sudirman","Pangeran Diponegoro dan Cut Nyak Dien","Sultan Hasanuddin dan Tuanku Imam Bonjol"]'::jsonb, '"Ir. Soekarno dan Drs. Moh. Hatta"'::jsonb, 1, 10, 'Soekarno-Hatta yang membacakan teks proklamasi.'
  ),
(
    'k6-ipas-02-08', 'k6-ipas-02', 'choose_correct', 'Tokoh pahlawan wanita dari Aceh yang gigih melawan penjajah Belanda adalah...', '["R.A. Kartini","Cut Nyak Dien","Dewi Sartika","Martha Christina Tiahahu"]'::jsonb, '"Cut Nyak Dien"'::jsonb, 1, 10, 'Pahlawan Aceh = Cut Nyak Dien, Cut Meutia.'
  ),
(
    'k6-ipas-02-09', 'k6-ipas-02', 'choose_correct', 'Tokoh pahlawan dari Jepara yang memperjuangkan emansipasi (kesetaraan) hak wanita dalam pendidikan adalah...', '["R.A. Kartini","Cut Nyak Dien","Cut Meutia","Nyi Ageng Serang"]'::jsonb, '"R.A. Kartini"'::jsonb, 1, 10, 'Penulis buku "Habis Gelap Terbitlah Terang".'
  ),
(
    'k6-ipas-02-10', 'k6-ipas-02', 'choose_correct', 'Kerajaan Islam tertua / pertama di Indonesia yang terletak di ujung utara pulau Sumatra adalah...', '["Samudra Pasai","Demak","Mataram Islam","Samudra Pasai (Samudera Pasai - Wait, itu Buddha. Yang benar: Samudera Pasai / Perlak. Ralat: Samudera Pasai)"]'::jsonb, '"Samudra Pasai (Samudera Pasai - Wait, itu Buddha. Yang benar: Samudera Pasai / Perlak. Ralat: Samudera Pasai)"'::jsonb, 1, 10, 'Samudera Pasai / Perlak di Aceh.'
  ),
(
    'k6-ipas-02-11', 'k6-ipas-02', 'choose_correct', 'Kerajaan Islam tertua / pertama di Indonesia yang terletak di ujung utara pulau Sumatra adalah...', '["Samudera Pasai","Demak","Mataram Islam","Sriwijaya"]'::jsonb, '"Samudera Pasai"'::jsonb, 2, 10, 'Kerajaan Islam pertama: Samudera Pasai di Aceh.'
  ),
(
    'k6-ipas-02-12', 'k6-ipas-02', 'choose_correct', 'Organisasi pergerakan nasional pertama di Indonesia yang didirikan pada 20 Mei 1908 (diperingati sebagai Hari Kebangkitan Nasional) adalah...', '["Sarekat Islam","Budi Utomo","Indische Partij","Taman Siswa"]'::jsonb, '"Budi Utomo"'::jsonb, 2, 10, 'Didirikan oleh dr. Sutomo dkk dari STOVIA.'
  ),
(
    'k6-ipas-02-13', 'k6-ipas-02', 'choose_correct', 'Sumpah Pemuda yang mengikrarkan satu nusa, satu bangsa, dan satu bahasa Indonesia diikrarkan pada tanggal...', '["2 Mei 1889","20 Mei 1908","28 Oktober 1928","17 Agustus 1945"]'::jsonb, '"28 Oktober 1928"'::jsonb, 2, 10, 'Hasil Kongres Pemuda II.'
  ),
(
    'k6-ipas-02-14', 'k6-ipas-02', 'choose_correct', 'Tokoh pendiri Perguruan Taman Siswa yang mendapat julukan Bapak Pendidikan Nasional adalah...', '["Ir. Soekarno","Moh. Hatta","Ki Hajar Dewantara","Douwes Dekker"]'::jsonb, '"Ki Hajar Dewantara"'::jsonb, 2, 10, 'Nama aslinya R.M. Suwardi Suryaningrat.'
  ),
(
    'k6-ipas-02-15', 'k6-ipas-02', 'choose_correct', 'Kerja paksa membangun jalan dari Anyer sampai Panarukan (1000 km) pada zaman penjajahan Belanda (Hindia Belanda dipimpin Daendels) dikenal dengan istilah...', '["Kerja Rodi","Romusha","Cultuurstelsel","Gotong Royong"]'::jsonb, '"Kerja Rodi"'::jsonb, 2, 10, 'Rodi = zaman Belanda. Romusha = zaman Jepang.'
  ),
(
    'k6-ipas-02-16', 'k6-ipas-02', 'choose_correct', 'Sistem tanam paksa (Cultuurstelsel) yang sangat menyengsarakan rakyat Indonesia dicetuskan oleh Gubernur Jenderal Belanda bernama...', '["Herman Willem Daendels","Thomas Stamford Raffles","Johannes van den Bosch","Cornelis Speelman"]'::jsonb, '"Johannes van den Bosch"'::jsonb, 2, 10, 'Tanam paksa komoditas ekspor kopi, tebu, nila.'
  ),
(
    'k6-ipas-02-17', 'k6-ipas-02', 'choose_correct', 'Pahlawan dari Maluku yang gigih memimpin perlawanan rakyat melawan Belanda merebut Benteng Duurstede adalah...', '["Sultan Hasanuddin","Kapitan Pattimura","Tuanku Imam Bonjol","Pangeran Antasari"]'::jsonb, '"Kapitan Pattimura"'::jsonb, 2, 10, 'Nama asli Thomas Matulessy.'
  ),
(
    'k6-ipas-02-18', 'k6-ipas-02', 'choose_correct', 'Teks Proklamasi Kemerdekaan Indonesia diketik oleh...', '["Ir. Soekarno","Moh. Hatta","Sayuti Melik","Sukarni"]'::jsonb, '"Sayuti Melik"'::jsonb, 3, 10, 'Ditulis tangan Soekarno, diketik Sayuti Melik.'
  ),
(
    'k6-ipas-02-19', 'k6-ipas-02', 'choose_correct', 'Insiden "Rengasdengklok" terjadi sehari sebelum proklamasi karena adanya perbedaan pendapat antara golongan muda dan tua mengenai...', '["Lokasi pembacaan proklamasi","Waktu pelaksanaan proklamasi","Siapa yang membacakan teks","Bentuk negara setelah merdeka"]'::jsonb, '"Waktu pelaksanaan proklamasi"'::jsonb, 3, 10, 'Golongan muda ingin merdeka secepatnya tanpa PPKI bentukan Jepang.'
  ),
(
    'k6-ipas-02-20', 'k6-ipas-02', 'choose_correct', 'Sidang BPUPKI pertama yang membahas perumusan dasar negara (Pancasila) menetapkan tiga tokoh yang mengusulkan rumusan dasar negara, yaitu...', '["Soekarno, Hatta, Sjahrir","Moh. Yamin, Soepomo, Soekarno","Ahmad Subardjo, Sayuti Melik, Soekarno","Agus Salim, Wahid Hasyim, Soekarno"]'::jsonb, '"Moh. Yamin, Soepomo, Soekarno"'::jsonb, 3, 10, 'Sidang tgl 29 Mei - 1 Juni 1945 memunculkan usulan dari tiga tokoh ini.'
  ),
(
    'k6-ipas-03-01', 'k6-ipas-03', 'choose_correct', 'Benua terbesar di dunia yang juga didiami oleh negara kita, Indonesia, adalah...', '["Benua Afrika","Benua Amerika","Benua Asia","Benua Eropa"]'::jsonb, '"Benua Asia"'::jsonb, 1, 10, 'Asia adalah benua terluas.'
  ),
(
    'k6-ipas-03-02', 'k6-ipas-03', 'choose_correct', 'Benua terkecil di dunia sekaligus menjadi satu negara penuh adalah...', '["Benua Afrika","Benua Australia","Benua Eropa","Benua Antartika"]'::jsonb, '"Benua Australia"'::jsonb, 1, 10, 'Australia benua terkecil.'
  ),
(
    'k6-ipas-03-03', 'k6-ipas-03', 'choose_correct', 'Benua yang seluruh wilayahnya tertutup es tebal di kutub selatan dan tidak memiliki penduduk asli permanen adalah...', '["Benua Asia","Benua Eropa","Benua Amerika","Benua Antartika"]'::jsonb, '"Benua Antartika"'::jsonb, 1, 10, 'Kutub Selatan = Antartika.'
  ),
(
    'k6-ipas-03-04', 'k6-ipas-03', 'choose_correct', 'Negara di Benua Asia yang terkenal dengan julukan "Negeri Tirai Bambu" dan punya Tembok Besar (Great Wall) adalah...', '["Jepang","Korea Selatan","Tiongkok (China)","India"]'::jsonb, '"Tiongkok (China)"'::jsonb, 1, 10, 'China.'
  ),
(
    'k6-ipas-03-05', 'k6-ipas-03', 'choose_correct', 'Negara di Asia Timur yang dijuluki "Negeri Sakura" atau "Matahari Terbit" adalah...', '["Vietnam","Tiongkok","Jepang","Thailand"]'::jsonb, '"Jepang"'::jsonb, 1, 10, 'Sakura = bunga khas Jepang.'
  ),
(
    'k6-ipas-03-06', 'k6-ipas-03', 'choose_correct', 'Menara Eiffel (Eiffel Tower) merupakan bangunan ikonik yang berada di kota Paris. Negara tersebut terletak di benua...', '["Asia","Eropa (Prancis)","Amerika","Afrika"]'::jsonb, '"Eropa (Prancis)"'::jsonb, 1, 10, 'Prancis ada di Eropa.'
  ),
(
    'k6-ipas-03-07', 'k6-ipas-03', 'choose_correct', 'Hewan khas berupaa kangguru dan koala hidup secara alami di benua...', '["Afrika","Amerika","Australia","Eropa"]'::jsonb, '"Australia"'::jsonb, 1, 10, 'Fauna marsupial khas Australia.'
  ),
(
    'k6-ipas-03-08', 'k6-ipas-03', 'choose_correct', 'Sungai terpanjang di dunia yang terletak di Benua Afrika dan melewati Mesir adalah...', '["Kamboja","Thailand","Laos","Filipina"]'::jsonb, '"Laos"'::jsonb, 1, 10, 'Sungai Nil (Afrika).'
  ),
(
    'k6-ipas-03-09', 'k6-ipas-03', 'choose_correct', 'Gurun pasir terluas di dunia yang terletak di Benua Afrika bagian utara adalah...', '["Gurun Gobi","Gurun Kalahari","Gurun Sahara","Gurun Atacama"]'::jsonb, '"Gurun Sahara"'::jsonb, 1, 10, 'Sahara sangat panas dan luas.'
  ),
(
    'k6-ipas-03-10', 'k6-ipas-03', 'choose_correct', 'Negara yang terkenal dengan piramida dan patung Sphinx di Benua Afrika adalah...', '["Mesir","Afrika Selatan","Nigeria","Maroko"]'::jsonb, '"Mesir"'::jsonb, 1, 10, 'Peninggalan Firaun.'
  ),
(
    'k6-ipas-03-11', 'k6-ipas-03', 'choose_correct', 'Hutan hujan tropis terluas di dunia yang menjadi "Paru-paru Dunia" dan sungai terbesar (secara debit air) terletak di Benua Amerika Selatan, yaitu...', '["Hutan Kongo","Hutan Kalimantan","Hutan Amazon","Hutan Taiga"]'::jsonb, '"Hutan Amazon"'::jsonb, 2, 10, 'Amazon di Brazil dkk.'
  ),
(
    'k6-ipas-03-12', 'k6-ipas-03', 'choose_correct', 'Batas alamiah yang memisahkan Benua Asia dan Benua Eropa yang sebenarnya berada dalam satu daratan raksasa (Eurasia) adalah...', '["Pegunungan Himalaya","Pegunungan Andes","Pegunungan Ural","Pegunungan Alpen"]'::jsonb, '"Pegunungan Ural"'::jsonb, 2, 10, 'Ural membelah negara Rusia menjadi bagian Eropa dan Asia.'
  ),
(
    'k6-ipas-03-13', 'k6-ipas-03', 'choose_correct', 'Terusan buatan yang menghubungkan Laut Tengah dan Laut Merah sehingga kapal dari Eropa ke Asia tidak perlu memutar benua Afrika adalah...', '["Terusan Panama","Terusan Suez","Terusan Kra","Selat Gibraltar"]'::jsonb, '"Terusan Suez"'::jsonb, 2, 10, 'Terusan Suez (Mesir).'
  ),
(
    'k6-ipas-03-14', 'k6-ipas-03', 'choose_correct', 'Benua Eropa sering dijuluki "Benua Biru". Salah satu alasannya adalah...', '["Tanahnya berwarna biru","Lautan di sana biru tua","Banyak kerajaan berdarah biru (bangsawan) dan mayoritas bermata biru","Sering tertutup salju biru"]'::jsonb, '"Banyak kerajaan berdarah biru (bangsawan) dan mayoritas bermata biru"'::jsonb, 2, 10, 'Istilah populer untuk Eropa.'
  ),
(
    'k6-ipas-03-15', 'k6-ipas-03', 'choose_correct', 'Penduduk asli Benua Amerika (sebelum kedatangan bangsa Eropa seperti Columbus) adalah suku...', '["Aborigin","Indian","Inuit","Zulu"]'::jsonb, '"Indian"'::jsonb, 2, 10, 'Suku Indian dinamakan demikian karena Columbus mengira ia tiba di India.'
  ),
(
    'k6-ipas-03-16', 'k6-ipas-03', 'choose_correct', 'Pegunungan terpanjang di dunia yang membentang di pesisir barat Benua Amerika Selatan adalah...', '["Rocky Mountains","Pegunungan Andes","Pegunungan Himalaya","Pegunungan Ural"]'::jsonb, '"Pegunungan Andes"'::jsonb, 2, 10, 'Membentang dari utara ke selatan Amerika Selatan.'
  ),
(
    'k6-ipas-03-17', 'k6-ipas-03', 'choose_correct', 'Negara berbentuk benua terkecil (Australia) memiliki suku asli (pribumi) yang dikenal dengan senjata bumerang, yaitu suku...', '["Maori","Aborigin","Indian","Eskimo"]'::jsonb, '"Aborigin"'::jsonb, 2, 10, 'Aborigin adalah penduduk awal Australia.'
  ),
(
    'k6-ipas-03-18', 'k6-ipas-03', 'choose_correct', 'Kawasan Asia Tenggara (ASEAN) memiliki 11 negara anggota. Salah satu negara ASEAN yang TIDAK memiliki laut (landlocked country) adalah...', '["Kamboja","Thailand","Laos","Laos salah, yang benar Laos, eh tunggu. Jawaban: Laos (X), Laos (B). Yang benar adalah Laos."]'::jsonb, '"Laos"'::jsonb, 3, 10, 'Laos terkurung daratan Myanmar, Thailand, Kamboja, Vietnam, China.'
  ),
(
    'k6-ipas-03-19', 'k6-ipas-03', 'choose_correct', 'Kawasan Amerika Tengah merupakan penghubung Amerika Utara dan Selatan. Di sana terdapat terusan buatan untuk memotong jalur kapal antara Samudra Pasifik dan Atlantik, yaitu...', '["Terusan Suez","Terusan Panama","Selat Bering","Selat Magellan"]'::jsonb, '"Terusan Panama"'::jsonb, 3, 10, 'Terusan Panama mengatasi hambatan daratan Amerika Tengah.'
  ),
(
    'k6-ipas-03-20', 'k6-ipas-03', 'choose_correct', 'Garis Bujur 0 derajat (Meridian Utama) yang menjadi standar waktu dunia (Greenwich Mean Time/GMT) melewati sebuah kota dan observatorium di negara...', '["Prancis (Paris)","Amerika Serikat (Washington DC)","Inggris (London)","Jerman (Berlin)"]'::jsonb, '"Inggris (London)"'::jsonb, 3, 10, 'Greenwich berada di dekat London, Inggris.'
  ),
(
    'k6-ipas-04-01', 'k6-ipas-04', 'choose_correct', 'Organisasi kerja sama regional negara-negara di kawasan Asia Tenggara disebut...', '["PBB (PBB/UN)","ASEAN","NATO","APEC"]'::jsonb, '"ASEAN"'::jsonb, 1, 10, 'Association of Southeast Asian Nations.'
  ),
(
    'k6-ipas-04-02', 'k6-ipas-04', 'choose_correct', 'ASEAN didirikan pada tanggal 8 Agustus 1967 berdasarkan sebuah deklarasi di kota...', '["Jakarta","Bangkok","Kuala Lumpur","Manila"]'::jsonb, '"Bangkok"'::jsonb, 1, 10, 'Deklarasi Bangkok (1967).'
  ),
(
    'k6-ipas-04-03', 'k6-ipas-04', 'choose_correct', 'Ada 5 negara pemrakarsa (pendiri) ASEAN, yaitu Indonesia, Malaysia, Singapura, Filipina, dan...', '["Brunei Darussalam","Thailand","Vietnam","Kamboja"]'::jsonb, '"Thailand"'::jsonb, 1, 10, '5 pendiri: Ind, Mal, Sing, Fil, Thai.'
  ),
(
    'k6-ipas-04-04', 'k6-ipas-04', 'choose_correct', 'Tokoh yang mewakili Indonesia dalam pendirian ASEAN (Deklarasi Bangkok) adalah Menteri Luar Negeri...', '["Ir. Soekarno","Moh. Hatta","Adam Malik","Ali Sastroamidjojo"]'::jsonb, '"Adam Malik"'::jsonb, 1, 10, 'Adam Malik (Menlu RI saat itu).'
  ),
(
    'k6-ipas-04-05', 'k6-ipas-04', 'choose_correct', 'Organisasi perserikatan bangsa-bangsa tingkat dunia (internasional) yang bertujuan menjaga perdamaian dunia adalah...', '["ASEAN","PBB (Perserikatan Bangsa-Bangsa)","WHO","UNESCO"]'::jsonb, '"PBB (Perserikatan Bangsa-Bangsa)"'::jsonb, 1, 10, 'PBB (United Nations).'
  ),
(
    'k6-ipas-04-06', 'k6-ipas-04', 'choose_correct', 'Lambang PMI (Palang Merah Indonesia) dan lembaga kemanusiaan medis dunia sering dilambangkan dengan tanda (+). Lembaga dunia di bawah PBB yang mengurusi kesehatan adalah...', '["UNESCO","UNICEF","WHO","FAO"]'::jsonb, '"WHO"'::jsonb, 1, 10, 'World Health Organization.'
  ),
(
    'k6-ipas-04-07', 'k6-ipas-04', 'choose_correct', 'Salah satu tujuan utama berdirinya ASEAN adalah...', '["Menyatukan militer menyerang negara lain","Meningkatkan pertumbuhan ekonomi dan perdamaian di kawasan Asia Tenggara","Membuat mata uang tunggal dunia","Membantu negara Eropa"]'::jsonb, '"Meningkatkan pertumbuhan ekonomi dan perdamaian di kawasan Asia Tenggara"'::jsonb, 1, 10, 'Tujuan ekonomi, sosial, dan perdamaian.'
  ),
(
    'k6-ipas-04-08', 'k6-ipas-04', 'choose_correct', 'Bentuk kerja sama negara-negara antar dua negara saja disebut kerja sama...', '["Bilateral","Multilateral","Regional","Global"]'::jsonb, '"Bilateral"'::jsonb, 1, 10, 'Bi = dua.'
  ),
(
    'k6-ipas-04-09', 'k6-ipas-04', 'choose_correct', 'Pesta olahraga negara-negara Asia Tenggara yang diadakan setiap 2 tahun sekali disebut...', '["Asian Games","Olimpiade","SEA Games","Piala Dunia"]'::jsonb, '"SEA Games"'::jsonb, 1, 10, 'Southeast Asian Games.'
  ),
(
    'k6-ipas-04-10', 'k6-ipas-04', 'choose_correct', 'Mata uang negara Malaysia (tetangga terdekat Indonesia) adalah...', '["Baht","Ringgit","Peso","Dolar"]'::jsonb, '"Ringgit"'::jsonb, 1, 10, 'Malaysia = Ringgit.'
  ),
(
    'k6-ipas-04-11', 'k6-ipas-04', 'choose_correct', 'Kerja sama antar negara-negara dalam SATU KAWASAN TERTENTU (misalnya Asia Tenggara saja) disebut kerja sama...', '["Bilateral","Multilateral","Regional","Internasional"]'::jsonb, '"Regional"'::jsonb, 2, 10, 'Region = kawasan (seperti ASEAN).'
  ),
(
    'k6-ipas-04-12', 'k6-ipas-04', 'choose_correct', 'Kerja sama antar BANYAK negara di seluruh dunia (tanpa batas kawasan) disebut kerja sama...', '["Bilateral","Regional","Multilateral / Internasional","Lokal"]'::jsonb, '"Multilateral / Internasional"'::jsonb, 2, 10, 'Multi = banyak negara (contoh PBB).'
  ),
(
    'k6-ipas-04-13', 'k6-ipas-04', 'choose_correct', 'PBB didirikan setelah berakhirnya tragedi besar dunia, yaitu...', '["Perang Dunia I","Perang Dunia II","Perang Dingin","Revolusi Industri"]'::jsonb, '"Perang Dunia II"'::jsonb, 2, 10, 'Didirikan 24 Okt 1945 untuk cegah PD III.'
  ),
(
    'k6-ipas-04-14', 'k6-ipas-04', 'choose_correct', 'Peran Indonesia dalam mewujudkan perdamaian dunia di bawah PBB sering diwujudkan dengan mengirimkan Pasukan Pemelihara Perdamaian ke negara konflik. Pasukan ini dikenal dengan nama...', '["Pasukan Garuda","Pasukan Kopassus","Pasukan Bambu Runcing","Pasukan Merah Putih"]'::jsonb, '"Pasukan Garuda"'::jsonb, 2, 10, 'Kontingen Garuda (Konga) PBB.'
  ),
(
    'k6-ipas-04-15', 'k6-ipas-04', 'choose_correct', 'Organisasi di bawah PBB yang khusus menangani urusan perlindungan dan kesejahteraan anak-anak sedunia adalah...', '["WHO","UNESCO","UNICEF","ILO"]'::jsonb, '"UNICEF"'::jsonb, 2, 10, 'United Nations Children''s Fund.'
  ),
(
    'k6-ipas-04-16', 'k6-ipas-04', 'choose_correct', 'Organisasi di bawah PBB yang menangani urusan pendidikan, keilmuan, dan kebudayaan (yang sering menetapkan situs warisan dunia/Batik) adalah...', '["WHO","UNICEF","UNESCO","FAO"]'::jsonb, '"UNESCO"'::jsonb, 2, 10, 'Edu, Sci, and Cult Org.'
  ),
(
    'k6-ipas-04-17', 'k6-ipas-04', 'choose_correct', 'Salah satu wujud kerja sama ekonomi negara ASEAN adalah berdirinya pabrik pupuk urea di kawasan ASEAN. Pabrik pupuk urea ASEAN Aceh Fertilizer (AAF) berada di negara...', '["Malaysia","Singapura","Filipina","Indonesia"]'::jsonb, '"Indonesia"'::jsonb, 2, 10, 'Di Aceh, Indonesia.'
  ),
(
    'k6-ipas-04-18', 'k6-ipas-04', 'choose_correct', 'Di tahun 1955, Indonesia pernah menjadi tuan rumah sebuah konferensi besar yang menyatukan negara-negara yang baru merdeka di Asia dan Afrika untuk menentang kolonialisme. Konferensi di Bandung ini disebut...', '["Konferensi Meja Bundar (KMB)","Konferensi Asia Afrika (KAA)","Gerakan Non-Blok (GNB)","Deklarasi Bangkok"]'::jsonb, '"Konferensi Asia Afrika (KAA)"'::jsonb, 3, 10, 'KAA di Bandung 1955 memunculkan Dasasila Bandung.'
  ),
(
    'k6-ipas-04-19', 'k6-ipas-04', 'choose_correct', 'Organisasi Gerakan Non-Blok (GNB) didirikan pada masa Perang Dingin dengan tujuan utama...', '["Membantu Blok Barat melawan Blok Timur","Membantu Uni Soviet","Menjadi kekuatan netral yang tidak memihak Blok Barat (AS) maupun Blok Timur (Uni Soviet)","Mendirikan tentara gabungan"]'::jsonb, '"Menjadi kekuatan netral yang tidak memihak Blok Barat (AS) maupun Blok Timur (Uni Soviet)"'::jsonb, 3, 10, 'Non-Blok = netral, diprakarsai Indonesia, India, Mesir, Yugoslavia, Ghana.'
  ),
(
    'k6-ipas-04-20', 'k6-ipas-04', 'choose_correct', 'AFTA (ASEAN Free Trade Area) adalah wujud kerja sama negara ASEAN di bidang...', '["Pertahanan Militer","Pendidikan","Perdagangan Bebas / Ekonomi","Kebudayaan"]'::jsonb, '"Perdagangan Bebas / Ekonomi"'::jsonb, 3, 10, 'Free Trade = Perdagangan Bebas (tarif pajak rendah/nol antar negara ASEAN).'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
