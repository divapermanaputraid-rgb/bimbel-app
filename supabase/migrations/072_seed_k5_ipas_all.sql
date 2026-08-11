
-- Migration: 072_seed_k5_ipas_all.sql
-- Description: Seed 20 soal REAL per materi untuk k5-ipas-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k5-ipas-01-01', 'k5-ipas-01', 'choose_correct', 'Benda yang dapat memancarkan cahaya sendiri disebut...', '["Benda gelap","Sumber cahaya","Benda bening","Benda pantul"]'::jsonb, '"Sumber cahaya"'::jsonb, 1, 10, 'Sumber cahaya adalah benda yang menghasilkan cahaya sendiri (matahari, lampu, api).'
  ),
(
    'k5-ipas-01-02', 'k5-ipas-01', 'choose_correct', 'Sifat cahaya yang membuat kita bisa melihat bayangan di cermin adalah...', '["Dibiaskan","Dibiaskan","Dibiaskan","Dipantulkan"]'::jsonb, '"Dipantulkan"'::jsonb, 1, 10, 'Cahaya dipantulkan oleh cermin kembali ke mata kita.'
  ),
(
    'k5-ipas-01-03', 'k5-ipas-01', 'choose_correct', 'Benda yang dapat ditembus oleh cahaya dengan mudah disebut...', '["Benda gelap","Benda bening","Benda buram","Benda pantul"]'::jsonb, '"Benda bening"'::jsonb, 1, 10, 'Benda bening (kaca, air jernih) meneruskan semua cahaya.'
  ),
(
    'k5-ipas-01-04', 'k5-ipas-01', 'choose_correct', 'Pelangi terbentuk karena sifat cahaya yang dapat...', '["Dipantulkan","Dibiaskan","Dibiaskan","Diuraikan"]'::jsonb, '"Diuraikan"'::jsonb, 1, 10, 'Cahaya putih matahari diuraikan (dispersi) oleh titik air hujan menjadi warna-warni pelangi.'
  ),
(
    'k5-ipas-01-05', 'k5-ipas-01', 'choose_correct', 'Bunyi dihasilkan oleh benda yang...', '["Berdiam diri","Bergetar","Bergetar","Bercahaya"]'::jsonb, '"Bergetar"'::jsonb, 1, 10, 'Getaran benda menghasilkan gelombang bunyi.'
  ),
(
    'k5-ipas-01-06', 'k5-ipas-01', 'choose_correct', 'Bunyi tidak dapat merambat melalui...', '["Udara","Air","Zat padat","Ruang hampa"]'::jsonb, '"Ruang hampa"'::jsonb, 1, 10, 'Bunyi butuh medium untuk merambat. Di luar angkasa (ruang hampa) tidak ada bunyi.'
  ),
(
    'k5-ipas-01-07', 'k5-ipas-01', 'choose_correct', 'Bagian mata yang berfungsi mengatur banyak sedikitnya cahaya yang masuk adalah...', '["Kornea","Pupil","Lensa","Retina"]'::jsonb, '"Pupil"'::jsonb, 1, 10, 'Pupil (lubang di tengah iris) membesar di tempat gelap dan mengecil di tempat terang.'
  ),
(
    'k5-ipas-01-08', 'k5-ipas-01', 'choose_correct', 'Cahaya merambat lurus dapat dibuktikan dengan peristiwa...', '["Pensil terlihat bengkok di air","Bayangan di cermin","Sorot lampu senter di malam hari","Pelangi"]'::jsonb, '"Sorot lampu senter di malam hari"'::jsonb, 1, 10, 'Sorot lampu senter membentuk garis lurus yang terlihat jelas.'
  ),
(
    'k5-ipas-01-09', 'k5-ipas-01', 'choose_correct', 'Alat pernapasan untuk melihat adalah...', '["Mata","Telinga","Hidung","Kulit"]'::jsonb, '"Mata"'::jsonb, 1, 10, 'Mata adalah indra penglihat.'
  ),
(
    'k5-ipas-01-10', 'k5-ipas-01', 'choose_correct', 'Alat indra untuk mendengar adalah...', '["Mata","Telinga","Hidung","Lidah"]'::jsonb, '"Telinga"'::jsonb, 1, 10, 'Telinga adalah indra pendengar.'
  ),
(
    'k5-ipas-01-11', 'k5-ipas-01', 'choose_correct', 'Peristiwa pensil yang terlihat bengkok saat dimasukkan ke dalam gelas berisi air merupakan bukti bahwa cahaya dapat...', '["Dibiaskan","Dipantulkan","Diuraikan","Merambat lurus"]'::jsonb, '"Dibiaskan"'::jsonb, 2, 10, 'Pembiasan (refraksi) terjadi saat cahaya melewati medium yang berbeda kerapatannya (udara ke air).'
  ),
(
    'k5-ipas-01-12', 'k5-ipas-01', 'choose_correct', 'Urutan masuknya bunyi ke dalam telinga yang benar adalah...', '["Daun telinga - Gendang telinga - Saluran telinga - Saraf","Daun telinga - Saluran telinga - Gendang telinga - Saraf","Gendang telinga - Daun telinga - Saluran telinga - Saraf","Saluran telinga - Daun telinga - Gendang telinga - Saraf"]'::jsonb, '"Daun telinga - Saluran telinga - Gendang telinga - Saraf"'::jsonb, 2, 10, 'Daun telinga menangkap bunyi, disalurkan melalui saluran, menggetarkan gendang telinga, lalu diteruskan ke saraf.'
  ),
(
    'k5-ipas-01-13', 'k5-ipas-01', 'choose_correct', 'Bagian telinga yang berfungsi untuk mengumpulkan gelombang bunyi adalah...', '["Gendang telinga","Daun telinga","Rumah siput","Tulang pendengaran"]'::jsonb, '"Daun telinga"'::jsonb, 2, 10, 'Daun telinga (bagian luar) berfungsi menangkap dan mengumpulkan gelombang bunyi dari lingkungan.'
  ),
(
    'k5-ipas-01-14', 'k5-ipas-01', 'choose_correct', 'Lensa mata berfungsi untuk...', '["Mengatur cahaya masuk","Melindungi mata","Memfokuskan cahaya agar jatuh tepat di retina","Meneruskan rangsang ke otak"]'::jsonb, '"Memfokuskan cahaya agar jatuh tepat di retina"'::jsonb, 2, 10, 'Lensa mata bisa mencembung atau memipih (akomodasi) untuk memfokuskan cahaya.'
  ),
(
    'k5-ipas-01-15', 'k5-ipas-01', 'choose_correct', 'Bayangan yang terbentuk jika benda berada dekat dengan sumber cahaya akan tampak...', '["Lebih kecil","Sama besar","Lebih besar","Tidak ada bayangan"]'::jsonb, '"Lebih besar"'::jsonb, 2, 10, 'Semakin dekat benda dengan sumber cahaya, semakin besar bayangannya.'
  ),
(
    'k5-ipas-01-16', 'k5-ipas-01', 'choose_correct', 'Cermin yang permukaannya melengkung ke dalam (seperti bagian dalam sendok) disebut cermin...', '["Datar","Cekung","Cembung","Prisma"]'::jsonb, '"Cekung"'::jsonb, 2, 10, 'Cermin cekung permukaannya melengkung ke dalam.'
  ),
(
    'k5-ipas-01-17', 'k5-ipas-01', 'choose_correct', 'Gema dan gaung terjadi karena sifat bunyi yang dapat...', '["Dibiaskan","Dipantulkan","Diuraikan","Diserap"]'::jsonb, '"Dipantulkan"'::jsonb, 2, 10, 'Bunyi memantul jika mengenai permukaan keras (dinding, tebing).'
  ),
(
    'k5-ipas-01-18', 'k5-ipas-01', 'choose_correct', 'Penderita miopia (rabun jauh) bayangan benda jatuh di...', '["Tepat di retina","Di depan retina","Di belakang retina","Di kornea"]'::jsonb, '"Di depan retina"'::jsonb, 3, 10, 'Pada miopia, lensa mata terlalu cembung sehingga bayangan benda jauh jatuh di depan retina. Dibantu dengan lensa cekung (-).'
  ),
(
    'k5-ipas-01-19', 'k5-ipas-01', 'choose_correct', 'Apa yang terjadi pada pupil mata kita ketika kita tiba-tiba masuk dari ruangan terang ke ruangan yang sangat gelap?', '["Pupil mengecil untuk mengurangi cahaya masuk","Pupil membesar untuk menangkap lebih banyak cahaya","Pupil menutup sepenuhnya","Pupil tidak berubah"]'::jsonb, '"Pupil membesar untuk menangkap lebih banyak cahaya"'::jsonb, 3, 10, 'Di tempat gelap, pupil melebar (dilatasi) agar cahaya maksimal bisa masuk sehingga kita bisa melihat.'
  ),
(
    'k5-ipas-01-20', 'k5-ipas-01', 'choose_correct', 'Bunyi merambat paling cepat melalui medium...', '["Gas","Udara","Zat cair","Zat padat"]'::jsonb, '"Zat padat"'::jsonb, 3, 10, 'Kecepatan bunyi dipengaruhi kerapatan partikel medium. Zat padat partikelnya paling rapat, jadi merambat paling cepat.'
  ),
