
-- Migration: 048_seed_k2_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bind-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k2-bind-01-01', 'k2-bind-01', 'choose_correct', 'Siti menangis karena boneka kesayangannya rusak. Perasaan Siti adalah...', '["Senang","Marah","Sedih","Takut"]'::jsonb, '"Sedih"'::jsonb, 1, 10, 'Menangis biasanya menandakan perasaan sedih atau kehilangan.'
),
(
  'k2-bind-01-02', 'k2-bind-01', 'choose_correct', 'Beni mendapat hadiah sepeda dari ayahnya. Beni merasa...', '["Sedih","Kecewa","Senang","Marah"]'::jsonb, '"Senang"'::jsonb, 1, 10, 'Mendapat hadiah membuat kita merasa senang dan bahagia.'
),
(
  'k2-bind-01-03', 'k2-bind-01', 'choose_correct', 'Anton melihat anjing besar yang menggonggong galak. Anton lari bersembunyi. Anton merasa...', '["Berani","Takut","Malu","Senang"]'::jsonb, '"Takut"'::jsonb, 1, 10, 'Bersembunyi dari bahaya adalah tanda merasa takut.'
),
(
  'k2-bind-01-04', 'k2-bind-01', 'choose_correct', 'Edo tidak sengaja menumpahkan es krimnya ke lantai. Edo merasa...', '["Senang","Kecewa","Gembira","Bangga"]'::jsonb, '"Kecewa"'::jsonb, 1, 10, 'Kehilangan atau gagal mendapatkan sesuatu yang disukai membuat kita kecewa.'
),
(
  'k2-bind-01-05', 'k2-bind-01', 'choose_correct', 'Wajah memerah, nafas cepat, dan tangan mengepal biasanya menandakan perasaan...', '["Senang","Sedih","Marah","Takut"]'::jsonb, '"Marah"'::jsonb, 1, 10, 'Tubuh tegang dan wajah memerah adalah tanda fisik orang yang sedang marah.'
),
(
  'k2-bind-01-06', 'k2-bind-01', 'choose_correct', 'Saat dipuji oleh guru, Rani tersenyum sambil menundukkan kepala. Rani merasa...', '["Malu","Marah","Sedih","Takut"]'::jsonb, '"Malu"'::jsonb, 1, 10, 'Tersenyum sambil menunduk saat dipuji menandakan perasaan malu yang positif (tersipu).'
),
(
  'k2-bind-01-07', 'k2-bind-01', 'choose_correct', 'Lani tidak bisa menemukan pensilnya. Lani merasa...', '["Sedih","Gembira","Bahagia","Senang"]'::jsonb, '"Sedih"'::jsonb, 1, 10, 'Kehilangan barang menimbulkan rasa sedih atau kesal.'
),
(
  'k2-bind-01-08', 'k2-bind-01', 'choose_correct', 'Udin berhasil memenangkan lomba lari juara satu. Udin merasa...', '["Sedih","Bangga","Kecewa","Marah"]'::jsonb, '"Bangga"'::jsonb, 1, 10, 'Memenangkan perlombaan memunculkan rasa bangga.'
),
(
  'k2-bind-01-09', 'k2-bind-01', 'choose_correct', 'Budi ditinggal ibu ke pasar sendirian di rumah. Suasana sepi sekali. Budi merasa...', '["Senang","Gembira","Kesepian","Marah"]'::jsonb, '"Kesepian"'::jsonb, 1, 10, 'Ditinggal sendirian sering membuat anak merasa kesepian.'
),
(
  'k2-bind-01-10', 'k2-bind-01', 'choose_correct', 'Kata yang tepat diucapkan saat tanpa sengaja menginjak kaki teman adalah...', '["Permisi","Maaf","Terima kasih","Tolong"]'::jsonb, '"Maaf"'::jsonb, 1, 10, 'Kata "Maaf" digunakan saat kita melakukan kesalahan.'
),
(
  'k2-bind-01-11', 'k2-bind-01', 'choose_correct', 'Cara yang paling baik untuk menenangkan diri saat sedang marah adalah...', '["Memukul teman","Menarik napas panjang","Berteriak kencang","Merusak mainan"]'::jsonb, '"Menarik napas panjang"'::jsonb, 2, 10, 'Menarik napas panjang membantu meredakan emosi marah tanpa merugikan orang lain.'
),
(
  'k2-bind-01-12', 'k2-bind-01', 'choose_correct', 'Bacalah cerita ini!
Lina melihat kucing kecil kehujanan di pinggir jalan. Kucing itu mengeong kedinginan. Lina membawanya pulang dan mengeringkannya.
Sikap Lina menunjukkan rasa...', '["Benci","Simpati (Kasihan)","Marah","Kecewa"]'::jsonb, '"Simpati (Kasihan)"'::jsonb, 2, 10, 'Simpati adalah ikut merasakan kesedihan atau penderitaan makhluk lain dan menolongnya.'
),
(
  'k2-bind-01-13', 'k2-bind-01', 'choose_correct', 'Anton marah karena mainannya dipinjam Doni tanpa izin. Tindakan yang tepat dilakukan Anton adalah...', '["Memukul Doni","Berbicara baik-baik bahwa ia tidak suka","Menangis sekencang-kencangnya","Merusak mainan Doni"]'::jsonb, '"Berbicara baik-baik bahwa ia tidak suka"'::jsonb, 2, 10, 'Mengungkapkan perasaan dengan kata-kata secara baik lebih menyelesaikan masalah daripada kekerasan.'
),
(
  'k2-bind-01-14', 'k2-bind-01', 'choose_correct', 'Lawan kata (antonim) dari perasaan "Senang" adalah...', '["Gembira","Bahagia","Sedih","Ceria"]'::jsonb, '"Sedih"'::jsonb, 2, 10, 'Lawan kata senang adalah sedih.'
),
(
  'k2-bind-01-15', 'k2-bind-01', 'choose_correct', 'Lengkapilah kalimat rumpang berikut!
Aku merasa sangat _____ karena hari ini hari ulang tahunku.', '["Sedih","Takut","Bahagia","Marah"]'::jsonb, '"Bahagia"'::jsonb, 2, 10, 'Hari ulang tahun biasanya adalah momen yang membahagiakan.'
),
(
  'k2-bind-01-16', 'k2-bind-01', 'choose_correct', 'Jika temanmu menangis karena jatuh, apa yang sebaiknya kamu lakukan?', '["Menertawakannya","Mengejeknya","Menolong dan menghiburnya","Meninggalkannya"]'::jsonb, '"Menolong dan menghiburnya"'::jsonb, 2, 10, 'Teman yang kesulitan butuh pertolongan dan penghiburan.'
),
(
  'k2-bind-01-17', 'k2-bind-01', 'choose_correct', 'Sikap yang benar ketika teman sedang bersedih adalah...', '["Membiarkannya sendirian selamanya","Menemaninya dan mendengarkan ceritanya","Mengajaknya bertengkar","Memarahinya agar diam"]'::jsonb, '"Menemaninya dan mendengarkan ceritanya"'::jsonb, 2, 10, 'Menjadi pendengar yang baik membantu teman yang sedang bersedih.'
),
(
  'k2-bind-01-18', 'k2-bind-01', 'choose_correct', 'Perbedaan antara rasa "Takut" dan "Terkejut" adalah...', '["Takut bertahan lama, terkejut hanya sesaat","Keduanya sama saja","Takut hanya sebentar, terkejut selamanya","Terkejut selalu membuat sedih"]'::jsonb, '"Takut bertahan lama, terkejut hanya sesaat"'::jsonb, 3, 10, 'Terkejut (kaget) adalah reaksi spontan yang cepat berlalu, sedangkan takut adalah emosi yang bertahan lebih lama.'
),
(
  'k2-bind-01-19', 'k2-bind-01', 'choose_correct', 'Bacalah teks berikut!
Rio kalah dalam lomba menggambar. Ia merasa sedih. Ibu memeluk Rio dan berkata, "Tidak apa-apa, kamu sudah berusaha dengan baik."
Pesan dari cerita di atas adalah...', '["Kalah lomba itu memalukan","Kalah lomba berarti kita tidak berbakat","Dukungan orang tua sangat penting saat anak merasa sedih","Kita tidak boleh ikut lomba lagi jika kalah"]'::jsonb, '"Dukungan orang tua sangat penting saat anak merasa sedih"'::jsonb, 3, 10, 'Pelukan ibu menunjukkan dukungan yang bisa menyemangati anak saat bersedih.'
),
(
  'k2-bind-01-20', 'k2-bind-01', 'choose_correct', 'Penulisan ejaan yang benar untuk nama perasaan adalah...', '["saya merasa Sedih.","Saya merasa sedih.","saya Merasa sedih.","Saya Merasa Sedih."]'::jsonb, '"Saya merasa sedih."'::jsonb, 3, 10, 'Huruf kapital hanya digunakan di awal kalimat. "sedih" bukan nama diri, jadi ditulis dengan huruf kecil.'
),
(
  'k2-bind-02-01', 'k2-bind-02', 'choose_correct', 'Sebelum makan, kita wajib mencuci...', '["Kaki","Baju","Tangan","Rambut"]'::jsonb, '"Tangan"'::jsonb, 1, 10, 'Mencuci tangan dengan sabun sebelum makan mencegah kuman masuk ke perut.'
),
(
  'k2-bind-02-02', 'k2-bind-02', 'choose_correct', 'Alat yang digunakan untuk menggosok gigi adalah...', '["Sabun mandi dan spons","Sikat gigi dan pasta gigi","Sampo dan sisir","Handuk dan air"]'::jsonb, '"Sikat gigi dan pasta gigi"'::jsonb, 1, 10, 'Sikat gigi dan pasta gigi dirancang khusus untuk membersihkan gigi.'
),
(
  'k2-bind-02-03', 'k2-bind-02', 'choose_correct', 'Olahraga secara teratur membuat tubuh kita menjadi...', '["Sakit","Lemah","Sehat","Lemas"]'::jsonb, '"Sehat"'::jsonb, 1, 10, 'Olahraga melatih otot dan memperlancar peredaran darah agar tubuh sehat.'
),
(
  'k2-bind-02-04', 'k2-bind-02', 'choose_correct', 'Contoh makanan yang menyehatkan tubuh adalah...', '["Permen","Sayur bayam","Cokelat","Keripik"]'::jsonb, '"Sayur bayam"'::jsonb, 1, 10, 'Sayuran kaya akan vitamin dan mineral yang baik untuk kesehatan.'
),
(
  'k2-bind-02-05', 'k2-bind-02', 'choose_correct', 'Anak-anak sebaiknya tidur yang cukup pada waktu...', '["Pagi hari","Malam hari","Sore hari","Subuh"]'::jsonb, '"Malam hari"'::jsonb, 1, 10, 'Tidur malam 8-10 jam sangat penting untuk istirahat dan pertumbuhan anak.'
),
(
  'k2-bind-02-06', 'k2-bind-02', 'choose_correct', 'Mandi sebaiknya dilakukan ... kali sehari.', '["Satu","Dua","Tiga","Empat"]'::jsonb, '"Dua"'::jsonb, 1, 10, 'Mandi dua kali sehari (pagi dan sore) ideal untuk menjaga kebersihan tubuh.'
),
(
  'k2-bind-02-07', 'k2-bind-02', 'choose_correct', 'Kuku yang sudah panjang dan hitam (kotor) harus segera...', '["Dibiarkan","Dipotong","Dicat","Digigit"]'::jsonb, '"Dipotong"'::jsonb, 1, 10, 'Kuku kotor adalah tempat bersembunyi kuman penyakit.'
),
(
  'k2-bind-02-08', 'k2-bind-02', 'choose_correct', 'Rambut yang kotor dicuci menggunakan...', '["Sabun cuci baju","Pasta gigi","Sampo","Sabun cuci piring"]'::jsonb, '"Sampo"'::jsonb, 1, 10, 'Sampo diformulasikan khusus untuk membersihkan rambut dan kulit kepala.'
),
(
  'k2-bind-02-09', 'k2-bind-02', 'choose_correct', 'Jika kita demam, kita harus pergi ke...', '["Pasar","Dokter / Puskesmas","Sekolah","Taman bermain"]'::jsonb, '"Dokter / Puskesmas"'::jsonb, 1, 10, 'Dokter akan memeriksa dan memberikan obat yang tepat.'
),
(
  'k2-bind-02-10', 'k2-bind-02', 'choose_correct', 'Buah yang mengandung banyak vitamin C dan baik untuk mencegah sariawan adalah...', '["Pisang","Jeruk","Semangka","Apel"]'::jsonb, '"Jeruk"'::jsonb, 1, 10, 'Jeruk sangat terkenal dengan kandungan vitamin C-nya yang tinggi.'
),
(
  'k2-bind-02-11', 'k2-bind-02', 'choose_correct', 'Bacalah cerita ini!
Setiap hari Minggu, Dika lari pagi di taman. Setelah itu ia mandi dan sarapan bubur ayam.
Kegiatan sehat apa yang dilakukan Dika?', '["Mandi saja","Sarapan saja","Lari pagi, mandi, dan sarapan","Tidur di taman"]'::jsonb, '"Lari pagi, mandi, dan sarapan"'::jsonb, 2, 10, 'Cerita menyebutkan Dika melakukan lari pagi (olahraga), mandi (kebersihan), dan sarapan (makan).'
),
(
  'k2-bind-02-12', 'k2-bind-02', 'choose_correct', 'Membaca buku di tempat yang gelap atau redup dapat merusak...', '["Telinga","Mata","Hidung","Mulut"]'::jsonb, '"Mata"'::jsonb, 2, 10, 'Membaca di tempat gelap memaksa mata bekerja terlalu keras sehingga cepat rusak.'
),
(
  'k2-bind-02-13', 'k2-bind-02', 'choose_correct', 'Kata "Bergizi" bersinonim (punya arti yang mirip) dengan...', '["Basi","Sehat/Bernutrisi","Enak","Mahal"]'::jsonb, '"Sehat/Bernutrisi"'::jsonb, 2, 10, 'Makanan bergizi artinya makanan yang mengandung nutrisi (sehat).'
),
(
  'k2-bind-02-14', 'k2-bind-02', 'choose_correct', 'Lengkapilah kalimat berikut dengan ejaan yang benar!
ibu membeli sayur ___ di pasar', '["Bayam","bayam","Bayam.","bayam."]'::jsonb, '"bayam."'::jsonb, 2, 10, 'Huruf "bayam" kecil (bukan nama diri) dan diakhiri dengan tanda titik (.) di akhir kalimat.'
),
(
  'k2-bind-02-15', 'k2-bind-02', 'choose_correct', 'Menutup hidung dan mulut saat bersin bertujuan untuk...', '["Supaya tidak bau","Mencegah kuman menyebar ke orang lain","Supaya tidak berisik","Supaya terlihat sopan"]'::jsonb, '"Mencegah kuman menyebar ke orang lain"'::jsonb, 2, 10, 'Bersin mengeluarkan cairan yang mengandung kuman ke udara bebas.'
),
(
  'k2-bind-02-16', 'k2-bind-02', 'choose_correct', 'Tumpukan kaleng bekas yang berisi genangan air hujan bisa menjadi sarang nyamuk penyebab penyakit...', '["Demam berdarah","Flu","Batuk","Sakit gigi"]'::jsonb, '"Demam berdarah"'::jsonb, 2, 10, 'Nyamuk penyebab demam berdarah bertelur di air bersih yang menggenang.'
),
(
  'k2-bind-02-17', 'k2-bind-02', 'choose_correct', 'Mengepel lantai menggunakan cairan karbol berguna untuk...', '["Membuat lantai licin","Membunuh kuman dan bakteri di lantai","Memanggil serangga","Menghias lantai"]'::jsonb, '"Membunuh kuman dan bakteri di lantai"'::jsonb, 2, 10, 'Cairan pembersih lantai mengandung desinfektan yang membunuh kuman.'
),
(
  'k2-bind-02-18', 'k2-bind-02', 'choose_correct', 'Bacalah teks berikut!
Lingkungan rumah yang kotor mengundang lalat. Lalat hinggap di makanan. Jika makanan itu dimakan, kita bisa sakit perut.
Kesimpulan dari teks di atas adalah...', '["Lalat suka makanan enak","Makanan membuat sakit perut","Menjaga kebersihan lingkungan penting agar tidak sakit","Kita harus memelihara lalat"]'::jsonb, '"Menjaga kebersihan lingkungan penting agar tidak sakit"'::jsonb, 3, 10, 'Teks menjelaskan sebab akibat dari lingkungan kotor ke penyakit, sehingga kesimpulannya adalah pentingnya kebersihan.'
),
(
  'k2-bind-02-19', 'k2-bind-02', 'choose_correct', 'Pilihlah kalimat dengan tanda baca huruf kapital yang TEPAT!', '["Rina rajin menyikat gigi setiap pagi.","rina rajin menyikat gigi setiap Pagi.","Rina rajin Menyikat gigi Setiap pagi.","rina Rajin menyikat Gigi."]'::jsonb, '"Rina rajin menyikat gigi setiap pagi."'::jsonb, 3, 10, 'Huruf kapital dipakai di awal kalimat (R) dan nama orang (Rina). Kata lainnya huruf kecil.'
),
(
  'k2-bind-02-20', 'k2-bind-02', 'choose_correct', 'Mengapa kita harus menggosok gigi sebelum tidur malam padahal sudah gosok gigi pagi?', '["Agar gigi terlihat putih saat tidur","Membersihkan sisa makanan sore/malam agar tidak diubah kuman menjadi asam perusak gigi","Karena disuruh ibu","Agar mulut wangi di pagi hari"]'::jsonb, '"Membersihkan sisa makanan sore/malam agar tidak diubah kuman menjadi asam perusak gigi"'::jsonb, 3, 10, 'Sisa makanan (terutama manis) yang ditinggal tidur semalaman akan merusak gigi lebih cepat.'
),
(
  'k2-bind-03-01', 'k2-bind-03', 'choose_correct', 'Tempat yang paling aman untuk anak-anak menyeberang jalan adalah...', '["Di tengah jalan tol","Di Zebra Cross atau jembatan penyeberangan","Di tikungan jalan","Di belakang bus"]'::jsonb, '"Di Zebra Cross atau jembatan penyeberangan"'::jsonb, 1, 10, 'Zebra cross dirancang khusus sebagai tempat resmi dan aman bagi pejalan kaki menyeberang.'
),
(
  'k2-bind-03-02', 'k2-bind-03', 'choose_correct', 'Lampu lalu lintas berwarna merah berarti kendaraan harus...', '["Melaju kencang","Berhenti","Berbelok","Mundur"]'::jsonb, '"Berhenti"'::jsonb, 1, 10, 'Warna merah pada lampu lalu lintas adalah tanda wajib berhenti.'
),
(
  'k2-bind-03-03', 'k2-bind-03', 'choose_correct', 'Benda di dapur yang tajam dan tidak boleh dipakai mainan adalah...', '["Pisau","Sendok","Piring plastik","Spatula kayu"]'::jsonb, '"Pisau"'::jsonb, 1, 10, 'Pisau sangat tajam dan bisa menyebabkan luka potong yang berbahaya.'
),
(
  'k2-bind-03-04', 'k2-bind-03', 'choose_correct', 'Bermain dengan korek api atau api unggun tanpa orang tua bisa menyebabkan...', '["Banjir","Kebakaran","Gempa bumi","Hujan lebat"]'::jsonb, '"Kebakaran"'::jsonb, 1, 10, 'Api kecil dari korek bisa cepat membesar dan membakar benda di sekitarnya.'
),
(
  'k2-bind-03-05', 'k2-bind-03', 'choose_correct', 'Saat membonceng sepeda motor, pelindung kepala yang wajib dipakai adalah...', '["Topi pramuka","Helm","Kacamata renang","Kopiah"]'::jsonb, '"Helm"'::jsonb, 1, 10, 'Helm terbuat dari bahan keras yang melindungi tulang tengkorak dari benturan.'
),
(
  'k2-bind-03-06', 'k2-bind-03', 'choose_correct', 'Jika ada orang asing (tidak dikenal) menawarimu permen dan mengajak pergi, kamu harus...', '["Menerimanya dan ikut","Menolak dengan tegas dan lari mencari orang tua","Meminta permennya tapi tidak ikut","Diam saja"]'::jsonb, '"Menolak dengan tegas dan lari mencari orang tua"'::jsonb, 1, 10, 'Jangan mudah percaya pada orang asing untuk menghindari penculikan.'
),
(
  'k2-bind-03-07', 'k2-bind-03', 'choose_correct', 'Bermain layang-layang paling aman dilakukan di...', '["Pinggir jalan raya","Atap rumah yang tinggi","Lapangan luas yang jauh dari tiang listrik","Dekat rel kereta api"]'::jsonb, '"Lapangan luas yang jauh dari tiang listrik"'::jsonb, 1, 10, 'Lapangan luas bebas dari kendaraan dan kabel listrik bertegangan tinggi.'
),
(
  'k2-bind-03-08', 'k2-bind-03', 'choose_correct', 'Sebelum menyeberang jalan, hal yang harus kita lakukan adalah...', '["Tengok kanan, kiri, lalu kanan lagi","Tutup mata dan lari","Melihat ke langit","Melihat HP"]'::jsonb, '"Tengok kanan, kiri, lalu kanan lagi"'::jsonb, 1, 10, 'Melihat ke dua arah memastikan tidak ada kendaraan yang datang.'
),
(
  'k2-bind-03-09', 'k2-bind-03', 'choose_correct', 'Lantai kamar mandi yang basah dan berlumut sangat berbahaya karena...', '["Bisa membuat kita terpeleset","Airnya menjadi kotor","Warna lantainya jelek","Ada cacingnya"]'::jsonb, '"Bisa membuat kita terpeleset"'::jsonb, 1, 10, 'Lantai yang licin mengurangi gaya gesek kaki sehingga mudah jatuh terbentur.'
),
(
  'k2-bind-03-10', 'k2-bind-03', 'choose_correct', 'Berenang di tempat yang dalam padahal belum bisa berenang bisa menyebabkan...', '["Kedinginan","Tenggelam","Kelaparan","Kepanasan"]'::jsonb, '"Tenggelam"'::jsonb, 1, 10, 'Anak yang belum bisa berenang harus memakai pelampung dan di area dangkal agar tidak tenggelam.'
),
(
  'k2-bind-03-11', 'k2-bind-03', 'choose_correct', 'Bacalah cerita ini!
Doni bermain bola di dalam rumah. Bolanya mengenai vas bunga kaca milik ibu hingga pecah. Pecahan kacanya berserakan di lantai.
Apa bahaya dari pecahan kaca tersebut?', '["Bisa melukai kaki jika terinjak","Bisa membuat bola rusak","Bisa dijadikan mainan","Bisa menyuburkan tanaman"]'::jsonb, '"Bisa melukai kaki jika terinjak"'::jsonb, 2, 10, 'Pecahan kaca sangat tajam dan bisa menembus kulit kaki.'
),
(
  'k2-bind-03-12', 'k2-bind-03', 'choose_correct', 'Jika kamu tersesat di pusat perbelanjaan (mal), orang yang paling tepat dimintai tolong adalah...', '["Orang asing yang kebetulan lewat","Petugas berseragam (Satpam/Security)","Anak kecil lain","Penjual mainan"]'::jsonb, '"Petugas berseragam (Satpam/Security)"'::jsonb, 2, 10, 'Petugas keamanan berseragam adalah pihak resmi yang bertugas membantu pengunjung.'
),
(
  'k2-bind-03-13', 'k2-bind-03', 'choose_correct', 'Lengkapilah kalimat rumpang ini!
Obat nyamuk bakar tidak boleh diletakkan di dekat kertas atau kasur karena mudah memicu _____.', '["Banjir","Penyakit","Kebakaran","Asap"]'::jsonb, '"Kebakaran"'::jsonb, 2, 10, 'Bara api pada obat nyamuk bisa membakar bahan yang mudah menyala.'
),
(
  'k2-bind-03-14', 'k2-bind-03', 'choose_correct', 'Antonim (lawan kata) dari kata "Bahaya" adalah...', '["Aman","Cilaka","Takut","Jahat"]'::jsonb, '"Aman"'::jsonb, 2, 10, 'Keadaan yang bebas dari bahaya disebut aman.'
),
(
  'k2-bind-03-15', 'k2-bind-03', 'choose_correct', 'Papan peringatan bergambar tengkorak dengan dua tulang bersilang biasanya berarti...', '["Tempat bermain anak","Sangat beracun atau mematikan","Toilet umum","Rumah sakit"]'::jsonb, '"Sangat beracun atau mematikan"'::jsonb, 2, 10, 'Logo tengkorak adalah simbol universal untuk bahan beracun atau tegangan tinggi.'
),
(
  'k2-bind-03-16', 'k2-bind-03', 'choose_correct', 'Saat berada di dalam mobil yang melaju, kita harus menggunakan ... agar aman.', '["Kacamata hitam","Sabuk pengaman (seatbelt)","Helm","Sepatu boot"]'::jsonb, '"Sabuk pengaman (seatbelt)"'::jsonb, 2, 10, 'Sabuk pengaman menahan tubuh agar tidak terlempar ke depan saat mobil mengerem mendadak.'
),
(
  'k2-bind-03-17', 'k2-bind-03', 'choose_correct', 'Mengapa kita tidak boleh memasukkan jari atau benda logam ke dalam stopkontak listrik?', '["Karena listriknya bisa habis","Karena bisa tersengat listrik (kesetrum)","Karena stopkontaknya bisa kotor","Karena tangan kita jadi hitam"]'::jsonb, '"Karena bisa tersengat listrik (kesetrum)"'::jsonb, 2, 10, 'Logam dan tubuh manusia adalah penghantar listrik, sehingga bisa menyebabkan sengatan fatal.'
),
(
  'k2-bind-03-18', 'k2-bind-03', 'choose_correct', 'Bacalah teks berikut!
Saat terjadi gempa bumi, Rudi sedang belajar di kelas. Guru menyuruh anak-anak berlindung. Rudi segera masuk ke kolong meja belajarnya.
Mengapa tindakan Rudi berlindung di kolong meja sangat tepat?', '["Agar bisa tidur","Kolong meja melindunginya dari reruntuhan atap atau benda jatuh","Agar tidak disuruh mengerjakan soal","Karena di bawah meja udaranya dingin"]'::jsonb, '"Kolong meja melindunginya dari reruntuhan atap atau benda jatuh"'::jsonb, 3, 10, 'Meja yang kokoh berfungsi sebagai perisai dari benda berat yang berjatuhan saat gempa.'
),
(
  'k2-bind-03-19', 'k2-bind-03', 'choose_correct', 'Penulisan tanda baca koma (,) yang tepat pada kalimat larangan di bawah ini adalah...', '["Awas lantai licin, jangan lari-lari.","Awas, lantai licin jangan lari-lari.","Awas, lantai licin, jangan lari-lari.","Awas lantai, licin jangan, lari-lari."]'::jsonb, '"Awas, lantai licin, jangan lari-lari."'::jsonb, 3, 10, 'Koma memisahkan seruan (Awas) dan memisahkan klausa agar kalimat mudah dipahami.'
),
(
  'k2-bind-03-20', 'k2-bind-03', 'choose_correct', 'Ibu memindahkan cairan pembersih lantai ke dalam botol bekas air mineral. Apa bahaya utama dari tindakan ibu jika botol itu tidak diberi label?', '["Airnya jadi tidak harum","Orang lain bisa mengira itu air minum dan menelannya (keracunan)","Botolnya bisa meledak","Lantai tidak jadi bersih"]'::jsonb, '"Orang lain bisa mengira itu air minum dan menelannya (keracunan)"'::jsonb, 3, 10, 'Banyak kecelakaan keracunan terjadi karena bahan kimia disimpan di wadah makanan/minuman tanpa label.'
),
(
  'k2-bind-04-01', 'k2-bind-04', 'choose_correct', 'Orang tua laki-laki di keluarga kita dipanggil dengan sebutan...', '["Ibu","Ayah","Kakek","Paman"]'::jsonb, '"Ayah"'::jsonb, 1, 10, 'Ayah, Bapak, atau Papa adalah sebutan untuk orang tua laki-laki.'
),
(
  'k2-bind-04-02', 'k2-bind-04', 'choose_correct', 'Saudara perempuan dari ayah atau ibu biasanya dipanggil...', '["Bibi/Tante","Paman/Om","Kakek","Nenek"]'::jsonb, '"Bibi/Tante"'::jsonb, 1, 10, 'Tante atau bibi adalah panggilan untuk saudari orang tua kita.'
),
(
  'k2-bind-04-03', 'k2-bind-04', 'choose_correct', 'Anak yang pertama kali lahir dalam keluarga disebut anak...', '["Bungsu","Sulung","Tengah","Kembar"]'::jsonb, '"Sulung"'::jsonb, 1, 10, 'Sulung adalah sebutan khusus untuk anak pertama.'
),
(
  'k2-bind-04-04', 'k2-bind-04', 'choose_correct', 'Keluarga inti (keluarga kecil) terdiri dari...', '["Ayah, Ibu, dan Anak","Kakek, Nenek, dan Cucu","Paman, Bibi, dan Keponakan","Teman dan Tetangga"]'::jsonb, '"Ayah, Ibu, dan Anak"'::jsonb, 1, 10, 'Keluarga inti adalah unit keluarga terkecil.'
),
(
  'k2-bind-04-05', 'k2-bind-04', 'choose_correct', 'Orang tua dari ayah atau ibu kita panggil dengan sebutan...', '["Kakak dan Adik","Paman dan Bibi","Kakek dan Nenek","Bapak dan Ibu"]'::jsonb, '"Kakek dan Nenek"'::jsonb, 1, 10, 'Kakek (laki-laki) dan nenek (perempuan) adalah orang tua dari orang tua kita.'
),
(
  'k2-bind-04-06', 'k2-bind-04', 'choose_correct', 'Adik laki-laki dari ayah atau ibu dipanggil...', '["Kakek","Paman/Om","Bibi/Tante","Sepupu"]'::jsonb, '"Paman/Om"'::jsonb, 1, 10, 'Paman (atau Om) adalah panggilan untuk saudara laki-laki dari orang tua.'
),
(
  'k2-bind-04-07', 'k2-bind-04', 'choose_correct', 'Bila ada masalah di rumah, keluarga yang baik menyelesaikannya dengan cara...', '["Bertengkar","Musyawarah / Berdiskusi bersama","Pergi dari rumah","Diam-diaman"]'::jsonb, '"Musyawarah / Berdiskusi bersama"'::jsonb, 1, 10, 'Membicarakan masalah dengan kepala dingin adalah cara keluarga rukun.'
),
(
  'k2-bind-04-08', 'k2-bind-04', 'choose_correct', 'Anak yang lahir terakhir dalam keluarga disebut anak...', '["Sulung","Bungsu","Tengah","Adopsi"]'::jsonb, '"Bungsu"'::jsonb, 1, 10, 'Bungsu adalah anak yang paling muda / lahir terakhir.'
),
(
  'k2-bind-04-09', 'k2-bind-04', 'choose_correct', 'Tugas seorang anak di rumah untuk meringankan beban orang tua contohnya...', '["Merapikan tempat tidur sendiri","Meminta uang terus","Menangis setiap hari","Menonton TV sampai malam"]'::jsonb, '"Merapikan tempat tidur sendiri"'::jsonb, 1, 10, 'Pekerjaan sederhana seperti merapikan kasur sangat membantu orang tua.'
),
(
  'k2-bind-04-10', 'k2-bind-04', 'choose_correct', 'Makan malam bersama keluarga membuat hubungan menjadi...', '["Renggang","Rukun dan akrab","Bermusuhan","Jauh"]'::jsonb, '"Rukun dan akrab"'::jsonb, 1, 10, 'Waktu berkumpul saat makan mempererat kasih sayang.'
),
(
  'k2-bind-04-11', 'k2-bind-04', 'choose_correct', 'Bacalah cerita ini!
Ayah Doni suka berkebun. Ibu Doni suka memasak. Kakak Doni suka melukis. Meskipun hobi mereka berbeda-beda, keluarga Doni sangat bahagia.
Pesan dari cerita tersebut adalah...', '["Perbedaan hobi membuat keluarga hancur","Semua anggota keluarga harus punya hobi yang sama","Perbedaan dalam keluarga harus dihargai agar tetap bahagia","Jangan punya hobi"]'::jsonb, '"Perbedaan dalam keluarga harus dihargai agar tetap bahagia"'::jsonb, 2, 10, 'Toleransi dan menghargai perbedaan membuat keluarga tetap harmonis.'
),
(
  'k2-bind-04-12', 'k2-bind-04', 'choose_correct', 'Sepupu adalah sebutan untuk...', '["Saudara kandung kita","Anak dari paman atau bibi kita","Tetangga sebelah rumah","Orang tua dari paman"]'::jsonb, '"Anak dari paman atau bibi kita"'::jsonb, 2, 10, 'Anak kandung paman/bibi adalah saudara sepupu kita.'
),
(
  'k2-bind-04-13', 'k2-bind-04', 'choose_correct', 'Aturan di rumah dibuat oleh orang tua agar...', '["Anak merasa tersiksa","Suasana rumah menjadi tertib dan teratur","Rumah menjadi berantakan","Sebagai hiasan dinding"]'::jsonb, '"Suasana rumah menjadi tertib dan teratur"'::jsonb, 2, 10, 'Aturan (seperti jam tidur, jam belajar) melatih kedisiplinan dan ketertiban.'
),
(
  'k2-bind-04-14', 'k2-bind-04', 'choose_correct', 'Lengkapi kalimat berikut!
Setiap pagi sebelum berangkat ke sekolah, Rina selalu mencium tangan ayah dan ibu. Rina anak yang berbakti dan selalu ... orang tuanya.', '["Membenci","Menghormati","Melawan","Mengejek"]'::jsonb, '"Menghormati"'::jsonb, 2, 10, 'Mencium tangan atau berpamitan adalah wujud rasa hormat.'
),
(
  'k2-bind-04-15', 'k2-bind-04', 'choose_correct', 'Jika kakek dan nenek datang berkunjung dari desa, yang sebaiknya kita lakukan adalah...', '["Sembunyi di dalam kamar","Menyambut dengan senyum dan memberi salam","Menyuruh mereka cepat pulang","Meminta uang jajan dengan paksa"]'::jsonb, '"Menyambut dengan senyum dan memberi salam"'::jsonb, 2, 10, 'Menyambut tamu kehormatan (kakek/nenek) adalah adab yang baik.'
),
(
  'k2-bind-04-16', 'k2-bind-04', 'choose_correct', 'Keluarga besar (extended family) terdiri dari...', '["Ayah, ibu, dan anak saja","Keluarga inti ditambah kakek, nenek, paman, bibi, dan saudara lainnya","Teman-teman satu sekolah","Orang-orang satu kelurahan"]'::jsonb, '"Keluarga inti ditambah kakek, nenek, paman, bibi, dan saudara lainnya"'::jsonb, 2, 10, 'Keluarga besar mencakup seluruh garis keturunan/kerabat.'
),
(
  'k2-bind-04-17', 'k2-bind-04', 'choose_correct', 'Ibu bekerja sebagai perawat di rumah sakit. Saat ibu pulang kerja dan kelelahan, tindakanmu yang paling tepat adalah...', '["Minta ditemani bermain saat itu juga","Menyuruh ibu memasak","Membiarkan ibu beristirahat sejenak","Menangis minta dibelikan mainan"]'::jsonb, '"Membiarkan ibu beristirahat sejenak"'::jsonb, 2, 10, 'Anak yang pengertian akan memberi waktu istirahat pada orang tua yang lelah bekerja.'
),
(
  'k2-bind-04-18', 'k2-bind-04', 'choose_correct', 'Silsilah keluarga atau "pohon keluarga" (family tree) berguna untuk...', '["Hiasan dinding rumah yang mahal","Mengetahui asal usul dan hubungan kekerabatan antar anggota keluarga","Mencatat hutang keluarga","Jadwal piket membersihkan rumah"]'::jsonb, '"Mengetahui asal usul dan hubungan kekerabatan antar anggota keluarga"'::jsonb, 3, 10, 'Pohon keluarga memetakan posisi kita, orang tua, kakek, nenek, hingga buyut secara visual.'
),
(
  'k2-bind-04-19', 'k2-bind-04', 'choose_correct', 'Penulisan huruf kapital untuk nama anggota keluarga yang benar dalam kalimat adalah...', '["paman Budi datang dari bandung.","Paman budi datang dari Bandung.","Paman Budi datang dari Bandung.","Paman budi Datang dari bandung."]'::jsonb, '"Paman Budi datang dari Bandung."'::jsonb, 3, 10, 'Huruf kapital dipakai di awal kalimat (P), nama orang (Budi), dan nama kota (Bandung).'
),
(
  'k2-bind-04-20', 'k2-bind-04', 'choose_correct', 'Apa arti peribahasa "Berat sama dipikul, ringan sama dijinjing" jika diterapkan dalam kehidupan keluarga?', '["Pekerjaan berat untuk ayah, yang ringan untuk anak","Adik tidak perlu bekerja sama sekali","Semua pekerjaan rumah dikerjakan bersama-sama secara gotong royong","Tugas membawa barang belanjaan hanya untuk ibu"]'::jsonb, '"Semua pekerjaan rumah dikerjakan bersama-sama secara gotong royong"'::jsonb, 3, 10, 'Peribahasa ini bermakna kebersamaan dalam suka duka dan membagi beban bersama.'
),
(
  'k2-bind-05-01', 'k2-bind-05', 'choose_correct', 'Edo berambut keriting dan berkulit gelap, sedangkan Siti berambut lurus dan berkulit terang. Sikap mereka sebaiknya...', '["Saling mengejek","Bermusuhan","Berteman dengan rukun","Berjauhan"]'::jsonb, '"Berteman dengan rukun"'::jsonb, 1, 10, 'Perbedaan fisik adalah hal biasa, kita harus tetap rukun.'
),
(
  'k2-bind-05-02', 'k2-bind-05', 'choose_correct', 'Semboyan negara Indonesia "Bhinneka Tunggal Ika" artinya berbeda-beda tetapi tetap...', '["Bersaing","Satu jua (bersatu)","Bermusuhan","Berpisah"]'::jsonb, '"Satu jua (bersatu)"'::jsonb, 1, 10, 'Bhinneka Tunggal Ika mengajarkan persatuan di tengah perbedaan suku dan agama.'
),
(
  'k2-bind-05-03', 'k2-bind-05', 'choose_correct', 'Temanmu sedang beribadah sesuai agamanya. Sikapmu sebaiknya...', '["Mengganggunya","Menghormati dan diam (tidak berisik)","Menertawakan","Melarangnya"]'::jsonb, '"Menghormati dan diam (tidak berisik)"'::jsonb, 1, 10, 'Menjaga ketenangan adalah bentuk toleransi beragama.'
),
(
  'k2-bind-05-04', 'k2-bind-05', 'choose_correct', 'Suku Batak, Minang, Jawa, dan Sunda adalah contoh keragaman ... di Indonesia.', '["Suku bangsa","Agama","Mata uang","Kendaraan"]'::jsonb, '"Suku bangsa"'::jsonb, 1, 10, 'Itu semua adalah nama-nama suku yang ada di Indonesia.'
),
(
  'k2-bind-05-05', 'k2-bind-05', 'choose_correct', 'Jika teman yang berbeda agama merayakan hari rayanya, kita sebaiknya...', '["Mengucapkan selamat","Memarahinya","Tidak peduli","Ikut-ikutan puasa"]'::jsonb, '"Mengucapkan selamat"'::jsonb, 1, 10, 'Mengucapkan selamat hari raya menunjukkan kita menghargai agamanya.'
),
(
  'k2-bind-05-06', 'k2-bind-05', 'choose_correct', 'Rendang dari Sumatera Barat dan Gudeg dari Yogyakarta adalah contoh keragaman...', '["Tarian daerah","Pakaian adat","Makanan khas (kuliner)","Senjata tradisional"]'::jsonb, '"Makanan khas (kuliner)"'::jsonb, 1, 10, 'Rendang dan Gudeg adalah makanan tradisional.'
),
(
  'k2-bind-05-07', 'k2-bind-05', 'choose_correct', 'Ada teman baru pindahan dari luar kota yang bahasanya sedikit berbeda. Kamu sebaiknya...', '["Menertawakan cara bicaranya","Mengajaknya berkenalan dan bermain","Menyuruhnya pulang ke kotanya","Menghindarinya"]'::jsonb, '"Mengajaknya berkenalan dan bermain"'::jsonb, 1, 10, 'Menyambut teman baru membuat ia merasa nyaman dan tidak asing.'
),
(
  'k2-bind-05-08', 'k2-bind-05', 'choose_correct', 'Saat bermain bersama, kita ... membedakan teman berdasarkan agama atau suku.', '["Harus","Wajib","Tidak boleh","Boleh saja"]'::jsonb, '"Tidak boleh"'::jsonb, 1, 10, 'Berteman harus dengan siapa saja tanpa diskriminasi.'
),
(
  'k2-bind-05-09', 'k2-bind-05', 'choose_correct', 'Permainan tradisional "Gobak Sodor" bisa dimainkan oleh...', '["Anak laki-laki saja","Anak perempuan saja","Semua anak (laki-laki dan perempuan) bersama-sama","Orang dewasa saja"]'::jsonb, '"Semua anak (laki-laki dan perempuan) bersama-sama"'::jsonb, 1, 10, 'Permainan tradisional terbuka untuk dimainkan semua jenis kelamin.'
),
(
  'k2-bind-05-10', 'k2-bind-05', 'choose_correct', 'Warna kulit, bentuk rambut, dan tinggi badan adalah contoh keragaman...', '["Suku","Fisik (tubuh)","Agama","Budaya"]'::jsonb, '"Fisik (tubuh)"'::jsonb, 1, 10, 'Ciri yang tampak pada tubuh disebut ciri fisik.'
),
(
  'k2-bind-05-11', 'k2-bind-05', 'choose_correct', 'Apa manfaat dari keberagaman keterampilan di dalam sebuah kelompok belajar?', '["Membuat kelompok sering bertengkar","Bisa saling membantu melengkapi kekurangan teman","Tidak ada manfaatnya","Membuat tugas gagal"]'::jsonb, '"Bisa saling membantu melengkapi kekurangan teman"'::jsonb, 2, 10, 'Teman yang jago menulis bisa membantu yang jago menggambar, dsb.'
),
(
  'k2-bind-05-12', 'k2-bind-05', 'choose_correct', 'Lagu daerah "Gundul-Gundul Pacul" berasal dari provinsi...', '["Jawa Tengah","Sumatera Utara","Papua","Bali"]'::jsonb, '"Jawa Tengah"'::jsonb, 2, 10, 'Lagu ini sangat terkenal berasal dari budaya Jawa (Tengah/Timur).'
),
(
  'k2-bind-05-13', 'k2-bind-05', 'choose_correct', 'Kata "Toleransi" memiliki arti...', '["Sikap memaksakan kehendak","Sikap menghargai dan membiarkan perbedaan orang lain","Sikap tidak mau bergaul","Sikap mau menang sendiri"]'::jsonb, '"Sikap menghargai dan membiarkan perbedaan orang lain"'::jsonb, 2, 10, 'Toleransi adalah saling menghargai tanpa memaksakan persamaan.'
),
(
  'k2-bind-05-14', 'k2-bind-05', 'choose_correct', 'Bacalah kalimat ini:
Dayu pandai menari piring, sedangkan Siti pandai menari kecak. Mereka berdua sama-sama mencintai...', '["Seni musik","Seni tari","Seni lukis","Seni peran"]'::jsonb, '"Seni tari"'::jsonb, 2, 10, 'Tari piring dan tari kecak adalah jenis-jenis kesenian tari.'
),
(
  'k2-bind-05-15', 'k2-bind-05', 'choose_correct', 'Kerukunan antar siswa di kelas dapat dijaga dengan cara...', '["Melaksanakan piket kelas secara bergotong royong tanpa membedakan teman","Memilih teman yang kaya saja","Menertawakan teman yang mendapat nilai jelek","Bermusuhan dengan kelas lain"]'::jsonb, '"Melaksanakan piket kelas secara bergotong royong tanpa membedakan teman"'::jsonb, 2, 10, 'Gotong royong menumbuhkan rasa persatuan.'
),
(
  'k2-bind-05-16', 'k2-bind-05', 'choose_correct', 'Tari Kecak yang dimainkan oleh puluhan laki-laki yang duduk melingkar berasal dari...', '["Jawa Barat","Kalimantan","Bali","Sulawesi"]'::jsonb, '"Bali"'::jsonb, 2, 10, 'Tari Kecak adalah ikon budaya pulau Bali.'
),
(
  'k2-bind-05-17', 'k2-bind-05', 'choose_correct', 'Saat musyawarah pemilihan ketua kelas, ada teman yang mengusulkan pendapat berbeda denganmu. Sikapmu...', '["Marah dan walk-out","Menyuruhnya diam","Mendengarkan dan mempertimbangkan pendapatnya","Memukul meja"]'::jsonb, '"Mendengarkan dan mempertimbangkan pendapatnya"'::jsonb, 2, 10, 'Demokrasi dan musyawarah berarti mendengarkan semua usulan.'
),
(
  'k2-bind-05-18', 'k2-bind-05', 'choose_correct', 'Mengapa keragaman budaya dan suku bangsa di Indonesia sering disebut sebagai "kekayaan bangsa"?', '["Karena bisa dijual ke luar negeri","Karena membuat bangsa Indonesia hancur","Karena membuat Indonesia unik dan menarik bagi dunia internasional","Karena semua orang ingin menjadi satu suku saja"]'::jsonb, '"Karena membuat Indonesia unik dan menarik bagi dunia internasional"'::jsonb, 3, 10, 'Keragaman budaya memperkaya seni, tradisi, dan daya tarik pariwisata Indonesia.'
),
(
  'k2-bind-05-19', 'k2-bind-05', 'choose_correct', 'Prasangka buruk (suuzan) terhadap teman dari daerah lain biasanya terjadi karena...', '["Kita terlalu pintar","Kita tidak saling mengenal budaya satu sama lain (kurang interaksi)","Mereka memang orang jahat","Kita punya banyak uang"]'::jsonb, '"Kita tidak saling mengenal budaya satu sama lain (kurang interaksi)"'::jsonb, 3, 10, '"Tak kenal maka tak sayang". Prasangka muncul dari ketidaktahuan.'
),
(
  'k2-bind-05-20', 'k2-bind-05', 'choose_correct', 'Penggunaan huruf kapital yang tepat pada nama suku bangsa dan agama di bawah ini adalah...', '["budi bersuku Jawa dan beragama islam.","Budi bersuku jawa dan beragama Islam.","Budi bersuku Jawa dan beragama Islam.","budi bersuku Jawa dan Beragama islam."]'::jsonb, '"Budi bersuku Jawa dan beragama Islam."'::jsonb, 3, 10, 'Huruf kapital dipakai di awal kalimat (B), nama suku (Jawa), dan nama agama (Islam).'
),
(
  'k2-bind-06-01', 'k2-bind-06', 'choose_correct', 'Menyisihkan uang saku untuk disimpan di celengan disebut...', '["Jajan","Menabung","Meminjam","Membeli"]'::jsonb, '"Menabung"'::jsonb, 1, 10, 'Menabung adalah kegiatan menyimpan uang untuk masa depan.'
),
(
  'k2-bind-06-02', 'k2-bind-06', 'choose_correct', 'Kebutuhan adalah sesuatu yang...', '["Kita inginkan tapi bisa ditunda","Wajib dipenuhi untuk hidup (seperti makan dan minum)","Hanya untuk pamer ke teman","Bisa kita buang"]'::jsonb, '"Wajib dipenuhi untuk hidup (seperti makan dan minum)"'::jsonb, 1, 10, 'Kebutuhan bersifat wajib, jika tidak dipenuhi kita akan kesulitan hidup.'
),
(
  'k2-bind-06-03', 'k2-bind-06', 'choose_correct', 'Contoh barang yang termasuk "keinginan" (bukan kebutuhan utama) adalah...', '["Beras","Seragam sekolah","Mainan remote control terbaru","Buku pelajaran"]'::jsonb, '"Mainan remote control terbaru"'::jsonb, 1, 10, 'Mainan adalah keinginan yang bisa ditunda, bukan sesuatu yang wajib dimiliki saat itu juga.'
),
(
  'k2-bind-06-04', 'k2-bind-06', 'choose_correct', 'Membeli banyak barang yang tidak berguna karena tergiur diskon disebut perilaku...', '["Hemat","Boros","Pelit","Pintar"]'::jsonb, '"Boros"'::jsonb, 1, 10, 'Boros adalah perilaku menghamburkan uang untuk hal yang tidak penting.'
),
(
  'k2-bind-06-05', 'k2-bind-06', 'choose_correct', 'Tempat resmi yang paling aman untuk menyimpan uang dalam jumlah banyak adalah...', '["Di bawah bantal","Di laci meja","Di celengan plastik","Di Bank"]'::jsonb, '"Di Bank"'::jsonb, 1, 10, 'Bank memiliki sistem keamanan tinggi untuk menjaga uang nasabah.'
),
(
  'k2-bind-06-06', 'k2-bind-06', 'choose_correct', 'Jika uang jajanmu hari ini tersisa, hal terbaik yang dilakukan adalah...', '["Dibelikan permen semua","Dibuang","Ditabung","Dikasihkan ke orang tidak dikenal"]'::jsonb, '"Ditabung"'::jsonb, 1, 10, 'Uang sisa sangat baik ditabung untuk keperluan mendadak.'
),
(
  'k2-bind-06-07', 'k2-bind-06', 'choose_correct', 'Uang Rp5.000,00 terbuat dari bahan...', '["Logam","Kertas","Plastik","Kayu"]'::jsonb, '"Kertas"'::jsonb, 1, 10, 'Nominal 5.000 dicetak dalam bentuk uang kertas.'
),
(
  'k2-bind-06-08', 'k2-bind-06', 'choose_correct', 'Mata uang negara kita Indonesia adalah...', '["Ringgit","Dolar","Rupiah","Yen"]'::jsonb, '"Rupiah"'::jsonb, 1, 10, 'Rupiah (Rp) adalah mata uang sah di Indonesia.'
),
(
  'k2-bind-06-09', 'k2-bind-06', 'choose_correct', 'Orang yang rajin menabung akan memiliki banyak simpanan. Pepatahnya adalah "Hemat pangkal..."', '["Miskin","Sakit","Kaya","Pandai"]'::jsonb, '"Kaya"'::jsonb, 1, 10, 'Hemat pangkal kaya berarti berhemat mengantarkan kita pada kecukupan finansial.'
),
(
  'k2-bind-06-10', 'k2-bind-06', 'choose_correct', 'Uang 1.000 yang berbentuk bundar dan keras disebut uang...', '["Kertas","Logam / Koin","Giral","Palsu"]'::jsonb, '"Logam / Koin"'::jsonb, 1, 10, 'Uang logam terbuat dari bahan aluminium atau kuningan.'
),
(
  'k2-bind-06-11', 'k2-bind-06', 'choose_correct', 'Saat berbelanja di kantin, harga teh manis Rp3.000. Budi membayar dengan uang Rp5.000. Budi harus menerima uang ... dari penjual.', '["Pinjaman","Kembalian sebesar Rp2.000","Sumbangan","Palsu"]'::jsonb, '"Kembalian sebesar Rp2.000"'::jsonb, 2, 10, 'Kembalian adalah hak pembeli jika membayar lebih (5000 - 3000 = 2000).'
),
(
  'k2-bind-06-12', 'k2-bind-06', 'choose_correct', 'Apa akibat buruk dari kebiasaan boros sejak kecil?', '["Disukai banyak orang","Tabungan cepat habis dan kesusahan saat ada keperluan mendadak","Menjadi kaya raya","Punya banyak bank"]'::jsonb, '"Tabungan cepat habis dan kesusahan saat ada keperluan mendadak"'::jsonb, 2, 10, 'Boros membuat kita tidak punya dana darurat.'
),
(
  'k2-bind-06-13', 'k2-bind-06', 'choose_correct', 'Doni sangat ingin membeli sepatu roda. Cara yang paling baik dan mendidik untuk membelinya adalah...', '["Menangis berguling-guling minta uang ke ayah","Menabung uang sisa jajan selama beberapa bulan","Berutang ke toko mainan","Meminta uang teman"]'::jsonb, '"Menabung uang sisa jajan selama beberapa bulan"'::jsonb, 2, 10, 'Menabung mengajarkan kesabaran dan menghargai nilai uang.'
),
(
  'k2-bind-06-14', 'k2-bind-06', 'choose_correct', 'Zaman dahulu sebelum ada uang, orang bertransaksi dengan cara menukar barang dengan barang. Cara ini disebut...', '["Kredit","Transfer","Barter","Diskon"]'::jsonb, '"Barter"'::jsonb, 2, 10, 'Barter adalah sistem tukar-menukar barang sebelum uang diciptakan.'
),
(
  'k2-bind-06-15', 'k2-bind-06', 'choose_correct', 'Celengan tradisional dari tanah liat kebanyakan dibentuk menyerupai hewan...', '["Kelinci","Babi hutan (celeng) atau ayam jago","Ular","Katak"]'::jsonb, '"Babi hutan (celeng) atau ayam jago"'::jsonb, 2, 10, 'Kata "celengan" sendiri berasal dari kata "celeng" yang berarti babi hutan.'
),
(
  'k2-bind-06-16', 'k2-bind-06', 'choose_correct', 'Uang yang dicetak oleh orang jahat, bukan oleh negara (Bank Indonesia), dan melanggar hukum disebut uang...', '["Kuno","Kertas","Logam","Palsu"]'::jsonb, '"Palsu"'::jsonb, 2, 10, 'Uang palsu adalah tiruan yang tidak memiliki nilai sah.'
),
(
  'k2-bind-06-17', 'k2-bind-06', 'choose_correct', 'Bank Indonesia menyarankan cara 3D untuk membedakan uang asli dan palsu. 3D tersebut adalah...', '["Dicuci, Dijemur, Disetrika","Digunting, Dilem, Dicat","Dilihat, Diraba, Diterawang","Dilempar, Ditangkap, Disimpan"]'::jsonb, '"Dilihat, Diraba, Diterawang"'::jsonb, 2, 10, '3D adalah metode mudah mendeteksi keaslian uang (warna, tekstur kasar, tanda air).'
),
(
  'k2-bind-06-18', 'k2-bind-06', 'choose_correct', 'Bacalah cerita ini:
Ibu pergi ke pasar swalayan. Ibu membawa kertas berisi daftar barang yang harus dibeli.
Mengapa membawa "Daftar Belanja" (Shopping List) itu penting?', '["Agar kasir tahu tulisan ibu bagus","Untuk menghindari membeli barang-barang yang tidak dibutuhkan (lapar mata)","Agar bisa dipamerkan ke tetangga","Untuk kertas coret-coretan"]'::jsonb, '"Untuk menghindari membeli barang-barang yang tidak dibutuhkan (lapar mata)"'::jsonb, 3, 10, 'Daftar belanja mengontrol pengeluaran agar kita fokus pada barang kebutuhan saja.'
),
(
  'k2-bind-06-19', 'k2-bind-06', 'choose_correct', 'Harga sebuah buku tulis Rp5.000. Toko memberi tanda "Diskon". Apa arti "Diskon"?', '["Buku itu rusak","Harga buku menjadi lebih murah karena ada potongan harga","Harga buku menjadi sangat mahal","Buku itu hanya bisa dibarter"]'::jsonb, '"Harga buku menjadi lebih murah karena ada potongan harga"'::jsonb, 3, 10, 'Diskon (discount) adalah potongan harga untuk pembeli.'
),
(
  'k2-bind-06-20', 'k2-bind-06', 'choose_correct', 'Kata depan dan penulisan nilai uang Rupiah yang tepat menurut ejaan bahasa Indonesia adalah...', '["rp. 5.000","Rp5.000,00","RP 5000","Rupiah.5000"]'::jsonb, '"Rp5.000,00"'::jsonb, 3, 10, 'Simbol Rp ditulis menyatu dengan angka, lalu diakhiri koma nol-nol (,00) untuk nominal bulat.'
),
(
  'k2-bind-07-01', 'k2-bind-07', 'choose_correct', 'Membuang sampah plastik sembarangan ke selokan bisa menyebabkan...', '["Gempa bumi","Kebakaran","Banjir saat musim hujan","Gunung meletus"]'::jsonb, '"Banjir saat musim hujan"'::jsonb, 1, 10, 'Plastik menyumbat saluran air sehingga air meluap ke jalan dan rumah (banjir).'
),
(
  'k2-bind-07-02', 'k2-bind-07', 'choose_correct', 'Bungkus jajan dan botol minuman kosong harus dibuang ke...', '["Tempat sampah","Kolong meja kelas","Jendela","Jalan raya"]'::jsonb, '"Tempat sampah"'::jsonb, 1, 10, 'Membuang sampah pada tempatnya adalah langkah pertama menjaga kebersihan.'
),
(
  'k2-bind-07-03', 'k2-bind-07', 'choose_correct', 'Tumbuhan hijau dan pepohonan sangat penting bagi kita karena menghasilkan...', '["Asap","Debu","Oksigen (udara segar)","Racun"]'::jsonb, '"Oksigen (udara segar)"'::jsonb, 1, 10, 'Pohon menyerap udara kotor dan mengeluarkan oksigen untuk kita bernapas.'
),
(
  'k2-bind-07-04', 'k2-bind-07', 'choose_correct', 'Agar tanaman hias di halaman rumah tumbuh subur, kita harus...', '["Menyiramnya secara teratur","Mencabut daunnya","Menyiramnya dengan air panas","Membiarkannya layu"]'::jsonb, '"Menyiramnya secara teratur"'::jsonb, 1, 10, 'Tanaman butuh air yang cukup setiap hari untuk hidup.'
),
(
  'k2-bind-07-05', 'k2-bind-07', 'choose_correct', 'Sampah sisa makanan, kulit buah, dan daun kering disebut sampah...', '["Plastik","Organik (mudah membusuk)","Anorganik (sulit membusuk)","Beracun"]'::jsonb, '"Organik (mudah membusuk)"'::jsonb, 1, 10, 'Sampah organik berasal dari makhluk hidup dan bisa terurai alami oleh tanah.'
),
(
  'k2-bind-07-06', 'k2-bind-07', 'choose_correct', 'Kantong kresek, botol minuman, dan kaleng susu disebut sampah...', '["Organik","Anorganik (sulit membusuk)","Sayuran","Kompos"]'::jsonb, '"Anorganik (sulit membusuk)"'::jsonb, 1, 10, 'Sampah anorganik butuh ratusan tahun untuk hancur di tanah.'
),
(
  'k2-bind-07-07', 'k2-bind-07', 'choose_correct', 'Jika siang hari sudah terang benderang, lampu di teras sebaiknya...', '["Dinyalakan terus","Dimatikan untuk menghemat energi listrik","Dibiarkan berkedip","Dipejamkan"]'::jsonb, '"Dimatikan untuk menghemat energi listrik"'::jsonb, 1, 10, 'Menghemat energi listrik juga berarti menjaga bumi dari kerusakan.'
),
(
  'k2-bind-07-08', 'k2-bind-07', 'choose_correct', 'Udara di jalan raya sering kotor karena asap dari...', '["Pohon","Knalpot kendaraan (mobil/motor)","Bunga","Burung terbang"]'::jsonb, '"Knalpot kendaraan (mobil/motor)"'::jsonb, 1, 10, 'Asap kendaraan bermotor adalah penyebab utama polusi udara.'
),
(
  'k2-bind-07-09', 'k2-bind-07', 'choose_correct', 'Kegiatan menanam kembali pohon di hutan yang telah gundul disebut...', '["Tebang pilih","Reboisasi (penghijauan)","Kebakaran","Irigasi"]'::jsonb, '"Reboisasi (penghijauan)"'::jsonb, 1, 10, 'Reboisasi penting untuk mengembalikan fungsi hutan penyimpan air.'
),
(
  'k2-bind-07-10', 'k2-bind-07', 'choose_correct', 'Sampah dedaunan kering dapat dikubur di tanah dan diolah menjadi...', '["Pupuk kompos","Besi","Plastik baru","Batu"]'::jsonb, '"Pupuk kompos"'::jsonb, 1, 10, 'Sampah organik membusuk menjadi pupuk kompos yang sangat menyuburkan tanah.'
),
(
  'k2-bind-07-11', 'k2-bind-07', 'choose_correct', 'Mengapa kita disarankan membawa botol minum sendiri (tumbler) dari rumah?', '["Biar botolnya bisa dipamerkan","Untuk mengurangi sampah botol plastik sekali pakai","Karena air di sekolah rasanya asin","Biar tas menjadi sangat berat"]'::jsonb, '"Untuk mengurangi sampah botol plastik sekali pakai"'::jsonb, 2, 10, 'Menggunakan tumbler mengurangi jumlah sampah plastik yang merusak bumi.'
),
(
  'k2-bind-07-12', 'k2-bind-07', 'choose_correct', 'Jika pohon-pohon di hutan ditebang semua oleh manusia, bahaya apa yang akan terjadi saat hujan lebat?', '["Udara makin sejuk","Bisa terjadi tanah longsor karena tidak ada akar yang menahan air","Akan turun salju","Pemandangan jadi bagus"]'::jsonb, '"Bisa terjadi tanah longsor karena tidak ada akar yang menahan air"'::jsonb, 2, 10, 'Akar pohon berfungsi menyerap dan menahan air di dalam tanah tebing.'
),
(
  'k2-bind-07-13', 'k2-bind-07', 'choose_correct', 'Kegiatan mendaur ulang (mengolah) barang bekas seperti botol plastik menjadi pot tanaman hias disebut...', '["Recycle (daur ulang)","Reduce (mengurangi)","Reject (menolak)","Rewrite (menulis ulang)"]'::jsonb, '"Recycle (daur ulang)"'::jsonb, 2, 10, 'Daur ulang mengubah sampah menjadi barang yang berguna kembali.'
),
(
  'k2-bind-07-14', 'k2-bind-07', 'choose_correct', 'Menangkap ikan di laut menggunakan bom (bahan peledak) sangat dilarang karena...', '["Ikannya jadi terlalu besar","Menghancurkan terumbu karang dan membunuh anak ikan","Suaranya terlalu berisik","Bisa mengenai burung camar"]'::jsonb, '"Menghancurkan terumbu karang dan membunuh anak ikan"'::jsonb, 2, 10, 'Bom ikan sangat merusak habitat (rumah) ikan yaitu terumbu karang.'
),
(
  'k2-bind-07-15', 'k2-bind-07', 'choose_correct', 'Mematikan keran air jika bak mandi sudah penuh adalah contoh sikap...', '["Pelit air","Memboroskan air","Menghemat sumber daya air","Malas"]'::jsonb, '"Menghemat sumber daya air"'::jsonb, 2, 10, 'Air bersih jumlahnya terbatas, maka kita tidak boleh membuang-buangnya.'
),
(
  'k2-bind-07-16', 'k2-bind-07', 'choose_correct', 'Gas CFC (freon) yang bocor dari AC atau kulkas rusak dapat membahayakan bumi karena...', '["Menyebabkan gempa bumi","Merusak Lapisan Ozon pelindung bumi di atmosfer","Mencemari air sungai","Menimbulkan suara bising"]'::jsonb, '"Merusak Lapisan Ozon pelindung bumi di atmosfer"'::jsonb, 2, 10, 'Lapisan Ozon sangat vital melindungi kita dari radiasi ultraviolet matahari.'
),
(
  'k2-bind-07-17', 'k2-bind-07', 'choose_correct', 'Kata berimbuhan yang TEPAT untuk melengkapi kalimat ini: "Setiap hari Minggu warga desa _____ selokan yang tersumbat."', '["pembersih","dibersihkan","membersihkan","kebersihan"]'::jsonb, '"membersihkan"'::jsonb, 2, 10, 'Kata kerja aktif yang tepat adalah membersihkan (melakukan tindakan membersihkan).'
),
(
  'k2-bind-07-18', 'k2-bind-07', 'choose_correct', 'Dalam menjaga kelestarian lingkungan, dikenal istilah 3R (Reduce, Reuse, Recycle). Apa arti dari kata Reuse?', '["Mengurangi pemakaian barang","Menggunakan kembali barang yang masih layak pakai (misal: kaleng biskuit jadi tempat pensil)","Mendaur ulang sampah plastik jadi bijih plastik","Membuang sampah ke sungai"]'::jsonb, '"Menggunakan kembali barang yang masih layak pakai (misal: kaleng biskuit jadi tempat pensil)"'::jsonb, 3, 10, 'Reuse berarti "menggunakan ulang" barang untuk fungsi yang sama atau berbeda tanpa dihancurkan dulu.'
),
(
  'k2-bind-07-19', 'k2-bind-07', 'choose_correct', 'Pemanasan global (Global Warming) dapat menyebabkan...', '["Bumi menjadi zaman es","Suhu bumi memanas sehingga es di kutub mencair dan cuaca tak menentu","Semua tumbuhan mati kekeringan dalam sehari","Matahari menjadi bulan"]'::jsonb, '"Suhu bumi memanas sehingga es di kutub mencair dan cuaca tak menentu"'::jsonb, 3, 10, 'Pemanasan global adalah naiknya suhu rata-rata bumi akibat efek rumah kaca.'
),
(
  'k2-bind-07-20', 'k2-bind-07', 'choose_correct', 'Bacalah teks berikut!
Ibu sering membuat pisang goreng. Setelah menggoreng, minyak sisanya (jelantah) langsung dibuang ibu ke wastafel (saluran cuci piring).
Apa dampak buruk dari kebiasaan ibu?', '["Wastafel jadi berbau wangi","Minyak akan membeku di pipa, menyumbat saluran, dan mencemari ekosistem sungai","Piring jadi mudah dibersihkan","Tikus tidak mau datang"]'::jsonb, '"Minyak akan membeku di pipa, menyumbat saluran, dan mencemari ekosistem sungai"'::jsonb, 3, 10, 'Minyak goreng sangat merusak pipa air kota dan perairan (sungai/laut).'
),
(
  'k2-bind-08-01', 'k2-bind-08', 'choose_correct', 'Kegiatan positif yang kita sukai dan sering dilakukan saat waktu luang disebut...', '["Tugas PR","Hukuman","Hobi (Kegemaran)","Ujian"]'::jsonb, '"Hobi (Kegemaran)"'::jsonb, 1, 10, 'Hobi adalah kegemaran rekreasi di waktu senggang.'
),
(
  'k2-bind-08-02', 'k2-bind-08', 'choose_correct', 'Rina senang mengumpulkan prangko-prangko tua dari berbagai negara di dalam albumnya. Hobi Rina ini disebut...', '["Fotografi","Filateli","Membaca","Berkebun"]'::jsonb, '"Filateli"'::jsonb, 1, 10, 'Filateli adalah istilah baku untuk aktivitas mengumpulkan prangko.'
),
(
  'k2-bind-08-03', 'k2-bind-08', 'choose_correct', 'Hobi Edo adalah menendang bola dan menjaga gawang. Edo sangat suka bermain...', '["Bola Basket","Bulu Tangkis","Sepak Bola","Catur"]'::jsonb, '"Sepak Bola"'::jsonb, 1, 10, 'Menendang bola dan menjaga gawang adalah ciri utama sepak bola.'
),
(
  'k2-bind-08-04', 'k2-bind-08', 'choose_correct', 'Buku sering disebut sebagai jendela dunia. Orang yang memiliki hobi membaca akan memiliki banyak...', '["Hutang","Pengetahuan (Ilmu)","Musuh","Mainan"]'::jsonb, '"Pengetahuan (Ilmu)"'::jsonb, 1, 10, 'Membaca buku membuka wawasan dan menambah ilmu pengetahuan.'
),
(
  'k2-bind-08-05', 'k2-bind-08', 'choose_correct', 'Siti suka mencampurkan telur, tepung, dan memanggangnya di oven menjadi kue bolu. Hobi Siti adalah...', '["Menjahit baju","Memancing ikan","Memasak / Membuat Kue","Menari daerah"]'::jsonb, '"Memasak / Membuat Kue"'::jsonb, 1, 10, 'Kegiatan membuat makanan disebut memasak.'
),
(
  'k2-bind-08-06', 'k2-bind-08', 'choose_correct', 'Benda yang paling dibutuhkan oleh seseorang yang hobinya menggambar adalah...', '["Kail dan cacing","Buku gambar, pensil, dan pewarna","Raket dan kok","Panci dan kompor"]'::jsonb, '"Buku gambar, pensil, dan pewarna"'::jsonb, 1, 10, 'Alat dasar menggambar adalah kertas dan pewarna.'
),
(
  'k2-bind-08-07', 'k2-bind-08', 'choose_correct', 'Budi bernyanyi setiap hari dengan merdu. Kelak saat besar, hobi ini bisa menjadikannya seorang...', '["Pelukis","Penari","Penyanyi","Penulis buku"]'::jsonb, '"Penyanyi"'::jsonb, 1, 10, 'Profesi penyanyi sering bermula dari hobi bernyanyi sejak kecil.'
),
(
  'k2-bind-08-08', 'k2-bind-08', 'choose_correct', 'Jika Dini rajin berlatih melukis dan ikut lomba melukis tingkat kota, lalu menang juara 1, Dini akan mendapatkan...', '["Hukuman","Marah dari guru","Piala atau Piagam Penghargaan","PR matematika ekstra"]'::jsonb, '"Piala atau Piagam Penghargaan"'::jsonb, 1, 10, 'Prestasi dihargai dengan pemberian piala, medali, atau piagam.'
),
(
  'k2-bind-08-09', 'k2-bind-08', 'choose_correct', 'Hobi menanam bunga dan menyiramnya setiap sore membuat pekarangan rumah menjadi...', '["Indah, hijau, dan asri","Gersang dan panas","Penuh kotoran","Banjir bandang"]'::jsonb, '"Indah, hijau, dan asri"'::jsonb, 1, 10, 'Tanaman (berkebun) membuat lingkungan jadi sejuk dan indah.'
),
(
  'k2-bind-08-10', 'k2-bind-08', 'choose_correct', 'Jika kita bersungguh-sungguh dan disiplin berlatih pada hobi yang kita sukai, maka hobi tersebut bisa membuahkan...', '["Kebosanan total","Prestasi yang membanggakan","Penyakit menular","Rasa malas"]'::jsonb, '"Prestasi yang membanggakan"'::jsonb, 1, 10, 'Ketekunan mengubah hobi biasa menjadi sebuah prestasi cemerlang.'
),
(
  'k2-bind-08-11', 'k2-bind-08', 'choose_correct', 'Menulis buku harian atau cerita dongeng adalah hobi yang sangat bagus karena dapat melatih...', '["Otot kaki","Daya khayal (imajinasi) dan kreativitas","Kekuatan menarik beban","Pendengaran"]'::jsonb, '"Daya khayal (imajinasi) dan kreativitas"'::jsonb, 2, 10, 'Menulis melatih otak untuk merangkai kata dan cerita kreatif.'
),
(
  'k2-bind-08-12', 'k2-bind-08', 'choose_correct', 'Bacalah teks ini!
Sejak TK Sinta hobi menari piring. Kini ia sering diundang pentas mewakili sekolahnya.
Cerita Sinta membuktikan bahwa hobi dapat menjadi...', '["Beban yang berat","Prestasi","Bahan ejekan","Rahasia kelam"]'::jsonb, '"Prestasi"'::jsonb, 2, 10, 'Mewakili sekolah tampil di pentas adalah sebuah prestasi dan kebanggaan.'
),
(
  'k2-bind-08-13', 'k2-bind-08', 'choose_correct', 'Seseorang yang mempunyai hobi fotografi (memotret) sangat membutuhkan alat berupa...', '["Mikroskop","Kamera","Teleskop bintang","Senter malam"]'::jsonb, '"Kamera"'::jsonb, 2, 10, 'Kamera adalah alat utama untuk mengambil foto / fotografi.'
),
(
  'k2-bind-08-14', 'k2-bind-08', 'choose_correct', 'Bermain catur adalah hobi olahraga otak. Permainan ini sangat membutuhkan...', '["Otot perut yang kuat","Suara teriakan yang keras","Pikiran yang fokus, tenang, dan strategi","Lari yang sangat cepat"]'::jsonb, '"Pikiran yang fokus, tenang, dan strategi"'::jsonb, 2, 10, 'Catur mengandalkan taktik berpikir jauh ke depan.'
),
(
  'k2-bind-08-15', 'k2-bind-08', 'choose_correct', 'Waktu yang paling tepat bagi seorang siswa untuk menyalurkan hobinya adalah...', '["Saat guru sedang menerangkan di depan kelas","Saat orang tua menyuruh beribadah","Di waktu luang (saat libur atau setelah selesai tugas sekolah)","Saat sedang ulangan matematika"]'::jsonb, '"Di waktu luang (saat libur atau setelah selesai tugas sekolah)"'::jsonb, 2, 10, 'Hobi tidak boleh mengganggu kewajiban utama siswa (belajar).'
),
(
  'k2-bind-08-16', 'k2-bind-08', 'choose_correct', 'Tono sangat suka bermain game di ponsel. Namun ia main dari pagi sampai malam, lupa makan, dan tidak pernah belajar. Sikap Tono ini...', '["Sangat baik dan pantang menyerah","Harus ditiru teman sekelas","Tidak baik karena berlebihan dan melupakan kewajiban","Biasa saja untuk anak laki-laki"]'::jsonb, '"Tidak baik karena berlebihan dan melupakan kewajiban"'::jsonb, 2, 10, 'Hobi game yang berlebihan membawa dampak negatif (kecanduan).'
),
(
  'k2-bind-08-17', 'k2-bind-08', 'choose_correct', 'Sebuah hobi bisa dikatakan "Hobi yang Positif" jika...', '["Bisa merugikan atau mengganggu orang lain","Menghambur-hamburkan banyak uang","Membawa manfaat baik bagi diri sendiri atau orang lain","Membuat kita malas mandi"]'::jsonb, '"Membawa manfaat baik bagi diri sendiri atau orang lain"'::jsonb, 2, 10, 'Sesuatu yang positif berarti memiliki nilai kebaikan.'
),
(
  'k2-bind-08-18', 'k2-bind-08', 'choose_correct', 'Dari hobi merajut boneka benang, kakak kini bisa menjual bonekanya melalui internet. Hal ini menunjukkan hobi dapat berubah menjadi peluang...', '["Kemalasan bermain","Kewirausahaan / Peluang Bisnis","Mencuri ide orang","Pemborosan uang saku"]'::jsonb, '"Kewirausahaan / Peluang Bisnis"'::jsonb, 3, 10, 'Banyak bisnis sukses berawal dari hobi (passion) yang ditekuni dan dijual.'
),
(
  'k2-bind-08-19', 'k2-bind-08', 'choose_correct', 'Bacalah kalimat berikut dengan saksama!
Iwan hobi memelihara ikan hias. Setiap hari ia membersihkan akuarium dan memberi makan ikannya.
Keterampilan apa yang secara tidak langsung terbentuk dari hobi Iwan tersebut?', '["Kecepatan berlari keliling lapangan","Rasa tanggung jawab, disiplin, dan ketelatenan","Berhitung cepat angka ribuan","Bernyanyi dengan nada sangat tinggi"]'::jsonb, '"Rasa tanggung jawab, disiplin, dan ketelatenan"'::jsonb, 3, 10, 'Memelihara hewan hidup melatih komitmen harian yang butuh kedisiplinan dan tanggung jawab.'
),
(
  'k2-bind-08-20', 'k2-bind-08', 'choose_correct', 'Manakah penulisan kalimat berhuruf kapital yang BENAR mengenai hobi?', '["Andi sangat suka bermain Catur di Hari Minggu.","andi sangat suka bermain catur di hari minggu.","Andi sangat suka bermain catur di hari Minggu.","Andi Sangat Suka Bermain Catur Di Hari Minggu."]'::jsonb, '"Andi sangat suka bermain catur di hari Minggu."'::jsonb, 3, 10, 'Huruf kapital dipakai pada awal kalimat (Andi) dan nama hari (Minggu). Nama hobi (catur) ditulis huruf kecil.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
