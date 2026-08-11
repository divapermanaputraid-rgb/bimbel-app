
-- Migration: 059_seed_k3_ipas_all.sql
-- Description: Seed 20 soal REAL per materi untuk k3-ipas-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k3-ipas-01-01', 'k3-ipas-01', 'choose_correct', 'Hewan yang biasa dipelihara di dalam rumah dan jinak disebut hewan...', '["Buas","Liar","Peliharaan","Langka"]'::jsonb, '"Peliharaan"'::jsonb, 1, 10, 'Hewan peliharaan (seperti kucing, anjing) dipelihara manusia karena jinak.'
),
(
  'k3-ipas-01-02', 'k3-ipas-01', 'choose_correct', 'Hewan yang hidup bebas di alam (hutan, rawa) dan bisa berbahaya bagi manusia disebut hewan...', '["Liar / Buas","Jinak","Ternak","Peliharaan"]'::jsonb, '"Liar / Buas"'::jsonb, 1, 10, 'Hewan buas seperti harimau dan buaya hidup liar.'
),
(
  'k3-ipas-01-03', 'k3-ipas-01', 'choose_correct', 'Kucing, kelinci, dan hamster adalah contoh hewan...', '["Ternak pedaging","Buas pelindung","Peliharaan kesayangan","Hewan sirkus"]'::jsonb, '"Peliharaan kesayangan"'::jsonb, 1, 10, 'Mereka dipelihara sebagai teman (kesayangan).'
),
(
  'k3-ipas-01-04', 'k3-ipas-01', 'choose_correct', 'Hewan yang dipelihara untuk diambil daging, telur, atau susunya disebut hewan...', '["Peliharaan","Ternak","Liar","Buas"]'::jsonb, '"Ternak"'::jsonb, 1, 10, 'Hewan ternak (ayam, sapi) dimanfaatkan produknya.'
),
(
  'k3-ipas-01-05', 'k3-ipas-01', 'choose_correct', 'Makanan utama seekor kambing dan sapi adalah...', '["Daging","Ikan","Rumput / Daun-daunan","Nasi"]'::jsonb, '"Rumput / Daun-daunan"'::jsonb, 1, 10, 'Kambing dan sapi adalah hewan pemakan tumbuhan (herbivora).'
),
(
  'k3-ipas-01-06', 'k3-ipas-01', 'choose_correct', 'Harimau dan singa memakan...', '["Rumput","Buah-buahan","Daging (hewan lain)","Biji-bijian"]'::jsonb, '"Daging (hewan lain)"'::jsonb, 1, 10, 'Singa dan harimau adalah pemakan daging (karnivora).'
),
(
  'k3-ipas-01-07', 'k3-ipas-01', 'choose_correct', 'Ikan hidup dan bernapas di...', '["Tanah","Air","Udara","Gua"]'::jsonb, '"Air"'::jsonb, 1, 10, 'Habitat ikan adalah air.'
),
(
  'k3-ipas-01-08', 'k3-ipas-01', 'choose_correct', 'Hewan bersayap yang mencari makan sari bunga dan bisa terbang adalah...', '["Burung unta","Kupu-kupu","Kadal","Cacing"]'::jsonb, '"Kupu-kupu"'::jsonb, 1, 10, 'Kupu-kupu pengisap nektar (sari bunga).'
),
(
  'k3-ipas-01-09', 'k3-ipas-01', 'choose_correct', 'Ciri utama dari ayam adalah memiliki 2 kaki, paruh, dan tubuhnya ditutupi oleh...', '["Rambut","Sisik","Bulu","Duri"]'::jsonb, '"Bulu"'::jsonb, 1, 10, 'Tubuh bangsa burung/unggas ditutupi bulu (feather).'
),
(
  'k3-ipas-01-10', 'k3-ipas-01', 'choose_correct', 'Kucing dan anjing adalah mamalia. Tubuh mereka ditutupi oleh...', '["Sisik","Rambut (bulu halus)","Cangkang keras","Lendir"]'::jsonb, '"Rambut (bulu halus)"'::jsonb, 1, 10, 'Mamalia memiliki rambut (sering kita sebut bulu kucing) di tubuhnya.'
),
(
  'k3-ipas-01-11', 'k3-ipas-01', 'choose_correct', 'Berdasarkan jenis makanannya, hewan pemakan segalanya (tumbuhan dan daging/serangga) disebut...', '["Herbivora","Karnivora","Omnivora","Insektivora"]'::jsonb, '"Omnivora"'::jsonb, 2, 10, 'Omnivora memakan tumbuhan dan hewan lain (contoh: ayam, tikus, beruang).'
),
(
  'k3-ipas-01-12', 'k3-ipas-01', 'choose_correct', 'Katak adalah hewan amfibi. Keistimewaan tempat hidup amfibi adalah...', '["Hanya hidup di laut dalam","Bisa hidup di dua alam (air dan darat)","Hidup terbang di udara selamanya","Hidup di dalam gunung berapi"]'::jsonb, '"Bisa hidup di dua alam (air dan darat)"'::jsonb, 2, 10, 'Amfibi seperti katak butuh air dan darat untuk bertahan hidup.'
),
(
  'k3-ipas-01-13', 'k3-ipas-01', 'choose_correct', 'Pinguin dan burung unta adalah contoh kelompok burung (unggas) yang memiliki ciri khusus, yaitu...', '["Tidak memiliki sayap","Memiliki sayap tetapi tidak bisa terbang","Melahirkan anak","Bernapas dengan insang"]'::jsonb, '"Memiliki sayap tetapi tidak bisa terbang"'::jsonb, 2, 10, 'Mereka punya sayap tapi fungsinya berbeda (pinguin untuk berenang, burung unta untuk keseimbangan lari).'
),
(
  'k3-ipas-01-14', 'k3-ipas-01', 'choose_correct', 'Alat pernapasan utama pada ikan yang memungkinkannya bernapas di dalam air adalah...', '["Paru-paru","Hidung","Insang","Kulit"]'::jsonb, '"Insang"'::jsonb, 2, 10, 'Ikan menyaring oksigen di air menggunakan insang.'
),
(
  'k3-ipas-01-15', 'k3-ipas-01', 'choose_correct', 'Hewan seperti kura-kura, penyu, dan keong memiliki ciri fisik yang unik untuk melindungi diri, yaitu...', '["Bisa memutuskan ekornya","Mempunyai cangkang yang sangat keras (tempurung)","Bisa menyemburkan tinta hitam","Bisa mengubah warna kulit"]'::jsonb, '"Mempunyai cangkang yang sangat keras (tempurung)"'::jsonb, 2, 10, 'Cangkang (karapas) adalah pelindung mereka dari pemangsa.'
),
(
  'k3-ipas-01-16', 'k3-ipas-01', 'choose_correct', 'Jika kamu digigit atau didekati hewan liar seperti ular, hal yang TIDAK boleh dilakukan adalah...', '["Menjauh perlahan-lahan","Mencoba memegang atau menangkapnya","Berteriak minta tolong ke orang dewasa","Tetap tenang dan tidak mengagetkan hewan tersebut"]'::jsonb, '"Mencoba memegang atau menangkapnya"'::jsonb, 2, 10, 'Memegang hewan liar sangat berbahaya.'
),
(
  'k3-ipas-01-17', 'k3-ipas-01', 'choose_correct', 'Paus dan lumba-lumba hidup di laut, tetapi mereka bukan ikan. Mereka termasuk mamalia karena...', '["Bertelur ribuan butir","Bernapas dengan insang","Melahirkan anak dan menyusui","Bisa terbang sesaat"]'::jsonb, '"Melahirkan anak dan menyusui"'::jsonb, 2, 10, 'Paus bernapas dengan paru-paru dan menyusui anaknya.'
),
(
  'k3-ipas-01-18', 'k3-ipas-01', 'choose_correct', 'Cecak melindungi diri dari kejaran pemangsa (seperti kucing) dengan cara autotomi. Apa itu autotomi?', '["Mengubah warna kulit menyamai dinding","Menyemburkan cairan beracun","Memutuskan ekornya secara sengaja agar pemangsa terkecoh","Berpura-pura mati"]'::jsonb, '"Memutuskan ekornya secara sengaja agar pemangsa terkecoh"'::jsonb, 3, 10, 'Autotomi (memutuskan ekor) adalah adaptasi pertahanan cecak.'
),
(
  'k3-ipas-01-19', 'k3-ipas-01', 'choose_correct', 'Hewan nokturnal adalah hewan yang aktif mencari makan pada malam hari dan tidur pada siang hari. Manakah di bawah ini kelompok hewan nokturnal?', '["Ayam dan sapi","Kelelawar dan burung hantu","Kucing dan anjing","Kupu-kupu dan capung"]'::jsonb, '"Kelelawar dan burung hantu"'::jsonb, 3, 10, 'Kelelawar dan burung hantu berburu di malam hari.'
),
(
  'k3-ipas-01-20', 'k3-ipas-01', 'choose_correct', 'Mengapa menjaga kelestarian habitat (hutan) sangat penting bagi hewan liar?', '["Agar hewan liar bisa kita tangkap dan pelihara","Agar hewan liar tidak punah karena kehilangan tempat tinggal dan sumber makanan","Agar hutan bisa ditebang untuk perumahan manusia","Agar hewan liar berubah menjadi jinak"]'::jsonb, '"Agar hewan liar tidak punah karena kehilangan tempat tinggal dan sumber makanan"'::jsonb, 3, 10, 'Habitat yang rusak adalah penyebab utama kepunahan spesies satwa.'
),
(
  'k3-ipas-02-01', 'k3-ipas-02', 'choose_correct', 'Urutan pertumbuhan dan perkembangan makhluk hidup dari lahir hingga dewasa disebut...', '["Jaring makanan","Daur hidup (Siklus hidup)","Gaya gravitasi","Evolusi"]'::jsonb, '"Daur hidup (Siklus hidup)"'::jsonb, 1, 10, 'Daur hidup adalah tahapan kehidupan dari kecil hingga dewasa.'
),
(
  'k3-ipas-02-02', 'k3-ipas-02', 'choose_correct', 'Daur hidup ayam dimulai dari...', '["Anak ayam","Ayam dewasa","Telur","Kepompong"]'::jsonb, '"Telur"'::jsonb, 1, 10, 'Ayam berkembang biak dengan bertelur.'
),
(
  'k3-ipas-02-03', 'k3-ipas-02', 'choose_correct', 'Urutan yang benar pada daur hidup ayam adalah...', '["Anak ayam - telur - ayam dewasa","Telur - anak ayam - ayam dewasa","Ayam dewasa - telur - anak ayam","Telur - ayam dewasa - anak ayam"]'::jsonb, '"Telur - anak ayam - ayam dewasa"'::jsonb, 1, 10, 'Telur menetas jadi anak ayam, tumbuh jadi ayam dewasa.'
),
(
  'k3-ipas-02-04', 'k3-ipas-02', 'choose_correct', 'Daur hidup kucing dimulai dari...', '["Telur","Bayi kucing (anak kucing)","Kepompong","Berudu"]'::jsonb, '"Bayi kucing (anak kucing)"'::jsonb, 1, 10, 'Kucing berkembang biak dengan melahirkan.'
),
(
  'k3-ipas-02-05', 'k3-ipas-02', 'choose_correct', 'Perubahan bentuk tubuh yang sangat berbeda (drastis) pada hewan dari kecil menjadi dewasa disebut...', '["Adaptasi","Kamuflase","Metamorfosis","Mutasi"]'::jsonb, '"Metamorfosis"'::jsonb, 1, 10, 'Metamorfosis adalah perubahan wujud nyata selama siklus hidup.'
),
(
  'k3-ipas-02-06', 'k3-ipas-02', 'choose_correct', 'Kupu-kupu berasal dari hewan melata yang suka makan daun, yaitu...', '["Cacing","Ulat","Kadal","Lipan"]'::jsonb, '"Ulat"'::jsonb, 1, 10, 'Ulat adalah fase larva dari kupu-kupu.'
),
(
  'k3-ipas-02-07', 'k3-ipas-02', 'choose_correct', 'Siklus kupu-kupu yang benar adalah...', '["Telur -> Kepompong -> Ulat -> Kupu-kupu","Telur -> Ulat -> Kepompong -> Kupu-kupu","Ulat -> Telur -> Kupu-kupu -> Kepompong","Kepompong -> Telur -> Ulat -> Kupu-kupu"]'::jsonb, '"Telur -> Ulat -> Kepompong -> Kupu-kupu"'::jsonb, 1, 10, 'Ini adalah metamorfosis sempurna kupu-kupu.'
),
(
  'k3-ipas-02-08', 'k3-ipas-02', 'choose_correct', 'Saat menjadi kepompong, ulat...', '["Banyak makan daun","Berenang di air","Tidur berpuasa (berdiam diri di dalam selubung)","Terbang"]'::jsonb, '"Tidur berpuasa (berdiam diri di dalam selubung)"'::jsonb, 1, 10, 'Kepompong (pupa) adalah fase istirahat (tidak makan).'
),
(
  'k3-ipas-02-09', 'k3-ipas-02', 'choose_correct', 'Daur hidup tanaman apel dimulai dari...', '["Daun","Bunga","Biji","Batang"]'::jsonb, '"Biji"'::jsonb, 1, 10, 'Tanaman berbuah umumnya tumbuh dari biji.'
),
(
  'k3-ipas-02-10', 'k3-ipas-02', 'choose_correct', 'Setelah biji ditanam dan disiram, akan muncul akar dan daun kecil yang disebut...', '["Bunga","Buah","Kecambah (Tunas)","Kayu"]'::jsonb, '"Kecambah (Tunas)"'::jsonb, 1, 10, 'Kecambah adalah tanaman baru yang baru tumbuh dari biji.'
),
(
  'k3-ipas-02-11', 'k3-ipas-02', 'choose_correct', 'Metamorfosis Sempurna adalah jika hewan memiliki 4 tahap (Telur-Larva-Pupa-Dewasa). Hewan berikut yang mengalami metamorfosis sempurna adalah...', '["Ayam dan Kucing","Kupu-kupu dan Nyamuk","Kecoa dan Belalang","Sapi dan Kambing"]'::jsonb, '"Kupu-kupu dan Nyamuk"'::jsonb, 2, 10, 'Nyamuk: telur - jentik - kepompong - nyamuk.'
),
(
  'k3-ipas-02-12', 'k3-ipas-02', 'choose_correct', 'Metamorfosis Tidak Sempurna hanya memiliki 3 tahap (Telur - Nimfa - Dewasa) tanpa melalui fase kepompong. Contoh hewannya adalah...', '["Kupu-kupu","Lalat","Belalang","Katak"]'::jsonb, '"Belalang"'::jsonb, 2, 10, 'Siklus belalang: Telur - Nimfa (belalang kecil tak bersayap) - Belalang dewasa.'
),
(
  'k3-ipas-02-13', 'k3-ipas-02', 'choose_correct', 'Nimfa pada serangga artinya adalah...', '["Bayi hewan yang baru melahirkan","Hewan dewasa yang siap bertelur","Anak serangga yang bentuknya mirip hewan dewasa tapi belum bersayap","Hewan yang sedang tidur di dalam kepompong"]'::jsonb, '"Anak serangga yang bentuknya mirip hewan dewasa tapi belum bersayap"'::jsonb, 2, 10, 'Nimfa adalah wujud muda dari metamorfosis tidak sempurna.'
),
(
  'k3-ipas-02-14', 'k3-ipas-02', 'choose_correct', 'Katak mengalami metamorfosis. Saat baru menetas dari telur, bentuknya adalah...', '["Katak berekor","Katak dewasa","Berudu (Kecebong)","Kepompong"]'::jsonb, '"Berudu (Kecebong)"'::jsonb, 2, 10, 'Berudu bernapas dengan insang dan hidup di air.'
),
(
  'k3-ipas-02-15', 'k3-ipas-02', 'choose_correct', 'Urutan daur hidup katak yang benar adalah...', '["Telur -> Katak berekor -> Berudu -> Katak dewasa","Telur -> Berudu -> Katak muda berekor -> Katak dewasa","Berudu -> Telur -> Katak dewasa","Katak dewasa -> Telur -> Kepompong"]'::jsonb, '"Telur -> Berudu -> Katak muda berekor -> Katak dewasa"'::jsonb, 2, 10, 'Katak adalah amfibi yang bermetamorfosis sempurna.'
),
(
  'k3-ipas-02-16', 'k3-ipas-02', 'choose_correct', 'Nyamuk Aedes aegypti menularkan demam berdarah. Nyamuk ini berkembang biak di...', '["Tanah kering","Baju kotor","Genangan air bersih","Pohon tinggi"]'::jsonb, '"Genangan air bersih"'::jsonb, 2, 10, 'Jentik nyamuk (larva nyamuk) hidup di genangan air.'
),
(
  'k3-ipas-02-17', 'k3-ipas-02', 'choose_correct', 'Jentik-jentik atau uget-uget di genangan air adalah fase ... dari daur hidup nyamuk.', '["Telur","Larva (bayi)","Pupa (Kepompong)","Dewasa"]'::jsonb, '"Larva (bayi)"'::jsonb, 2, 10, 'Jentik adalah larva dari nyamuk.'
),
(
  'k3-ipas-02-18', 'k3-ipas-02', 'choose_correct', 'Mengapa lalat menyukai tempat yang kotor dan bau (seperti tempat sampah) untuk bertelur?', '["Karena lalat suka makan plastik","Karena belatung (larva lalat) membutuhkan makanan berupa sampah atau daging busuk untuk tumbuh","Karena tempat bersih terlalu panas untuk lalat","Karena lalat hewan laut"]'::jsonb, '"Karena belatung (larva lalat) membutuhkan makanan berupa sampah atau daging busuk untuk tumbuh"'::jsonb, 3, 10, 'Telur lalat menetas menjadi belatung (larva/maggot) yang memakan materi membusuk.'
),
(
  'k3-ipas-02-19', 'k3-ipas-02', 'choose_correct', 'Pohon pisang dan tunas bambu tidak ditanam dari biji. Mereka berkembang biak melalui...', '["Telur","Tunas (anak tanaman yang tumbuh dari akar pohon induk)","Cangkok daun","Bunga"]'::jsonb, '"Tunas (anak tanaman yang tumbuh dari akar pohon induk)"'::jsonb, 3, 10, 'Perkembangbiakan vegetatif alami dengan tunas.'
),
(
  'k3-ipas-02-20', 'k3-ipas-02', 'choose_correct', 'Daur hidup manusia secara singkat adalah...', '["Bayi -> Balita -> Anak-anak -> Remaja -> Dewasa -> Lansia","Anak-anak -> Bayi -> Dewasa -> Remaja -> Lansia","Bayi -> Remaja -> Balita -> Dewasa -> Lansia","Dewasa -> Lansia -> Bayi -> Anak-anak"]'::jsonb, '"Bayi -> Balita -> Anak-anak -> Remaja -> Dewasa -> Lansia"'::jsonb, 3, 10, 'Manusia tidak mengalami metamorfosis, melainkan pertumbuhan bertahap.'
),
(
  'k3-ipas-03-01', 'k3-ipas-03', 'choose_correct', 'Hubungan makan dan dimakan antara makhluk hidup dengan urutan tertentu disebut...', '["Gaya magnet","Rantai makanan","Jaring laba-laba","Siklus air"]'::jsonb, '"Rantai makanan"'::jsonb, 1, 10, 'Rantai makanan menunjukkan proses transfer energi melalui makan/dimakan.'
),
(
  'k3-ipas-03-02', 'k3-ipas-03', 'choose_correct', 'Pada rantai makanan: Padi -> Tikus -> Ular -> Elang. Siapakah yang memakan padi?', '["Tikus","Ular","Elang","Manusia"]'::jsonb, '"Tikus"'::jsonb, 1, 10, 'Tanda panah -> berarti dimakan oleh. Padi dimakan Tikus.'
),
(
  'k3-ipas-03-03', 'k3-ipas-03', 'choose_correct', 'Tumbuhan hijau dapat membuat makanannya sendiri dengan bantuan...', '["Air hujan saja","Cahaya matahari","Tanah liat","Angin"]'::jsonb, '"Cahaya matahari"'::jsonb, 1, 10, 'Proses ini disebut fotosintesis.'
),
(
  'k3-ipas-03-04', 'k3-ipas-03', 'choose_correct', 'Karena dapat membuat makanan sendiri, tumbuhan dalam rantai makanan disebut sebagai...', '["Produsen (penghasil makanan)","Konsumen (pemakan)","Pengurai","Predator"]'::jsonb, '"Produsen (penghasil makanan)"'::jsonb, 1, 10, 'Tumbuhan memproduksi energi untuk seluruh rantai makanan.'
),
(
  'k3-ipas-03-05', 'k3-ipas-03', 'choose_correct', 'Hewan pemakan tumbuhan (seperti belalang, sapi, ulat) dalam rantai makanan bertindak sebagai...', '["Produsen","Konsumen tingkat I (pertama)","Konsumen tingkat II","Pengurai"]'::jsonb, '"Konsumen tingkat I (pertama)"'::jsonb, 1, 10, 'Pemakan pertama dari produsen adalah Konsumen tingkat 1 (herbivora).'
),
(
  'k3-ipas-03-06', 'k3-ipas-03', 'choose_correct', 'Predator adalah hewan buas yang...', '["Makan rumput","Memburu dan memangsa hewan lain","Menjadi makanan tumbuhan","Bisa membuat makanannya sendiri"]'::jsonb, '"Memburu dan memangsa hewan lain"'::jsonb, 1, 10, 'Predator = pemangsa.'
),
(
  'k3-ipas-03-07', 'k3-ipas-03', 'choose_correct', 'Pada rantai makanan: Rumput -> Belalang -> Katak -> Ular. Hewan apakah yang dimakan oleh Ular?', '["Rumput","Belalang","Katak","Elang"]'::jsonb, '"Katak"'::jsonb, 1, 10, 'Katak -> Ular (Katak dimakan oleh Ular).'
),
(
  'k3-ipas-03-08', 'k3-ipas-03', 'choose_correct', 'Jamur dan bakteri (cacing tanah juga) bertugas menghancurkan bangkai hewan/tumbuhan mati menjadi pupuk tanah. Mereka disebut...', '["Produsen","Konsumen","Pengurai (Dekomposer)","Herbivora"]'::jsonb, '"Pengurai (Dekomposer)"'::jsonb, 1, 10, 'Pengurai mengembalikan nutrisi dari bangkai ke tanah.'
),
(
  'k3-ipas-03-09', 'k3-ipas-03', 'choose_correct', 'Kumpulan beberapa rantai makanan yang saling berhubungan di alam disebut...', '["Rantai emas","Jaring-jaring makanan","Buku makanan","Rumah makan"]'::jsonb, '"Jaring-jaring makanan"'::jsonb, 1, 10, 'Satu hewan bisa dimakan berbagai predator, membentuk jaring rumit.'
),
(
  'k3-ipas-03-10', 'k3-ipas-03', 'choose_correct', 'Lingkungan tempat hidup bersama antara makhluk hidup (biotik) dan benda mati (abiotik) yang saling memengaruhi disebut...', '["Ekosistem","Rumah kaca","Sekolah","Pasar"]'::jsonb, '"Ekosistem"'::jsonb, 1, 10, 'Ekosistem adalah kesatuan alam.'
),
(
  'k3-ipas-03-11', 'k3-ipas-03', 'choose_correct', 'Di ekosistem sawah terdapat: (1) Ular, (2) Padi, (3) Elang, (4) Tikus. Urutan rantai makanan yang TEPAT adalah...', '["(2) -> (1) -> (4) -> (3)","(2) -> (4) -> (1) -> (3)","(4) -> (2) -> (1) -> (3)","(3) -> (1) -> (4) -> (2)"]'::jsonb, '"(2) -> (4) -> (1) -> (3)"'::jsonb, 2, 10, 'Padi dimakan Tikus, Tikus dimakan Ular, Ular dimakan Elang.'
),
(
  'k3-ipas-03-12', 'k3-ipas-03', 'choose_correct', 'Jika dalam ekosistem sawah SEMUA tikus mati diracun, maka yang terjadi adalah...', '["Padi akan gagal panen","Ular akan berkembang biak pesat","Ular kelaparan dan padi tumbuh sangat banyak karena tidak ada yang makan","Elang berubah makan rumput"]'::jsonb, '"Ular kelaparan dan padi tumbuh sangat banyak karena tidak ada yang makan"'::jsonb, 2, 10, 'Memutus satu rantai merusak keseimbangan (Padi naik, Ular turun).'
),
(
  'k3-ipas-03-13', 'k3-ipas-03', 'choose_correct', 'Di sebuah kolam terdapat Lumut air (Fitoplankton), Ikan kecil, dan Burung pelikan. Siapakah yang menjadi produsen di kolam tersebut?', '["Ikan kecil","Burung pelikan","Air","Lumut air (Fitoplankton)"]'::jsonb, '"Lumut air (Fitoplankton)"'::jsonb, 2, 10, 'Lumut/Fitoplankton adalah tumbuhan renik penghasil makanan di air.'
),
(
  'k3-ipas-03-14', 'k3-ipas-03', 'choose_correct', 'Dalam jaring makanan hutan, seekor harimau menduduki posisi sebagai...', '["Produsen","Konsumen tingkat I","Konsumen puncak (tertinggi)","Pengurai"]'::jsonb, '"Konsumen puncak (tertinggi)"'::jsonb, 2, 10, 'Harimau jarang dimangsa hewan lain di hutan.'
),
(
  'k3-ipas-03-15', 'k3-ipas-03', 'choose_correct', 'Benda tak hidup (Abiotik) yang sangat penting dalam ekosistem untuk menjaga kelangsungan hidup ikan adalah...', '["Cacing","Air dan udara","Pohon pisang","Elang"]'::jsonb, '"Air dan udara"'::jsonb, 2, 10, 'Air adalah lingkungan utama ikan, dan ikan butuh oksigen (udara).'
),
(
  'k3-ipas-03-16', 'k3-ipas-03', 'choose_correct', 'Hubungan yang saling menguntungkan (Simbiosis Mutualisme) terjadi antara kupu-kupu dan bunga. Bunga beruntung karena...', '["Dapat nektar manis","Kupu-kupu membantu penyerbukan (membuat biji/buah)","Kupu-kupu memakan daunnya","Bunga bisa terbang"]'::jsonb, '"Kupu-kupu membantu penyerbukan (membuat biji/buah)"'::jsonb, 2, 10, 'Kupu-kupu dapat nektar, bunga dapat bantuan kawin (penyerbukan).'
),
(
  'k3-ipas-03-17', 'k3-ipas-03', 'choose_correct', 'Tumbuhan kantong semar tumbuh di tanah yang miskin zat hijau. Untuk bertahan hidup, ia menangkap dan mencerna...', '["Cahaya","Burung elang","Serangga kecil yang masuk ke kantongnya","Ikan"]'::jsonb, '"Serangga kecil yang masuk ke kantongnya"'::jsonb, 2, 10, 'Tumbuhan karnivora (insektivora) memakan serangga untuk mendapat nitrogen.'
),
(
  'k3-ipas-03-18', 'k3-ipas-03', 'choose_correct', 'Hubungan antara kutu di rambut manusia atau benalu di pohon mangga disebut Simbiosis Parasitisme, karena...', '["Keduanya sama-sama untung","Kutu/benalu untung menyerap makanan, manusia/pohon dirugikan dan menjadi sakit","Kutu merugikan dirinya sendiri","Pohon mangga mendapat pupuk dari benalu"]'::jsonb, '"Kutu/benalu untung menyerap makanan, manusia/pohon dirugikan dan menjadi sakit"'::jsonb, 3, 10, 'Parasit merugikan inangnya.'
),
(
  'k3-ipas-03-19', 'k3-ipas-03', 'choose_correct', 'Bakteri pembusuk dan jamur mengubah daun kering dan bangkai hewan menjadi...', '["Minyak bumi","Zat hara (humus/pupuk) alami di dalam tanah yang dibutuhkan tumbuhan untuk hidup","Batu bara","Gas beracun"]'::jsonb, '"Zat hara (humus/pupuk) alami di dalam tanah yang dibutuhkan tumbuhan untuk hidup"'::jsonb, 3, 10, 'Ini adalah siklus materi di alam yang tidak pernah putus.'
),
(
  'k3-ipas-03-20', 'k3-ipas-03', 'choose_correct', 'Penggunaan pestisida (racun serangga) secara berlebihan oleh petani tidak hanya membunuh ulat hama, tetapi juga membahayakan...', '["Sinar matahari","Batu-batuan di sawah","Burung pemakan ulat dan meracuni air sungai","Awan di langit"]'::jsonb, '"Burung pemakan ulat dan meracuni air sungai"'::jsonb, 3, 10, 'Racun kimia menyebar ke rantai makanan yang lebih tinggi (biomagnifikasi) dan air.'
),
(
  'k3-ipas-04-01', 'k3-ipas-04', 'choose_correct', 'Kemampuan untuk melakukan suatu usaha atau kerja disebut...', '["Gaya","Energi","Panas","Otot"]'::jsonb, '"Energi"'::jsonb, 1, 10, 'Semua kegiatan manusia dan mesin butuh energi.'
),
(
  'k3-ipas-04-02', 'k3-ipas-04', 'choose_correct', 'Sumber energi terbesar bagi Bumi yang memberikan panas dan cahaya adalah...', '["Matahari","Bulan","Bintang","Lampu"]'::jsonb, '"Matahari"'::jsonb, 1, 10, 'Matahari adalah pusat tata surya kita.'
),
(
  'k3-ipas-04-03', 'k3-ipas-04', 'choose_correct', 'Manusia dan hewan mendapatkan energi (tenaga) untuk bergerak dan berpikir dari...', '["Tidur","Pakaian","Makanan dan Minuman","Mandi"]'::jsonb, '"Makanan dan Minuman"'::jsonb, 1, 10, 'Makanan dibakar di tubuh menjadi energi.'
),
(
  'k3-ipas-04-04', 'k3-ipas-04', 'choose_correct', 'Alat rumah tangga seperti televisi, kulkas, dan kipas angin dapat menyala menggunakan energi...', '["Panas","Listrik","Gerak","Kuda"]'::jsonb, '"Listrik"'::jsonb, 1, 10, 'Peralatan elektronik bergantung pada listrik.'
),
(
  'k3-ipas-04-05', 'k3-ipas-04', 'choose_correct', 'Lampu senter yang bisa dibawa-bawa mendapatkan energi listrik dari...', '["Colokan PLN","Cahaya matahari","Baterai","Api"]'::jsonb, '"Baterai"'::jsonb, 1, 10, 'Baterai menyimpan energi kimia yang diubah jadi listrik.'
),
(
  'k3-ipas-04-06', 'k3-ipas-04', 'choose_correct', 'Kendaraan bermotor (mobil dan motor) dapat melaju karena menggunakan energi dari bahan bakar berupa...', '["Air putih","Bensin / Pertalite / Solar","Susu","Garam"]'::jsonb, '"Bensin / Pertalite / Solar"'::jsonb, 1, 10, 'Bahan bakar minyak (BBM) adalah sumber energi mesin kendaraan.'
),
(
  'k3-ipas-04-07', 'k3-ipas-04', 'choose_correct', 'Ketika ibu menyetrika baju, setrika mengubah energi listrik menjadi energi...', '["Cahaya","Panas","Bunyi","Gerak"]'::jsonb, '"Panas"'::jsonb, 1, 10, 'Elemen besi di bawah setrika menjadi panas.'
),
(
  'k3-ipas-04-08', 'k3-ipas-04', 'choose_correct', 'Kipas angin mengubah energi listrik menjadi energi...', '["Cahaya","Panas","Gerak","Kimia"]'::jsonb, '"Gerak"'::jsonb, 1, 10, 'Baling-baling kipas bergerak berputar.'
),
(
  'k3-ipas-04-09', 'k3-ipas-04', 'choose_correct', 'Radio atau speaker mengubah energi listrik menjadi energi...', '["Cahaya","Panas","Bunyi","Gerak"]'::jsonb, '"Bunyi"'::jsonb, 1, 10, 'Speaker menghasilkan suara/bunyi.'
),
(
  'k3-ipas-04-10', 'k3-ipas-04', 'choose_correct', 'Kita menjemur pakaian basah di luar ruangan dengan memanfaatkan energi ... dari matahari.', '["Cahaya","Panas","Bunyi","Gerak"]'::jsonb, '"Panas"'::jsonb, 1, 10, 'Panas matahari menguapkan air dari baju basah.'
),
(
  'k3-ipas-04-11', 'k3-ipas-04', 'choose_correct', 'Energi tidak dapat diciptakan dan tidak dapat dimusnahkan, tetapi energi dapat...', '["Dibeli","Dibakar hilang","Diubah dari satu bentuk ke bentuk lainnya","Disembunyikan selamanya"]'::jsonb, '"Diubah dari satu bentuk ke bentuk lainnya"'::jsonb, 2, 10, 'Hukum kekekalan energi: energi selalu berubah wujud.'
),
(
  'k3-ipas-04-12', 'k3-ipas-04', 'choose_correct', 'Ketika kamu menggosok-gosokkan kedua telapak tanganmu dengan cepat di saat kedinginan, energi gerak tanganmu berubah menjadi energi...', '["Listrik","Cahaya","Panas","Bunyi"]'::jsonb, '"Panas"'::jsonb, 2, 10, 'Gesekan menimbulkan panas (kalor).'
),
(
  'k3-ipas-04-13', 'k3-ipas-04', 'choose_correct', 'Panel surya (Solar cell) yang dipasang di atap rumah bertujuan untuk...', '["Mencegah rumah bocor","Mengubah cahaya matahari menjadi energi listrik","Menghias atap","Membuat rumah menjadi dingin"]'::jsonb, '"Mengubah cahaya matahari menjadi energi listrik"'::jsonb, 2, 10, 'Solar panel adalah teknologi energi alternatif (terbarukan).'
),
(
  'k3-ipas-04-14', 'k3-ipas-04', 'choose_correct', 'Gitar akustik (tanpa listrik) yang dipetik senarnya akan mengubah energi gerak jari kita menjadi energi...', '["Panas","Listrik","Cahaya","Bunyi"]'::jsonb, '"Bunyi"'::jsonb, 2, 10, 'Getaran senar menghasilkan gelombang suara.'
),
(
  'k3-ipas-04-15', 'k3-ipas-04', 'choose_correct', 'Manakah yang merupakan sumber energi alternatif yang tidak akan habis (dapat diperbarui)?', '["Batu bara","Bensin","Gas Elpiji","Angin, Air, dan Cahaya Matahari"]'::jsonb, '"Angin, Air, dan Cahaya Matahari"'::jsonb, 2, 10, 'Batu bara dan bensin (fosil) akan habis, angin dan matahari selalu ada.'
),
(
  'k3-ipas-04-16', 'k3-ipas-04', 'choose_correct', 'PLTA (Pembangkit Listrik Tenaga Air) memanfaatkan derasnya air sungai/bendungan untuk memutar turbin. Perubahan energi utamanya adalah...', '["Energi Gerak (air) -> Energi Listrik","Energi Panas -> Energi Listrik","Energi Listrik -> Energi Gerak","Energi Kimia -> Energi Air"]'::jsonb, '"Energi Gerak (air) -> Energi Listrik"'::jsonb, 2, 10, 'Gerak air memutar generator listrik.'
),
(
  'k3-ipas-04-17', 'k3-ipas-04', 'choose_correct', 'Saat kita makan nasi, energi kimia di dalam nasi akan berpindah ke tubuh. Energi kimia tubuh itu kemudian kita gunakan untuk...', '["Mengubah diri menjadi batu","Melakukan aktivitas (Energi Gerak)","Menyala di tempat gelap","Meledak"]'::jsonb, '"Melakukan aktivitas (Energi Gerak)"'::jsonb, 2, 10, 'Energi kimia dari makanan berubah jadi gerak otot.'
),
(
  'k3-ipas-04-18', 'k3-ipas-04', 'choose_correct', 'Lampu LED di rumah mengubah energi listrik menjadi energi cahaya, namun bola lampunya tidak sepanas lampu bohlam kuning zaman dulu. Apa keuntungan lampu LED?', '["Lampu LED boros listrik","Lampu LED lebih menghemat energi karena sedikit sekali listrik yang terbuang menjadi panas","Lampu LED cahayanya redup","Lampu LED cepat putus"]'::jsonb, '"Lampu LED lebih menghemat energi karena sedikit sekali listrik yang terbuang menjadi panas"'::jsonb, 3, 10, 'Konversi listrik ke cahaya sangat efisien pada LED.'
),
(
  'k3-ipas-04-19', 'k3-ipas-04', 'choose_correct', 'Minyak bumi, batu bara, dan gas alam disebut bahan bakar fosil karena terbentuk dari...', '["Sisa-sisa tumbuhan dan hewan yang terkubur di perut bumi jutaan tahun lalu","Batu biasa yang dipanaskan di pabrik","Pohon karet zaman sekarang","Air laut yang membeku"]'::jsonb, '"Sisa-sisa tumbuhan dan hewan yang terkubur di perut bumi jutaan tahun lalu"'::jsonb, 3, 10, 'Fosil = jasad renik purba yang terperangkap tekanan dan suhu tinggi miliaran tahun.'
),
(
  'k3-ipas-04-20', 'k3-ipas-04', 'choose_correct', 'Apa akibatnya jika manusia terus memboroskan pemakaian listrik dan bahan bakar fosil tanpa berhemat?', '["Bumi akan semakin kaya","Bahan bakar akan habis dan pembakarannya menyebabkan polusi udara serta pemanasan global","Listrik akan menjadi murah","Udara akan semakin segar"]'::jsonb, '"Bahan bakar akan habis dan pembakarannya menyebabkan polusi udara serta pemanasan global"'::jsonb, 3, 10, 'Dua masalah utama bahan bakar fosil: tidak terbarukan & menyumbang gas rumah kaca.'
),
(
  'k3-ipas-05-01', 'k3-ipas-05', 'choose_correct', 'Lingkungan alam (ciptaan Tuhan) di sekitar kita contohnya adalah...', '["Rumah, jalan, dan jembatan","Hutan, gunung, dan sungai","Sekolah, pasar, dan rumah sakit","Mobil dan motor"]'::jsonb, '"Hutan, gunung, dan sungai"'::jsonb, 1, 10, 'Lingkungan alam terbentuk secara alami tanpa campur tangan manusia.'
),
(
  'k3-ipas-05-02', 'k3-ipas-05', 'choose_correct', 'Lingkungan buatan (dibuat oleh manusia) contohnya adalah...', '["Laut dan pantai","Danau dan air terjun","Taman kota, jalan raya, dan gedung","Gua dan hutan belantara"]'::jsonb, '"Taman kota, jalan raya, dan gedung"'::jsonb, 1, 10, 'Lingkungan buatan sengaja dibangun manusia untuk kebutuhannya.'
),
(
  'k3-ipas-05-03', 'k3-ipas-05', 'choose_correct', 'Keadaan udara pada suatu tempat yang tidak terlalu luas dan dalam waktu singkat (berubah-ubah setiap hari) disebut...', '["Iklim","Musim","Cuaca","Bencana"]'::jsonb, '"Cuaca"'::jsonb, 1, 10, 'Cuaca = kondisi sesaat (misal: pagi cerah, sore hujan).'
),
(
  'k3-ipas-05-04', 'k3-ipas-05', 'choose_correct', 'Simbol awan abu-abu tebal yang meneteskan air di televisi menandakan cuaca...', '["Cerah","Berawan","Mendung","Hujan"]'::jsonb, '"Hujan"'::jsonb, 1, 10, 'Awan abu-abu meneteskan air = simbol cuaca hujan.'
),
(
  'k3-ipas-05-05', 'k3-ipas-05', 'choose_correct', 'Pakaian tebal, jaket, dan payung sangat dibutuhkan saat cuaca...', '["Cerah terik","Panas","Hujan dan dingin","Berangin sepoi-sepoi"]'::jsonb, '"Hujan dan dingin"'::jsonb, 1, 10, 'Jaket menghangatkan tubuh dari hawa dingin musim hujan.'
),
(
  'k3-ipas-05-06', 'k3-ipas-05', 'choose_correct', 'Di negara Indonesia, secara umum hanya terdapat ... musim.', '["Satu (Hujan)","Dua (Kemarau dan Hujan)","Tiga (Salju, Gugur, Semi)","Empat (Semi, Panas, Gugur, Dingin)"]'::jsonb, '"Dua (Kemarau dan Hujan)"'::jsonb, 1, 10, 'Indonesia beriklim tropis sehingga hanya ada 2 musim.'
),
(
  'k3-ipas-05-07', 'k3-ipas-05', 'choose_correct', 'Musim di mana hujan jarang turun, sawah kekeringan, dan udara sangat panas disebut musim...', '["Hujan","Kemarau (Kering)","Gugur","Salju"]'::jsonb, '"Kemarau (Kering)"'::jsonb, 1, 10, 'Kemarau (dry season) = jarang curah hujan.'
),
(
  'k3-ipas-05-08', 'k3-ipas-05', 'choose_correct', 'Bencana alam yang sering melanda saat puncak musim hujan akibat sungai meluap dan selokan tersumbat sampah adalah...', '["Banjir","Kekeringan","Gunung meletus","Gempa bumi"]'::jsonb, '"Banjir"'::jsonb, 1, 10, 'Banjir disebabkan air tidak bisa terserap atau mengalir.'
),
(
  'k3-ipas-05-09', 'k3-ipas-05', 'choose_correct', 'Saat cuaca cerah dan angin bertiup cukup kencang, kegiatan yang asyik dimainkan anak-anak di lapangan luas adalah...', '["Menonton TV","Berenang di laut","Bermain layang-layang","Tidur"]'::jsonb, '"Bermain layang-layang"'::jsonb, 1, 10, 'Layang-layang butuh angin untuk terbang.'
),
(
  'k3-ipas-05-10', 'k3-ipas-05', 'choose_correct', 'Ketika ibu menjemur padi atau ikan asin agar cepat kering, ibu mengharapkan cuaca yang...', '["Mendung","Hujan","Berkabut","Panas cerah"]'::jsonb, '"Panas cerah"'::jsonb, 1, 10, 'Terik matahari menguapkan kadar air.'
),
(
  'k3-ipas-05-11', 'k3-ipas-05', 'choose_correct', 'Perbedaan utama antara Cuaca dan Musim adalah...', '["Cuaca sama dengan musim","Cuaca berubah-ubah setiap hari, sedangkan musim adalah pola cuaca yang berlangsung lama (berbulan-bulan)","Cuaca berlangsung berbulan-bulan, musim tiap hari ganti","Cuaca panas, musim hujan"]'::jsonb, '"Cuaca berubah-ubah setiap hari, sedangkan musim adalah pola cuaca yang berlangsung lama (berbulan-bulan)"'::jsonb, 2, 10, 'Musim periodenya bulanan, cuaca perhitungannya per jam/hari.'
),
(
  'k3-ipas-05-12', 'k3-ipas-05', 'choose_correct', 'Mengapa sawah dan kebun teh yang dibuat di lereng gunung/bukit bentuknya bertingkat-tingkat (terasering atau sengkedan)?', '["Agar terlihat indah dan mahal","Untuk menahan air hujan agar tanah tidak mudah longsor","Agar traktor bisa naik","Supaya burung tidak hinggap"]'::jsonb, '"Untuk menahan air hujan agar tanah tidak mudah longsor"'::jsonb, 2, 10, 'Terasering menghambat laju aliran air permukaan.'
),
(
  'k3-ipas-05-13', 'k3-ipas-05', 'choose_correct', 'Nelayan tradisional perahu layar memanfaatkan ... untuk pergi berlayar menangkap ikan ke tengah laut pada malam hari.', '["Angin darat (bertiup dari darat ke laut)","Angin laut (bertiup dari laut ke darat)","Angin puting beliung","Angin ribut"]'::jsonb, '"Angin darat (bertiup dari darat ke laut)"'::jsonb, 2, 10, 'Malam hari, daratan lebih cepat dingin dari laut, sehingga angin bertiup dari darat (suhu dingin) ke laut (suhu panas).'
),
(
  'k3-ipas-05-14', 'k3-ipas-05', 'choose_correct', 'Pekerjaan (profesi) apakah yang penghasilannya SANGAT bergantung pada kondisi cuaca dan musim?', '["Dokter dan Guru","Petani dan Nelayan","Karyawan kantor","Polisi"]'::jsonb, '"Petani dan Nelayan"'::jsonb, 2, 10, 'Pertanian butuh hujan/kemarau yang pas, nelayan terhalang ombak badai.'
),
(
  'k3-ipas-05-15', 'k3-ipas-05', 'choose_correct', 'Danau, waduk, dan waduk bendungan. Manakah dari ketiganya yang merupakan lingkungan ALAM (bukan buatan manusia)?', '["Semuanya alam","Semuanya buatan","Hanya Danau yang alami (terbentuk sendirinya oleh alam)","Hanya Waduk yang alami"]'::jsonb, '"Hanya Danau yang alami (terbentuk sendirinya oleh alam)"'::jsonb, 2, 10, 'Waduk / bendungan sengaja digali dan dibangun bendung cor oleh manusia.'
),
(
  'k3-ipas-05-16', 'k3-ipas-05', 'choose_correct', 'Pakaian berbahan katun yang tipis dan menyerap keringat paling nyaman dipakai saat musim...', '["Hujan","Salju","Kemarau (Panas terik)","Malam hari"]'::jsonb, '"Kemarau (Panas terik)"'::jsonb, 2, 10, 'Cuaca panas butuh pakaian sejuk.'
),
(
  'k3-ipas-05-17', 'k3-ipas-05', 'choose_correct', 'Awan mendung tebal berwarna gelap kehitaman yang biasanya membawa hujan deras dan petir disebut awan...', '["Kumulonimbus","Sirus (awan tipis seperti bulu)","Kabut","Awan permen kapas"]'::jsonb, '"Kumulonimbus"'::jsonb, 2, 10, 'Awan kumulonimbus vertikal tinggi membawa badai.'
),
(
  'k3-ipas-05-18', 'k3-ipas-05', 'choose_correct', 'Di beberapa negara bagian Eropa dan Amerika terdapat 4 musim. Ketika daun-daun berubah warna menjadi kuning keemasan lalu rontok berjatuhan ke tanah, negara tersebut sedang mengalami musim...', '["Musim Semi (Spring)","Musim Panas (Summer)","Musim Gugur (Autumn/Fall)","Musim Dingin (Winter)"]'::jsonb, '"Musim Gugur (Autumn/Fall)"'::jsonb, 3, 10, 'Pohon merontokkan daun sebagai persiapan menghemat energi sebelum musim dingin tiba.'
),
(
  'k3-ipas-05-19', 'k3-ipas-05', 'choose_correct', 'Indonesia terletak di garis Khatulistiwa (Equator). Keistimewaan letak ini membuat Indonesia...', '["Selalu tertutup salju","Mendapatkan sinar matahari sepanjang tahun dan tidak memiliki musim dingin","Mengalami malam 24 jam penuh di bulan tertentu","Bebas dari gempa"]'::jsonb, '"Mendapatkan sinar matahari sepanjang tahun dan tidak memiliki musim dingin"'::jsonb, 3, 10, 'Khatulistiwa mendapat intensitas matahari stabil, maka beriklim tropis.'
),
(
  'k3-ipas-05-20', 'k3-ipas-05', 'choose_correct', 'BMKG adalah lembaga pemerintah yang bertugas memberikan informasi peringatan dini tentang gempa dan prakiraan cuaca. BMKG singkatan dari...', '["Badan Mencari Keselamatan Gempa","Badan Meteorologi, Klimatologi, dan Geofisika","Bina Masyarakat Kuat Gempa","Badan Menyelidiki Keadaan Gunung"]'::jsonb, '"Badan Meteorologi, Klimatologi, dan Geofisika"'::jsonb, 3, 10, 'Meteorologi (cuaca), Klimatologi (Iklim), Geofisika (Gempa bumi).'
),
(
  'k3-ipas-06-01', 'k3-ipas-06', 'choose_correct', 'Manusia tidak bisa hidup sendiri dan selalu membutuhkan bantuan orang lain. Oleh karena itu manusia disebut makhluk...', '["Individu","Sosial","Gaib","Langka"]'::jsonb, '"Sosial"'::jsonb, 1, 10, 'Sosial berarti berhubungan bermasyarakat.'
),
(
  'k3-ipas-06-02', 'k3-ipas-06', 'choose_correct', 'Kelompok masyarakat yang terkecil adalah...', '["Sekolah","Keluarga","RT (Rukun Tetangga)","Negara"]'::jsonb, '"Keluarga"'::jsonb, 1, 10, 'Keluarga inti adalah fondasi masyarakat.'
),
(
  'k3-ipas-06-03', 'k3-ipas-06', 'choose_correct', 'Aturan, kebiasaan, atau tata krama yang disepakati dan ditaati bersama oleh warga dalam masyarakat disebut...', '["Norma / Aturan","Hukuman","Hadiah","Kemerdekaan"]'::jsonb, '"Norma / Aturan"'::jsonb, 1, 10, 'Norma menjaga ketertiban masyarakat.'
),
(
  'k3-ipas-06-04', 'k3-ipas-06', 'choose_correct', 'Gotong royong membersihkan selokan di desa biasanya dilakukan pada hari libur, tujuannya agar lingkungan menjadi...', '["Semakin kotor","Sempit","Bersih dan sehat serta mencegah banjir","Panas"]'::jsonb, '"Bersih dan sehat serta mencegah banjir"'::jsonb, 1, 10, 'Kerja bakti bersama meringankan tugas kebersihan lingkungan.'
),
(
  'k3-ipas-06-05', 'k3-ipas-06', 'choose_correct', 'Jika kamu berjalan melewati sekumpulan bapak-bapak yang sedang duduk, norma kesopanan yang harus kamu lakukan adalah...', '["Berlari kencang","Berjalan membungkuk sedikit sambil berkata \"Permisi\"","Menutup wajah","Menendang kakinya"]'::jsonb, '"Berjalan membungkuk sedikit sambil berkata \"Permisi\""'::jsonb, 1, 10, 'Sikap permisi (numpang lewat) adalah adab kesopanan budaya kita.'
),
(
  'k3-ipas-06-06', 'k3-ipas-06', 'choose_correct', 'Sikap yang harus ditunjukkan saat temanmu yang berbeda agama sedang beribadah adalah...', '["Toleransi (menghargai dan tidak mengganggu)","Mengejeknya","Ikut campur","Marah"]'::jsonb, '"Toleransi (menghargai dan tidak mengganggu)"'::jsonb, 1, 10, 'Kerukunan masyarakat dibangun dari toleransi.'
),
(
  'k3-ipas-06-07', 'k3-ipas-06', 'choose_correct', 'Saat ada warga (tetangga) yang meninggal dunia atau sakit parah, kewajiban warga lainnya adalah...', '["Mengadakan pesta","Menjenguk (menengok) dan berbela sungkawa/membantu","Pura-pura tidak tahu","Pergi liburan"]'::jsonb, '"Menjenguk (menengok) dan berbela sungkawa/membantu"'::jsonb, 1, 10, 'Sikap empati dan peduli terhadap tetangga yang berduka.'
),
(
  'k3-ipas-06-08', 'k3-ipas-06', 'choose_correct', 'Siskamling atau ronda malam yang dilakukan oleh bapak-bapak di pos kamling bertujuan untuk...', '["Mencari uang","Tidur di luar rumah","Menjaga keamanan dan ketertiban lingkungan kampung dari pencuri","Bermain kartu semalaman"]'::jsonb, '"Menjaga keamanan dan ketertiban lingkungan kampung dari pencuri"'::jsonb, 1, 10, 'Sistem Keamanan Keliling.'
),
(
  'k3-ipas-06-09', 'k3-ipas-06', 'choose_correct', 'Norma hukum adalah aturan yang dibuat oleh Negara. Jika kita melanggar lampu merah (norma hukum lalu lintas), sanksi/akibatnya adalah...', '["Ditegur saja","Mendapat sanksi tegas seperti denda (tilang) oleh polisi","Mendapat hadiah","Dipuji"]'::jsonb, '"Mendapat sanksi tegas seperti denda (tilang) oleh polisi"'::jsonb, 1, 10, 'Hukum bersifat memaksa dan ada hukuman nyatanya.'
),
(
  'k3-ipas-06-10', 'k3-ipas-06', 'choose_correct', 'Kepala daerah yang memimpin sebuah desa disebut...', '["Presiden","Gubernur","Kepala Desa / Kepala Kelurahan","Camat"]'::jsonb, '"Kepala Desa / Kepala Kelurahan"'::jsonb, 1, 10, 'Pemerintahan tingkat desa dipimpin Kades/Lurah.'
),
(
  'k3-ipas-06-11', 'k3-ipas-06', 'choose_correct', 'Di lingkungan RT (Rukun Tetangga), setiap rumah memiliki kepala keluarga (KK). Kumpulan dari beberapa RT akan membentuk satu...', '["RW (Rukun Warga)","Kecamatan","Provinsi","Negara"]'::jsonb, '"RW (Rukun Warga)"'::jsonb, 2, 10, 'RT adalah unit di bawah RW.'
),
(
  'k3-ipas-06-12', 'k3-ipas-06', 'choose_correct', 'Berbicara tidak sopan atau kasar kepada orang yang lebih tua adalah bentuk pelanggaran terhadap norma...', '["Hukum negara","Kesopanan (tata krama)","Agama","Lalu Lintas"]'::jsonb, '"Kesopanan (tata krama)"'::jsonb, 2, 10, 'Norma kesopanan bersumber dari kebiasaan pergaulan masyarakat.'
),
(
  'k3-ipas-06-13', 'k3-ipas-06', 'choose_correct', 'Sanksi bagi orang yang melanggar norma kesopanan dan kesusilaan (kebiasaan masyarakat) biasanya berupa...', '["Penjara seumur hidup","Dikucilkan, dicemooh, atau ditegur oleh masyarakat sekitar","Denda ratusan juta","Dihukum gantung"]'::jsonb, '"Dikucilkan, dicemooh, atau ditegur oleh masyarakat sekitar"'::jsonb, 2, 10, 'Sanksi sosial adalah hukuman utama norma kesopanan.'
),
(
  'k3-ipas-06-14', 'k3-ipas-06', 'choose_correct', 'Musyawarah mufakat di balai desa bertujuan untuk...', '["Mencari siapa yang paling hebat","Mengadu domba warga","Menyelesaikan masalah bersama secara adil tanpa kekerasan","Memaksa kehendak lurah"]'::jsonb, '"Menyelesaikan masalah bersama secara adil tanpa kekerasan"'::jsonb, 2, 10, 'Musyawarah adalah penerapan sila ke-4 Pancasila.'
),
(
  'k3-ipas-06-15', 'k3-ipas-06', 'choose_correct', 'Kewajiban seorang anak (siswa) di dalam lingkungan masyarakat yang paling tepat adalah...', '["Bekerja mencari uang untuk desa","Membuang sampah pada tempatnya dan bersikap sopan kepada tetangga","Mengatur bapak-bapak ronda","Menjadi polisi"]'::jsonb, '"Membuang sampah pada tempatnya dan bersikap sopan kepada tetangga"'::jsonb, 2, 10, 'Anak-anak berpartisipasi dengan menjaga sikap dan kebersihan.'
),
(
  'k3-ipas-06-16', 'k3-ipas-06', 'choose_correct', 'Pemilu (Pemilihan Umum) atau Pilkades (Pemilihan Kepala Desa) adalah kegiatan yang diikuti oleh orang dewasa. Ini merupakan cerminan sikap...', '["Gotong royong","Demokrasi (memilih pemimpin secara adil)","Toleransi","Pendidikan"]'::jsonb, '"Demokrasi (memilih pemimpin secara adil)"'::jsonb, 2, 10, 'Rakyat berhak memilih pemimpinnya (voting).'
),
(
  'k3-ipas-06-17', 'k3-ipas-06', 'choose_correct', 'Pasar tradisional sangat penting dalam masyarakat. Fungsi pasar bagi masyarakat adalah sebagai tempat...', '["Beribadah","Belajar menulis","Pertemuan penjual dan pembeli untuk memenuhi kebutuhan ekonomi","Berobat sakit"]'::jsonb, '"Pertemuan penjual dan pembeli untuk memenuhi kebutuhan ekonomi"'::jsonb, 2, 10, 'Pusat interaksi ekonomi masyarakat lokal.'
),
(
  'k3-ipas-06-18', 'k3-ipas-06', 'choose_correct', 'Pajak (seperti PBB / Pajak Bumi dan Bangunan) dibayarkan oleh warga kepada pemerintah. Uang pajak ini nantinya digunakan pemerintah untuk...', '["Membangun fasilitas umum seperti sekolah, jalan raya, dan rumah sakit","Diberikan kepada warga negara asing","Disimpan saja selamanya","Diberikan sebagai hadiah ulang tahun pejabat"]'::jsonb, '"Membangun fasilitas umum seperti sekolah, jalan raya, dan rumah sakit"'::jsonb, 3, 10, 'Pajak dari rakyat dikembalikan lagi ke rakyat dalam wujud fasilitas infrastruktur.'
),
(
  'k3-ipas-06-19', 'k3-ipas-06', 'choose_correct', 'Tradisi "Siskamling" (ronda malam) dan "Kerja Bakti" di Indonesia secara sosiologis mampu meningkatkan Kohesi Sosial warga. Apa arti kohesi sosial secara sederhana?', '["Perpecahan yang parah antar warga","Jarak antar rumah yang makin jauh","Kerukunan, persatuan, dan rasa saling percaya (ikatan yang kuat) antar tetangga","Saling curiga"]'::jsonb, '"Kerukunan, persatuan, dan rasa saling percaya (ikatan yang kuat) antar tetangga"'::jsonb, 3, 10, 'Kerja bareng memupuk keakraban (kohesi).'
),
(
  'k3-ipas-06-20', 'k3-ipas-06', 'choose_correct', 'Perbedaan utama antara Norma Agama dan Norma Hukum adalah dari sumber dan sanksinya. Yaitu...', '["Hukum bersumber dari Tuhan, Agama bersumber dari Polisi","Agama bersumber dari Tuhan dengan sanksi dosa (di akhirat), Hukum bersumber dari Negara dengan sanksi tegas di dunia (penjara/denda)","Keduanya sama persis tanpa beda","Agama tidak ada aturannya"]'::jsonb, '"Agama bersumber dari Tuhan dengan sanksi dosa (di akhirat), Hukum bersumber dari Negara dengan sanksi tegas di dunia (penjara/denda)"'::jsonb, 3, 10, 'Ciri khas norma: sumber dan wujud hukumannya.'
),
(
  'k3-ipas-07-01', 'k3-ipas-07', 'choose_correct', 'Kebiasaan, tarian, bahasa, dan makanan khas yang diwariskan turun-temurun oleh leluhur di sebuah daerah disebut...', '["Teknologi","Kearifan Lokal / Budaya Daerah","Sains","Hukum Negara"]'::jsonb, '"Kearifan Lokal / Budaya Daerah"'::jsonb, 1, 10, 'Tradisi lokal adalah kekayaan budaya suatu tempat.'
),
(
  'k3-ipas-07-02', 'k3-ipas-07', 'choose_correct', 'Alat musik tradisional dari Jawa Barat yang dimainkan dengan cara digoyangkan dan terbuat dari bambu adalah...', '["Gamelan","Angklung","Sasando","Tifa"]'::jsonb, '"Angklung"'::jsonb, 1, 10, 'Angklung adalah ciri khas budaya Sunda.'
),
(
  'k3-ipas-07-03', 'k3-ipas-07', 'choose_correct', 'Rendang adalah makanan khas lezat yang berasal dari kampung halaman saudara kita di...', '["Papua","Sumatera Barat (Padang / Minangkabau)","Bali","DKI Jakarta"]'::jsonb, '"Sumatera Barat (Padang / Minangkabau)"'::jsonb, 1, 10, 'Rendang daging sapi terkenal dari tanah Minang.'
),
(
  'k3-ipas-07-04', 'k3-ipas-07', 'choose_correct', 'Untuk menentukan letak suatu desa atau arah kiblat masjid, kita perlu memahami 4 Arah Mata Angin utama. Arah tempat terbitnya matahari adalah...', '["Timur","Barat","Utara","Selatan"]'::jsonb, '"Timur"'::jsonb, 1, 10, 'Matahari terbit di timur.'
),
(
  'k3-ipas-07-05', 'k3-ipas-07', 'choose_correct', 'Arah tempat terbenamnya (tenggelam) matahari di sore hari adalah...', '["Timur","Barat","Utara","Selatan"]'::jsonb, '"Barat"'::jsonb, 1, 10, 'Matahari bergerak semu dari timur ke barat.'
),
(
  'k3-ipas-07-06', 'k3-ipas-07', 'choose_correct', 'Jika kamu berdiri merentangkan tangan. Tangan KANAN menunjuk ke arah Timur (tempat matahari terbit), maka wajahmu menghadap ke arah...', '["Selatan","Barat","Timur","Utara"]'::jsonb, '"Utara"'::jsonb, 1, 10, 'Utara ada di depan, Selatan di belakang, Timur di kanan, Barat di kiri.'
),
(
  'k3-ipas-07-07', 'k3-ipas-07', 'choose_correct', 'Alat ajaib berbentuk jarum penunjuk berbahan magnet yang selalu menunjuk arah Utara dan Selatan disebut...', '["Termometer","Penggaris","Kompas","Jam pasir"]'::jsonb, '"Kompas"'::jsonb, 1, 10, 'Kompas digunakan oleh petualang/pelaut.'
),
(
  'k3-ipas-07-08', 'k3-ipas-07', 'choose_correct', 'Tari Saman yang sangat rancak dan dilakukan sambil duduk berbaris berhimpitan berasal dari provinsi...', '["Aceh","Jawa Tengah","Kalimantan Timur","Maluku"]'::jsonb, '"Aceh"'::jsonb, 1, 10, 'Tari Saman adalah warisan budaya Gayo, Aceh.'
),
(
  'k3-ipas-07-09', 'k3-ipas-07', 'choose_correct', 'Batik adalah kain tradisional asli Indonesia yang proses pembuatannya digambar (dicanting) menggunakan bahan tahan air bernama...', '["Cat air","Malam (lilin khusus batik)","Lem tembak","Spidol"]'::jsonb, '"Malam (lilin khusus batik)"'::jsonb, 1, 10, 'Lilin (malam) menahan warna agar pola terbentuk.'
),
(
  'k3-ipas-07-10', 'k3-ipas-07', 'choose_correct', 'Cerita "Malin Kundang" yang dikutuk menjadi batu oleh ibunya adalah cerita rakyat legendaris (dongeng) yang berasal dari daerah...', '["Sumatera Barat","Jawa Timur","Papua","Bali"]'::jsonb, '"Sumatera Barat"'::jsonb, 1, 10, 'Legenda Malin Kundang kental di pantai Air Manis, Padang.'
),
(
  'k3-ipas-07-11', 'k3-ipas-07', 'choose_correct', 'Pada peta atau denah sederhana, arah UTARA selalu digambarkan menunjuk ke arah bagian...', '["Bawah peta","Atas peta","Kiri peta","Kanan peta"]'::jsonb, '"Atas peta"'::jsonb, 2, 10, 'Standar kartografi dunia menetapkan Utara di atas.'
),
(
  'k3-ipas-07-12', 'k3-ipas-07', 'choose_correct', 'Jika rumah Budi berada di sebelah Selatan sekolah, dan Budi ingin berangkat ke sekolah. Ke arah manakah Budi harus berjalan?', '["Selatan","Barat","Timur","Utara"]'::jsonb, '"Utara"'::jsonb, 2, 10, 'Jika Budi dari Selatan menuju titik tengah (sekolah), berarti ia harus berjalan menuju Utara.'
),
(
  'k3-ipas-07-13', 'k3-ipas-07', 'choose_correct', 'Rumah adat Tongkonan yang berbentuk menyerupai perahu atau tanduk kerbau menjulang adalah rumah tradisional dari daerah...', '["Tana Toraja (Sulawesi Selatan)","Suku Dani (Papua)","Suku Dayak (Kalimantan)","Suku Minang (Sumatera)"]'::jsonb, '"Tana Toraja (Sulawesi Selatan)"'::jsonb, 2, 10, 'Tongkonan ikonik dengan atap tanduk melengkungnya.'
),
(
  'k3-ipas-07-14', 'k3-ipas-07', 'choose_correct', 'Arah antara Timur dan Selatan disebut...', '["Barat Laut","Timur Laut","Tenggara","Barat Daya"]'::jsonb, '"Tenggara"'::jsonb, 2, 10, 'Timur - Tenggara - Selatan - Barat Daya - Barat - Barat Laut - Utara - Timur Laut.'
),
(
  'k3-ipas-07-15', 'k3-ipas-07', 'choose_correct', 'Senjata tradisional suku Dayak yang bentuknya panjang dan dihiasi ukiran khas disebut...', '["Keris","Mandau","Clurit","Rencong"]'::jsonb, '"Mandau"'::jsonb, 2, 10, 'Mandau kebanggaan suku Dayak, Kalimantan.'
),
(
  'k3-ipas-07-16', 'k3-ipas-07', 'choose_correct', 'Di beberapa daerah di Indonesia, ada kearifan lokal berupa larangan menangkap ikan di waktu atau tempat tertentu demi menjaga populasi ikan (misalnya "Sasi" di Maluku). Tujuan utama tradisi ini secara IPAS adalah...', '["Biar penduduk kelaparan","Biar ikan berubah jadi emas","Menjaga kelestarian alam dan keseimbangan ekosistem (konservasi)","Menakuti wisatawan"]'::jsonb, '"Menjaga kelestarian alam dan keseimbangan ekosistem (konservasi)"'::jsonb, 2, 10, 'Kearifan lokal sejatinya sering berisi pelestarian alam yang dibalut aturan adat.'
),
(
  'k3-ipas-07-17', 'k3-ipas-07', 'choose_correct', 'Cerita rakyat tentang terjadinya sebuah tempat, seperti "Sangkuriang" atau "Terjadinya Danau Toba", dalam pelajaran bahasa/budaya disebut...', '["Fabel (cerita hewan)","Legenda (cerita asal usul tempat/benda)","Mitos (cerita dewa/hantu)","Sejarah (fakta otentik)"]'::jsonb, '"Legenda (cerita asal usul tempat/benda)"'::jsonb, 2, 10, 'Legenda menceritakan bagaimana suatu tempat ajaib terbentuk.'
),
(
  'k3-ipas-07-18', 'k3-ipas-07', 'choose_correct', 'Nenek moyang pelaut Indonesia zaman dahulu mengarungi samudra pada malam hari tanpa kompas. Mereka mengetahui arah mata angin dengan berpatokan pada...', '["Suara ikan paus","Bintang-bintang di langit (seperti Rasi Bintang Pari untuk Selatan)","Melihat bulan membesar","Merasakan air laut"]'::jsonb, '"Bintang-bintang di langit (seperti Rasi Bintang Pari untuk Selatan)"'::jsonb, 3, 10, 'Navigasi astronomi adalah kearifan kelautan kuno.'
),
(
  'k3-ipas-07-19', 'k3-ipas-07', 'choose_correct', 'Pada sebuah denah, tertulis: Balai Desa ada di sebelah Barat Laut dari Alun-Alun. Jika kamu berdiri di Balai Desa menghadap ke Alun-Alun, kamu sedang menghadap ke arah...', '["Tenggara","Timur Laut","Barat Daya","Utara"]'::jsonb, '"Tenggara"'::jsonb, 3, 10, 'Arah kebalikan dari Barat Laut adalah Tenggara.'
),
(
  'k3-ipas-07-20', 'k3-ipas-07', 'choose_correct', 'Gudeg Yogyakarta (manis), Rendang Padang (pedas berbumbu pekat), dan Papeda Papua (sagu hambar berkuah ikan kuning). Perbedaan kearifan kuliner tiap daerah ini SANGAT DITENTUKAN oleh faktor IPAS apa di masa lalu?', '["Surat perintah presiden zaman dulu","Kondisi geografis (alam) daerah tersebut yang menentukan tumbuhan/rempah apa yang bisa tumbuh dan ketersediaan laut/hutan","Kesalahan resep yang berulang-ulang","Perintah tukang sihir"]'::jsonb, '"Kondisi geografis (alam) daerah tersebut yang menentukan tumbuhan/rempah apa yang bisa tumbuh dan ketersediaan laut/hutan"'::jsonb, 3, 10, 'Geografi dan flora/fauna endemik mendikte bahan pokok makanan tradisional.'
),
(
  'k3-ipas-08-01', 'k3-ipas-08', 'choose_correct', 'Wilayah daratan yang permukaannya sangat tinggi, menjulang, dan biasanya puncaknya runcing (serta udaranya dingin) disebut...', '["Pantai","Pegunungan / Gunung","Dataran rendah","Sungai"]'::jsonb, '"Pegunungan / Gunung"'::jsonb, 1, 10, 'Gunung memiliki ketinggian di atas 600 mdpl (meter dari permukaan laut).'
),
(
  'k3-ipas-08-02', 'k3-ipas-08', 'choose_correct', 'Wilayah daratan yang luas dan datar, yang ketinggiannya rendah atau sejajar dengan laut (tempat biasanya ada kota besar dan sawah) disebut...', '["Dataran tinggi","Pegunungan","Dataran rendah","Lembah"]'::jsonb, '"Dataran rendah"'::jsonb, 1, 10, 'Pusat pemerintahan dan persawahan irigasi ada di dataran rendah.'
),
(
  'k3-ipas-08-03', 'k3-ipas-08', 'choose_correct', 'Batas langsung antara wilayah daratan dan lautan (berpasir) disebut...', '["Sungai","Danau","Pantai","Gua"]'::jsonb, '"Pantai"'::jsonb, 1, 10, 'Pantai adalah tepian laut.'
),
(
  'k3-ipas-08-04', 'k3-ipas-08', 'choose_correct', 'Perairan buatan atau cekungan besar di daratan yang digenangi air (bisa buatan atau alam) dengan tepi dikelilingi daratan disebut...', '["Laut","Samudra","Danau","Pantai"]'::jsonb, '"Danau"'::jsonb, 1, 10, 'Danau seperti Danau Toba ada di tengah daratan.'
),
(
  'k3-ipas-08-05', 'k3-ipas-08', 'choose_correct', 'Air yang mengalir memanjang dari tempat yang tinggi (pegunungan) menuju ke tempat yang rendah dan berakhir di laut disebut...', '["Danau","Sungai","Rawa","Sumur"]'::jsonb, '"Sungai"'::jsonb, 1, 10, 'Sungai (river) mengalirkan air permukaan.'
),
(
  'k3-ipas-08-06', 'k3-ipas-08', 'choose_correct', 'Kumpulan air asin yang sangat luas memisahkan pulau-pulau di Indonesia disebut...', '["Kolam","Danau","Sungai","Laut / Samudra"]'::jsonb, '"Laut / Samudra"'::jsonb, 1, 10, 'Indonesia adalah negara maritim yang dikelilingi laut luas.'
),
(
  'k3-ipas-08-07', 'k3-ipas-08', 'choose_correct', 'Gambar (lembaran) yang berisi gambar permukaan bumi, pulau-pulau, lautan, dan batas negara dilihat dari atas disebut...', '["Kamus","Peta","Lukisan","Foto rontgen"]'::jsonb, '"Peta"'::jsonb, 1, 10, 'Peta adalah representasi 2D permukaan bumi.'
),
(
  'k3-ipas-08-08', 'k3-ipas-08', 'choose_correct', 'Dalam sebuah Peta dunia (peta berwarna), wilayah LAUTAN dan perairan selalu diberi warna...', '["Hijau","Kuning","Cokelat","Biru"]'::jsonb, '"Biru"'::jsonb, 1, 10, 'Warna biru adalah standar kartografi untuk air.'
),
(
  'k3-ipas-08-09', 'k3-ipas-08', 'choose_correct', 'Dalam Peta berwarna, wilayah dataran rendah (hutan/persawahan) biasanya disimbolkan dengan warna...', '["Biru","Cokelat","Putih","Hijau"]'::jsonb, '"Hijau"'::jsonb, 1, 10, 'Hijau menandakan elevasi rendah atau vegetasi tebal.'
),
(
  'k3-ipas-08-10', 'k3-ipas-08', 'choose_correct', 'Gunung tertinggi di pulau Jawa (contoh gunung api aktif terkenal) adalah...', '["Gunung Semeru / Merapi","Gunung Jayawijaya","Gunung Rinjani","Gunung Kerinci"]'::jsonb, '"Gunung Semeru / Merapi"'::jsonb, 1, 10, 'Semeru adalah puncak tertinggi pulau Jawa. Merapi adalah yang paling aktif.'
),
(
  'k3-ipas-08-11', 'k3-ipas-08', 'choose_correct', 'Penduduk yang tinggal di wilayah dataran tinggi (pegunungan bersuhu dingin) sebagian besar bermata pencaharian sebagai...', '["Nelayan","Petani sayur (seperti kubis, wortel, teh) dan peternak sapi perah","Petambak garam","Pencari kerang"]'::jsonb, '"Petani sayur (seperti kubis, wortel, teh) dan peternak sapi perah"'::jsonb, 2, 10, 'Suhu sejuk cocok untuk hortikultura dan perkebunan teh/apel.'
),
(
  'k3-ipas-08-12', 'k3-ipas-08', 'choose_correct', 'Penduduk yang tinggal di wilayah daerah pesisir pantai sebagian besar bekerja sebagai...', '["Petani teh","Nelayan pencari ikan dan petani tambak","Pembuat mobil","Penebang pohon pinus"]'::jsonb, '"Nelayan pencari ikan dan petani tambak"'::jsonb, 2, 10, 'Ekonomi pesisir bergantung pada hasil laut.'
),
(
  'k3-ipas-08-13', 'k3-ipas-08', 'choose_correct', 'Negara Indonesia disebut sebagai "Negara Kepulauan" (Negara Maritim). Apa maksudnya?', '["Negara yang tidak punya laut","Negara yang hanya terdiri dari satu pulau besar","Negara yang terdiri dari ribuan pulau yang dikelilingi oleh lautan luas","Negara yang mengambang di awan"]'::jsonb, '"Negara yang terdiri dari ribuan pulau yang dikelilingi oleh lautan luas"'::jsonb, 2, 10, 'Indonesia punya > 17.000 pulau (Nusantara).'
),
(
  'k3-ipas-08-14', 'k3-ipas-08', 'choose_correct', 'Warna COKELAT TUA dan ORANYE/MERAH pada peta timbul (peta topografi) melambangkan daerah...', '["Dataran rendah","Laut dalam","Dataran tinggi dan Pegunungan terjal","Sungai besar"]'::jsonb, '"Dataran tinggi dan Pegunungan terjal"'::jsonb, 2, 10, 'Semakin cokelat pekat, semakin tinggi elevasinya.'
),
(
  'k3-ipas-08-15', 'k3-ipas-08', 'choose_correct', 'Legenda Peta (keterangan simbol) sangat penting karena...', '["Untuk hiasan agar peta bagus","Menjelaskan arti gambar/simbol, garis, dan warna yang ada di dalam peta agar mudah dibaca","Menceritakan dongeng Malin Kundang","Mencatat nama pembuatnya"]'::jsonb, '"Menjelaskan arti gambar/simbol, garis, dan warna yang ada di dalam peta agar mudah dibaca"'::jsonb, 2, 10, 'Legenda adalah "kamus" membaca peta.'
),
(
  'k3-ipas-08-16', 'k3-ipas-08', 'choose_correct', 'Simbol berbentuk "Segitiga Merah" di dalam legenda peta topografi Indonesia melambangkan apa?', '["Ibukota negara","Bandar udara","Gunung berapi aktif","Danau"]'::jsonb, '"Gunung berapi aktif"'::jsonb, 2, 10, 'Segitiga hitam (gunung mati), segitiga merah (gunung api aktif).'
),
(
  'k3-ipas-08-17', 'k3-ipas-08', 'choose_correct', 'Apa nama gunung bersalju abadi yang ada di ujung timur Indonesia (Provinsi Papua)?', '["Gunung Merapi","Gunung Bromo","Puncak Jaya (Gunung Jayawijaya)","Gunung Agung"]'::jsonb, '"Puncak Jaya (Gunung Jayawijaya)"'::jsonb, 2, 10, 'Puncak Jaya (Cartstensz Pyramid) satu-satunya gletser tropis RI.'
),
(
  'k3-ipas-08-18', 'k3-ipas-08', 'choose_correct', 'Daratan yang menjorok (masuk) ke laut (seperti telunjuk yang maju ke air) disebut Tanjung atau Semenanjung. Kebalikannya, bagian laut yang menjorok (masuk) menembus daratan disebut...', '["Selat","Teluk","Samudra","Palung"]'::jsonb, '"Teluk"'::jsonb, 3, 10, 'Teluk adalah perairan yang menjorok ke daratan (sangat aman untuk pelabuhan berlabuh ombaknya tenang).'
),
(
  'k3-ipas-08-19', 'k3-ipas-08', 'choose_correct', 'Sebuah Peta memiliki skala 1 : 1.000.000 (satu berbanding satu juta). Apa makna dari rasio skala tersebut secara sederhana bagi pembaca peta?', '["Peta itu harganya 1 juta rupiah","Setiap 1 cm di peta sama panjangnya dengan 1.000.000 cm (atau 10 kilometer) di dunia aslinya/nyatanya","Peta itu dibuat dalam waktu 1 juta jam","Ada 1 juta pulau di sana"]'::jsonb, '"Setiap 1 cm di peta sama panjangnya dengan 1.000.000 cm (atau 10 kilometer) di dunia aslinya/nyatanya"'::jsonb, 3, 10, 'Skala adalah perbandingan jarak peta vs jarak sebenarnya.'
),
(
  'k3-ipas-08-20', 'k3-ipas-08', 'choose_correct', 'Wilayah pertemuan air tawar dari sungai dan air asin dari laut di hilir sungai (muara) menciptakan ekosistem air payau. Tumbuhan pelindung pantai yang sangat penting dan hidup lebat di zona ini adalah...', '["Pohon Jati","Hutan Bakau (Mangrove)","Pohon Kaktus","Pohon Apel"]'::jsonb, '"Hutan Bakau (Mangrove)"'::jsonb, 3, 10, 'Mangrove mencegah abrasi ombak dan menjadi pembibitan alami biota laut.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