(
    'k5-ipas-02-01', 'k5-ipas-02', 'choose_correct', 'Hubungan timbal balik antara makhluk hidup dengan lingkungannya disebut...', '["Habitat","Ekosistem","Komunitas","Populasi"]'::jsonb, '"Ekosistem"'::jsonb, 1, 10, 'Ekosistem adalah sistem interaksi antara makhluk hidup (biotik) dan tak hidup (abiotik).'
  ),
(
    'k5-ipas-02-02', 'k5-ipas-02', 'choose_correct', 'Komponen abiotik dalam ekosistem meliputi...', '["Hewan dan tumbuhan","Air, tanah, dan cahaya matahari","Bakteri dan jamur","Manusia dan hewan"]'::jsonb, '"Air, tanah, dan cahaya matahari"'::jsonb, 1, 10, 'Abiotik berarti tidak hidup/benda mati.'
  ),
(
    'k5-ipas-02-03', 'k5-ipas-02', 'choose_correct', 'Dalam rantai makanan, tumbuhan berperan sebagai...', '["Konsumen I","Konsumen II","Produsen","Pengurai"]'::jsonb, '"Produsen"'::jsonb, 1, 10, 'Tumbuhan dapat membuat makanan sendiri (fotosintesis), sehingga disebut produsen.'
  ),
(
    'k5-ipas-02-04', 'k5-ipas-02', 'choose_correct', 'Hewan pemakan tumbuhan (seperti kambing dan sapi) disebut...', '["Karnivora","Herbivora","Omnivora","Insektivora"]'::jsonb, '"Herbivora"'::jsonb, 1, 10, 'Herbivora = pemakan tumbuhan.'
  ),
(
    'k5-ipas-02-05', 'k5-ipas-02', 'choose_correct', 'Hewan pemakan daging disebut...', '["Karnivora","Herbivora","Omnivora","Insektivora"]'::jsonb, '"Karnivora"'::jsonb, 1, 10, 'Karnivora = pemakan daging.'
  ),
(
    'k5-ipas-02-06', 'k5-ipas-02', 'choose_correct', 'Hubungan erat antara dua makhluk hidup yang saling menguntungkan disebut...', '["Simbiosis parasitisme","Simbiosis komensalisme","Simbiosis mutualisme","Kompetisi"]'::jsonb, '"Simbiosis mutualisme"'::jsonb, 1, 10, 'Mutualisme = saling menguntungkan (contoh: lebah dan bunga).'
  ),
(
    'k5-ipas-02-07', 'k5-ipas-02', 'choose_correct', 'Hubungan nyamuk dan manusia termasuk simbiosis...', '["Mutualisme","Komensalisme","Parasitisme","Amensalisme"]'::jsonb, '"Parasitisme"'::jsonb, 1, 10, 'Parasitisme = satu untung (nyamuk), satu rugi (manusia sakit/gatal).'
  ),
(
    'k5-ipas-02-08', 'k5-ipas-02', 'choose_correct', 'Bakteri dan jamur dalam ekosistem berperan sebagai...', '["Produsen","Konsumen","Pengurai","Predator"]'::jsonb, '"Pengurai"'::jsonb, 1, 10, 'Pengurai (dekomposer) menguraikan sisa makhluk hidup yang mati menjadi zat hara.'
  ),
(
    'k5-ipas-02-09', 'k5-ipas-02', 'choose_correct', 'Padi -> Tikus -> Ular -> Elang. Tikus berperan sebagai...', '["Produsen","Konsumen tingkat 1","Konsumen tingkat 2","Pengurai"]'::jsonb, '"Konsumen tingkat 1"'::jsonb, 1, 10, 'Tikus memakan langsung produsen (padi).'
  ),
(
    'k5-ipas-02-10', 'k5-ipas-02', 'choose_correct', 'Tempat hidup alami suatu makhluk hidup disebut...', '["Populasi","Ekosistem","Habitat","Komunitas"]'::jsonb, '"Habitat"'::jsonb, 1, 10, 'Habitat adalah lingkungan tempat spesies tinggal.'
  ),
(
    'k5-ipas-02-11', 'k5-ipas-02', 'choose_correct', 'Kumpulan beberapa jaring-jaring makanan yang saling berhubungan disebut...', '["Rantai makanan","Jaring-jaring makanan","Piramida makanan","Siklus makanan"]'::jsonb, '"Jaring-jaring makanan"'::jsonb, 2, 10, 'Jaring-jaring makanan adalah gabungan dari berbagai rantai makanan yang saling terkait.'
  ),
(
    'k5-ipas-02-12', 'k5-ipas-02', 'choose_correct', 'Contoh simbiosis komensalisme adalah hubungan antara...', '["Kerbau dan burung jalak","Benalu dan pohon mangga","Anggrek dan pohon inangnya","Kupu-kupu dan bunga"]'::jsonb, '"Anggrek dan pohon inangnya"'::jsonb, 2, 10, 'Komensalisme: Anggrek untung (dapat tempat), pohon inang tidak rugi/untung.'
  ),
(
    'k5-ipas-02-13', 'k5-ipas-02', 'choose_correct', 'Jika populasi katak di sawah menurun drastis karena diburu, akibat langsung yang terjadi adalah...', '["Populasi ular meningkat","Populasi belalang meningkat","Panen padi meningkat","Populasi elang meningkat"]'::jsonb, '"Populasi belalang meningkat"'::jsonb, 2, 10, 'Katak memakan belalang. Jika katak habis, belalang akan berkembang biak pesat.'
  ),
(
    'k5-ipas-02-14', 'k5-ipas-02', 'choose_correct', 'Komponen biotik penyusun ekosistem kebun adalah...', '["Tanah, air, udara","Batu, cacing, tanaman tomat","Tanaman tomat, ulat, burung","Sinar matahari, suhu, kelembaban"]'::jsonb, '"Tanaman tomat, ulat, burung"'::jsonb, 2, 10, 'Biotik = yang hidup (tumbuhan, hewan, mikroba).'
  ),
(
    'k5-ipas-02-15', 'k5-ipas-02', 'choose_correct', 'Apa fungsi pengurai (dekomposer) bagi tumbuhan?', '["Menjadi makanan langsung bagi tumbuhan","Menyediakan zat hara (pupuk alami) di tanah","Membantu penyerbukan","Melindungi dari hama"]'::jsonb, '"Menyediakan zat hara (pupuk alami) di tanah"'::jsonb, 2, 10, 'Pengurai membusukkan bangkai menjadi mineral yang diserap tumbuhan.'
  ),
(
    'k5-ipas-02-16', 'k5-ipas-02', 'choose_correct', 'Perpindahan energi dalam ekosistem terjadi melalui proses...', '["Pernapasan","Fotosintesis","Makan dan dimakan","Pertumbuhan"]'::jsonb, '"Makan dan dimakan"'::jsonb, 2, 10, 'Energi pindah dari produsen -> konsumen I -> konsumen II melalui proses makan-memakan.'
  ),
(
    'k5-ipas-02-17', 'k5-ipas-02', 'choose_correct', 'Ekosistem buatan manusia contohnya adalah...', '["Hutan lindung","Laut","Sawah","Gurun"]'::jsonb, '"Sawah"'::jsonb, 2, 10, 'Sawah dibuat oleh manusia, sedangkan hutan, laut, gurun terbentuk alami.'
  ),
(
    'k5-ipas-02-18', 'k5-ipas-02', 'choose_correct', 'Padi -> Belalang -> Katak -> Ular -> Elang. Energi paling sedikit berada pada kelompok...', '["Padi","Belalang","Katak","Elang"]'::jsonb, '"Elang"'::jsonb, 3, 10, 'Dalam piramida energi, energi semakin berkurang di tingkat trofik yang lebih tinggi karena digunakan untuk bergerak/panas tubuh.'
  ),
(
    'k5-ipas-02-19', 'k5-ipas-02', 'choose_correct', 'Jika di ekosistem laut, fitoplankton mati karena pencemaran. Dampak jangka panjang pada jaring-jaring makanan adalah...', '["Ikan kecil akan tumbuh lebih cepat","Ekosistem laut akan hancur karena produsen hilang","Zooplankton beradaptasi memakan ikan besar","Paus akan memakan rumput laut"]'::jsonb, '"Ekosistem laut akan hancur karena produsen hilang"'::jsonb, 3, 10, 'Fitoplankton adalah produsen utama laut. Jika hilang, seluruh konsumen di atasnya kelaparan.'
  ),
(
    'k5-ipas-02-20', 'k5-ipas-02', 'choose_correct', 'Mengapa dalam piramida makanan, jumlah produsen harus jauh lebih banyak dari jumlah konsumen tingkat akhir (puncak)?', '["Karena produsen berkembang biak lebih lambat","Karena banyak energi terbuang pada tiap perpindahan tingkat makanan","Karena konsumen puncak mudah mati","Karena produsen bentuknya lebih kecil"]'::jsonb, '"Karena banyak energi terbuang pada tiap perpindahan tingkat makanan"'::jsonb, 3, 10, 'Hanya ~10% energi yang diteruskan ke tingkat atasnya. Jadi butuh biomassa produsen sangat besar untuk menopang predator puncak.'
  ),
