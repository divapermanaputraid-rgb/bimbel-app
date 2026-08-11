
-- Migration: 060_seed_k4_ipas_all.sql
-- Description: Seed 20 soal REAL per materi untuk k4-ipas-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k4-ipas-01-01', 'k4-ipas-01', 'choose_correct', 'Bagian tumbuhan yang bertugas menyerap air dan mineral dari dalam tanah adalah...', '["Batang","Daun","Akar","Bunga"]'::jsonb, '"Akar"'::jsonb, 1, 10, 'Akar menancap di tanah untuk mengambil air dan nutrisi.'
),
(
  'k4-ipas-01-02', 'k4-ipas-01', 'choose_correct', 'Bagian tumbuhan yang berfungsi sebagai tempat membuat makanan (fotosintesis) adalah...', '["Akar","Batang","Buah","Daun"]'::jsonb, '"Daun"'::jsonb, 1, 10, 'Daun memiliki zat hijau daun (klorofil) tempat terjadinya fotosintesis.'
),
(
  'k4-ipas-01-03', 'k4-ipas-01', 'choose_correct', 'Zat hijau daun yang sangat penting untuk menangkap cahaya matahari disebut...', '["Karbohidrat","Klorofil","Oksigen","Nektar"]'::jsonb, '"Klorofil"'::jsonb, 1, 10, 'Klorofil adalah pigmen warna hijau daun.'
),
(
  'k4-ipas-01-04', 'k4-ipas-01', 'choose_correct', 'Gas yang DIBUTUHKAN / DISERAP oleh tumbuhan untuk fotosintesis adalah...', '["Oksigen (O2)","Karbon dioksida (CO2)","Nitrogen","Hidrogen"]'::jsonb, '"Karbon dioksida (CO2)"'::jsonb, 1, 10, 'Karbon dioksida yang kita hembuskan diserap oleh tumbuhan.'
),
(
  'k4-ipas-01-05', 'k4-ipas-01', 'choose_correct', 'Gas yang DIHASILKAN (dikeluarkan) oleh tumbuhan saat fotosintesis dan dihirup oleh manusia adalah...', '["Oksigen (O2)","Karbon dioksida (CO2)","Helium","Asap"]'::jsonb, '"Oksigen (O2)"'::jsonb, 1, 10, 'Tumbuhan membersihkan udara dan menghasilkan oksigen.'
),
(
  'k4-ipas-01-06', 'k4-ipas-01', 'choose_correct', 'Bagian bunga yang sangat indah dan berwarna-warni untuk menarik serangga (kupu-kupu/lebah) disebut...', '["Kelopak","Mahkota","Benang sari","Putik"]'::jsonb, '"Mahkota"'::jsonb, 1, 10, 'Mahkota bunga adalah bagian yang paling mencolok dan indah.'
),
(
  'k4-ipas-01-07', 'k4-ipas-01', 'choose_correct', 'Alat kelamin jantan pada bunga yang menghasilkan serbuk sari disebut...', '["Putik","Mahkota","Benang sari","Kelopak"]'::jsonb, '"Benang sari"'::jsonb, 1, 10, 'Benang sari mengandung serbuk sari (jantan).'
),
(
  'k4-ipas-01-08', 'k4-ipas-01', 'choose_correct', 'Alat kelamin betina pada bunga tempat menempelnya serbuk sari disebut...', '["Benang sari","Mahkota","Putik","Tangkai"]'::jsonb, '"Putik"'::jsonb, 1, 10, 'Putik adalah bagian betina (ovarium tumbuhan).'
),
(
  'k4-ipas-01-09', 'k4-ipas-01', 'choose_correct', 'Proses jatuhnya serbuk sari ke kepala putik dengan bantuan serangga atau angin disebut...', '["Pencernaan","Penyerbukan (Polinasi)","Pencangkokan","Pembuahan"]'::jsonb, '"Penyerbukan (Polinasi)"'::jsonb, 1, 10, 'Penyerbukan adalah tahap awal perkembangbiakan tumbuhan.'
),
(
  'k4-ipas-01-10', 'k4-ipas-01', 'choose_correct', 'Bagian tumbuhan yang menopang berdirinya tumbuhan dan menjadi jalan (pipa) penyaluran air dari akar ke daun adalah...', '["Ranting","Buah","Batang","Biji"]'::jsonb, '"Batang"'::jsonb, 1, 10, 'Batang ibarat tulang punggung pohon.'
),
(
  'k4-ipas-01-11', 'k4-ipas-01', 'choose_correct', 'Manakah kelompok tumbuhan yang menyimpan cadangan makanannya di AKAR (sebagai umbi)?', '["Padi, jagung, gandum","Singkong, wortel, lobak","Mangga, apel, jeruk","Tebu, sagu, kaktus"]'::jsonb, '"Singkong, wortel, lobak"'::jsonb, 2, 10, 'Ketiganya adalah jenis umbi akar.'
),
(
  'k4-ipas-01-12', 'k4-ipas-01', 'choose_correct', 'Hasil akhir dari proses fotosintesis pada daun adalah oksigen dan...', '["Air kotor","Karbohidrat (Zat gula / Makanan)","Garam mineral","Karbon monoksida"]'::jsonb, '"Karbohidrat (Zat gula / Makanan)"'::jsonb, 2, 10, 'Makanan hasil fotosintesis disalurkan ke seluruh tubuh tanaman.'
),
(
  'k4-ipas-01-13', 'k4-ipas-01', 'choose_correct', 'Pembuluh pada batang yang berfungsi mengangkut AIR dan MINERAL dari akar menuju daun disebut pembuluh...', '["Floem","Nadi","Xilem","Vena"]'::jsonb, '"Xilem"'::jsonb, 2, 10, 'Xilem (pembuluh kayu) mengangkut air naik.'
),
(
  'k4-ipas-01-14', 'k4-ipas-01', 'choose_correct', 'Pembuluh yang bertugas menyebarkan HASIL FOTOSINTESIS (makanan) dari daun ke seluruh tubuh tumbuhan disebut pembuluh...', '["Xilem","Kapiler","Floem","Akar rambut"]'::jsonb, '"Floem"'::jsonb, 2, 10, 'Floem (pembuluh tapis) mengedarkan makanan.'
),
(
  'k4-ipas-01-15', 'k4-ipas-01', 'choose_correct', 'Bunga yang memiliki putik sekaligus benang sari dalam satu kuntum bunga disebut bunga...', '["Sempurna","Tidak sempurna","Jantan saja","Betina saja"]'::jsonb, '"Sempurna"'::jsonb, 2, 10, 'Bunga sempurna memiliki dua alat kelamin sekaligus.'
),
(
  'k4-ipas-01-16', 'k4-ipas-01', 'choose_correct', 'Mengapa lebah dan kupu-kupu sangat penting bagi kelangsungan hidup tumbuhan buah-buahan (seperti mangga)?', '["Karena lebah memakan ulat","Karena kupu-kupu menyuburkan tanah","Karena mereka membantu proses penyerbukan sehingga bunga bisa berubah menjadi buah","Karena mereka melindungi pohon dari badai"]'::jsonb, '"Karena mereka membantu proses penyerbukan sehingga bunga bisa berubah menjadi buah"'::jsonb, 2, 10, 'Serangga pemakan nektar tak sengaja membawa serbuk sari ke putik.'
),
(
  'k4-ipas-01-17', 'k4-ipas-01', 'choose_correct', 'Tumbuhan sangat penting bagi kehidupan di Bumi (sebagai produsen utama) karena...', '["Satu-satunya makhluk hidup yang bisa membuat makanan sendiri dari energi matahari","Bisa berjalan-jalan","Membutuhkan banyak pupuk","Makan daging hewan lain"]'::jsonb, '"Satu-satunya makhluk hidup yang bisa membuat makanan sendiri dari energi matahari"'::jsonb, 2, 10, 'Tanpa tumbuhan, herbivora mati, karnivora juga akan ikut mati.'
),
(
  'k4-ipas-01-18', 'k4-ipas-01', 'choose_correct', 'Apa peran cahaya matahari secara spesifik dalam reaksi fotosintesis daun?', '["Untuk memanaskan air di daun hingga mendidih","Memberikan energi untuk memecah molekul air dan karbon dioksida menjadi zat gula","Mengubah daun menjadi warna hijau","Mengusir serangga hama"]'::jsonb, '"Memberikan energi untuk memecah molekul air dan karbon dioksida menjadi zat gula"'::jsonb, 3, 10, 'Reaksi kimia pembuatan glukosa butuh suplai energi dari foton cahaya.'
),
(
  'k4-ipas-01-19', 'k4-ipas-01', 'choose_correct', 'Tumbuhan bakau (mangrove) hidup di muara pantai yang berlumpur dan miskin oksigen. Untuk bernapas, bakau memiliki bentuk akar adaptasi khusus yang menjulang ke atas dari lumpur, yang disebut...', '["Akar gantung","Akar tunjang","Akar napas","Akar serabut"]'::jsonb, '"Akar napas"'::jsonb, 3, 10, 'Akar napas mengambil oksigen langsung dari udara terbuka di atas lumpur.'
),
(
  'k4-ipas-01-20', 'k4-ipas-01', 'choose_correct', 'Tumbuhan benalu dan tali putri tidak pernah menyerap air dari tanah, melainkan mengambil zat makanan langsung dari pohon inangnya. Tumbuhan seperti ini disebut...', '["Tumbuhan epifit","Tumbuhan parasit","Tumbuhan merambat","Tumbuhan saprofit"]'::jsonb, '"Tumbuhan parasit"'::jsonb, 3, 10, 'Parasit merugikan (mencuri sari makanan) tanaman inangnya yang bisa berujung inang mati.'
),
(
  'k4-ipas-02-01', 'k4-ipas-02', 'choose_correct', 'Tiga wujud utama zat di bumi adalah...', '["Panas, dingin, hangat","Padat, cair, gas","Keras, lembek, lunak","Manis, asam, asin"]'::jsonb, '"Padat, cair, gas"'::jsonb, 1, 10, 'Materi terbagi atas tiga fase/wujud tersebut.'
),
(
  'k4-ipas-02-02', 'k4-ipas-02', 'choose_correct', 'Zat yang bentuk dan volumenya (ukurannya) selalu TETAP, tidak berubah meskipun dipindah-pindah tempatnya, adalah zat...', '["Padat","Cair","Gas","Asap"]'::jsonb, '"Padat"'::jsonb, 1, 10, 'Batu (padat) bentuknya tetap batu dimanapun ia berada.'
),
(
  'k4-ipas-02-03', 'k4-ipas-02', 'choose_correct', 'Zat yang bentuknya selalu berubah mengikuti bentuk wadahnya, tetapi volumenya tetap (misal 1 liter tetap 1 liter), adalah zat...', '["Padat","Cair","Gas","Es"]'::jsonb, '"Cair"'::jsonb, 1, 10, 'Air di botol berbentuk botol, di gelas berbentuk gelas.'
),
(
  'k4-ipas-02-04', 'k4-ipas-02', 'choose_correct', 'Zat yang bentuk dan volumenya selalu berubah-ubah, memenuhi seluruh ruang tempat ia berada, adalah zat...', '["Padat","Cair","Gas","Pasir"]'::jsonb, '"Gas"'::jsonb, 1, 10, 'Udara di balon bentuknya balon, di ban bentuknya ban.'
),
(
  'k4-ipas-02-05', 'k4-ipas-02', 'choose_correct', 'Perubahan wujud dari zat PADAT menjadi CAIR (misalnya es krim yang dipanaskan) disebut...', '["Membeku","Mencair (Melebur)","Menguap","Mengembun"]'::jsonb, '"Mencair (Melebur)"'::jsonb, 1, 10, 'Padat ke cair disebut mencair.'
),
(
  'k4-ipas-02-06', 'k4-ipas-02', 'choose_correct', 'Perubahan wujud dari zat CAIR menjadi PADAT (misalnya air dimasukkan ke freezer) disebut...', '["Mencair","Mengkristal","Membeku","Menyublim"]'::jsonb, '"Membeku"'::jsonb, 1, 10, 'Cair ke padat disebut membeku.'
),
(
  'k4-ipas-02-07', 'k4-ipas-02', 'choose_correct', 'Perubahan wujud dari zat CAIR menjadi GAS (misalnya air dididihkan hingga habis) disebut...', '["Menguap","Mengembun","Mencair","Membeku"]'::jsonb, '"Menguap"'::jsonb, 1, 10, 'Cair ke gas disebut menguap (evaporasi).'
),
(
  'k4-ipas-02-08', 'k4-ipas-02', 'choose_correct', 'Perubahan wujud dari zat GAS menjadi CAIR (misalnya titik air di luar gelas berisi es) disebut...', '["Menguap","Mengkristal","Mengembun","Menyublim"]'::jsonb, '"Mengembun"'::jsonb, 1, 10, 'Uap air di udara terkena dingin es akan menjadi air cair (mengembun).'
),
(
  'k4-ipas-02-09', 'k4-ipas-02', 'choose_correct', 'Kapur barus (kamper) di dalam lemari lama-kelamaan akan habis. Ini adalah contoh perubahan PADAT menjadi GAS yang disebut...', '["Menguap","Mengembun","Menyublim","Mencair"]'::jsonb, '"Menyublim"'::jsonb, 1, 10, 'Padat ke gas secara langsung tanpa jadi cair = menyublim.'
),
(
  'k4-ipas-02-10', 'k4-ipas-02', 'choose_correct', 'Pembuatan es batu batu dari air adalah proses yang melepaskan...', '["Cahaya","Panas (Kalor)","Suara","Bau"]'::jsonb, '"Panas (Kalor)"'::jsonb, 1, 10, 'Air didinginkan (melepas panas) agar bisa membeku.'
),
(
  'k4-ipas-02-11', 'k4-ipas-02', 'choose_correct', 'Pagi hari di daun-daun sering terdapat titik-titik air padahal semalam tidak hujan. Ini adalah contoh peristiwa...', '["Menguap","Mengembun","Menyublim","Mencair"]'::jsonb, '"Mengembun"'::jsonb, 2, 10, 'Uap air (gas) di malam dingin berubah menjadi titik air (cair).'
),
(
  'k4-ipas-02-12', 'k4-ipas-02', 'choose_correct', 'Perubahan uap air (GAS) di awan langsung menjadi butiran salju (PADAT) tanpa menjadi air hujan dulu disebut...', '["Mengkristal / Mendeposisi","Menyublim","Membeku","Mencair"]'::jsonb, '"Mengkristal / Mendeposisi"'::jsonb, 2, 10, 'Gas ke padat = kristalisasi.'
),
(
  'k4-ipas-02-13', 'k4-ipas-02', 'choose_correct', 'Susunan partikel (molekul) penyusun pada zat PADAT adalah...', '["Sangat rapat, teratur, dan tidak bisa bergerak bebas","Renggang, bisa bergerak tetapi terbatas","Sangat berjauhan, berhamburan sangat bebas","Hanya berupa cairan"]'::jsonb, '"Sangat rapat, teratur, dan tidak bisa bergerak bebas"'::jsonb, 2, 10, 'Itulah sebabnya benda padat sangat keras dan susah diubah bentuk.'
),
(
  'k4-ipas-02-14', 'k4-ipas-02', 'choose_correct', 'Ibu menjemur baju basah di siang hari yang terik. Sore harinya baju menjadi kering karena air di baju mengalami...', '["Pembekuan","Penguapan","Penyubliman","Pengkristalan"]'::jsonb, '"Penguapan"'::jsonb, 2, 10, 'Panas matahari menguapkan air menjadi gas.'
),
(
  'k4-ipas-02-15', 'k4-ipas-02', 'choose_correct', 'Margarine (mentega padat) yang diletakkan di atas wajan panas akan mengalami peristiwa...', '["Menguap","Membeku","Mencair","Mengembun"]'::jsonb, '"Mencair"'::jsonb, 2, 10, 'Padat dipanaskan jadi cair.'
),
(
  'k4-ipas-02-16', 'k4-ipas-02', 'choose_correct', 'Saat bernapas di depan cermin, kaca cermin menjadi buram (berkabut air). Ini adalah contoh...', '["Penguapan dari mulut","Pengembunan uap air dari napas yang hangat bertemu kaca yang dingin","Penyubliman kaca","Pencairan kaca"]'::jsonb, '"Pengembunan uap air dari napas yang hangat bertemu kaca yang dingin"'::jsonb, 2, 10, 'Gas pernapasan menjadi air cair di kaca.'
),
(
  'k4-ipas-02-17', 'k4-ipas-02', 'choose_correct', 'Perubahan wujud zat selalu melibatkan energi (kalor). Proses MENGUAP dan MENCAIR terjadi karena zat tersebut...', '["Melepaskan kalor (didinginkan)","Menerima kalor (dipanaskan)","Diam saja","Dibekukan"]'::jsonb, '"Menerima kalor (dipanaskan)"'::jsonb, 2, 10, 'Es butuh panas untuk cair. Air butuh panas untuk jadi gas.'
),
(
  'k4-ipas-02-18', 'k4-ipas-02', 'choose_correct', 'Dry ice (es kering) sering dipakai untuk membuat efek asap tebal di panggung. Asap itu langsung muncul dari balok es kering tanpa ada air. Peristiwa ini membuktikan bahwa es kering (CO2 padat) mengalami...', '["Menguap dari cair ke gas","Menyublim dari padat langsung ke gas","Membeku dari gas ke padat","Mengembun"]'::jsonb, '"Menyublim dari padat langsung ke gas"'::jsonb, 3, 10, 'Sublimasi adalah ciri khas dry ice.'
),
(
  'k4-ipas-02-19', 'k4-ipas-02', 'choose_correct', 'Dalam siklus hidrologi (siklus air bumi), air laut yang menguap ke atas karena panas matahari (Evaporasi) akan membentuk awan karena di tempat tinggi suhu sangat dingin, sehingga uap air mengalami peristiwa...', '["Mencair menjadi hujan","Mengembun (Kondensasi) menjadi titik-titik air pembentuk awan","Mengkristal","Menyublim"]'::jsonb, '"Mengembun (Kondensasi) menjadi titik-titik air pembentuk awan"'::jsonb, 3, 10, 'Awan adalah kumpulan titik air embun.'
),
(
  'k4-ipas-02-20', 'k4-ipas-02', 'choose_correct', 'Mengapa botol kaca yang berisi penuh air tidak boleh dimasukkan ke dalam freezer (pembeku) dalam waktu lama?', '["Karena airnya tidak akan beku","Karena air saat membeku (menjadi es) volumenya akan MEMBESAR/MEMUAI, sehingga botol kaca akan pecah","Karena botol kaca akan mencair","Karena es akan menyublim"]'::jsonb, '"Karena air saat membeku (menjadi es) volumenya akan MEMBESAR/MEMUAI, sehingga botol kaca akan pecah"'::jsonb, 3, 10, 'Sifat anomali air: saat beku volumenya bertambah.'
),
(
  'k4-ipas-03-01', 'k4-ipas-03', 'choose_correct', 'Tarikan atau dorongan yang diberikan pada suatu benda disebut...', '["Energi","Kalor","Gaya","Gerak"]'::jsonb, '"Gaya"'::jsonb, 1, 10, 'Definisi gaya adalah tarikan atau dorongan.'
),
(
  'k4-ipas-03-02', 'k4-ipas-03', 'choose_correct', 'Gaya yang timbul karena sentuhan langsung antara dua permukaan benda yang saling bergesekan disebut gaya...', '["Gesek","Magnet","Gravitasi","Pegas"]'::jsonb, '"Gesek"'::jsonb, 1, 10, 'Gesekan menghambat gerak benda.'
),
(
  'k4-ipas-03-03', 'k4-ipas-03', 'choose_correct', 'Gaya tarik bumi yang menyebabkan benda selalu jatuh ke bawah (ke tanah) disebut gaya...', '["Magnet","Otot","Gravitasi","Pegas"]'::jsonb, '"Gravitasi"'::jsonb, 1, 10, 'Gravitasi menarik massa benda ke pusat bumi.'
),
(
  'k4-ipas-03-04', 'k4-ipas-03', 'choose_correct', 'Gaya tarik yang ditimbulkan oleh batang besi berani terhadap benda-benda dari besi/baja disebut gaya...', '["Gravitasi","Listrik","Otot","Magnet"]'::jsonb, '"Magnet"'::jsonb, 1, 10, 'Magnet menarik logam tertentu.'
),
(
  'k4-ipas-03-05', 'k4-ipas-03', 'choose_correct', 'Gaya yang dihasilkan oleh tenaga manusia atau hewan (seperti sapi menarik pedati, orang mengangkat meja) disebut gaya...', '["Mesin","Otot","Pegas","Gesek"]'::jsonb, '"Otot"'::jsonb, 1, 10, 'Otot adalah penggerak biologis.'
),
(
  'k4-ipas-03-06', 'k4-ipas-03', 'choose_correct', 'Karet ketapel yang ditarik mundur akan memiliki gaya yang bisa melontarkan batu. Gaya tersebut disebut gaya...', '["Gravitasi","Pegas (Elastisitas)","Gesek","Magnet"]'::jsonb, '"Pegas (Elastisitas)"'::jsonb, 1, 10, 'Karet yang lentur menyimpan gaya pegas.'
),
(
  'k4-ipas-03-07', 'k4-ipas-03', 'choose_correct', 'Sepeda yang melaju kencang akan berhenti ketika kita menarik tuas rem. Hal ini membuktikan bahwa rem memberikan gaya...', '["Pegas","Otot","Gesek","Gravitasi"]'::jsonb, '"Gesek"'::jsonb, 1, 10, 'Kampas rem bergesekan dengan velg/roda.'
),
(
  'k4-ipas-03-08', 'k4-ipas-03', 'choose_correct', 'Kegiatan mendorong lemari pakaian yang berat lebih mudah jika di bawahnya diberi roda. Roda berguna untuk...', '["Memperbesar gaya gesek","Memperkecil gaya gesek","Menambah gaya gravitasi","Menghilangkan gaya otot"]'::jsonb, '"Memperkecil gaya gesek"'::jsonb, 1, 10, 'Roda merubah gesekan luncur jadi gesekan putar yang sangat kecil.'
),
(
  'k4-ipas-03-09', 'k4-ipas-03', 'choose_correct', 'Buah apel yang sudah matang akan jatuh dari dahan pohon ke tanah. Peristiwa ini akibat dari gaya...', '["Gesek udara","Gravitasi Bumi","Pegas dahan","Otot pohon"]'::jsonb, '"Gravitasi Bumi"'::jsonb, 1, 10, 'Gravitasi = jatuh ke bawah.'
),
(
  'k4-ipas-03-10', 'k4-ipas-03', 'choose_correct', 'Manakah benda yang BISA ditarik oleh gaya magnet?', '["Penghapus karet","Paku payung (besi)","Penggaris plastik","Kertas"]'::jsonb, '"Paku payung (besi)"'::jsonb, 1, 10, 'Magnet hanya menarik besi, baja, nikel, dan kobalt.'
),
(
  'k4-ipas-03-11', 'k4-ipas-03', 'choose_correct', 'Apa manfaat alur kasar (kembang-kembang) yang dicetak pada telapak sepatu dan ban mobil?', '["Agar terlihat bagus saja","Untuk memperbesar gaya gesek agar kita tidak mudah terpeleset","Untuk memperkecil gaya gesek agar mobil cepat","Agar ban cepat rusak"]'::jsonb, '"Untuk memperbesar gaya gesek agar kita tidak mudah terpeleset"'::jsonb, 2, 10, 'Alur ban memecah air dan menambah cengkeraman aspal.'
),
(
  'k4-ipas-03-12', 'k4-ipas-03', 'choose_correct', 'Dua buah magnet batang memiliki kutub Utara (U) dan kutub Selatan (S). Jika kutub Utara didekatkan dengan kutub Utara magnet lain, yang terjadi adalah...', '["Tarik menarik","Tolak menolak (saling menjauh)","Diam saja","Meledak"]'::jsonb, '"Tolak menolak (saling menjauh)"'::jsonb, 2, 10, 'Kutub sejenis tolak-menolak. Beda jenis tarik-menarik.'
),
(
  'k4-ipas-03-13', 'k4-ipas-03', 'choose_correct', 'Saat membuat tanah liat atau plastisin (lilin mainan) menjadi bentuk asbak/binatang, kita membuktikan bahwa gaya dapat...', '["Membuat benda diam menjadi bergerak","Mengubah kecepatan benda","Mengubah BENTUK benda","Mengubah arah benda"]'::jsonb, '"Mengubah BENTUK benda"'::jsonb, 2, 10, 'Tekanan tangan (gaya) mengubah wujud/bentuk plastisin lunak.'
),
(
  'k4-ipas-03-14', 'k4-ipas-03', 'choose_correct', 'Kiper menangkap bola sepak yang ditendang kencang ke arah gawang. Kiper membuktikan bahwa gaya dapat...', '["Mengubah bentuk benda","Mengubah arah gerak benda","Membuat benda bergerak menjadi DIAM (berhenti)","Menambah kecepatan bola"]'::jsonb, '"Membuat benda bergerak menjadi DIAM (berhenti)"'::jsonb, 2, 10, 'Bola yang asalnya melaju berhenti karena dorongan/tahanan kiper.'
),
(
  'k4-ipas-03-15', 'k4-ipas-03', 'choose_correct', 'Pemukul kasti memukul bola yang dilempar pelambung sehingga bola berbalik arah melambung jauh. Ini membuktikan gaya dapat...', '["Mendiamkan benda","Mengerutkan benda","Mengubah ARAH GERAK benda","Menghancurkan bola"]'::jsonb, '"Mengubah ARAH GERAK benda"'::jsonb, 2, 10, 'Bola datang, dipukul balik arah.'
),
(
  'k4-ipas-03-16', 'k4-ipas-03', 'choose_correct', 'Jika tidak ada gaya gravitasi bumi sama sekali, apa yang akan terjadi pada kita?', '["Kita akan sangat berat","Kita dan semua benda akan melayang bebas di udara (tidak menapak tanah)","Kita akan berjalan sangat cepat","Semua benda akan masuk ke dalam tanah"]'::jsonb, '"Kita dan semua benda akan melayang bebas di udara (tidak menapak tanah)"'::jsonb, 2, 10, 'Tanpa gravitasi, segala hal kehilangan bobot.'
),
(
  'k4-ipas-03-17', 'k4-ipas-03', 'choose_correct', 'Para pekerja menaikkan drum minyak yang berat ke atas truk menggunakan papan kayu miring (bidang miring). Papan ini berguna untuk...', '["Menghilangkan gravitasi","Meringankan gaya otot yang dibutuhkan pekerja untuk mengangkat beban","Memperbesar gaya gesek","Agar drum bisa jatuh"]'::jsonb, '"Meringankan gaya otot yang dibutuhkan pekerja untuk mengangkat beban"'::jsonb, 2, 10, 'Bidang miring memperkecil tenaga (walau jarak lebih jauh).'
),
(
  'k4-ipas-03-18', 'k4-ipas-03', 'choose_correct', 'Gaya gravitasi bulan lebih lemah (1/6) daripada gravitasi bumi. Jika seorang astronot bermassa 60 kg (berat 600 Newton di bumi) mendarat di bulan, apa yang terjadi pada beratnya?', '["Beratnya tetap 600 N","Beratnya menjadi jauh lebih berat","Beratnya menjadi jauh lebih ringan (hanya 100 N), sehingga ia bisa melompat sangat tinggi","Ia akan mencair"]'::jsonb, '"Beratnya menjadi jauh lebih ringan (hanya 100 N), sehingga ia bisa melompat sangat tinggi"'::jsonb, 3, 10, 'Berat adalah efek gravitasi pada massa. Massa tetap, berat berubah.'
),
(
  'k4-ipas-03-19', 'k4-ipas-03', 'choose_correct', 'Di luar angkasa (hampa udara), sebuah satelit yang melaju tidak akan pernah berhenti jika tidak direm. Mengapa demikian?', '["Karena luar angkasa sangat dingin","Karena di luar angkasa TIDAK ADA GAYA GESEK udara yang menghambat geraknya","Karena mesinnya sangat canggih","Karena didorong malaikat"]'::jsonb, '"Karena di luar angkasa TIDAK ADA GAYA GESEK udara yang menghambat geraknya"'::jsonb, 3, 10, 'Hukum Newton I (Inersia). Tanpa gaya penghambat, benda bergerak lurus terus.'
),
(
  'k4-ipas-03-20', 'k4-ipas-03', 'choose_correct', 'Magnet buatan (elektromagnet) dapat dibuat dengan cara mengalirkan arus listrik searah (DC) pada kumparan kawat yang melilit paku besi. Keistimewaan elektromagnet dibanding magnet permanen biasa adalah...', '["Sifat kemagnetannya tidak bisa dihilangkan","Sifat kemagnetannya bisa dinyalakan dan dimatikan sesuai aliran listriknya (sangat berguna untuk mengangkat besi tua berat)","Bentuknya sangat kecil","Warnanya menyala"]'::jsonb, '"Sifat kemagnetannya bisa dinyalakan dan dimatikan sesuai aliran listriknya (sangat berguna untuk mengangkat besi tua berat)"'::jsonb, 3, 10, 'Elektromagnet hanya jadi magnet saat disetrum.'
),
(
  'k4-ipas-04-01', 'k4-ipas-04', 'choose_correct', 'Energi listrik sangat penting di rumah. Televisi bekerja dengan mengubah energi listrik menjadi energi...', '["Gerak","Cahaya dan Bunyi","Kimia","Panas saja"]'::jsonb, '"Cahaya dan Bunyi"'::jsonb, 1, 10, 'TV menampilkan gambar (cahaya) dan suara (bunyi).'
),
(
  'k4-ipas-04-02', 'k4-ipas-04', 'choose_correct', 'Mesin cuci dan blender menggunakan listrik untuk memutar mesinnya. Perubahan energinosnya adalah...', '["Listrik -> Panas","Listrik -> Gerak","Listrik -> Cahaya","Gerak -> Listrik"]'::jsonb, '"Listrik -> Gerak"'::jsonb, 1, 10, 'Motor listrik merubah setrum jadi putaran (gerak).'
),
(
  'k4-ipas-04-03', 'k4-ipas-04', 'choose_correct', 'Lampu lalu lintas atau lampu senter mengubah energi listrik menjadi energi...', '["Bunyi","Cahaya","Panas","Kimia"]'::jsonb, '"Cahaya"'::jsonb, 1, 10, 'Lampu menghasilkan cahaya.'
),
(
  'k4-ipas-04-04', 'k4-ipas-04', 'choose_correct', 'Setrika listrik, dispenser (pemanas air), dan oven listrik mengubah energi listrik menjadi energi...', '["Cahaya","Gerak","Panas","Bunyi"]'::jsonb, '"Panas"'::jsonb, 1, 10, 'Alat-alat ini berfungsi memanaskan sesuatu.'
),
(
  'k4-ipas-04-05', 'k4-ipas-04', 'choose_correct', 'Baterai di dalam mainan remote control menyimpan energi...', '["Listrik","Cahaya","Kimia","Gerak"]'::jsonb, '"Kimia"'::jsonb, 1, 10, 'Baterai dan aki menyimpan energi dalam bentuk cairan/pasta kimia.'
),
(
  'k4-ipas-04-06', 'k4-ipas-04', 'choose_correct', 'Panel surya yang ada di atap rumah menangkap energi ... lalu mengubahnya menjadi energi listrik.', '["Angin","Air mengalir","Cahaya Matahari","Panas Bumi"]'::jsonb, '"Cahaya Matahari"'::jsonb, 1, 10, 'Sel surya mengubah foton cahaya jadi listrik.'
),
(
  'k4-ipas-04-07', 'k4-ipas-04', 'choose_correct', 'Saat kita makan nasi dan sayur, tubuh kita mengubah energi ... dari makanan menjadi energi gerak untuk berlari.', '["Panas","Bunyi","Kimia","Listrik"]'::jsonb, '"Kimia"'::jsonb, 1, 10, 'Makanan/kalori adalah bentuk energi kimia.'
),
(
  'k4-ipas-04-08', 'k4-ipas-04', 'choose_correct', 'Kincir angin (PLTB) raksasa menghasilkan listrik dengan memanfaatkan energi...', '["Panas matahari","Gerak / Angin","Air jatuh","Batu bara"]'::jsonb, '"Gerak / Angin"'::jsonb, 1, 10, 'Baling-baling diputar oleh angin.'
),
(
  'k4-ipas-04-09', 'k4-ipas-04', 'choose_correct', 'Energi yang dimiliki benda karena KETINGGIANNYA (posisinya di atas, contoh: mangga di atas pohon) disebut energi...', '["Kinetik (Gerak)","Potensial Gravitasi","Kimia","Panas"]'::jsonb, '"Potensial Gravitasi"'::jsonb, 1, 10, 'Benda tinggi punya potensi jatuh karena gravitasi.'
),
(
  'k4-ipas-04-10', 'k4-ipas-04', 'choose_correct', 'Energi yang dimiliki benda karena GERAKANNYA (contoh: bola yang melaju kencang) disebut energi...', '["Potensial","Kinetik (Gerak)","Listrik","Pegas"]'::jsonb, '"Kinetik (Gerak)"'::jsonb, 1, 10, 'Kinetik = gerak.'
),
(
  'k4-ipas-04-11', 'k4-ipas-04', 'choose_correct', 'Ketika sebuah kelapa jatuh dari dahan (tinggi) ke tanah, terjadi perubahan bentuk energi yaitu...', '["Energi Kimia menjadi Listrik","Energi Kinetik menjadi Energi Panas","Energi Potensial menjadi Energi Kinetik","Energi Panas menjadi Bunyi"]'::jsonb, '"Energi Potensial menjadi Energi Kinetik"'::jsonb, 2, 10, 'Posisi (potensial) berubah menjadi kecepatan gerak (kinetik) saat jatuh.'
),
(
  'k4-ipas-04-12', 'k4-ipas-04', 'choose_correct', 'Lilin yang menyala perlahan-lahan habis terbakar. Pada peristiwa lilin menyala, energi KIMIA diubah menjadi energi...', '["Gerak","Cahaya dan Panas","Bunyi","Listrik"]'::jsonb, '"Cahaya dan Panas"'::jsonb, 2, 10, 'Lilin memancarkan cahaya dan hawa panas dari pembakaran zat kimianya.'
),
(
  'k4-ipas-04-13', 'k4-ipas-04', 'choose_correct', 'Pembangkit Listrik Tenaga Air (PLTA) memanfaatkan waduk besar. Air dari tempat tinggi dijatuhkan untuk memutar turbin. Perubahan energinya adalah...', '["Energi Potensial (Air) -> Energi Kinetik (Turbin berputar) -> Energi Listrik (Generator)","Energi Listrik -> Energi Gerak -> Energi Cahaya","Energi Kimia -> Energi Air -> Energi Angin","Energi Panas -> Energi Listrik"]'::jsonb, '"Energi Potensial (Air) -> Energi Kinetik (Turbin berputar) -> Energi Listrik (Generator)"'::jsonb, 2, 10, 'Air di ketinggian punya E.Potensial, jatuh jadi E.Kinetik, memutar kumparan jadi E.Listrik.'
),
(
  'k4-ipas-04-14', 'k4-ipas-04', 'choose_correct', 'Dinamo sepeda (yang menempel di roda dan menyalakan lampu sepeda kuno) adalah contoh alat yang mengubah...', '["Energi Kimia -> Listrik","Energi Gerak -> Energi Listrik -> Cahaya","Energi Cahaya -> Gerak","Energi Panas -> Bunyi"]'::jsonb, '"Energi Gerak -> Energi Listrik -> Cahaya"'::jsonb, 2, 10, 'Roda memutar dinamo, menghasilkan listrik, listrik menyalakan lampu.'
),
(
  'k4-ipas-04-15', 'k4-ipas-04', 'choose_correct', 'Ketika kamu memainkan biola, energi gerak jarimu diubah menjadi energi...', '["Cahaya","Panas","Bunyi (akibat getaran senar)","Listrik"]'::jsonb, '"Bunyi (akibat getaran senar)"'::jsonb, 2, 10, 'Gesekan mekanik menghasilkan gelombang bunyi.'
),
(
  'k4-ipas-04-16', 'k4-ipas-04', 'choose_correct', 'Mengapa lampu pijar (bohlam kuning) lebih boros listrik dibandingkan lampu LED putih?', '["Lampu pijar harganya lebih mahal","Lampu pijar mengubah sebagian besar energi listrik menjadi PANAS (sia-sia), sedangkan LED fokus ke cahaya","Lampu LED terlalu panas","Lampu pijar menyerap cahaya"]'::jsonb, '"Lampu pijar mengubah sebagian besar energi listrik menjadi PANAS (sia-sia), sedangkan LED fokus ke cahaya"'::jsonb, 2, 10, 'Bohlam pijar panasnya bisa membakar kulit, ini energi yang terbuang sia-sia.'
),
(
  'k4-ipas-04-17', 'k4-ipas-04', 'choose_correct', 'Alat elektronik yang MENGUBAH energi LISTRIK menjadi GABUNGAN energi GERAK, BUNYI, dan PANAS adalah...', '["Senter","Setrika","Hair dryer (pengering rambut)","Lampu meja"]'::jsonb, '"Hair dryer (pengering rambut)"'::jsonb, 2, 10, 'Hair dryer memiliki kipas (gerak/bunyi bising) dan elemen pemanas (panas).'
),
(
  'k4-ipas-04-18', 'k4-ipas-04', 'choose_correct', 'Hukum Kekekalan Energi menyatakan bahwa energi tidak dapat diciptakan dari kehampaan atau dimusnahkan hingga hilang. Jika mobil mengerem mendadak dari kecepatan 100 km/jam hingga berhenti, ke manakah perginya energi kinetik mobil tersebut?', '["Hilang lenyap tak bersisa","Diubah sepenuhnya menjadi energi potensial","Diubah menjadi energi PANAS dan BUNYI (gesekan ban yang berasap dan berdecit di aspal)","Dikembalikan ke dalam tangki bensin"]'::jsonb, '"Diubah menjadi energi PANAS dan BUNYI (gesekan ban yang berasap dan berdecit di aspal)"'::jsonb, 3, 10, 'Energi kecepatan diubah paksa jadi friksi (panas ban).'
),
(
  'k4-ipas-04-19', 'k4-ipas-04', 'choose_correct', 'Sistem pencernaan manusia pada dasarnya adalah "pembangkit energi". Proses pembakaran zat karbohidrat dari nasi dengan bantuan gas Oksigen di dalam sel-sel otot akan menghasilkan energi ATP. Ini merupakan contoh bentuk perubahan dasar dari energi...', '["Potensial ke Kinetik","Kimia ke Kinetik (gerak mekanis manusia) dan Panas (suhu tubuh)","Panas matahari ke Listrik","Listrik ke Kimia"]'::jsonb, '"Kimia ke Kinetik (gerak mekanis manusia) dan Panas (suhu tubuh)"'::jsonb, 3, 10, 'Tubuh adalah mesin metabolisme kimia.'
),
(
  'k4-ipas-04-20', 'k4-ipas-04', 'choose_correct', 'Reaktor Nuklir dan Bom Atom membebaskan energi panas yang mahadahsyat. Energi ini sejatinya berasal dari...', '["Pembakaran ribuan ton kayu","Energi yang tersimpan di dalam ikatan INTI ATOM (misal pemecahan atom Uranium)","Kumpulan petir","Angin topan yang dimampatkan"]'::jsonb, '"Energi yang tersimpan di dalam ikatan INTI ATOM (misal pemecahan atom Uranium)"'::jsonb, 3, 10, 'Fisi nuklir memecah ikatan terkuat di alam semesta (gaya nuklir kuat).'
),
(
  'k4-ipas-05-01', 'k4-ipas-05', 'choose_correct', 'Rendang, Sate Padang, dan Tari Piring adalah ciri khas dari daerah/provinsi...', '["Jawa Barat","Sumatera Barat (Minangkabau)","Bali","Papua"]'::jsonb, '"Sumatera Barat (Minangkabau)"'::jsonb, 1, 10, 'Ketiganya ikonik dari suku Minangkabau.'
),
(
  'k4-ipas-05-02', 'k4-ipas-05', 'choose_correct', 'Makanan khas berupa Pempek (berbahan ikan tenggiri dan sagu) yang disajikan dengan kuah cuko asam pedas berasal dari...', '["Palembang (Sumatera Selatan)","Surabaya (Jawa Timur)","Manado (Papua/Maluku)","Jakarta"]'::jsonb, '"Palembang (Sumatera Selatan)"'::jsonb, 1, 10, 'Pempek sangat terkenal dari tepian Sungai Musi, Palembang.'
),
(
  'k4-ipas-05-03', 'k4-ipas-05', 'choose_correct', 'Gudeg yang rasanya manis, terbuat dari nangka muda, adalah masakan tradisional andalan dari daerah...', '["DKI Jakarta","DI Yogyakarta","Sulawesi Selatan","Banten"]'::jsonb, '"DI Yogyakarta"'::jsonb, 1, 10, 'Jogja sering disebut "Kota Gudeg".'
),
(
  'k4-ipas-05-04', 'k4-ipas-05', 'choose_correct', 'Tari Saman, tarian berkelompok yang gerakannya sangat cepat, kompak, dan berirama dinamis tanpa alat musik melodis, berasal dari...', '["Nanggroe Aceh Darussalam","Kalimantan Barat","Nusa Tenggara Timur","Jawa Tengah"]'::jsonb, '"Nanggroe Aceh Darussalam"'::jsonb, 1, 10, 'Saman adalah tarian suku Gayo, Aceh.'
),
(
  'k4-ipas-05-05', 'k4-ipas-05', 'choose_correct', 'Alat musik Angklung yang terbuat dari tabung bambu yang digoyangkan, merupakan kearifan lokal suku Sunda di provinsi...', '["Jawa Timur","Jawa Barat","Bali","Sumatera Utara"]'::jsonb, '"Jawa Barat"'::jsonb, 1, 10, 'Sunda dan Angklung berpusat di Jawa Barat.'
),
(
  'k4-ipas-05-06', 'k4-ipas-05', 'choose_correct', 'Rumah adat Tongkonan dengan atap besar melengkung mirip tanduk kerbau berada di daerah...', '["Tana Toraja (Sulawesi Selatan)","Suku Dani (Papua)","Suku Dayak (Kalimantan)","Suku Sasak (Lombok)"]'::jsonb, '"Tana Toraja (Sulawesi Selatan)"'::jsonb, 1, 10, 'Tongkonan sangat khas di dataran tinggi Toraja.'
),
(
  'k4-ipas-05-07', 'k4-ipas-05', 'choose_correct', 'Rumah adat suku Papua yang berbentuk bundar, berdinding kayu, beratap jerami/ilalang, dan tidak memiliki jendela disebut...', '["Rumah Gadang","Rumah Joglo","Rumah Honai","Rumah Betang"]'::jsonb, '"Rumah Honai"'::jsonb, 1, 10, 'Honai dibangun tanpa jendela untuk menahan hawa dingin pegunungan Papua.'
),
(
  'k4-ipas-05-08', 'k4-ipas-05', 'choose_correct', 'Papeda adalah makanan khas berupa bubur sagu kental dan lengket. Makanan ini makanan pokok saudara kita di...', '["Jawa dan Sumatera","Kalimantan dan Sulawesi","Maluku dan Papua","Bali dan NTB"]'::jsonb, '"Maluku dan Papua"'::jsonb, 1, 10, 'Sagu tumbuh subur di kepulauan Timur Indonesia.'
),
(
  'k4-ipas-05-09', 'k4-ipas-05', 'choose_correct', 'Tari Kecak yang dimainkan puluhan pria berkalung kain kotak-kotak berseru "cak-cak-cak" adalah pertunjukan ikonik pariwisata di pulau...', '["Jawa","Sumatera","Bali","Lombok"]'::jsonb, '"Bali"'::jsonb, 1, 10, 'Tari Kecak menceritakan fragmen Ramayana di Bali.'
),
(
  'k4-ipas-05-10', 'k4-ipas-05', 'choose_correct', 'Pakaian adat pria dari Jawa (Yogyakarta/Surakarta) berupa kain penutup kepala yang khas disebut...', '["Blangkon","Peci / Songkok","Udeng","Topi"]'::jsonb, '"Blangkon"'::jsonb, 1, 10, 'Blangkon dipadukan dengan baju beskap.'
),
(
  'k4-ipas-05-11', 'k4-ipas-05', 'choose_correct', 'Senjata tradisional berupa sejenis pedang melengkung khas Suku Madura, Jawa Timur, yang bentuknya mirip tanda tanya (?) disebut...', '["Keris","Celurit","Rencong","Mandau"]'::jsonb, '"Celurit"'::jsonb, 2, 10, 'Celurit erat kaitannya dengan tradisi carok (masa lalu).'
),
(
  'k4-ipas-05-12', 'k4-ipas-05', 'choose_correct', 'Bika Ambon adalah makanan khas yang ternyata TIDAK berasal dari kota Ambon, melainkan berasal dari kota...', '["Medan (Sumatera Utara)","Makassar (Sulawesi)","Banjarmasin","Ambon (Maluku)"]'::jsonb, '"Medan (Sumatera Utara)"'::jsonb, 2, 10, 'Sejarahnya dinamakan Ambon karena pertama dijual di simpang Jalan Ambon di kota Medan.'
),
(
  'k4-ipas-05-13', 'k4-ipas-05', 'choose_correct', 'Rumah adat panjang yang bisa ditinggali belasan hingga puluhan keluarga dalam satu atap yang membentang jauh adalah "Rumah Betang/Panjang". Rumah ini khas dari suku...', '["Minang","Dayak (Kalimantan)","Bugis","Baduy"]'::jsonb, '"Dayak (Kalimantan)"'::jsonb, 2, 10, 'Rumah panggung panjang ini dirancang untuk kekerabatan dan pertahanan.'
),
(
  'k4-ipas-05-14', 'k4-ipas-05', 'choose_correct', 'Apa nama alat musik pukul (berbentuk piringan perunggu beraneka ukuran) peninggalan kerajaan kuno yang menjadi pusat tradisi musik di Jawa dan Bali?', '["Sasando","Gamelan","Tifa","Saluang"]'::jsonb, '"Gamelan"'::jsonb, 2, 10, 'Satu set gamelan terdiri dari gong, saron, bonang, dll.'
),
(
  'k4-ipas-05-15', 'k4-ipas-05', 'choose_correct', 'Tari Jaipong yang diiringi kendang rancak sangat populer dari daerah...', '["Sunda (Jawa Barat)","Batak (Sumut)","Asmat (Papua)","Bima (NTB)"]'::jsonb, '"Sunda (Jawa Barat)"'::jsonb, 2, 10, 'Diciptakan Gugum Gumbira, tarian ini identik dengan Jawa Barat.'
),
(
  'k4-ipas-05-16', 'k4-ipas-05', 'choose_correct', 'Setiap provinsi di Indonesia memiliki bahasa daerah. "Kumaha damang?" adalah sapaan bahasa...', '["Jawa","Sunda","Madura","Minang"]'::jsonb, '"Sunda"'::jsonb, 2, 10, 'Artinya: Bagaimana kabarnya/sehat?'
),
(
  'k4-ipas-05-17', 'k4-ipas-05', 'choose_correct', 'Rumah Gadang dari Sumatera Barat memiliki atap meruncing menjulang ke langit. Bentuk runcing atap itu konon terinspirasi dari...', '["Pucuk menara masjid","Tanduk kerbau (Kemenangan adu kerbau suku Minang)","Daun sirih","Layar perahu"]'::jsonb, '"Tanduk kerbau (Kemenangan adu kerbau suku Minang)"'::jsonb, 2, 10, 'Bentuk atap bagonjong ini melambangkan tanduk kerbau (Minangkabau).'
),
(
  'k4-ipas-05-18', 'k4-ipas-05', 'choose_correct', 'Kearifan lokal (Local Wisdom) suatu daerah biasanya berisi aturan tak tertulis dari leluhur yang sangat bermanfaat hingga hari ini. Contohnya adalah "Sistem Subak" di Bali. Apa fungsi utama Subak?', '["Mengatur jadwal tarian pariwisata","Sistem pengairan (irigasi) sawah yang sangat adil dan berwawasan lingkungan berdasarkan prinsip Tri Hita Karana","Menangkap pencuri di desa","Membagi uang warga"]'::jsonb, '"Sistem pengairan (irigasi) sawah yang sangat adil dan berwawasan lingkungan berdasarkan prinsip Tri Hita Karana"'::jsonb, 3, 10, 'Subak diakui UNESCO sebagai warisan dunia pengelolaan sawah lestari.'
),
(
  'k4-ipas-05-19', 'k4-ipas-05', 'choose_correct', 'Suku Baduy Dalam di Banten sangat terkenal dengan kearifan lokalnya. Ciri khas utama kehidupan mereka saat ini adalah...', '["Sangat modern dan penuh barang elektronik","Menolak sama sekali modernisasi (tidak pakai listrik, sabun kimia, sepatu, atau kendaraan bermotor) demi menjaga kemurnian alam","Pindah-pindah pulau setiap tahun","Memakai bahasa Inggris"]'::jsonb, '"Menolak sama sekali modernisasi (tidak pakai listrik, sabun kimia, sepatu, atau kendaraan bermotor) demi menjaga kemurnian alam"'::jsonb, 3, 10, 'Suku Baduy patuh pada pikukuh karuhun (aturan leluhur kuno).'
),
(
  'k4-ipas-05-20', 'k4-ipas-05', 'choose_correct', 'Sasando adalah alat musik petik yang sangat unik, terbuat dari bambu dengan tabung resonansi berbentuk melengkung setengah lingkaran dari DAUN LONTAR. Alat musik indah ini berasal dari daerah ujung selatan nusantara, yaitu...', '["Banda Aceh","Pulau Rote (Nusa Tenggara Timur / NTT)","Manokwari","Pulau Nias"]'::jsonb, '"Pulau Rote (Nusa Tenggara Timur / NTT)"'::jsonb, 3, 10, 'Sasando adalah kebanggaan masyarakat Rote, NTT.'
),
(
  'k4-ipas-06-01', 'k4-ipas-06', 'choose_correct', 'Semboyan negara Indonesia adalah...', '["Satu untuk Semua","Bhinneka Tunggal Ika","Maju Tak Gentar","Pancasila Abadi"]'::jsonb, '"Bhinneka Tunggal Ika"'::jsonb, 1, 10, 'Tertulis di pita cengkeraman burung Garuda.'
),
(
  'k4-ipas-06-02', 'k4-ipas-06', 'choose_correct', 'Arti dari semboyan Bhinneka Tunggal Ika adalah...', '["Sama rata sama rasa","Berbeda-beda tetapi tetap satu jua","Merdeka atau mati","Berjuang bersama"]'::jsonb, '"Berbeda-beda tetapi tetap satu jua"'::jsonb, 1, 10, 'Makna persatuan di atas kemajemukan SARA.'
),
(
  'k4-ipas-06-03', 'k4-ipas-06', 'choose_correct', 'Suku Jawa adalah suku dengan penduduk terbanyak di Indonesia. Suku ini dominan mendiami pulau...', '["Sumatera","Jawa","Kalimantan","Papua"]'::jsonb, '"Jawa"'::jsonb, 1, 10, 'Terpusat di Jawa Tengah, Jawa Timur, dan DIY.'
),
(
  'k4-ipas-06-04', 'k4-ipas-06', 'choose_correct', 'Ada enam (6) agama resmi yang diakui pemerintah di Indonesia, yaitu Islam, Kristen Protestan, Katolik, Hindu, Buddha, dan...', '["Kejawen","Sunda Wiwitan","Konghucu","Shinto"]'::jsonb, '"Konghucu"'::jsonb, 1, 10, 'Konghucu diakui sebagai agama ke-6 di masa Gus Dur.'
),
(
  'k4-ipas-06-05', 'k4-ipas-06', 'choose_correct', 'Tempat ibadah umat beragama Hindu di Bali adalah...', '["Masjid","Gereja","Vihara","Pura"]'::jsonb, '"Pura"'::jsonb, 1, 10, 'Pura adalah tempat suci bagi umat Hindu.'
),
(
  'k4-ipas-06-06', 'k4-ipas-06', 'choose_correct', 'Tempat ibadah umat Buddha adalah...', '["Vihara (Wihara)","Klenteng","Gereja","Masjid"]'::jsonb, '"Vihara (Wihara)"'::jsonb, 1, 10, 'Umat Buddha beribadah di Vihara.'
),
(
  'k4-ipas-06-07', 'k4-ipas-06', 'choose_correct', 'Tempat ibadah umat Konghucu adalah...', '["Pura","Klenteng (Kelenteng)","Masjid","Vihara"]'::jsonb, '"Klenteng (Kelenteng)"'::jsonb, 1, 10, 'Konghucu sering beribadah di Klenteng khas berhias naga/merah.'
),
(
  'k4-ipas-06-08', 'k4-ipas-06', 'choose_correct', 'Kitab suci umat Islam adalah...', '["Alkitab","Tripitaka","Weda","Al-Quran"]'::jsonb, '"Al-Quran"'::jsonb, 1, 10, 'Diturunkan kepada Nabi Muhammad.'
),
(
  'k4-ipas-06-09', 'k4-ipas-06', 'choose_correct', 'Sikap yang MENCEGAH perpecahan (permusuhan) di tengah perbedaan suku dan agama disebut...', '["Toleransi","Sombong","Egois","Diskriminasi"]'::jsonb, '"Toleransi"'::jsonb, 1, 10, 'Toleransi berarti membiarkan dan menghormati hak orang lain berkeyakinan.'
),
(
  'k4-ipas-06-10', 'k4-ipas-06', 'choose_correct', 'Salah satu hari besar perayaan umat Kristen dan Katolik yang dirayakan setiap tanggal 25 Desember adalah...', '["Idul Fitri","Waisak","Nyepi","Natal"]'::jsonb, '"Natal"'::jsonb, 1, 10, 'Merayakan kelahiran Yesus Kristus.'
),
(
  'k4-ipas-06-11', 'k4-ipas-06', 'choose_correct', 'Hari raya umat Hindu yang ditandai dengan larangan bekerja, larangan menyalakan api/cahaya, larangan bepergian, dan larangan bersenang-senang (Catur Brata Penyepian) adalah...', '["Galungan","Nyepi","Saraswati","Kuningan"]'::jsonb, '"Nyepi"'::jsonb, 2, 10, 'Nyepi membuat pulau Bali benar-benar gelap dan sepi seharian penuh.'
),
(
  'k4-ipas-06-12', 'k4-ipas-06', 'choose_correct', 'Perayaan hari raya Waisak umat Buddha terbesar di Indonesia setiap tahunnya dipusatkan di candi peninggalan Dinasti Syailendra yang megah, yaitu...', '["Candi Prambanan","Candi Borobudur","Candi Mendut","Candi Penataran"]'::jsonb, '"Candi Borobudur"'::jsonb, 2, 10, 'Candi Borobudur adalah candi Buddha terbesar di dunia (Magelang, Jateng).'
),
(
  'k4-ipas-06-13', 'k4-ipas-06', 'choose_correct', 'Bangsa Indonesia memiliki alat pemersatu bangsa yang sangat ampuh agar semua suku bisa saling mengobrol meski beda bahasa daerah, yaitu...', '["Rupiah","Bahasa Indonesia","Baju Batik","Jalan Tol"]'::jsonb, '"Bahasa Indonesia"'::jsonb, 2, 10, 'Sumpah Pemuda (1928): menjunjung bahasa persatuan, bahasa Indonesia.'
),
(
  'k4-ipas-06-14', 'k4-ipas-06', 'choose_correct', 'Suku Bugis, Toraja, dan Minahasa adalah suku-suku besar yang mendiami pulau...', '["Sumatera","Kalimantan","Sulawesi","Papua"]'::jsonb, '"Sulawesi"'::jsonb, 2, 10, 'Mereka berpusat di provinsi Sulsel dan Sulut.'
),
(
  'k4-ipas-06-15', 'k4-ipas-06', 'choose_correct', 'Di tengah keragaman ini, hukum yang mengatur dasar bernegara kita tertuang dalam Dasar Negara, yaitu...', '["UUD 1945","Pancasila","Semboyan Bhinneka","Proklamasi"]'::jsonb, '"Pancasila"'::jsonb, 2, 10, 'Pancasila adalah dasar ideologi (filsafat) negara (Sila 1-5).'
),
(
  'k4-ipas-06-16', 'k4-ipas-06', 'choose_correct', 'Suku Asmat dan Suku Dani yang terkenal dengan seni ukir kayu dan tradisi pegunungan es nya berasal dari provinsi...', '["Maluku","Nusa Tenggara","Papua","Sulawesi Utara"]'::jsonb, '"Papua"'::jsonb, 2, 10, 'Mereka adalah penduduk asli bumi Cenderawasih.'
),
(
  'k4-ipas-06-17', 'k4-ipas-06', 'choose_correct', 'Diskriminasi ras (Rasisme) artinya...', '["Tindakan adil ke semua orang","Tindakan membeda-bedakan dan merendahkan seseorang/kelompok hanya karena warna kulit atau asal sukunya","Sikap pamer","Sikap peduli alam"]'::jsonb, '"Tindakan membeda-bedakan dan merendahkan seseorang/kelompok hanya karena warna kulit atau asal sukunya"'::jsonb, 2, 10, 'Rasisme adalah musuh utama dari Bhinneka Tunggal Ika.'
),
(
  'k4-ipas-06-18', 'k4-ipas-06', 'choose_correct', 'Bhinneka Tunggal Ika adalah kalimat kuno bahasa Sanskerta. Kalimat aslinya (Bhinneka Tunggal Ika, tan hana dharma mangrwa) tercatat dalam Kitab Sutasoma karangan seorang pujangga besar Kerajaan Majapahit, yaitu...', '["Mpu Prapanca","Mpu Sedah","Gajah Mada","Hayam Wuruk"]'::jsonb, '"Mpu Prapanca"'::jsonb, 3, 10, 'Mpu Prapanca menulis Sutasoma pada abad ke-14.'
),
(
  'k4-ipas-06-19', 'k4-ipas-06', 'choose_correct', 'Bentuk toleransi tertinggi yang sering terjadi di Indonesia sejak dulu adalah toleransi sinkretisme tata letak ruang. Contoh nyata yang diakui dunia tentang harmoninya letak Masjid Istiqlal Jakarta adalah...', '["Dibangun di tengah lautan","Dibangun tepat berhadap-hadapan dengan Gereja Katedral Jakarta dan berbagi lahan parkir saat hari raya","Dibangun di dalam mall mewah","Dibangun di atas bukit bersalju"]'::jsonb, '"Dibangun tepat berhadap-hadapan dengan Gereja Katedral Jakarta dan berbagi lahan parkir saat hari raya"'::jsonb, 3, 10, 'Simbol arsitektur toleransi rancangan presiden Soekarno.'
),
(
  'k4-ipas-06-20', 'k4-ipas-06', 'choose_correct', 'Apa akibat sosial yang terjadi (Konflik SARA) jika fanatisme suku daerah berlebihan (Chauvinisme) dibiarkan tumbuh dalam sebuah negara majemuk seperti Indonesia?', '["Negara makin makmur","Etnosentrisme buta akan memicu peperangan antarsuku, pemberontakan wilayah (separatisme), dan kehancuran negara persatuan","Semua orang mendapat uang banyak","Pemerintah mudah bekerja"]'::jsonb, '"Etnosentrisme buta akan memicu peperangan antarsuku, pemberontakan wilayah (separatisme), dan kehancuran negara persatuan"'::jsonb, 3, 10, 'Fanatisme ekstrem merobek tenun kebangsaan.'
),
(
  'k4-ipas-07-01', 'k4-ipas-07', 'choose_correct', 'Manusia tidak bisa membuat bajunya, rumahnya, dan makanannya sendiri sekaligus secara sempurna. Karenanya, ada pihak pembuat barang yang disebut...', '["Konsumen","Distributor","Produsen","Polisi"]'::jsonb, '"Produsen"'::jsonb, 1, 10, 'Produsen adalah pihak yang memproduksi (menghasilkan) barang/jasa.'
),
(
  'k4-ipas-07-02', 'k4-ipas-07', 'choose_correct', 'Petani yang menanam padi di sawah menghasilkan gabah/beras. Dalam kegiatan ekonomi, petani bertindak sebagai...', '["Konsumen","Produsen","Distributor","Gudang"]'::jsonb, '"Produsen"'::jsonb, 1, 10, 'Petani memproduksi bahan pangan pokok.'
),
(
  'k4-ipas-07-03', 'k4-ipas-07', 'choose_correct', 'Pihak yang MENGGUNAKAN, MEMAKAI, atau MENGHABISKAN barang dan jasa (seperti kita yang makan nasi atau membeli sepatu) disebut...', '["Produsen","Distributor","Konsumen","Sopir truk"]'::jsonb, '"Konsumen"'::jsonb, 1, 10, 'Konsumen mengkonsumsi hasil alam/pabrik.'
),
(
  'k4-ipas-07-04', 'k4-ipas-07', 'choose_correct', 'Kegiatan menyalurkan (mengantarkan / menjual) barang dari pabrik pembuatnya agar sampai ke tangan pembeli disebut kegiatan...', '["Produksi","Konsumsi","Distribusi","Donasi"]'::jsonb, '"Distribusi"'::jsonb, 1, 10, 'Distribusi (distribution) adalah penyebaran barang.'
),
(
  'k4-ipas-07-05', 'k4-ipas-07', 'choose_correct', 'Orang atau pihak yang bertugas melakukan Distribusi (seperti kurir paket, sopir truk sayur, dan pemilik toko grosir) disebut...', '["Produsen","Konsumen","Distributor","Kolektor"]'::jsonb, '"Distributor"'::jsonb, 1, 10, 'Distributor menjembatani produsen dan konsumen.'
),
(
  'k4-ipas-07-06', 'k4-ipas-07', 'choose_correct', 'Tempat bertemunya penjual (pedagang) dan pembeli untuk melakukan tawar menawar barang disebut...', '["Sekolah","Pasar","Rumah sakit","Kantor Pos"]'::jsonb, '"Pasar"'::jsonb, 1, 10, 'Pasar adalah pusat transaksi ekonomi.'
),
(
  'k4-ipas-07-07', 'k4-ipas-07', 'choose_correct', 'Uang berfungsi sebagai alat ... yang sah.', '["Pemukul","Tukar dan pembayaran","Mainan lipat","Pembersih kaca"]'::jsonb, '"Tukar dan pembayaran"'::jsonb, 1, 10, 'Sejak sistem barter diganti, uang menjadi alat bayar standar.'
),
(
  'k4-ipas-07-08', 'k4-ipas-07', 'choose_correct', 'Pabrik sepatu yang membuat ribuan sepatu setiap harinya adalah contoh dari kegiatan...', '["Konsumsi","Produksi industri","Distribusi alam","Tidur malam"]'::jsonb, '"Produksi industri"'::jsonb, 1, 10, 'Pabrik adalah produsen skala masal (industri).'
),
(
  'k4-ipas-07-09', 'k4-ipas-07', 'choose_correct', 'Ibu membeli beras dari warung sembako di ujung gang, lalu menanaknya jadi nasi. Warung sembako itu bertindak sebagai...', '["Konsumen","Produsen beras","Distributor (Pengecer akhir)","Pabrik"]'::jsonb, '"Distributor (Pengecer akhir)"'::jsonb, 1, 10, 'Warung membagi beras dari agen besar ke warga lokal.'
),
(
  'k4-ipas-07-10', 'k4-ipas-07', 'choose_correct', 'Guru mengajar di sekolah, dokter mengobati pasien, dan tukang pangkas rambut memotong rambut. Mereka tidak menjual "barang/benda", melainkan menghasilkan...', '["Mainan","Baju","Jasa","Sayuran"]'::jsonb, '"Jasa"'::jsonb, 1, 10, 'Produksi tidak selalu berwujud benda, melainkan juga jasa/layanan keahlian.'
),
(
  'k4-ipas-07-11', 'k4-ipas-07', 'choose_correct', 'Sistem jual beli online (e-commerce) sekarang sangat populer. Posisi kurir logistik (seperti kurir J&T atau tukang pos) dalam alur belanja online bertindak sebagai...', '["Produsen barang","Konsumen akhir","Distributor (Jalur transportasi/pengiriman)","Bankir"]'::jsonb, '"Distributor (Jalur transportasi/pengiriman)"'::jsonb, 2, 10, 'Kurir mendistribusikan barang fisik agar sampai.'
),
(
  'k4-ipas-07-12', 'k4-ipas-07', 'choose_correct', 'Dalam alur pembuatan Baju: Petani Kapas -> Pemintal Benang -> Pabrik Kain -> Tukang Jahit -> Toko Pakaian -> Pembeli. Siapakah yang menjadi produsen bahan mentah pertama?', '["Tukang Jahit","Toko Pakaian","Petani Kapas","Pembeli"]'::jsonb, '"Petani Kapas"'::jsonb, 2, 10, 'Kapas adalah bahan baku utama kain katun.'
),
(
  'k4-ipas-07-13', 'k4-ipas-07', 'choose_correct', 'Alasan utama kenapa kita harus melakukan jual beli (perdagangan) antardaerah atau antarnegara adalah...', '["Karena uang kita terlalu banyak","Karena setiap daerah TIDAK memiliki semua sumber daya alam yang dibutuhkannya (harus saling bertukar menutupi kekurangan)","Karena pemerintah yang menyuruh","Biar jalan tol tidak sepi"]'::jsonb, '"Karena setiap daerah TIDAK memiliki semua sumber daya alam yang dibutuhkannya (harus saling bertukar menutupi kekurangan)"'::jsonb, 2, 10, 'Contoh: Jawa kaya sayur padi, Kalimantan kaya batu bara. Mereka saling dagang.'
),
(
  'k4-ipas-07-14', 'k4-ipas-07', 'choose_correct', 'Kegiatan menjual barang buatan dalam negeri ke negara lain (ke luar negeri) disebut kegiatan...', '["Impor","Ekspor","Konsumsi luar","Tengkulak"]'::jsonb, '"Ekspor"'::jsonb, 2, 10, 'Ekspor menghasilkan devisa (uang) bagi negara.'
),
(
  'k4-ipas-07-15', 'k4-ipas-07', 'choose_correct', 'Kegiatan membeli/memasukkan barang dari negara lain ke dalam negeri (misal Indonesia membeli mobil dari Jepang) disebut kegiatan...', '["Impor","Ekspor","Tengkulak","Monopoli"]'::jsonb, '"Impor"'::jsonb, 2, 10, 'Impor dilakukan jika barang itu langka/tidak diproduksi di dalam negeri.'
),
(
  'k4-ipas-07-16', 'k4-ipas-07', 'choose_correct', 'Membeli produk buatan lokal (karya anak bangsa) sangat penting karena...', '["Barangnya cepat rusak","Membantu memajukan ekonomi produsen lokal dan menambah lapangan pekerjaan bagi bangsa sendiri","Produk luar negeri mahal","Disuruh Pak Lurah"]'::jsonb, '"Membantu memajukan ekonomi produsen lokal dan menambah lapangan pekerjaan bagi bangsa sendiri"'::jsonb, 2, 10, 'Cinta produk lokal = cinta negara.'
),
(
  'k4-ipas-07-17', 'k4-ipas-07', 'choose_correct', 'Nelayan menangkap ikan laut (Produsen) -> Ikan dibeli tengkulak besar -> Ikan dibawa truk es (Distributor) -> Ikan dijual di Pasar Ikan (Pengecer) -> Ibu memasak ikan goreng. Dalam rantai ikan ini, harga ikan di Pasar Ikan LEBIH MAHAL dari harga di Nelayan karena...', '["Ikannya bertambah besar di jalan","Terdapat biaya tambahan (BBM truk es, upah sopir, untung pengecer) dalam rantai distribusi tersebut","Ibu sangat kaya","Timbangan di pasar rusak"]'::jsonb, '"Terdapat biaya tambahan (BBM truk es, upah sopir, untung pengecer) dalam rantai distribusi tersebut"'::jsonb, 2, 10, 'Biaya logistik dibebankan ke harga jual akhir.'
),
(
  'k4-ipas-07-18', 'k4-ipas-07', 'choose_correct', 'Dalam ilmu ekonomi dasar, kelangkaan (Scarcity) suatu barang (misal kelangkaan bawang merah akibat gagal panen) akan menyebabkan "Hukum Penawaran dan Permintaan" bekerja. Akibat langsungnya pada harga bawang merah di pasar adalah...', '["Harga bawang merah menjadi sangat murah atau gratis","Harga bawang merah meroket naik tajam karena barang sedikit tapi yang mau beli banyak","Harga bawang tidak berubah sama sekali","Bawang merah berubah menjadi bawang putih"]'::jsonb, '"Harga bawang merah meroket naik tajam karena barang sedikit tapi yang mau beli banyak"'::jsonb, 3, 10, 'Barang langka = Harga naik. Hukum dasar Supply & Demand.'
),
(
  'k4-ipas-07-19', 'k4-ipas-07', 'choose_correct', 'Uang giral (Uang Bank) berbeda dengan Uang kartal (Uang kertas/logam lembaran). Di era modern, contoh aktivitas pemakaian Uang Giral/Elektronik saat distribusi/konsumsi adalah...', '["Ibu membayar sayur pakai uang kertas lima puluh ribuan","Ayah membayar pajak mobil dengan pecahan koin","Kakak membayar pesanan Shopee menggunakan transfer M-Banking atau saldo E-Wallet (GoPay/OVO) tanpa memegang fisik uangnya","Adik menabung di celengan ayam tanah liat"]'::jsonb, '"Kakak membayar pesanan Shopee menggunakan transfer M-Banking atau saldo E-Wallet (GoPay/OVO) tanpa memegang fisik uangnya"'::jsonb, 3, 10, 'Uang elektronik adalah catatan saldo digital pada sistem perbankan/fintech.'
),
(
  'k4-ipas-07-20', 'k4-ipas-07', 'choose_correct', 'Koperasi adalah badan usaha khas Indonesia yang berasaskan kekeluargaan demi kesejahteraan anggotanya (bukan sekadar cari untung kapitalis). Siapakah tokoh pahlawan perintis Koperasi Indonesia?', '["Ir. Soekarno","Mohammad Hatta (Bung Hatta)","Jenderal Sudirman","Sutan Sjahrir"]'::jsonb, '"Mohammad Hatta (Bung Hatta)"'::jsonb, 3, 10, 'Bung Hatta dijuluki Bapak Koperasi Indonesia (Pasal 33 UUD 45).'
),
(
  'k4-ipas-08-01', 'k4-ipas-08', 'choose_correct', 'Masyarakat yang beradab adalah masyarakat yang mengutamakan...', '["Kekerasan dan otot","Tata krama, kesopanan, dan kepatuhan pada aturan (norma)","Mencuri hak orang lain","Hanya bermain saja"]'::jsonb, '"Tata krama, kesopanan, dan kepatuhan pada aturan (norma)"'::jsonb, 1, 10, 'Beradab berarti berbudaya luhur dan tahu sopan santun.'
),
(
  'k4-ipas-08-02', 'k4-ipas-08', 'choose_correct', 'Setiap anggota masyarakat harus menaati aturan tertulis dari Negara yang disebut...', '["Norma kesopanan","Norma Hukum","Dongeng","Mitos"]'::jsonb, '"Norma Hukum"'::jsonb, 1, 10, 'Hukum dibuat oleh negara dan bersifat memaksa.'
),
(
  'k4-ipas-08-03', 'k4-ipas-08', 'choose_correct', 'Sanksi bagi pelanggar Norma Hukum (misal mencuri motor) adalah...', '["Ditegur saja","Dikucilkan tetangga","Ditangkap polisi dan dipenjara / dihukum pidana","Dimaafkan begitu saja"]'::jsonb, '"Ditangkap polisi dan dipenjara / dihukum pidana"'::jsonb, 1, 10, 'Hukum punya lembaga penegak hukum dan pengadilan.'
),
(
  'k4-ipas-08-04', 'k4-ipas-08', 'choose_correct', 'Membuang sampah ke sungai adalah bentuk pelanggaran terhadap lingkungan hidup. Masyarakat yang beradab membuang sampah di...', '["Halaman tetangga","Jalan raya","Tempat pembuangan akhir / tong sampah","Kolong kasur"]'::jsonb, '"Tempat pembuangan akhir / tong sampah"'::jsonb, 1, 10, 'Kebersihan adalah ciri masyarakat maju.'
),
(
  'k4-ipas-08-05', 'k4-ipas-08', 'choose_correct', 'Dalam pemilihan Ketua RT atau Kepala Desa, masyarakat berkumpul mencoblos (memilih) jagoannya. Hal ini adalah praktik sederhana dari sistem pemerintahan...', '["Kerajaan (Monarki)","Demokrasi","Penjajahan","Otoriter"]'::jsonb, '"Demokrasi"'::jsonb, 1, 10, 'Demokrasi = dari, oleh, dan untuk rakyat.'
),
(
  'k4-ipas-08-06', 'k4-ipas-08', 'choose_correct', 'Jika kamu naik sepeda di jalan raya, lalu ada ibu-ibu menyeberang di Zebra Cross, kamu harus...', '["Menabraknya","Membunyikan klakson keras-keras","Berhenti, mengalah, dan mendahulukan pejalan kaki","Menyuruhnya minggir"]'::jsonb, '"Berhenti, mengalah, dan mendahulukan pejalan kaki"'::jsonb, 1, 10, 'Pejalan kaki di zebra cross punya hak utama di jalan.'
),
(
  'k4-ipas-08-07', 'k4-ipas-08', 'choose_correct', 'Anak yang beradab akan mengucapkan kata ... saat diberi hadiah oleh gurunya.', '["Maaf","Terima kasih","Minggir","Permisi"]'::jsonb, '"Terima kasih"'::jsonb, 1, 10, 'Budaya berterimakasih harus dibiasakan.'
),
(
  'k4-ipas-08-08', 'k4-ipas-08', 'choose_correct', 'Tindakan yang mencontohkan partisipasi (ikut serta) warga anak-anak dalam menjaga kampungnya adalah...', '["Tidur saat kerja bakti","Membuang kulit permen ke selokan","Ikut membantu menyapu daun kering di halaman saat kerja bakti Minggu pagi","Menangis di pos ronda"]'::jsonb, '"Ikut membantu menyapu daun kering di halaman saat kerja bakti Minggu pagi"'::jsonb, 1, 10, 'Sesuai kapasitas usianya, anak bisa membantu hal kecil.'
),
(
  'k4-ipas-08-09', 'k4-ipas-08', 'choose_correct', 'Jika kamu melihat teman sekelas merusak kursi sekolah (fasilitas umum), apa kewajibanmu?', '["Ikut merusaknya","Mengingatkannya untuk berhenti dan melapor pada guru","Pura-pura tidak melihat","Memukulinya"]'::jsonb, '"Mengingatkannya untuk berhenti dan melapor pada guru"'::jsonb, 1, 10, 'Fasilitas umum dijaga bersama (uang negara/sekolah).'
),
(
  'k4-ipas-08-10', 'k4-ipas-08', 'choose_correct', 'Norma yang bersumber dari hati nurani dan suara batin manusia (misalnya merasa bersalah saat berbohong) disebut norma...', '["Kesusilaan","Hukum","Agama","Lalu lintas"]'::jsonb, '"Kesusilaan"'::jsonb, 1, 10, 'Kesusilaan erat dengan hati nurani (baik-buruk).'
),
(
  'k4-ipas-08-11', 'k4-ipas-08', 'choose_correct', 'Keputusan dalam masyarakat (misal iuran keamanan, jadwal ronda) tidak boleh diputuskan sepihak oleh Pak RT. Keputusan harus diambil melalui rapat warga agar semua setuju. Hal ini sesuai dengan Sila ke-... Pancasila.', '["Sila ke-1","Sila ke-2","Sila ke-4 (Kerakyatan yang dipimpin oleh hikmat kebijaksanaan dalam permusyawaratan perwakilan)","Sila ke-5"]'::jsonb, '"Sila ke-4 (Kerakyatan yang dipimpin oleh hikmat kebijaksanaan dalam permusyawaratan perwakilan)"'::jsonb, 2, 10, 'Sila ke-4 adalah landasan musyawarah mufakat di Indonesia.'
),
(
  'k4-ipas-08-12', 'k4-ipas-08', 'choose_correct', 'Sikap vandalisme adalah musuh masyarakat beradab. Contoh vandalisme adalah...', '["Menyapu halaman pos kamling","Mencoret-coret tembok halte bus atau gerbong kereta komuter dengan cat pilox sembarangan","Menolong nenek menyeberang","Menanam pohon"]'::jsonb, '"Mencoret-coret tembok halte bus atau gerbong kereta komuter dengan cat pilox sembarangan"'::jsonb, 2, 10, 'Vandalisme adalah pengrusakan fasilitas publik.'
),
(
  'k4-ipas-08-13', 'k4-ipas-08', 'choose_correct', 'Apa akibatnya jika sebuah negara atau desa TIDAK memiliki aturan Hukum dan Norma sama sekali (Hukum Rimba)?', '["Semua orang hidup damai","Orang miskin langsung kaya","Yang kuat menindas yang lemah secara kejam, terjadi kejahatan di mana-mana, dan kehidupan hancur lebur (Chaos/Kekacauan)","Kehidupan sangat tertib"]'::jsonb, '"Yang kuat menindas yang lemah secara kejam, terjadi kejahatan di mana-mana, dan kehidupan hancur lebur (Chaos/Kekacauan)"'::jsonb, 2, 10, 'Hukum diciptakan justru agar yang kuat tidak semena-mena ke yang lemah.'
),
(
  'k4-ipas-08-14', 'k4-ipas-08', 'choose_correct', 'Untuk membangun masyarakat beradab, kita harus mencegah "Bullying" (Perundungan) di sekolah. Apakah arti dasar dari Bullying?', '["Membeli barang teman","Menolong teman jatuh","Perilaku sengaja dan berulang-ulang menyakiti (mengejek fisik, memukul, atau mengucilkan) orang yang lebih lemah untuk mencari kepuasan","Berolahraga bersama"]'::jsonb, '"Perilaku sengaja dan berulang-ulang menyakiti (mengejek fisik, memukul, atau mengucilkan) orang yang lebih lemah untuk mencari kepuasan"'::jsonb, 2, 10, 'Bullying sangat merusak mental dan dilarang keras.'
),
(
  'k4-ipas-08-15', 'k4-ipas-08', 'choose_correct', 'Membayar pajak dengan taat dan mengurus KTP (Kartu Tanda Penduduk) jika sudah dewasa adalah contoh kepatuhan warga negara terhadap norma...', '["Agama","Kesopanan","Kesusilaan","Hukum Administrasi Negara"]'::jsonb, '"Hukum Administrasi Negara"'::jsonb, 2, 10, 'Kewajiban administratif (pajak/surat izin) adalah hukum.'
),
(
  'k4-ipas-08-16', 'k4-ipas-08', 'choose_correct', 'Masyarakat beradab menjunjung tinggi "Hak Asasi Manusia" (HAM). Contoh pelanggaran HAM berat yang dilarang agama dan negara adalah...', '["Menghukum pencuri ringan","Menghilangkan nyawa (membunuh) atau menyiksa orang yang tidak bersalah","Menilang pelanggar lalu lintas","Tidak memberi uang jajan anak"]'::jsonb, '"Menghilangkan nyawa (membunuh) atau menyiksa orang yang tidak bersalah"'::jsonb, 2, 10, 'Hak untuk hidup adalah HAM yang paling dasar.'
),
(
  'k4-ipas-08-17', 'k4-ipas-08', 'choose_correct', 'Polisi adalah aparat penegak hukum negara. Fungsi Polisi dalam masyarakat adalah...', '["Melindungi, mengayomi masyarakat, dan memelihara keamanan ketertiban (Kamtibmas)","Menghukum penjara orang tanpa sidang hakim","Mencari pajak","Membuat jalan tol"]'::jsonb, '"Melindungi, mengayomi masyarakat, dan memelihara keamanan ketertiban (Kamtibmas)"'::jsonb, 2, 10, 'Slogan Polri: Melindungi, Mengayomi, Melayani Masyarakat.'
),
(
  'k4-ipas-08-18', 'k4-ipas-08', 'choose_correct', 'Dalam demokrasi Indonesia, Hak dan Kewajiban warga negara dijamin oleh UUD 1945. Jika seorang warga terus-menerus menuntut haknya dari negara (seperti minta jalan aspal mulus), tetapi ia tidak pernah mau membayar pajak (melalaikan kewajiban). Masyarakat seperti ini dikategorikan...', '["Sangat beradab","Pahlawan pahlawan desa","Masyarakat tidak beradab karena tidak menyeimbangkan antara pelaksanaan hak dan kewajibannya kepada negara","Warga yang cerdas finansial"]'::jsonb, '"Masyarakat tidak beradab karena tidak menyeimbangkan antara pelaksanaan hak dan kewajibannya kepada negara"'::jsonb, 3, 10, 'Prinsip warga negara baik: tunai dulu kewajiban, baru tuntut hak.'
),
(
  'k4-ipas-08-19', 'k4-ipas-08', 'choose_correct', 'Kebebasan berekspresi / berpendapat sangat dijamin di masyarakat Demokrasi. Namun, kebebasan tersebut "Bukanlah kebebasan yang mutlak tanpa batas." Artinya...', '["Kita tidak boleh bicara sama sekali","Kita bebas berpendapat asal tidak mengandung fitnah kebohongan (Hoax), caci maki SARA, dan tidak melanggar hak orang lain","Kita bebas mencaci maki presiden seenaknya asal di jalan raya","Kita hanya boleh memuji saja"]'::jsonb, '"Kita bebas berpendapat asal tidak mengandung fitnah kebohongan (Hoax), caci maki SARA, dan tidak melanggar hak orang lain"'::jsonb, 3, 10, 'Demokrasi yang sehat dibatasi oleh etika dan hukum pencemaran nama baik.'
),
(
  'k4-ipas-08-20', 'k4-ipas-08', 'choose_correct', 'Korupsi (Korupsi, Kolusi, dan Nepotisme / KKN) adalah penyakit mematikan bagi negara. Seorang pejabat yang mencuri uang pajak rakyat (Korupsi) adalah musuh masyarakat beradab. Sifat dasar koruptor ini sangat bertentangan dengan pilar integritas antikorupsi, yaitu sifat...', '["Jujur dan Peduli","Pemalas","Pintar berhitung","Ramah senyum"]'::jsonb, '"Jujur dan Peduli"'::jsonb, 3, 10, 'Kejujuran adalah pondasi utama menolak korupsi sekecil apa pun.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