(
    'k5-ipas-03-01', 'k5-ipas-03', 'choose_correct', 'Magnet mempunyai dua kutub, yaitu...', '["Timur dan Barat","Utara dan Selatan","Positif dan Negatif","Atas dan Bawah"]'::jsonb, '"Utara dan Selatan"'::jsonb, 1, 10, 'Magnet punya kutub Utara (U) dan Selatan (S).'
  ),
(
    'k5-ipas-03-02', 'k5-ipas-03', 'choose_correct', 'Benda yang dapat ditarik oleh magnet terbuat dari bahan...', '["Plastik","Kertas","Besi","Kayu"]'::jsonb, '"Besi"'::jsonb, 1, 10, 'Bahan magnetis contohnya besi, baja, nikel, kobalt.'
  ),
(
    'k5-ipas-03-03', 'k5-ipas-03', 'choose_correct', 'Jika kutub senama (Utara dengan Utara) didekatkan, maka akan...', '["Tarik menarik","Tolak menolak","Menempel","Berdiam saja"]'::jsonb, '"Tolak menolak"'::jsonb, 1, 10, 'Kutub senama tolak menolak.'
  ),
(
    'k5-ipas-03-04', 'k5-ipas-03', 'choose_correct', 'Jika kutub yang berbeda (Utara dengan Selatan) didekatkan, maka akan...', '["Tarik menarik","Tolak menolak","Menjauh","Berdiam saja"]'::jsonb, '"Tarik menarik"'::jsonb, 1, 10, 'Kutub berbeda tarik menarik.'
  ),
(
    'k5-ipas-03-05', 'k5-ipas-03', 'choose_correct', 'Alat penunjuk arah yang menggunakan magnet adalah...', '["Termometer","Kompas","Barometer","Spidometer"]'::jsonb, '"Kompas"'::jsonb, 1, 10, 'Jarum kompas adalah magnet yang menunjuk utara-selatan bumi.'
  ),
(
    'k5-ipas-03-06', 'k5-ipas-03', 'choose_correct', 'Energi listrik di rumah kita sehari-hari sebagian besar berasal dari...', '["Baterai","Aki","Pembangkit Listrik (PLN)","Dinamo sepeda"]'::jsonb, '"Pembangkit Listrik (PLN)"'::jsonb, 1, 10, 'Listrik rumah tangga dipasok PLN dari pembangkit listrik.'
  ),
(
    'k5-ipas-03-07', 'k5-ipas-03', 'choose_correct', 'Bahan yang mudah menghantarkan arus listrik disebut...', '["Isolator","Konduktor","Radiator","Generator"]'::jsonb, '"Konduktor"'::jsonb, 1, 10, 'Konduktor (tembaga, besi) baik menghantarkan listrik.'
  ),
(
    'k5-ipas-03-08', 'k5-ipas-03', 'choose_correct', 'Bahan pelapis kabel listrik terbuat dari plastik/karet karena bahan tersebut bersifat...', '["Konduktor","Isolator","Magnetis","Elastis"]'::jsonb, '"Isolator"'::jsonb, 1, 10, 'Isolator tidak menghantarkan listrik, sehingga mencegah kesetrum.'
  ),
(
    'k5-ipas-03-09', 'k5-ipas-03', 'choose_correct', 'Alat elektronik yang mengubah energi listrik menjadi energi cahaya adalah...', '["Setrika","Kipas angin","Lampu","Radio"]'::jsonb, '"Lampu"'::jsonb, 1, 10, 'Lampu = listrik menjadi cahaya.'
  ),
(
    'k5-ipas-03-10', 'k5-ipas-03', 'choose_correct', 'Gaya tarik magnet paling kuat berada di bagian...', '["Tengah magnet","Kutub-kutubnya","Pinggirnya","Seluruh bagian sama"]'::jsonb, '"Kutub-kutubnya"'::jsonb, 1, 10, 'Kekuatan magnet terbesar ada di kutub ujung-ujungnya.'
  ),
(
    'k5-ipas-03-11', 'k5-ipas-03', 'choose_correct', 'Setrika listrik adalah contoh alat yang mengubah energi listrik menjadi energi...', '["Cahaya","Gerak","Bunyi","Panas"]'::jsonb, '"Panas"'::jsonb, 2, 10, 'Setrika = listrik jadi panas (kalor).'
  ),
(
    'k5-ipas-03-12', 'k5-ipas-03', 'choose_correct', 'Rangkaian listrik di rumah kita biasanya dipasang secara...', '["Seri","Paralel","Campuran","Tunggal"]'::jsonb, '"Paralel"'::jsonb, 2, 10, 'Paralel agar jika satu lampu mati, lampu lain tetap menyala.'
  ),
(
    'k5-ipas-03-13', 'k5-ipas-03', 'choose_correct', 'Ciri-ciri rangkaian seri adalah...', '["Bercabang dan hemat kabel","Tidak bercabang dan jika satu lampu mati, semua mati","Bercabang dan nyala terang","Tidak bercabang dan lampu lain tetap menyala jika satu putus"]'::jsonb, '"Tidak bercabang dan jika satu lampu mati, semua mati"'::jsonb, 2, 10, 'Seri berderet satu jalur. Putus 1, putus semua.'
  ),
(
    'k5-ipas-03-14', 'k5-ipas-03', 'choose_correct', 'Salah satu cara membuat magnet dengan arus listrik (elektromagnet) adalah...', '["Menggosok besi dengan magnet satu arah","Mendekatkan besi dengan magnet kuat","Melilitkan paku dengan kabel yang dihubungkan ke baterai","Membakar besi"]'::jsonb, '"Melilitkan paku dengan kabel yang dihubungkan ke baterai"'::jsonb, 2, 10, 'Elektromagnet: paku besi + lilitan kawat tembaga + arus listrik (baterai).'
  ),
(
    'k5-ipas-03-15', 'k5-ipas-03', 'choose_correct', 'Sifat kemagnetan sebuah benda dapat hilang jika...', '["Disimpan lama","Diwarnai","Dipukul-pukul keras atau dibakar","Didekatkan dengan besi"]'::jsonb, '"Dipukul-pukul keras atau dibakar"'::jsonb, 2, 10, 'Pukulan keras / panas tinggi (dibakar) mengacak susunan magnet elementer.'
  ),
(
    'k5-ipas-03-16', 'k5-ipas-03', 'choose_correct', 'Komponen listrik yang berfungsi untuk memutus dan menyambung arus listrik adalah...', '["Kabel","Baterai","Lampu","Sakelar"]'::jsonb, '"Sakelar"'::jsonb, 2, 10, 'Sakelar (switch) berfungsi menyalakan/mematikan alat.'
  ),
(
    'k5-ipas-03-17', 'k5-ipas-03', 'choose_correct', 'Baterai memiliki dua kutub, yaitu kutub positif (+) dan kutub...', '["Utara","Selatan","Negatif (-)","Nol"]'::jsonb, '"Negatif (-)"'::jsonb, 2, 10, 'Baterai punya kutub positif dan negatif.'
  ),
(
    'k5-ipas-03-18', 'k5-ipas-03', 'choose_correct', 'Apa keuntungan menggunakan rangkaian paralel dibandingkan rangkaian seri untuk lampu di rumah?', '["Lebih hemat kabel dan baterai","Nyala lampu lebih terang dan saling bebas (satu putus yang lain nyala)","Arus listrik yang dibutuhkan lebih kecil","Proses pembuatannya lebih mudah dan cepat"]'::jsonb, '"Nyala lampu lebih terang dan saling bebas (satu putus yang lain nyala)"'::jsonb, 3, 10, 'Rangkaian paralel tegangan di tiap cabang sama (terang sama) & arus bebas lewat jalur lain.'
  ),
(
    'k5-ipas-03-19', 'k5-ipas-03', 'choose_correct', 'Bumi kita adalah magnet raksasa. Kutub Utara magnet Bumi sebenarnya terletak di dekat...', '["Kutub Utara geografis Bumi","Kutub Selatan geografis Bumi","Khatulistiwa","Inti Bumi bagian tengah"]'::jsonb, '"Kutub Selatan geografis Bumi"'::jsonb, 3, 10, 'Jarum utara kompas menunjuk ke Utara karena tertarik Kutub Selatan magnet Bumi (berbeda kutub tarik menarik).'
  ),
(
    'k5-ipas-03-20', 'k5-ipas-03', 'choose_correct', 'Dalam pembuatan elektromagnet, bagaimana cara memperbesar gaya tarik magnetnya?', '["Mengurangi jumlah lilitan kawat","Mengganti paku besi dengan paku baja","Memperbanyak jumlah lilitan kawat dan menambah jumlah baterai","Menggunakan kabel berbahan isolator tebal"]'::jsonb, '"Memperbanyak jumlah lilitan kawat dan menambah jumlah baterai"'::jsonb, 3, 10, 'Kekuatan elektromagnet bergantung pada jumlah lilitan kawat dan kuat arus (banyak baterai).'
  ),
(
    'k5-ipas-04-01', 'k5-ipas-04', 'choose_correct', 'Bentuk bumi sebenarnya adalah...', '["Bulat pipih seperti koin","Bulat pampat di kutub (spheroid)","Kotak","Datar"]'::jsonb, '"Bulat pampat di kutub (spheroid)"'::jsonb, 1, 10, 'Bumi bulat tapi agak pipih/pampat di kutub utara dan selatan karena rotasi.'
  ),
(
    'k5-ipas-04-02', 'k5-ipas-04', 'choose_correct', 'Bagian daratan bumi yang sangat luas disebut...', '["Pulau","Semenanjung","Benua","Samudra"]'::jsonb, '"Benua"'::jsonb, 1, 10, 'Benua adalah daratan sangat luas (Asia, Eropa, Afrika, dll).'
  ),
(
    'k5-ipas-04-03', 'k5-ipas-04', 'choose_correct', 'Perairan asin yang sangat luas memisahkan benua disebut...', '["Sungai","Danau","Samudra","Selat"]'::jsonb, '"Samudra"'::jsonb, 1, 10, 'Samudra adalah lautan yang amat luas.'
  ),
(
    'k5-ipas-04-04', 'k5-ipas-04', 'choose_correct', 'Indonesia terletak di antara dua benua, yaitu...', '["Asia dan Eropa","Asia dan Afrika","Asia dan Australia","Australia dan Amerika"]'::jsonb, '"Asia dan Australia"'::jsonb, 1, 10, 'Letak geografis Indonesia: Benua Asia dan Benua Australia.'
  ),
(
    'k5-ipas-04-05', 'k5-ipas-04', 'choose_correct', 'Pegunungan tertinggi di dunia berada di benua Asia, yaitu...', '["Pegunungan Andes","Pegunungan Himalaya","Pegunungan Alpen","Pegunungan Rocky"]'::jsonb, '"Pegunungan Himalaya"'::jsonb, 1, 10, 'Himalaya (dengan puncak Mt. Everest) ada di Asia.'
  ),
(
    'k5-ipas-04-06', 'k5-ipas-04', 'choose_correct', 'Gempa bumi yang terjadi karena pergeseran kerak/lempeng bumi disebut gempa...', '["Vulkanik","Tektonik","Runtuhan","Tsunami"]'::jsonb, '"Tektonik"'::jsonb, 1, 10, 'Tektonik = gesekan/tumbukan lempeng.'
  ),
(
    'k5-ipas-04-07', 'k5-ipas-04', 'choose_correct', 'Bencana alam bergeraknya lumpur, batu, atau tanah dari tempat tinggi ke bawah disebut...', '["Banjir","Tanah longsor","Gempa","Tsunami"]'::jsonb, '"Tanah longsor"'::jsonb, 1, 10, 'Longsor terjadi di lereng yang curam.'
  ),
(
    'k5-ipas-04-08', 'k5-ipas-04', 'choose_correct', 'Lapisan udara yang menyelubungi bumi disebut...', '["Litosfer","Hidrosfer","Atmosfer","Biosfer"]'::jsonb, '"Atmosfer"'::jsonb, 1, 10, 'Atmosfer = lapisan gas/udara.'
  ),
(
    'k5-ipas-04-09', 'k5-ipas-04', 'choose_correct', 'Gerakan bumi berputar pada porosnya disebut...', '["Revolusi","Rotasi","Orbit","Evolusi"]'::jsonb, '"Rotasi"'::jsonb, 1, 10, 'Rotasi bumi menyebabkan siang-malam.'
  ),
(
    'k5-ipas-04-10', 'k5-ipas-04', 'choose_correct', 'Matahari terbit di sebelah...', '["Barat","Timur","Utara","Selatan"]'::jsonb, '"Timur"'::jsonb, 1, 10, 'Karena bumi berotasi dari barat ke timur.'
  ),
(
    'k5-ipas-04-11', 'k5-ipas-04', 'choose_correct', 'Rotasi bumi (bumi berputar pada porosnya) menyebabkan terjadinya peristiwa...', '["Pergantian musim","Pergantian tahun","Pergantian siang dan malam","Gerhana matahari"]'::jsonb, '"Pergantian siang dan malam"'::jsonb, 2, 10, 'Bagian bumi yang menghadap matahari siang, yang membelakangi malam.'
  ),
(
    'k5-ipas-04-12', 'k5-ipas-04', 'choose_correct', 'Gerakan bumi mengelilingi matahari disebut...', '["Rotasi","Revolusi","Gravitasi","Orbit"]'::jsonb, '"Revolusi"'::jsonb, 2, 10, 'Revolusi bumi butuh 1 tahun (365 1/4 hari).'
  ),
(
    'k5-ipas-04-13', 'k5-ipas-04', 'choose_correct', 'Benua terbesar di permukaan bumi adalah...', '["Afrika","Amerika","Eropa","Asia"]'::jsonb, '"Asia"'::jsonb, 2, 10, 'Benua Asia adalah yang terluas.'
  ),
(
    'k5-ipas-04-14', 'k5-ipas-04', 'choose_correct', 'Palung terdalam di dunia yang berada di Samudra Pasifik adalah...', '["Palung Sunda","Palung Mariana","Palung Jawa","Palung Tonga"]'::jsonb, '"Palung Mariana"'::jsonb, 2, 10, 'Palung Mariana kedalamannya >10.000 meter.'
  ),
(
    'k5-ipas-04-15', 'k5-ipas-04', 'choose_correct', 'Tsunami biasanya terjadi jika...', '["Hujan deras terus menerus","Angin puting beliung di laut","Gempa bumi berpusat di dasar laut yang kuat","Gerhana bulan total"]'::jsonb, '"Gempa bumi berpusat di dasar laut yang kuat"'::jsonb, 2, 10, 'Patahan lempeng di dasar laut memindahkan volume air laut yang besar.'
  ),
(
    'k5-ipas-04-16', 'k5-ipas-04', 'choose_correct', 'Lapisan bumi paling luar tempat kita berpijak disebut...', '["Kerak bumi","Mantel bumi","Inti luar bumi","Inti dalam bumi"]'::jsonb, '"Kerak bumi"'::jsonb, 2, 10, 'Kerak bumi (crust) adalah bagian terluar yang padat.'
  ),
(
    'k5-ipas-04-17', 'k5-ipas-04', 'choose_correct', 'Kumpulan uap air di langit yang mengalami kondensasi membentuk...', '["Angin","Pelangi","Awan","Petir"]'::jsonb, '"Awan"'::jsonb, 2, 10, 'Awan adalah tetes air / kristal es melayang hasil kondensasi.'
  ),
(
    'k5-ipas-04-18', 'k5-ipas-04', 'choose_correct', 'Mengapa di Indonesia tidak ada musim salju seperti di Eropa?', '["Karena Indonesia dikelilingi laut","Karena Indonesia terletak di daerah khatulistiwa (iklim tropis)","Karena matahari bersinar lebih redup","Karena tanah di Indonesia hangat"]'::jsonb, '"Karena Indonesia terletak di daerah khatulistiwa (iklim tropis)"'::jsonb, 3, 10, 'Garis khatulistiwa menerima sinar matahari tegak lurus sepanjang tahun, bersuhu hangat.'
  ),
(
    'k5-ipas-04-19', 'k5-ipas-04', 'choose_correct', 'Siklus air di bumi terjadi secara terus menerus. Proses perubahan air laut menjadi uap air karena panas matahari disebut...', '["Kondensasi","Evaporasi","Presipitasi","Infiltrasi"]'::jsonb, '"Evaporasi"'::jsonb, 3, 10, 'Evaporasi = penguapan air permukaan (laut, sungai).'
  ),
(
    'k5-ipas-04-20', 'k5-ipas-04', 'choose_correct', 'Revolusi bumi (bumi mengelilingi matahari) dengan sumbu yang miring 23,5 derajat mengakibatkan terjadinya...', '["Siang dan malam","Pasang surut air laut","Gerak semu harian matahari","Perubahan empat musim di bumi bagian utara dan selatan"]'::jsonb, '"Perubahan empat musim di bumi bagian utara dan selatan"'::jsonb, 3, 10, 'Kemiringan sumbu dan revolusi menyebabkan belahan bumi utara/selatan bergantian condong ke arah matahari (panas) atau menjauh (dingin).'
  ),
(
    'k5-ipas-05-01', 'k5-ipas-05', 'choose_correct', 'Alat pernapasan manusia adalah...', '["Insang","Paru-paru","Trakea","Kulit"]'::jsonb, '"Paru-paru"'::jsonb, 1, 10, 'Manusia bernapas dengan paru-paru.'
  ),
(
    'k5-ipas-05-02', 'k5-ipas-05', 'choose_correct', 'Gas yang kita hirup saat bernapas adalah...', '["Karbon dioksida","Oksigen","Nitrogen","Hidrogen"]'::jsonb, '"Oksigen"'::jsonb, 1, 10, 'Tubuh butuh O2 untuk pembakaran/energi.'
  ),
(
    'k5-ipas-05-03', 'k5-ipas-05', 'choose_correct', 'Gas yang kita hembuskan (keluarkan) saat bernapas adalah...', '["Oksigen","Karbon dioksida","Helium","Ozon"]'::jsonb, '"Karbon dioksida"'::jsonb, 1, 10, 'CO2 adalah gas sisa pernapasan.'
  ),
(
    'k5-ipas-05-04', 'k5-ipas-05', 'choose_correct', 'Proses mencerna makanan dimulai dari rongga...', '["Hidung","Kerongkongan","Mulut","Lambung"]'::jsonb, '"Mulut"'::jsonb, 1, 10, 'Di mulut makanan dikunyah gigi.'
  ),
(
    'k5-ipas-05-05', 'k5-ipas-05', 'choose_correct', 'Gigi yang berfungsi untuk mengoyak/merobek makanan (seperti daging) adalah...', '["Gigi seri","Gigi taring","Gigi geraham","Gigi susu"]'::jsonb, '"Gigi taring"'::jsonb, 1, 10, 'Taring bentuknya runcing untuk mengoyak.'
  ),
(
    'k5-ipas-05-06', 'k5-ipas-05', 'choose_correct', 'Perubahan dari masa anak-anak menuju dewasa dengan ditandai perubahan fisik disebut masa...', '["Balita","Remaja (Pubertas)","Lansia","Bayi"]'::jsonb, '"Remaja (Pubertas)"'::jsonb, 1, 10, 'Pubertas adalah masa transisi pematangan organ reproduksi.'
  ),
(
    'k5-ipas-05-07', 'k5-ipas-05', 'choose_correct', 'Makanan pokok orang Indonesia sebagian besar mengandung zat...', '["Protein","Karbohidrat","Lemak","Vitamin"]'::jsonb, '"Karbohidrat"'::jsonb, 1, 10, 'Nasi (beras), jagung, sagu kaya karbohidrat.'
  ),
(
    'k5-ipas-05-08', 'k5-ipas-05', 'choose_correct', 'Zat gizi pembangun tubuh dan pengganti sel yang rusak banyak terdapat pada...', '["Nasi","Gula","Ikan, telur, tempe (Protein)","Buah-buahan"]'::jsonb, '"Ikan, telur, tempe (Protein)"'::jsonb, 1, 10, 'Protein berfungsi sbg zat pembangun.'
  ),
(
    'k5-ipas-05-09', 'k5-ipas-05', 'choose_correct', 'Tempat bertemunya tulang satu dengan tulang lainnya yang membuat tubuh bisa ditekuk disebut...', '["Otot","Sendi","Darah","Daging"]'::jsonb, '"Sendi"'::jsonb, 1, 10, 'Sendi (joint) menghubungkan tulang.'
  ),
(
    'k5-ipas-05-10', 'k5-ipas-05', 'choose_correct', 'Alat gerak aktif pada tubuh manusia adalah...', '["Tulang","Sendi","Otot","Rangka"]'::jsonb, '"Otot"'::jsonb, 1, 10, 'Otot bisa berkontraksi (bergerak), tulang adalah alat gerak pasif (digerakkan otot).'
  ),
(
    'k5-ipas-05-11', 'k5-ipas-05', 'choose_correct', 'Fungsi bulu-bulu halus dan lendir di dalam rongga hidung adalah...', '["Menghangatkan tubuh","Menyaring kotoran dan debu yang masuk bersama udara","Mengeluarkan karbon dioksida","Mencium bau busuk"]'::jsonb, '"Menyaring kotoran dan debu yang masuk bersama udara"'::jsonb, 2, 10, 'Udara disaring, dihangatkan, dan dilembapkan di hidung.'
  ),
(
    'k5-ipas-05-12', 'k5-ipas-05', 'choose_correct', 'Saluran yang menghubungkan rongga mulut dengan lambung disebut...', '["Tenggorokan","Kerongkongan (Esofagus)","Usus halus","Usus besar"]'::jsonb, '"Kerongkongan (Esofagus)"'::jsonb, 2, 10, 'Kerongkongan untuk pencernaan, tenggorokan (trakea) untuk pernapasan.'
  ),
(
    'k5-ipas-05-13', 'k5-ipas-05', 'choose_correct', 'Proses penyerapan sari-sari makanan terjadi di organ...', '["Lambung","Usus buntu","Usus halus","Usus besar"]'::jsonb, '"Usus halus"'::jsonb, 2, 10, 'Vili/jonjot usus halus menyerap nutrisi ke darah.'
  ),
(
    'k5-ipas-05-14', 'k5-ipas-05', 'choose_correct', 'Fungsi usus besar dalam pencernaan manusia adalah...', '["Menghancurkan makanan","Menyerap sari makanan","Menyerap air dan pembusukan sisa makanan","Menghasilkan empedu"]'::jsonb, '"Menyerap air dan pembusukan sisa makanan"'::jsonb, 2, 10, 'Sisa ampas diserap airnya lalu dibusukkan bakteri coli jadi feses.'
  ),
(
    'k5-ipas-05-15', 'k5-ipas-05', 'choose_correct', 'Salah satu ciri pubertas pada anak laki-laki adalah...', '["Pinggul melebar","Suara menjadi lebih membesar/berat","Tumbuh payudara","Suara menjadi melengking"]'::jsonb, '"Suara menjadi lebih membesar/berat"'::jsonb, 2, 10, 'Jakun membesar membuat pita suara menebal (suara berat).'
  ),
(
    'k5-ipas-05-16', 'k5-ipas-05', 'choose_correct', 'Salah satu ciri pubertas pada anak perempuan adalah...', '["Tumbuh jakun","Dada menjadi bidang","Mengalami menstruasi","Tumbuh kumis lebat"]'::jsonb, '"Mengalami menstruasi"'::jsonb, 2, 10, 'Menstruasi adalah tanda berfungsinya organ reproduksi perempuan.'
  ),
(
    'k5-ipas-05-17', 'k5-ipas-05', 'choose_correct', 'Sendi yang memungkinkan gerak ke segala arah (seperti antara gelang bahu dan lengan atas) disebut...', '["Sendi engsel","Sendi peluru","Sendi putar","Sendi pelana"]'::jsonb, '"Sendi peluru"'::jsonb, 2, 10, 'Sendi peluru bebas bergerak ke semua arah.'
  ),
(
    'k5-ipas-05-18', 'k5-ipas-05', 'choose_correct', 'Gerakan meremas-remas dan mendorong makanan yang dilakukan oleh dinding kerongkongan menuju lambung disebut gerak...', '["Refleks","Mekanik","Peristaltik","Gravitasi"]'::jsonb, '"Peristaltik"'::jsonb, 3, 10, 'Otot kerongkongan berkontraksi bergantian (peristaltik) mendorong bolus makanan.'
  ),
(
    'k5-ipas-05-19', 'k5-ipas-05', 'choose_correct', 'Enzim yang dihasilkan oleh air liur (ptialin) di dalam mulut berfungsi untuk mengubah...', '["Protein menjadi asam amino","Lemak menjadi asam lemak","Zat tepung (karbohidrat) menjadi zat gula","Vitamin menjadi mineral"]'::jsonb, '"Zat tepung (karbohidrat) menjadi zat gula"'::jsonb, 3, 10, 'Nasi dikunyah lama terasa manis karena enzim ptialin (amilase) memecah amilum jadi maltosa.'
  ),
(
    'k5-ipas-05-20', 'k5-ipas-05', 'choose_correct', 'Pada sistem pernapasan, pertukaran gas oksigen (O2) dan karbon dioksida (CO2) terjadi di bagian paru-paru yang berbentuk gelembung-gelembung halus, yaitu...', '["Bronkus","Trakea","Alveolus","Bronkiolus"]'::jsonb, '"Alveolus"'::jsonb, 3, 10, 'Alveolus berdinding tipis dan dikelilingi kapiler darah, tempat pertukaran gas.'
  ),
(
    'k5-ipas-06-01', 'k5-ipas-06', 'choose_correct', 'Negara Indonesia mendapat julukan negara kepulauan (Archipelago) karena...', '["Penduduknya banyak","Terdiri dari belasan ribu pulau","Kaya akan tambang","Punya banyak gunung api"]'::jsonb, '"Terdiri dari belasan ribu pulau"'::jsonb, 1, 10, 'Indonesia terdiri dari >17.000 pulau.'
  ),
(
    'k5-ipas-06-02', 'k5-ipas-06', 'choose_correct', 'Sebagian besar wilayah Indonesia berupa perairan (laut), sehingga dijuluki negara...', '["Agraris","Maritim","Industri","Benua"]'::jsonb, '"Maritim"'::jsonb, 1, 10, 'Maritim = negara laut.'
  ),
(
    'k5-ipas-06-03', 'k5-ipas-06', 'choose_correct', 'Mata pencaharian sebagian besar penduduk Indonesia adalah bertani, sehingga dijuluki negara...', '["Maritim","Nusantara","Agraris","Kapitalis"]'::jsonb, '"Agraris"'::jsonb, 1, 10, 'Agraris = berbasis pertanian.'
  ),
(
    'k5-ipas-06-04', 'k5-ipas-06', 'choose_correct', 'Pulau terbesar di Indonesia bagian barat yang bentuknya memanjang dari barat laut ke tenggara adalah...', '["Jawa","Sumatra","Kalimantan","Sulawesi"]'::jsonb, '"Sumatra"'::jsonb, 1, 10, 'Sumatra.'
  ),
(
    'k5-ipas-06-05', 'k5-ipas-06', 'choose_correct', 'Gunung tertinggi di Indonesia yang diselimuti salju abadi puncaknya berada di pulau Papua. Gunung tersebut adalah...', '["Gunung Merapi","Gunung Kerinci","Puncak Jaya (Jayawijaya)","Gunung Semeru"]'::jsonb, '"Puncak Jaya (Jayawijaya)"'::jsonb, 1, 10, 'Puncak Cartenz (Jayawijaya).'
  ),
(
    'k5-ipas-06-06', 'k5-ipas-06', 'choose_correct', 'Hutan di Indonesia yang kaya akan flora dan fauna disebut hutan...', '["Hutan cemara","Hutan hujan tropis","Hutan gugur","Sabana"]'::jsonb, '"Hutan hujan tropis"'::jsonb, 1, 10, 'Iklim tropis membuat hutan hujan tumbuh subur.'
  ),
(
    'k5-ipas-06-07', 'k5-ipas-06', 'choose_correct', 'Candi Buddha terbesar di Indonesia bahkan di dunia, yang terletak di Jawa Tengah adalah...', '["Candi Prambanan","Candi Borobudur","Candi Mendut","Candi Muara Takus"]'::jsonb, '"Candi Borobudur"'::jsonb, 1, 10, 'Borobudur (Buddha), Prambanan (Hindu).'
  ),
(
    'k5-ipas-06-08', 'k5-ipas-06', 'choose_correct', 'Tari Saman yang menonjolkan kekompakan gerakan tangan dan tepukan dada berasal dari daerah...', '["Aceh","Bali","Jawa Barat","Papua"]'::jsonb, '"Aceh"'::jsonb, 1, 10, 'Saman dari Gayo, Aceh.'
  ),
(
    'k5-ipas-06-09', 'k5-ipas-06', 'choose_correct', 'Alat musik tradisional Sasando yang dimainkan dengan cara dipetik berasal dari daerah...', '["Jawa Tengah","Sumatra Utara","Nusa Tenggara Timur (NTT)","Maluku"]'::jsonb, '"Nusa Tenggara Timur (NTT)"'::jsonb, 1, 10, 'Sasando dari Rote, NTT.'
  ),
(
    'k5-ipas-06-10', 'k5-ipas-06', 'choose_correct', 'Semboyan bangsa Indonesia yang berarti "Berbeda-beda tetapi tetap satu jua" adalah...', '["Tut Wuri Handayani","Bhinneka Tunggal Ika","Pancasila","Gotong Royong"]'::jsonb, '"Bhinneka Tunggal Ika"'::jsonb, 1, 10, 'Tertulis di pita burung Garuda.'
  ),
(
    'k5-ipas-06-11', 'k5-ipas-06', 'choose_correct', 'Garis lintang 0 derajat yang membagi bumi menjadi bagian utara dan selatan, serta melewati wilayah Indonesia (seperti kota Pontianak) disebut garis...', '["Bujur","Khatulistiwa (Ekuator)","Balik utara","Batas tanggal"]'::jsonb, '"Khatulistiwa (Ekuator)"'::jsonb, 2, 10, 'Ekuator / Khatulistiwa membelah bumi tengah.'
  ),
(
    'k5-ipas-06-12', 'k5-ipas-06', 'choose_correct', 'Fauna endemik (asli) pulau Sulawesi yang bentuknya mirip babi bercula/bertaring melengkung ke atas adalah...', '["Komodo","Anoa","Babirusa","Orangutan"]'::jsonb, '"Babirusa"'::jsonb, 2, 10, 'Babirusa dan Anoa adalah maskot Sulawesi.'
  ),
(
    'k5-ipas-06-13', 'k5-ipas-06', 'choose_correct', 'Tumbuhan parasit raksasa dengan bunga merah bau busuk yang banyak ditemukan di Sumatra (Bengkulu) adalah...', '["Anggrek Hitam","Kantong Semar","Rafflesia arnoldii","Bunga Teratai"]'::jsonb, '"Rafflesia arnoldii"'::jsonb, 2, 10, 'Bunga padma raksasa (Rafflesia arnoldii).'
  ),
(
    'k5-ipas-06-14', 'k5-ipas-06', 'choose_correct', 'Batas wilayah Indonesia di bagian timur berbatasan langsung di darat dengan negara...', '["Malaysia","Timor Leste","Papua Nugini","Filipina"]'::jsonb, '"Papua Nugini"'::jsonb, 2, 10, 'Timur = PNG (Pulau Papua terbelah dua).'
  ),
(
    'k5-ipas-06-15', 'k5-ipas-06', 'choose_correct', 'Karena letaknya di antara Benua Asia dan Australia, serta Samudra Hindia dan Pasifik, Indonesia memiliki letak...', '["Geologis strategis","Geografis strategis (posisi silang)","Astronomis menguntungkan","Ekonomis"]'::jsonb, '"Geografis strategis (posisi silang)"'::jsonb, 2, 10, 'Posisi silang dunia penting untuk jalur perdagangan.'
  ),
(
    'k5-ipas-06-16', 'k5-ipas-06', 'choose_correct', 'Indonesia dibagi menjadi 3 daerah waktu. Provinsi Bali masuk dalam wilayah waktu...', '["WIB","WITA","WIT","GMT"]'::jsonb, '"WITA"'::jsonb, 2, 10, 'Waktu Indonesia Tengah (WITA).'
  ),
(
    'k5-ipas-06-17', 'k5-ipas-06', 'choose_correct', 'Tambang emas dan tembaga terbesar di Indonesia (dikelola PT Freeport) terletak di provinsi...', '["Kalimantan Timur","Riau","Papua Tengah (Mimika)","Sulawesi Selatan"]'::jsonb, '"Papua Tengah (Mimika)"'::jsonb, 2, 10, 'Tambang Grasberg di Papua.'
  ),
(
    'k5-ipas-06-18', 'k5-ipas-06', 'choose_correct', 'Wilayah Indonesia dilalui oleh jalur gunung berapi aktif dunia yang melingkari Samudra Pasifik. Jalur ini dikenal dengan sebutan...', '["Sirkom Mediterania","Pegunungan Lipatan","Ring of Fire (Cincin Api Pasifik)","Sesar San Andreas"]'::jsonb, '"Ring of Fire (Cincin Api Pasifik)"'::jsonb, 3, 10, 'Cincin Api (Ring of Fire) menyebabkan Indonesia rawan gempa dan kaya gunung api.'
  ),
(
    'k5-ipas-06-19', 'k5-ipas-06', 'choose_correct', 'Seorang ilmuwan Inggris membuat garis khayal yang memisahkan fauna tipe Asiatis (barat) dengan fauna tipe Peralihan (tengah). Garis yang membentang antara Kalimantan-Sulawesi dan Bali-Lombok ini disebut...', '["Garis Weber","Garis Wallace","Garis Khatulistiwa","Garis Lintang"]'::jsonb, '"Garis Wallace"'::jsonb, 3, 10, 'Wallace (Barat-Tengah). Weber (Tengah-Timur).'
  ),
(
    'k5-ipas-06-20', 'k5-ipas-06', 'choose_correct', 'Suku Baduy Dalam merupakan suku asli yang sangat menjaga kelestarian alam dan menolak teknologi modern (listrik, kendaraan). Suku ini mendiami wilayah pegunungan Kendeng di provinsi...', '["Jawa Barat","Banten","Jawa Tengah","DKI Jakarta"]'::jsonb, '"Banten"'::jsonb, 3, 10, 'Suku Baduy (Urang Kanekes) ada di Lebak, Banten.'
  ),
(
    'k5-ipas-07-01', 'k5-ipas-07', 'choose_correct', 'Orang yang memimpin sebuah provinsi disebut...', '["Bupati","Walikota","Gubernur","Camat"]'::jsonb, '"Gubernur"'::jsonb, 1, 10, 'Gubernur pemimpin tingkat Provinsi.'
  ),
(
    'k5-ipas-07-02', 'k5-ipas-07', 'choose_correct', 'Kabupaten dipimpin oleh seorang...', '["Bupati","Walikota","Gubernur","Kepala Desa"]'::jsonb, '"Bupati"'::jsonb, 1, 10, 'Bupati memimpin Kabupaten (Daerah Tingkat II).'
  ),
(
    'k5-ipas-07-03', 'k5-ipas-07', 'choose_correct', 'Kota dipimpin oleh seorang...', '["Bupati","Walikota","Gubernur","Camat"]'::jsonb, '"Walikota"'::jsonb, 1, 10, 'Walikota setara dengan Bupati, memimpin wilayah Kota.'
  ),
(
    'k5-ipas-07-04', 'k5-ipas-07', 'choose_correct', 'Setiap daerah di Indonesia punya ciri khas makanan, pakaian, dan tarian. Sikap kita terhadap perbedaan itu harus...', '["Mengejek","Menghormati dan melestarikan","Mengabaikan","Membenci"]'::jsonb, '"Menghormati dan melestarikan"'::jsonb, 1, 10, 'Toleransi dan melestarikan budaya bangsa.'
  ),
(
    'k5-ipas-07-05', 'k5-ipas-07', 'choose_correct', 'Gudeg adalah makanan khas kebanggaan daerah...', '["Jakarta","DI Yogyakarta","Bandung","Surabaya"]'::jsonb, '"DI Yogyakarta"'::jsonb, 1, 10, 'Gudeg terbuat dari nangka muda khas Jogja.'
  ),
(
    'k5-ipas-07-06', 'k5-ipas-07', 'choose_correct', 'Rendang yang terbuat dari daging sapi dimasak lama dengan santan berasal dari...', '["Sumatra Barat (Minangkabau)","Sumatra Utara (Batak)","Kalimantan Barat","Sulawesi Selatan"]'::jsonb, '"Sumatra Barat (Minangkabau)"'::jsonb, 1, 10, 'Rendang makanan khas Padang/Minang.'
  ),
(
    'k5-ipas-07-07', 'k5-ipas-07', 'choose_correct', 'Rumah adat Tongkonan yang atapnya melengkung menyerupai perahu merupakan kebanggaan daerah...', '["Toraja (Sulawesi Selatan)","Minahasa (Sulawesi Utara)","Bali","Dayak (Kalimantan)"]'::jsonb, '"Toraja (Sulawesi Selatan)"'::jsonb, 1, 10, 'Tongkonan adalah rumah adat Tana Toraja.'
  ),
(
    'k5-ipas-07-08', 'k5-ipas-07', 'choose_correct', 'Pakaian tradisional dari kain yang ditenun atau dicap dengan lilin malam disebut...', '["Ulos","Songket","Batik","Kebaya"]'::jsonb, '"Batik"'::jsonb, 1, 10, 'Batik dibuat menggunakan canting dan malam.'
  ),
(
    'k5-ipas-07-09', 'k5-ipas-07', 'choose_correct', 'Kain Ulos adalah kain kebanggaan masyarakat daerah...', '["Jawa Tengah","Sumatra Barat","Sumatra Utara (Batak)","Kalimantan"]'::jsonb, '"Sumatra Utara (Batak)"'::jsonb, 1, 10, 'Ulos ditenun masyarakat Batak.'
  ),
(
    'k5-ipas-07-10', 'k5-ipas-07', 'choose_correct', 'Senjata tradisional masyarakat Jawa (seperti di Jawa Tengah/Keraton) berupa pisau melengkung yang unik disebut...', '["Mandau","Celurit","Keris","Rencong"]'::jsonb, '"Keris"'::jsonb, 1, 10, 'Keris (Jawa/Bali), Mandau (Dayak), Celurit (Madura).'
  ),
(
    'k5-ipas-07-11', 'k5-ipas-07', 'choose_correct', 'Kegiatan ekonomi daerah pesisir pantai sebagian besar adalah...', '["Bertani padi","Berkebun teh","Nelayan dan petani garam","Pekerja pabrik besar"]'::jsonb, '"Nelayan dan petani garam"'::jsonb, 2, 10, 'Potensi alam pantai (ikan dan air laut).'
  ),
(
    'k5-ipas-07-12', 'k5-ipas-07', 'choose_correct', 'Daerah dataran tinggi seperti Puncak, Dieng, atau Lembang sangat cocok untuk kegiatan ekonomi...', '["Nelayan","Pertambangan minyak","Perkebunan teh, sayur, dan pariwisata","Industri kapal"]'::jsonb, '"Perkebunan teh, sayur, dan pariwisata"'::jsonb, 2, 10, 'Suhu sejuk cocok untuk sayur mayur dan wisata.'
  ),
(
    'k5-ipas-07-13', 'k5-ipas-07', 'choose_correct', 'Ibu kota negara Indonesia saat ini (berdasar sejarah lama) adalah...', '["Bandung","Surabaya","DKI Jakarta","Medan"]'::jsonb, '"DKI Jakarta"'::jsonb, 2, 10, 'Jakarta (sebelum pindah total ke IKN).'
  ),
(
    'k5-ipas-07-14', 'k5-ipas-07', 'choose_correct', 'Monumen Nasional (Monas) yang puncaknya dilapisi emas merupakan ikon/kebanggaan kota...', '["Semarang","Surabaya","DKI Jakarta","Palembang"]'::jsonb, '"DKI Jakarta"'::jsonb, 2, 10, 'Monas ada di Jakarta.'
  ),
(
    'k5-ipas-07-15', 'k5-ipas-07', 'choose_correct', 'Pertunjukan boneka wayang yang dimainkan oleh dalang dan diiringi musik gamelan disebut wayang...', '["Orang","Golek / Kulit","Potehi","Beber"]'::jsonb, '"Golek / Kulit"'::jsonb, 2, 10, 'Wayang kulit (bayangan) / golek (kayu) kebanggaan Jawa/Sunda.'
  ),
(
    'k5-ipas-07-16', 'k5-ipas-07', 'choose_correct', 'Danau Toba di Sumatra Utara sangat istimewa dan menjadi kebanggaan karena...', '["Airnya mendidih","Merupakan danau vulkanik terbesar di Asia Tenggara dengan Pulau Samosir di tengahnya","Bisa surut sampai kering","Bentuknya kotak"]'::jsonb, '"Merupakan danau vulkanik terbesar di Asia Tenggara dengan Pulau Samosir di tengahnya"'::jsonb, 2, 10, 'Danau kaldera gunung api purba.'
  ),
(
    'k5-ipas-07-17', 'k5-ipas-07', 'choose_correct', 'Pahlawan nasional Pangeran Diponegoro yang memimpin perang melawan Belanda berasal dari daerah...', '["Aceh","Jawa Tengah / Yogyakarta","Maluku","Sulawesi"]'::jsonb, '"Jawa Tengah / Yogyakarta"'::jsonb, 2, 10, 'Perang Jawa (1825-1830) dipimpin Pangeran Diponegoro.'
  ),
(
    'k5-ipas-07-18', 'k5-ipas-07', 'choose_correct', 'Sistem pemerintahan desa di Indonesia bersifat otonom. Kepala Desa dipilih secara langsung oleh rakyat desa melalui proses pemilihan. Masa jabatan seorang Kepala Desa saat ini adalah...', '["4 tahun","5 tahun","8 tahun (UU terbaru 2024)","10 tahun"]'::jsonb, '"8 tahun (UU terbaru 2024)"'::jsonb, 3, 10, 'Berdasarkan revisi UU Desa tahun 2024, masa jabatan kades menjadi 8 tahun.'
  ),
(
    'k5-ipas-07-19', 'k5-ipas-07', 'choose_correct', 'Setiap daerah diberi hak, wewenang, dan kewajiban untuk mengatur dan mengurus sendiri urusan pemerintahan dan kepentingan masyarakat setempat sesuai peraturan. Sistem ini disebut...', '["Sentralisasi","Desentralisasi (Otonomi Daerah)","Dekonsentrasi","Tugas Pembantuan"]'::jsonb, '"Desentralisasi (Otonomi Daerah)"'::jsonb, 3, 10, 'Otonomi Daerah diberlakukan agar daerah bisa maju sesuai potensinya.'
  ),
(
    'k5-ipas-07-20', 'k5-ipas-07', 'choose_correct', 'Tari Kecak dari Bali sangat unik dan menjadi daya tarik turis mancanegara. Keunikan utamanya adalah...', '["Menggunakan properti topeng raksasa","Tidak diiringi alat musik instrumen, hanya iringan suara cak-cak-cak dari mulut penarinya","Ditarikan sambil menunggang kuda kepang","Hanya ditarikan di atas air"]'::jsonb, '"Tidak diiringi alat musik instrumen, hanya iringan suara cak-cak-cak dari mulut penarinya"'::jsonb, 3, 10, 'Musik iringan Kecak murni dari paduan suara vokal (acapella) puluhan pria.'
  ),
(
    'k5-ipas-08-01', 'k5-ipas-08', 'choose_correct', 'Membuang sampah sembarangan ke sungai dapat mengakibatkan...', '["Air sungai menjadi jernih","Ikan di sungai berkembang biak","Banjir dan pencemaran air","Tumbuhan air subur"]'::jsonb, '"Banjir dan pencemaran air"'::jsonb, 1, 10, 'Sampah menyumbat aliran air (banjir) dan meracuni air.'
  ),
(
    'k5-ipas-08-02', 'k5-ipas-08', 'choose_correct', 'Penebangan hutan secara liar dan terus-menerus disebut...', '["Reboisasi","Ilegal logging (penebangan liar)","Terasering","Sengkedan"]'::jsonb, '"Ilegal logging (penebangan liar)"'::jsonb, 1, 10, 'Menebang tanpa izin/peraturan hukum.'
  ),
(
    'k5-ipas-08-03', 'k5-ipas-08', 'choose_correct', 'Akibat buruk jika hutan di perbukitan ditebang habis (gundul) adalah mudah terjadi...', '["Gunung meletus","Gempa bumi","Tanah longsor","Tsunami"]'::jsonb, '"Tanah longsor"'::jsonb, 1, 10, 'Akar pohon tidak ada lagi untuk menahan tanah saat hujan.'
  ),
(
    'k5-ipas-08-04', 'k5-ipas-08', 'choose_correct', 'Polusi (pencemaran) udara di kota-kota besar sebagian besar disebabkan oleh...', '["Asap pabrik dan asap kendaraan bermotor","Pembakaran sampah daun","Napas manusia","Asap gunung api"]'::jsonb, '"Asap pabrik dan asap kendaraan bermotor"'::jsonb, 1, 10, 'Gas buang (CO, CO2) dari mesin dan pabrik kotor.'
  ),
(
    'k5-ipas-08-05', 'k5-ipas-08', 'choose_correct', 'Untuk menjaga kelestarian hutan yang gundul, tindakan yang tepat adalah melakukan...', '["Pembakaran hutan","Reboisasi (penanaman kembali)","Pembuatan pemukiman","Perburuan liar"]'::jsonb, '"Reboisasi (penanaman kembali)"'::jsonb, 1, 10, 'Reboisasi = menanam kembali pohon di hutan gundul.'
  ),
(
    'k5-ipas-08-06', 'k5-ipas-08', 'choose_correct', 'Tumpahan minyak kapal tangker di laut akan sangat berbahaya bagi...', '["Pesawat terbang","Kereta api","Burung laut, ikan, dan terumbu karang","Mobil di pantai"]'::jsonb, '"Burung laut, ikan, dan terumbu karang"'::jsonb, 1, 10, 'Minyak menutup pori-pori air dan bulu burung laut.'
  ),
(
    'k5-ipas-08-07', 'k5-ipas-08', 'choose_correct', 'Plastik bekas belanjaan termasuk sampah yang sulit hancur secara alami. Sampah jenis ini disebut...', '["Organik","Anorganik","Mudah lapuk","Kompos"]'::jsonb, '"Anorganik"'::jsonb, 1, 10, 'Anorganik (plastik, kaca, kaleng) susah terurai bakteri.'
  ),
(
    'k5-ipas-08-08', 'k5-ipas-08', 'choose_correct', 'Sisa makanan, daun kering, dan kulit buah termasuk sampah yang mudah busuk disebut...', '["Organik","Anorganik","Beracun","B3"]'::jsonb, '"Organik"'::jsonb, 1, 10, 'Organik bisa diolah jadi pupuk kompos.'
  ),
(
    'k5-ipas-08-09', 'k5-ipas-08', 'choose_correct', 'Prinsip 3R untuk mengurangi sampah plastik adalah...', '["Read, Write, Run","Reduce (Kurangi), Reuse (Gunakan kembali), Recycle (Daur ulang)","Relax, Rest, Recover","Rent, Ride, Run"]'::jsonb, '"Reduce (Kurangi), Reuse (Gunakan kembali), Recycle (Daur ulang)"'::jsonb, 1, 10, 'Kampanye global pengolahan sampah.'
  ),
(
    'k5-ipas-08-10', 'k5-ipas-08', 'choose_correct', 'Membawa botol minum (tumbler) sendiri dari rumah daripada membeli air minum dalam gelas plastik merupakan penerapan prinsip...', '["Recycle","Reduce (Mengurangi sampah)","Reboisasi","Rehabilitasi"]'::jsonb, '"Reduce (Mengurangi sampah)"'::jsonb, 1, 10, 'Mencegah timbulnya sampah plastik baru.'
  ),
(
    'k5-ipas-08-11', 'k5-ipas-08', 'choose_correct', 'Penggunaan bahan peledak dan racun (potas) untuk menangkap ikan di laut sangat dilarang karena...', '["Ikan bisa menjadi sangat besar","Merusak terumbu karang dan membunuh ikan kecil (bibit ikan)","Membuat air laut pasang","Menyebabkan kapal karam"]'::jsonb, '"Merusak terumbu karang dan membunuh ikan kecil (bibit ikan)"'::jsonb, 2, 10, 'Bahan peledak hancurkan karang (habitat ikan) dan membunuh ekosistem acak.'
  ),
(
    'k5-ipas-08-12', 'k5-ipas-08', 'choose_correct', 'Gas penyebab efek rumah kaca yang utama, yang dihasilkan dari pembakaran bahan bakar fosil adalah...', '["Oksigen (O2)","Nitrogen (N2)","Karbon Dioksida (CO2)","Helium"]'::jsonb, '"Karbon Dioksida (CO2)"'::jsonb, 2, 10, 'CO2 menahan panas matahari di atmosfer (pemanasan global).'
  ),
(
    'k5-ipas-08-13', 'k5-ipas-08', 'choose_correct', 'Pemanasan global (Global Warming) dapat mengakibatkan es di kutub utara dan selatan...', '["Membeku lebih tebal","Mencair sehingga permukaan air laut naik","Berdiam saja","Berubah jadi tawar"]'::jsonb, '"Mencair sehingga permukaan air laut naik"'::jsonb, 2, 10, 'Suhu bumi naik -> Es kutub mencair -> Laut meluap ancam pesisir.'
  ),
(
    'k5-ipas-08-14', 'k5-ipas-08', 'choose_correct', 'Penggunaan pupuk kimia sintesis yang berlebihan secara terus-menerus oleh petani dapat menyebabkan...', '["Tanah semakin subur selamanya","Tanah menjadi keras, organisme tanah mati, dan tercemar","Tanaman tumbuh dalam semalam","Tidak ada gulma yang tumbuh"]'::jsonb, '"Tanah menjadi keras, organisme tanah mati, dan tercemar"'::jsonb, 2, 10, 'Struktur tanah rusak dan cacing/bakteri penyubur mati.'
  ),
(
    'k5-ipas-08-15', 'k5-ipas-08', 'choose_correct', 'Membuat pupuk kompos dari dedaunan kering yang berguguran di halaman sekolah merupakan penerapan prinsip...', '["Reduce","Reuse","Recycle (Daur ulang)","Replace"]'::jsonb, '"Recycle (Daur ulang)"'::jsonb, 2, 10, 'Mengolah barang sisa (daun) jadi produk baru bermanfaat (kompos).'
  ),
(
    'k5-ipas-08-16', 'k5-ipas-08', 'choose_correct', 'Kawasan hutan yang dilindungi secara hukum untuk melindungi satwa/hewan langka agar tidak punah disebut...', '["Cagar Alam","Suaka Margasatwa","Kebun Binatang","Hutan Produksi"]'::jsonb, '"Suaka Margasatwa"'::jsonb, 2, 10, 'Fokus suaka margasatwa adalah perlindungan hewan (fauna).'
  ),
(
    'k5-ipas-08-17', 'k5-ipas-08', 'choose_correct', 'Masyarakat membuat sengkedan (terasering) berupa sawah bertingkat-tingkat di lereng gunung bertujuan untuk...', '["Mencegah tanah longsor dan erosi tanah oleh air hujan","Meningkatkan pemandangan agar indah","Memudahkan air banjir mengalir deras","Menyimpan alat pertanian"]'::jsonb, '"Mencegah tanah longsor dan erosi tanah oleh air hujan"'::jsonb, 2, 10, 'Laju air hujan ditahan oleh undakan, mencegah erosi (pengikisan hara tanah).'
  ),
(
    'k5-ipas-08-18', 'k5-ipas-08', 'choose_correct', 'Gas CFC (Klorofluorokarbon) yang sering terdapat pada gas pendingin AC lama atau semprotan aerosol sangat berbahaya bagi lingkungan karena dapat...', '["Menyebabkan gempa bumi","Melubangi lapisan Ozon (O3) di atmosfer pelindung bumi","Membuat sungai mengering","Menyuburkan gulma pengganggu"]'::jsonb, '"Melubangi lapisan Ozon (O3) di atmosfer pelindung bumi"'::jsonb, 3, 10, 'CFC memecah molekul ozon di stratosfer, sehingga sinar UV matahari lolos menembus bumi (bahaya kanker kulit).'
  ),
(
    'k5-ipas-08-19', 'k5-ipas-08', 'choose_correct', 'Hujan asam terjadi akibat gas belerang dioksida (SO2) dan nitrogen oksida (NOx) dari cerobong pabrik bereaksi dengan uap air di awan. Dampak utama hujan asam adalah...', '["Tanaman tumbuh sangat rimbun","Menyebabkan karat pada logam, merusak bangunan, dan membunuh ikan di danau","Membuat udara berbau wangi","Mendinginkan suhu kota"]'::jsonb, '"Menyebabkan karat pada logam, merusak bangunan, dan membunuh ikan di danau"'::jsonb, 3, 10, 'Asam (pH rendah) merusak sel hidup (daun, insang ikan) dan korosif terhadap besi/batu candi.'
  ),
(
    'k5-ipas-08-20', 'k5-ipas-08', 'choose_correct', 'Salah satu dampak alih fungsi lahan hutan belantara menjadi perkebunan kelapa sawit skala raksasa adalah terjadinya "Fragmentasi Habitat". Apa maksudnya?', '["Habitat membesar menyatu dengan sawit","Habitat hewan terpecah-pecah/terisolasi sehingga sulit mencari makan dan berkembang biak","Hewan beradaptasi memakan kelapa sawit","Hutan menjadi lebih indah untuk wisata"]'::jsonb, '"Habitat hewan terpecah-pecah/terisolasi sehingga sulit mencari makan dan berkembang biak"'::jsonb, 3, 10, 'Kawasan jelajah satwa liar (harimau, gajah) terputus oleh jalan dan kebun sawit, memicu konflik dengan manusia.'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
