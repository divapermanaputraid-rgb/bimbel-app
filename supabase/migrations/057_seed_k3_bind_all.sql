
-- Migration: 057_seed_k3_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k3-bind-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k3-bind-01-01', 'k3-bind-01', 'choose_correct', 'Permainan tradisional yang dimainkan beregu dan melatih kerja sama saling menjaga benteng adalah...', '["Gobak sodor / bentengan","Layang-layang","Bermain kelereng","Lompat tali"]'::jsonb, '"Gobak sodor / bentengan"'::jsonb, 1, 10, 'Gobak sodor (bentengan) adalah permainan tim yang menjaga batas wilayah.'
),
(
  'k3-bind-01-02', 'k3-bind-01', 'choose_correct', 'Bermain bersama teman-teman terasa menyenangkan jika kita mematuhi...', '["Orang asing","Aturan bermain","Teman yang curang","Keinginan diri sendiri"]'::jsonb, '"Aturan bermain"'::jsonb, 1, 10, 'Aturan dibuat agar permainan adil dan menyenangkan bagi semua.'
),
(
  'k3-bind-01-03', 'k3-bind-01', 'choose_correct', 'Kata "Main" jika ditambah imbuhan ber- menjadi...', '["Bermain","Memain","Pemaint","Mainan"]'::jsonb, '"Bermain"'::jsonb, 1, 10, 'ber- + main = bermain.'
),
(
  'k3-bind-01-04', 'k3-bind-01', 'choose_correct', 'Jika kamu kalah dalam sebuah permainan, sikap yang benar adalah...', '["Marah-marah","Menerima kekalahan dan memberi selamat kepada yang menang (sportif)","Menangis keras","Berhenti bermain selamanya"]'::jsonb, '"Menerima kekalahan dan memberi selamat kepada yang menang (sportif)"'::jsonb, 1, 10, 'Sikap ini disebut lapang dada atau sportif.'
),
(
  'k3-bind-01-05', 'k3-bind-01', 'choose_correct', 'Sikap yang TIDAK boleh dilakukan saat bermain adalah...', '["Curang","Bekerja sama","Tertawa","Bergantian"]'::jsonb, '"Curang"'::jsonb, 1, 10, 'Curang merugikan teman dan merusak keseruan bermain.'
),
(
  'k3-bind-01-06', 'k3-bind-01', 'choose_correct', 'Untuk permainan tarik tambang, sikap utama yang dibutuhkan antar anggota tim adalah...', '["Saling menyalahkan","Kerja sama (kekompakan)","Bermalas-malasan","Mendominasi"]'::jsonb, '"Kerja sama (kekompakan)"'::jsonb, 1, 10, 'Tarik tambang adalah adu kekuatan dan kekompakan menarik bersama-sama.'
),
(
  'k3-bind-01-07', 'k3-bind-01', 'choose_correct', 'Lawan kata dari "Menang" adalah...', '["Kalah","Seri","Hebat","Bosan"]'::jsonb, '"Kalah"'::jsonb, 1, 10, 'Kalah berlawanan dengan menang.'
),
(
  'k3-bind-01-08', 'k3-bind-01', 'choose_correct', 'Kata depan pada kalimat "Kita bermain ... lapangan" yang tepat adalah...', '["Ke","Di","Dari","Oleh"]'::jsonb, '"Di"'::jsonb, 1, 10, 'Di menunjukkan tempat keberadaan.'
),
(
  'k3-bind-01-09', 'k3-bind-01', 'choose_correct', 'Permainan yang menggunakan papan kayu dengan lubang-lubang dan biji (biasanya cangkang kerang/biji sawo) disebut...', '["Catur","Congklak (Dakon)","Gasing","Engklek"]'::jsonb, '"Congklak (Dakon)"'::jsonb, 1, 10, 'Congklak dimainkan 2 orang dengan memindahkan biji-bijian di lubang.'
),
(
  'k3-bind-01-10', 'k3-bind-01', 'choose_correct', 'Saat giliran teman kita yang bermain, kita harus sabar...', '["Menunggu (antre)","Mendorongnya","Pulang","Tidur"]'::jsonb, '"Menunggu (antre)"'::jsonb, 1, 10, 'Permainan membutuhkan budaya antre (bergiliran).'
),
(
  'k3-bind-01-11', 'k3-bind-01', 'choose_correct', 'Bacalah kalimat berikut!
Riko bermain bola dengan teman-temannya di lapangan.
Kata kerja pada kalimat tersebut adalah...', '["Riko","Bermain","Bola","Di lapangan"]'::jsonb, '"Bermain"'::jsonb, 2, 10, 'Bermain adalah kata yang menunjukkan suatu tindakan atau aktivitas.'
),
(
  'k3-bind-01-12', 'k3-bind-01', 'choose_correct', 'Kalimat ajakan yang sopan untuk bermain bersama adalah...', '["Ayo, kita main sepeda bersama!","Minggir, aku mau main sendiri!","Main denganku sekarang juga!","Cepat datang ke rumahku!"]'::jsonb, '"Ayo, kita main sepeda bersama!"'::jsonb, 2, 10, 'Ayo dan mari adalah ciri khas kalimat ajakan yang baik.'
),
(
  'k3-bind-01-13', 'k3-bind-01', 'choose_correct', 'Lengkapilah kalimat rumpang ini:
Saat lomba balap karung, tim Doni bergerak serempak sehingga mereka berhasil menjadi _____.', '["Wasit","Penonton","Juara / Pemenang","Kalah"]'::jsonb, '"Juara / Pemenang"'::jsonb, 2, 10, 'Bergerak serempak/kompak membuahkan kemenangan.'
),
(
  'k3-bind-01-14', 'k3-bind-01', 'choose_correct', 'Makna kata "Sportif" dalam permainan adalah...', '["Ingin menang dengan segala cara","Bermain kotor","Jujur, adil, dan mau mengakui keunggulan lawan","Tidak mau bermain"]'::jsonb, '"Jujur, adil, dan mau mengakui keunggulan lawan"'::jsonb, 2, 10, 'Sportivitas adalah sifat ksatria (jujur dan taat aturan).'
),
(
  'k3-bind-01-15', 'k3-bind-01', 'choose_correct', 'Jika kamu melihat teman yang tersandung dan jatuh saat lari, kamu harus...', '["Menertawakannya","Meninggalkannya","Membantunya berdiri","Meloncat melewatinya"]'::jsonb, '"Membantunya berdiri"'::jsonb, 2, 10, 'Menolong teman yang kesusahan adalah sifat terpuji.'
),
(
  'k3-bind-01-16', 'k3-bind-01', 'choose_correct', 'Penulisan ejaan yang benar untuk kalimat ajakan adalah...', '["ayo kita main layangan","Ayo, kita main layangan.","Ayo, kita main layangan!","ayo, Kita main layangan!"]'::jsonb, '"Ayo, kita main layangan!"'::jsonb, 2, 10, 'Awal kalimat kapital (Ayo), dan kalimat ajakan diakhiri tanda seru (!).'
),
(
  'k3-bind-01-17', 'k3-bind-01', 'choose_correct', 'Antonim (lawan kata) dari "Jujur" saat bermain adalah...', '["Curang","Bohong","Adil","Kuat"]'::jsonb, '"Curang"'::jsonb, 2, 10, 'Bermain secara tidak jujur disebut curang.'
),
(
  'k3-bind-01-18', 'k3-bind-01', 'choose_correct', 'Bacalah teks berikut!
Tono dan Dika bermain kelereng. Tono sering mengubah posisi kelerengnya agar mudah ditembak tanpa sepengetahuan Dika. Karena sering begitu, Dika akhirnya marah.
Berdasarkan cerita, sifat Tono adalah...', '["Kreatif","Pintar","Curang","Adil"]'::jsonb, '"Curang"'::jsonb, 3, 10, 'Memanipulasi keadaan diam-diam melanggar aturan permainan.'
),
(
  'k3-bind-01-19', 'k3-bind-01', 'choose_correct', 'Arti dari peribahasa "Bersatu kita teguh, bercerai kita runtuh" jika dikaitkan dengan permainan beregu adalah...', '["Lebih baik bermain sendiri saja","Jika tim kompak dan bekerja sama maka akan kuat, jika mementingkan ego sendiri tim akan kalah","Bermain cerai-berai lebih seru","Tidak ada yang menang"]'::jsonb, '"Jika tim kompak dan bekerja sama maka akan kuat, jika mementingkan ego sendiri tim akan kalah"'::jsonb, 3, 10, 'Persatuan membawa kekuatan.'
),
(
  'k3-bind-01-20', 'k3-bind-01', 'choose_correct', 'Penggunaan kata "di" yang tepat (dipisah sebagai kata depan) terdapat pada kalimat...', '["Bola itu dilempar keras.","Layangan itu dibuat dari bambu.","Udin bermain di lapangan.","Sepedanya diperbaiki bengkel."]'::jsonb, '"Udin bermain di lapangan."'::jsonb, 3, 10, '"di lapangan" adalah kata depan menunjukkan tempat (dipisah). Sisanya adalah awalan kata kerja pasif (disambung).'
),
(
  'k3-bind-02-01', 'k3-bind-02', 'choose_correct', 'Kata lain dari kawan atau sahabat yang sangat dekat adalah...', '["Musuh","Lawan","Teman karib / Seiring","Orang asing"]'::jsonb, '"Teman karib / Seiring"'::jsonb, 1, 10, 'Seiring berarti berjalan bersama-sama, teman karib.'
),
(
  'k3-bind-02-02', 'k3-bind-02', 'choose_correct', 'Sahabat yang baik akan selalu ... saat kita sedang bersedih.', '["Mengejek","Menghibur","Meninggalkan","Memarahi"]'::jsonb, '"Menghibur"'::jsonb, 1, 10, 'Menghibur orang sedih adalah kewajiban teman.'
),
(
  'k3-bind-02-03', 'k3-bind-02', 'choose_correct', 'Jika kita tanpa sengaja merusakkan mainan teman, kita harus segera mengucapkan...', '["Permisi","Terima kasih","Maaf","Ayo"]'::jsonb, '"Maaf"'::jsonb, 1, 10, 'Maaf adalah kalimat penyesalan atas kesalahan.'
),
(
  'k3-bind-02-04', 'k3-bind-02', 'choose_correct', 'Jika temanmu meminjamkan pensil padamu, kamu harus mengucapkan...', '["Maaf","Terima kasih","Sama-sama","Tolong"]'::jsonb, '"Terima kasih"'::jsonb, 1, 10, 'Terima kasih diucapkan setelah ditolong/dibantu.'
),
(
  'k3-bind-02-05', 'k3-bind-02', 'choose_correct', 'Sahabat yang baik adalah sahabat yang...', '["Hanya menemani saat kita punya uang jajan","Suka mengajak bertengkar","Menemani dalam suka dan duka (senang dan susah)","Menyuruh kita mengerjakan PR-nya"]'::jsonb, '"Menemani dalam suka dan duka (senang dan susah)"'::jsonb, 1, 10, 'Teman sejati ada di segala keadaan.'
),
(
  'k3-bind-02-06', 'k3-bind-02', 'choose_correct', 'Lawan kata (antonim) dari "Sahabat" adalah...', '["Teman","Musuh","Saudara","Tetangga"]'::jsonb, '"Musuh"'::jsonb, 1, 10, 'Musuh berlawanan dengan teman/sahabat.'
),
(
  'k3-bind-02-07', 'k3-bind-02', 'choose_correct', 'Jika sahabat kita berbuat salah, kita sebaiknya...', '["Membencinya selamanya","Mengingatkan dan menasihatinya dengan baik","Ikut-ikutan berbuat salah","Melaporkan ke polisi"]'::jsonb, '"Mengingatkan dan menasihatinya dengan baik"'::jsonb, 1, 10, 'Teman yang baik saling mengingatkan.'
),
(
  'k3-bind-02-08', 'k3-bind-02', 'choose_correct', 'Berbagi makanan dengan teman saat istirahat sekolah menunjukkan sikap...', '["Pelit","Sombong","Dermawan / Baik hati","Pemarah"]'::jsonb, '"Dermawan / Baik hati"'::jsonb, 1, 10, 'Suka berbagi disebut dermawan.'
),
(
  'k3-bind-02-09', 'k3-bind-02', 'choose_correct', 'Lengkapilah kalimat berikut: "Siti dan Lani adalah dua kawan _____ yang selalu berangkat sekolah bersama."', '["Bermusuhan","Seiring / Akrab","Berbeda","Jauh"]'::jsonb, '"Seiring / Akrab"'::jsonb, 1, 10, 'Seiring berarti sejalan / akrab.'
),
(
  'k3-bind-02-10', 'k3-bind-02', 'choose_correct', 'Kata dasar dari kata "Membantu" adalah...', '["Memban","Bantu","Memb","Tuan"]'::jsonb, '"Bantu"'::jsonb, 1, 10, 'Bantu + awalan me- (mem-) = membantu.'
),
(
  'k3-bind-02-11', 'k3-bind-02', 'choose_correct', 'Bacalah teks berikut!
Rina lupa membawa pensil ke sekolah. Ia hampir menangis karena tidak bisa ikut ulangan. Dina, teman sebangkunya, mengeluarkan pensil cadangannya dan meminjamkannya kepada Rina.
Sifat Dina pada cerita di atas adalah...', '["Acuh tak acuh","Pamer","Peduli dan suka menolong","Pemarah"]'::jsonb, '"Peduli dan suka menolong"'::jsonb, 2, 10, 'Dina peka melihat teman kesusahan dan mau membantu.'
),
(
  'k3-bind-02-12', 'k3-bind-02', 'choose_correct', 'Penulisan huruf kapital yang benar untuk kalimat persahabatan ini adalah...', '["hari ini aku bermain dengan edo dan budi.","Hari ini aku bermain dengan edo dan budi.","Hari ini aku bermain dengan Edo dan Budi.","Hari ini Aku Bermain Dengan Edo Dan Budi."]'::jsonb, '"Hari ini aku bermain dengan Edo dan Budi."'::jsonb, 2, 10, 'Awal kalimat (Hari) dan nama orang (Edo, Budi).'
),
(
  'k3-bind-02-13', 'k3-bind-02', 'choose_correct', 'Kalimat pujian yang tepat untuk sahabat yang berhasil memenangkan lomba menyanyi adalah...', '["Ah, suaramu biasa saja.","Selamat ya, suaramu memang sangat merdu!","Aku lebih hebat dari kamu.","Kenapa kamu bisa menang?"]'::jsonb, '"Selamat ya, suaramu memang sangat merdu!"'::jsonb, 2, 10, 'Pujian berisi penghargaan yang positif.'
),
(
  'k3-bind-02-14', 'k3-bind-02', 'choose_correct', 'Makna kiasan dari "Tangan kanan" jika digunakan untuk menyebut seorang teman adalah...', '["Teman yang tangannya kuat","Teman yang suka membantu memakai tangan kanannya","Teman kepercayaan yang sangat diandalkan","Teman yang kidal"]'::jsonb, '"Teman kepercayaan yang sangat diandalkan"'::jsonb, 2, 10, 'Tangan kanan = orang kepercayaan.'
),
(
  'k3-bind-02-15', 'k3-bind-02', 'choose_correct', 'Manakah kalimat permintaan tolong yang paling santun?', '["Ambilkan bukuku cepat!","Tolong ambilkan buku itu ya, Rina.","Hei Rina, bukuku jatuh, ambilkan!","Buku itu tolong!"]'::jsonb, '"Tolong ambilkan buku itu ya, Rina."'::jsonb, 2, 10, 'Menggunakan kata tolong dan menyebut nama dengan lembut.'
),
(
  'k3-bind-02-16', 'k3-bind-02', 'choose_correct', 'Perbedaan pendapat antara kamu dan temanmu sebaiknya diselesaikan dengan cara...', '["Berkelahi","Musyawarah (berdiskusi baik-baik)","Memutuskan persahabatan","Saling mengejek di media sosial"]'::jsonb, '"Musyawarah (berdiskusi baik-baik)"'::jsonb, 2, 10, 'Musyawarah mencari jalan tengah tanpa merugikan.'
),
(
  'k3-bind-02-17', 'k3-bind-02', 'choose_correct', 'Apa arti kata "Setia" dalam persahabatan?', '["Mudah berkhianat","Tidak mudah berubah hati, selalu mendukung dalam berbagai keadaan","Selalu meminta uang","Suka meniru"]'::jsonb, '"Tidak mudah berubah hati, selalu mendukung dalam berbagai keadaan"'::jsonb, 2, 10, 'Kesetiaan adalah keteguhan hati mendukung teman.'
),
(
  'k3-bind-02-18', 'k3-bind-02', 'choose_correct', 'Bacalah puisi ini:
Kaulah teman di kala sepi,
Hadirmu sejukkan hati,
Tak pernah lelah kau mengerti,
Terima kasih, kawan sejati.
Puisi di atas bercerita tentang...', '["Bermain boneka","Permusuhan","Indahnya persahabatan sejati","Keindahan alam"]'::jsonb, '"Indahnya persahabatan sejati"'::jsonb, 3, 10, 'Isi puisi memuji sahabat sejati.'
),
(
  'k3-bind-02-19', 'k3-bind-02', 'choose_correct', 'Apa makna dari pepatah "Ringan sama dijinjing, berat sama dipikul" jika dikaitkan dengan kawan seiring?', '["Menyuruh teman membawakan barang berat","Sahabat selalu ada untuk membagi kesusahan dan kebahagiaan bersama","Sahabat hanya ada saat senang saja","Bermusuhan"]'::jsonb, '"Sahabat selalu ada untuk membagi kesusahan dan kebahagiaan bersama"'::jsonb, 3, 10, 'Pepatah ini adalah simbol gotong royong dan kesetiakawanan.'
),
(
  'k3-bind-02-20', 'k3-bind-02', 'choose_correct', 'Kata "Toleransi" sangat penting dalam persahabatan lintas agama. Sinonim (persamaan makna) dari toleransi adalah...', '["Tenggang rasa (saling menghargai)","Egois","Pemaksaan","Kesombongan"]'::jsonb, '"Tenggang rasa (saling menghargai)"'::jsonb, 3, 10, 'Toleransi = tenggang rasa / menghormati hak orang lain.'
),
(
  'k3-bind-03-01', 'k3-bind-03', 'choose_correct', 'Tokoh yang memiliki semangat pantang menyerah dan berjasa bagi bangsa sering disebut...', '["Pahlawan","Penjahat","Tukang sihir","Orang asing"]'::jsonb, '"Pahlawan"'::jsonb, 1, 10, 'Pahlawan adalah orang yang menonjol karena keberanian dan pengorbanannya.'
),
(
  'k3-bind-03-02', 'k3-bind-03', 'choose_correct', 'Semangat pantang menyerah artinya...', '["Cepat putus asa saat gagal","Menangis jika susah","Terus mencoba lagi meskipun pernah gagal","Minta dibantu terus"]'::jsonb, '"Terus mencoba lagi meskipun pernah gagal"'::jsonb, 1, 10, 'Tidak mudah menyerah = terus bangkit mencoba.'
),
(
  'k3-bind-03-03', 'k3-bind-03', 'choose_correct', 'Raden Ajeng Kartini dikenal sebagai tokoh pahlawan perempuan yang memperjuangkan...', '["Kemerdekaan senjata","Pendidikan bagi kaum perempuan","Seni tari","Makanan daerah"]'::jsonb, '"Pendidikan bagi kaum perempuan"'::jsonb, 1, 10, 'Kartini adalah pelopor emansipasi wanita (pendidikan/sekolah).'
),
(
  'k3-bind-03-04', 'k3-bind-03', 'choose_correct', 'Untuk meraih cita-cita dan menjadi orang hebat, kita harus...', '["Malas belajar","Banyak bermain game","Rajin belajar dan pantang menyerah","Banyak tidur"]'::jsonb, '"Rajin belajar dan pantang menyerah"'::jsonb, 1, 10, 'Prestasi diraih dengan usaha keras.'
),
(
  'k3-bind-03-05', 'k3-bind-03', 'choose_correct', 'Sikap berani membela kebenaran disebut sifat...', '["Pengecut","Penakut","Ksatria / Pemberani","Sombong"]'::jsonb, '"Ksatria / Pemberani"'::jsonb, 1, 10, 'Membela kebenaran adalah ciri orang pemberani.'
),
(
  'k3-bind-03-06', 'k3-bind-03', 'choose_correct', 'Lawan kata dari "Rajin" adalah...', '["Pintar","Malas","Bodoh","Kuat"]'::jsonb, '"Malas"'::jsonb, 1, 10, 'Rajin berlawanan dengan malas.'
),
(
  'k3-bind-03-07', 'k3-bind-03', 'choose_correct', 'Orang tua kita bekerja keras membanting tulang mencari nafkah. Mereka adalah ... bagi keluarga.', '["Musuh","Beban","Pahlawan","Guru"]'::jsonb, '"Pahlawan"'::jsonb, 1, 10, 'Pahlawan terdekat kita adalah orang tua.'
),
(
  'k3-bind-03-08', 'k3-bind-03', 'choose_correct', 'Bapak Pendidikan Nasional Indonesia yang mendirikan sekolah Taman Siswa adalah...', '["Ir. Soekarno","B.J. Habibie","Ki Hajar Dewantara","Jenderal Sudirman"]'::jsonb, '"Ki Hajar Dewantara"'::jsonb, 1, 10, 'Ki Hajar Dewantara adalah bapak pendidikan kita.'
),
(
  'k3-bind-03-09', 'k3-bind-03', 'choose_correct', 'Kata "Inspirasi" memiliki arti...', '["Sesuatu yang membuat kita sedih","Gagasan/ide yang mendorong kita melakukan hal baik (semangat)","Kemarahan besar","Penyakit"]'::jsonb, '"Gagasan/ide yang mendorong kita melakukan hal baik (semangat)"'::jsonb, 1, 10, 'Inspirasi adalah ilham yang menggerakkan hati/semangat.'
),
(
  'k3-bind-03-10', 'k3-bind-03', 'choose_correct', 'Jika kamu melihat teman yang gagal lomba lalu menangis, tindakanmu sebagai pengobar semangat adalah...', '["Menertawakannya","Meninggalkannya","Memotivasinya dengan berkata \"Kamu hebat, ayo coba lagi besok!\"","Menyuruhnya berhenti ikut lomba"]'::jsonb, '"Memotivasinya dengan berkata \"Kamu hebat, ayo coba lagi besok!\""'::jsonb, 1, 10, 'Pengobar semangat selalu menyemangati.'
),
(
  'k3-bind-03-11', 'k3-bind-03', 'choose_correct', 'Penulisan singkatan gelar kebangsawanan yang benar untuk Kartini adalah...', '["R a Kartini","R.A. Kartini","r.a. kartini","RA Kartini (tanpa titik)"]'::jsonb, '"R.A. Kartini"'::jsonb, 2, 10, 'Gelar singkatan diberi titik di setiap hurufnya.'
),
(
  'k3-bind-03-12', 'k3-bind-03', 'choose_correct', 'Makna kiasan "Banting tulang" pada kalimat "Ayah banting tulang demi keluarga" adalah...', '["Tulangnya patah","Bekerja sangat keras","Berolahraga angkat besi","Membanting meja"]'::jsonb, '"Bekerja sangat keras"'::jsonb, 2, 10, 'Banting tulang adalah ungkapan untuk kerja keras.'
),
(
  'k3-bind-03-13', 'k3-bind-03', 'choose_correct', 'Bacalah teks berikut!
Ki Hajar Dewantara berani menentang penjajah melalui tulisan-tulisannya. Ia rela diasingkan demi memperjuangkan nasib rakyat yang bodoh.
Sifat teladan apa yang bisa kita ambil dari tokoh tersebut?', '["Kepasrahan","Rela berkorban dan berani","Kekayaan","Kesombongan"]'::jsonb, '"Rela berkorban dan berani"'::jsonb, 2, 10, 'Rela diasingkan demi rakyat adalah bukti rela berkorban.'
),
(
  'k3-bind-03-14', 'k3-bind-03', 'choose_correct', 'Kata dasar dari "Memperjuangkan" adalah...', '["Memp","Pejuang","Perjuangan","Juang"]'::jsonb, '"Juang"'::jsonb, 2, 10, 'Mem-per-juang-kan. Kata dasarnya adalah juang.'
),
(
  'k3-bind-03-15', 'k3-bind-03', 'choose_correct', 'Ir. Soekarno adalah tokoh yang membacakan naskah Proklamasi Kemerdekaan Indonesia. Beliau dikenal sebagai...', '["Bapak Pembangunan","Bapak Proklamator","Bapak Teknologi","Bapak Pendidikan"]'::jsonb, '"Bapak Proklamator"'::jsonb, 2, 10, 'Proklamator adalah sebutan bagi Soekarno-Hatta.'
),
(
  'k3-bind-03-16', 'k3-bind-03', 'choose_correct', 'Peribahasa yang bermakna orang yang berbuat baik akan dikenang sepanjang masa adalah...', '["Harimau mati meninggalkan belang, manusia mati meninggalkan nama","Air susu dibalas air tuba","Ada udang di balik batu","Besar pasak daripada tiang"]'::jsonb, '"Harimau mati meninggalkan belang, manusia mati meninggalkan nama"'::jsonb, 2, 10, 'Orang baik akan diingat namanya (jasa/kebaikan).'
),
(
  'k3-bind-03-17', 'k3-bind-03', 'choose_correct', 'Kata "Tangguh" bersinonim (punya arti mirip) dengan...', '["Lemah","Kuat / Sukar dikalahkan","Takut","Mudah hancur"]'::jsonb, '"Kuat / Sukar dikalahkan"'::jsonb, 2, 10, 'Tangguh berarti kuat dan gigih.'
),
(
  'k3-bind-03-18', 'k3-bind-03', 'choose_correct', 'Pahlawan tidak hanya mereka yang berperang. Seseorang yang menyelamatkan lingkungan dengan memungut sampah di pantai setiap hari juga pantas disebut pahlawan karena...', '["Ingin terkenal di televisi","Perbuatannya membawa kebaikan dan manfaat besar bagi orang banyak tanpa pamrih","Ia dibayar mahal","Ia tidak punya kerjaan lain"]'::jsonb, '"Perbuatannya membawa kebaikan dan manfaat besar bagi orang banyak tanpa pamrih"'::jsonb, 3, 10, 'Pahlawan modern adalah mereka yang berkorban/berbuat baik bagi sekitar.'
),
(
  'k3-bind-03-19', 'k3-bind-03', 'choose_correct', 'Gaya bahasa yang membandingkan dua hal yang berbeda disebut Majas. "Semangatnya menyala seperti api." Apa makna kiasan tersebut?', '["Tubuhnya terbakar","Semangatnya sangat berkobar dan tinggi","Ia membawa obor","Ia sedang marah"]'::jsonb, '"Semangatnya sangat berkobar dan tinggi"'::jsonb, 3, 10, 'Semangat menyala melambangkan antusiasme yang kuat.'
),
(
  'k3-bind-03-20', 'k3-bind-03', 'choose_correct', 'Dalam cerita biografi (kisah hidup) tokoh inspiratif, bagian yang biasanya menceritakan masa kecil dan kesulitan yang dialaminya bertujuan untuk...', '["Menjelekkan nama tokoh","Mengajari pembaca bahwa keberhasilan butuh perjuangan berat dari nol","Memperpanjang cerita","Menakut-nakuti anak"]'::jsonb, '"Mengajari pembaca bahwa keberhasilan butuh perjuangan berat dari nol"'::jsonb, 3, 10, 'Kisah susah menumbuhkan simpati dan inspirasi.'
),
(
  'k3-bind-04-01', 'k3-bind-04', 'choose_correct', 'Memberikan senyuman kepada orang yang kita temui menunjukkan sikap...', '["Ramah","Sombong","Pemarah","Takut"]'::jsonb, '"Ramah"'::jsonb, 1, 10, 'Senyum adalah tanda kebaikan dan keramahan.'
),
(
  'k3-bind-04-02', 'k3-bind-04', 'choose_correct', 'Jika melihat nenek tua kesusahan menyeberang jalan, sikap kita sebaiknya...', '["Menonton saja","Membantunya menyeberang","Menertawakannya","Lari menjauh"]'::jsonb, '"Membantunya menyeberang"'::jsonb, 1, 10, 'Menolong yang lemah adalah sifat peduli.'
),
(
  'k3-bind-04-03', 'k3-bind-04', 'choose_correct', 'Sikap "Peduli" artinya...', '["Tidak mau tahu urusan orang","Hanya memikirkan diri sendiri","Memperhatikan dan membantu kesulitan orang lain","Mengganggu orang lain"]'::jsonb, '"Memperhatikan dan membantu kesulitan orang lain"'::jsonb, 1, 10, 'Peduli (care) berarti peka dan membantu.'
),
(
  'k3-bind-04-04', 'k3-bind-04', 'choose_correct', 'Membagikan makanan kepada pengemis atau tetangga yang kelaparan adalah contoh sikap...', '["Boros","Dermawan / Berbagi","Pelit","Pamer"]'::jsonb, '"Dermawan / Berbagi"'::jsonb, 1, 10, 'Membantu dengan harta benda disebut dermawan.'
),
(
  'k3-bind-04-05', 'k3-bind-04', 'choose_correct', 'Jika temanmu terjatuh dari sepeda, kata yang harus diucapkan pertama kali adalah...', '["Syukurin!","Hore!","Apakah kamu terluka? Mari kubantu.","Awas ya!"]'::jsonb, '"Apakah kamu terluka? Mari kubantu."'::jsonb, 1, 10, 'Menunjukkan simpati dan menawarkan bantuan.'
),
(
  'k3-bind-04-06', 'k3-bind-04', 'choose_correct', 'Senyum yang ikhlas adalah sebuah...', '["Dosa","Sedekah / Ibadah ringan","Kesalahan","Beban"]'::jsonb, '"Sedekah / Ibadah ringan"'::jsonb, 1, 10, 'Senyum kepada saudara adalah sedekah (kebaikan).'
),
(
  'k3-bind-04-07', 'k3-bind-04', 'choose_correct', 'Saat ada kotak amal keliling di sekolah untuk bencana alam, tindakan peduli adalah...', '["Menyembunyikan uang","Menyisihkan uang saku untuk disumbangkan","Merobek kotaknya","Memarahi pembawa kotak"]'::jsonb, '"Menyisihkan uang saku untuk disumbangkan"'::jsonb, 1, 10, 'Beramal membantu korban bencana.'
),
(
  'k3-bind-04-08', 'k3-bind-04', 'choose_correct', 'Lawan kata "Ramah" adalah...', '["Baik","Sombong / Ketus","Pintar","Ceria"]'::jsonb, '"Sombong / Ketus"'::jsonb, 1, 10, 'Sombong atau ketus adalah sifat yang menolak bergaul akrab.'
),
(
  'k3-bind-04-09', 'k3-bind-04', 'choose_correct', 'Kebaikan kecil yang bisa kita lakukan setiap hari di sekolah contohnya...', '["Membuang sampah pada tempatnya","Mencontek PR teman","Mencoret meja kelas","Tidur di kelas"]'::jsonb, '"Membuang sampah pada tempatnya"'::jsonb, 1, 10, 'Menjaga kebersihan adalah bentuk kebaikan bagi lingkungan.'
),
(
  'k3-bind-04-10', 'k3-bind-04', 'choose_correct', 'Mengapa kita harus peduli kepada lingkungan sekitar?', '["Agar dipuji","Agar mendapat uang","Agar tercipta hidup yang rukun, damai, dan nyaman bersama","Agar guru takut pada kita"]'::jsonb, '"Agar tercipta hidup yang rukun, damai, dan nyaman bersama"'::jsonb, 1, 10, 'Kepedulian menciptakan lingkungan harmonis.'
),
(
  'k3-bind-04-11', 'k3-bind-04', 'choose_correct', 'Bacalah teks ini!
Udin melihat dompet ibu guru jatuh di halaman. Ia mengambilnya dan langsung menyerahkan ke ruang guru.
Sifat Udin pada cerita di atas adalah...', '["Pintar","Jujur dan peduli","Pemberani","Lengah"]'::jsonb, '"Jujur dan peduli"'::jsonb, 2, 10, 'Mengembalikan barang yang bukan miliknya adalah bentuk kejujuran.'
),
(
  'k3-bind-04-12', 'k3-bind-04', 'choose_correct', 'Kalimat pujian yang tulus dan ramah kepada ibu yang sudah memasak sarapan adalah...', '["Makanannya kurang asin, Bu.","Terima kasih, Bu. Masakan Ibu selalu enak sekali!","Aku tidak suka ini.","Cepat siapkan piringnya!"]'::jsonb, '"Terima kasih, Bu. Masakan Ibu selalu enak sekali!"'::jsonb, 2, 10, 'Berisi ucapan syukur dan apresiasi tulus.'
),
(
  'k3-bind-04-13', 'k3-bind-04', 'choose_correct', 'Arti kata "Empati" yang erat kaitannya dengan peduli adalah...', '["Keadaan di mana kita ikut merasakan apa yang dirasakan orang lain","Sikap membuang muka","Menghitung uang kembalian","Berjalan mundur"]'::jsonb, '"Keadaan di mana kita ikut merasakan apa yang dirasakan orang lain"'::jsonb, 2, 10, 'Empati (lebih dalam dari simpati) adalah membayangkan diri di posisi orang tersebut.'
),
(
  'k3-bind-04-14', 'k3-bind-04', 'choose_correct', 'Lengkapilah peribahasa berikut: "Berat sama dipikul, ringan sama di..."', '["Buang","Jinjing","Angkat","Lempar"]'::jsonb, '"Jinjing"'::jsonb, 2, 10, 'Peribahasa tentang gotong royong dan saling tolong.'
),
(
  'k3-bind-04-15', 'k3-bind-04', 'choose_correct', 'Manakah penulisan kalimat simpati yang BENAR?', '["aku Turut berduka cita atas musibahmu rina.","Aku turut berduka cita atas musibahmu, Rina.","aku turut Berduka cita atas Musibahmu rina.","Aku turut berduka cita atas musibahmu, rina."]'::jsonb, '"Aku turut berduka cita atas musibahmu, Rina."'::jsonb, 2, 10, 'Kapital di awal kalimat (Aku) dan nama orang (Rina).'
),
(
  'k3-bind-04-16', 'k3-bind-04', 'choose_correct', 'Kata berimbuhan dari "Senyum" yang berarti "Memberikan senyuman" adalah...', '["Tersenyum","Senyuman","Menyenyum","Menyenyumi"]'::jsonb, '"Tersenyum"'::jsonb, 2, 10, 'Tersenyum berarti melakukan senyum.'
),
(
  'k3-bind-04-17', 'k3-bind-04', 'choose_correct', 'Budi menolong kucing yang terjepit di pagar selokan. Kebaikan Budi disebut sikap peduli terhadap...', '["Lingkungan tumbuhan","Makhluk hidup (hewan)","Barang mati","Keluarga"]'::jsonb, '"Makhluk hidup (hewan)"'::jsonb, 2, 10, 'Menolong hewan adalah bentuk rasa sayang sesama makhluk ciptaan Tuhan.'
),
(
  'k3-bind-04-18', 'k3-bind-04', 'choose_correct', 'Apa perbedaan antara "Simpati" dan "Empati"?', '["Simpati dan Empati sama sekali tidak ada bedanya","Simpati itu benci, empati itu suka","Simpati sekadar merasa kasihan, Empati ikut memposisikan diri dan merasakan kesedihan tersebut secara mendalam","Simpati itu memberi uang, empati itu memberi barang"]'::jsonb, '"Simpati sekadar merasa kasihan, Empati ikut memposisikan diri dan merasakan kesedihan tersebut secara mendalam"'::jsonb, 3, 10, 'Empati adalah tingkatan kepedulian tertinggi.'
),
(
  'k3-bind-04-19', 'k3-bind-04', 'choose_correct', 'Dalam cerita "Senyum di Sekitarku", tokoh A tersenyum menyapa pak satpam setiap pagi. Apa dampak psikologis (pengaruh batin) sederhana dari tindakan A bagi pak satpam?', '["Pak satpam akan marah","Pak satpam merasa dihargai, kerjanya menjadi lebih semangat dan hari terasa lebih ceria","Pak satpam akan tertidur","Pak satpam meminta uang"]'::jsonb, '"Pak satpam merasa dihargai, kerjanya menjadi lebih semangat dan hari terasa lebih ceria"'::jsonb, 3, 10, 'Sapaan hangat membuat orang merasa dihargai secara sosial.'
),
(
  'k3-bind-04-20', 'k3-bind-04', 'choose_correct', 'Mana kalimat majemuk (kalimat yang digabung) yang menunjukkan hubungan sebab-akibat (karena-maka) tentang kebaikan?', '["Dina menolong kakek itu, dan kakek itu pulang ke rumah.","Siti selalu tersenyum ramah, sehingga ia memiliki banyak teman.","Budi makan roti atau Budi minum susu.","Ibu pergi ke pasar, tetapi ayah diam di rumah."]'::jsonb, '"Siti selalu tersenyum ramah, sehingga ia memiliki banyak teman."'::jsonb, 3, 10, '"Sehingga" (maka) menunjukkan akibat dari sifat ramahnya (sebab).'
),
(
  'k3-bind-05-01', 'k3-bind-05', 'choose_correct', 'Dalam membuat bola-bola cokelat bersama teman, sikap yang diperlukan agar kue cepat selesai adalah...', '["Bertengkar","Kerja sama","Bermalas-malasan","Saling menyalahkan"]'::jsonb, '"Kerja sama"'::jsonb, 1, 10, 'Mengerjakan bersama-sama (kerja sama) membuat tugas berat jadi ringan.'
),
(
  'k3-bind-05-02', 'k3-bind-05', 'choose_correct', 'Toleransi saat bekerja kelompok artinya...', '["Menghargai pendapat dan pembagian tugas teman","Menyuruh teman bekerja semuanya","Memaksa teman mengikuti cara kita","Mengejek teman yang bekerja lambat"]'::jsonb, '"Menghargai pendapat dan pembagian tugas teman"'::jsonb, 1, 10, 'Toleransi adalah saling menghargai.'
),
(
  'k3-bind-05-03', 'k3-bind-05', 'choose_correct', 'Kata "Cokelat" yang baku (benar sesuai kamus) penulisannya adalah...', '["Coklat","Cokelat","Coklet","Cokelat (Semuanya salah, yg benar Cokelat)"]'::jsonb, '"Cokelat"'::jsonb, 1, 10, 'Menurut KBBI, ejaan yang baku adalah "cokelat" (pakai e).'
),
(
  'k3-bind-05-04', 'k3-bind-05', 'choose_correct', 'Jika kamu dan Lani bertugas membulat-bulatkan adonan, lalu Lani tidak sengaja membuat bentuknya kurang bulat, kamu sebaiknya...', '["Memarahinya di depan kelas","Membantunya memperbaiki bentuk dengan sabar","Meninggalkannya","Membuang adonannya"]'::jsonb, '"Membantunya memperbaiki bentuk dengan sabar"'::jsonb, 1, 10, 'Kerja tim berarti saling menutupi kekurangan.'
),
(
  'k3-bind-05-05', 'k3-bind-05', 'choose_correct', 'Kegiatan gotong royong adalah tradisi asli bangsa Indonesia. Sinonim (persamaan) gotong royong adalah...', '["Kerja paksa","Kerja bakti / Kerja sama","Kerja keras","Kerja cerdas"]'::jsonb, '"Kerja bakti / Kerja sama"'::jsonb, 1, 10, 'Gotong royong = mengerjakan secara bersama.'
),
(
  'k3-bind-05-06', 'k3-bind-05', 'choose_correct', 'Dalam membuat makanan, bahan utamanya disebut...', '["Resep","Bahan baku","Peralatan","Langkah-langkah"]'::jsonb, '"Bahan baku"'::jsonb, 1, 10, 'Bahan yang diolah disebut bahan baku (contoh: biskuit, susu, mesis).'
),
(
  'k3-bind-05-07', 'k3-bind-05', 'choose_correct', 'Daftar yang berisi urutan cara membuat bola-bola cokelat dari awal sampai akhir disebut...', '["Bahan-bahan","Judul buku","Langkah-langkah / Cara membuat","Cerita dongeng"]'::jsonb, '"Langkah-langkah / Cara membuat"'::jsonb, 1, 10, 'Teks prosedur memuat langkah-langkah kerja.'
),
(
  'k3-bind-05-08', 'k3-bind-05', 'choose_correct', 'Kata kerja imperatif (perintah) yang sering ada di resep masakan adalah...', '["Mengaduk","Aduk","Aduklah","Adukan"]'::jsonb, '"Aduklah"'::jsonb, 1, 10, 'Akhiran -lah atau kata dasar sering dipakai untuk kalimat perintah di resep.'
),
(
  'k3-bind-05-09', 'k3-bind-05', 'choose_correct', 'Lawan kata dari "Manis" (rasa cokelat) adalah...', '["Asin","Asam","Pahit","Gurih"]'::jsonb, '"Pahit"'::jsonb, 1, 10, 'Cokelat tanpa gula rasanya pahit (bitter).'
),
(
  'k3-bind-05-10', 'k3-bind-05', 'choose_correct', 'Alat bantu untuk mengaduk adonan di mangkuk biasanya menggunakan...', '["Pisau","Spatula / Sendok besar","Gunting","Sapu"]'::jsonb, '"Spatula / Sendok besar"'::jsonb, 1, 10, 'Spatula atau sendok mengaduk merata.'
),
(
  'k3-bind-05-11', 'k3-bind-05', 'choose_correct', 'Teks yang berisi petunjuk cara melakukan atau membuat sesuatu (seperti resep bola cokelat) disebut teks...', '["Puisi","Dongeng (Narasi)","Prosedur","Deskripsi"]'::jsonb, '"Prosedur"'::jsonb, 2, 10, 'Teks prosedur adalah teks petunjuk langkah-langkah.'
),
(
  'k3-bind-05-12', 'k3-bind-05', 'choose_correct', 'Struktur utama dari sebuah teks resep makanan terdiri dari...', '["Pembukaan, isi cerita, dan penutup","Judul, Tujuan, Bahan, dan Langkah Pembuatan","Nama tokoh dan latar tempat","Bait dan baris"]'::jsonb, '"Judul, Tujuan, Bahan, dan Langkah Pembuatan"'::jsonb, 2, 10, 'Ini adalah struktur baku teks prosedur (resep).'
),
(
  'k3-bind-05-13', 'k3-bind-05', 'choose_correct', 'Kata penghubung (konjungsi) urutan waktu yang sering ada di teks prosedur adalah...', '["Dan, atau","Kemudian, selanjutnya, setelah itu","Karena, sehingga","Walaupun, tetapi"]'::jsonb, '"Kemudian, selanjutnya, setelah itu"'::jsonb, 2, 10, 'Konjungsi temporal (waktu) merangkai urutan kegiatan.'
),
(
  'k3-bind-05-14', 'k3-bind-05', 'choose_correct', 'Saat kelompokmu berdebat apakah bola cokelat dibalur mesis atau keju, tindakan "Toleransi" yang bisa diambil adalah...', '["Memaksa pakai keju saja","Membagi adonan jadi dua bagian: sebagian mesis, sebagian keju","Tidak jadi membuat kue","Menangis"]'::jsonb, '"Membagi adonan jadi dua bagian: sebagian mesis, sebagian keju"'::jsonb, 2, 10, 'Toleransi menemukan jalan kompromi agar semua senang.'
),
(
  'k3-bind-05-15', 'k3-bind-05', 'choose_correct', 'Makna awalan me- pada kata "Melelehkan" adalah...', '["Menjadi leleh (membuat jadi leleh)","Mempunyai leleh","Seperti leleh","Alat untuk leleh"]'::jsonb, '"Menjadi leleh (membuat jadi leleh)"'::jsonb, 2, 10, 'Awalan me- pada kata sifat/keadaan berarti membuat jadi (melelehkan cokelat batang).'
),
(
  'k3-bind-05-16', 'k3-bind-05', 'choose_correct', 'Kalimat mana yang BUKAN merupakan kalimat perintah?', '["Haluskan biskuit sampai hancur!","Ibu sedang memakan bola cokelat.","Campurkan susu kental manis ke dalam adonan!","Bentuklah adonan menjadi bulat!"]'::jsonb, '"Ibu sedang memakan bola cokelat."'::jsonb, 2, 10, 'Ini adalah kalimat pernyataan (berita), bukan perintah.'
),
(
  'k3-bind-05-17', 'k3-bind-05', 'choose_correct', 'Jika kamu menulis laporan kegiatan kerja kelompok, informasi yang TIDAK PERLU dimasukkan adalah...', '["Nama anggota kelompok","Bahan yang digunakan","Warna baju yang dipakai ibu guru di rumahnya","Hasil kue yang dibuat"]'::jsonb, '"Warna baju yang dipakai ibu guru di rumahnya"'::jsonb, 2, 10, 'Informasi tidak relevan dengan tugas.'
),
(
  'k3-bind-05-18', 'k3-bind-05', 'choose_correct', 'Susunlah langkah acak membuat bola cokelat ini menjadi urut!
1. Bentuk adonan jadi bulat.
2. Hancurkan biskuit marie.
3. Gulingkan bola di atas meses.
4. Tuang susu kental manis dan aduk rata.', '["1 - 2 - 3 - 4","2 - 4 - 1 - 3","4 - 2 - 1 - 3","2 - 1 - 4 - 3"]'::jsonb, '"2 - 4 - 1 - 3"'::jsonb, 3, 10, 'Logikanya: hancurkan bahan kering (2) -> tambah cair/pengikat (4) -> bentuk (1) -> hias/topping (3).'
),
(
  'k3-bind-05-19', 'k3-bind-05', 'choose_correct', 'Dalam cerita "Bola-Bola Cokelat", kerja sama yang baik dapat mempererat "Tali Silaturahmi". Apa makna kiasan dari "Tali Silaturahmi"?', '["Tali yang terbuat dari cokelat","Hubungan persaudaraan atau pertemanan yang erat","Tali untuk melompat","Tali untuk mengikat kotak kardus"]'::jsonb, '"Hubungan persaudaraan atau pertemanan yang erat"'::jsonb, 3, 10, 'Silaturahmi berarti menghubungkan kasih sayang persaudaraan.'
),
(
  'k3-bind-05-20', 'k3-bind-05', 'choose_correct', 'Penggunaan tanda baca yang tepat dalam perincian bahan kue adalah...', '["Bahan: biskuit, susu, dan cokelat tabur.","Bahan, biskuit, susu, dan cokelat tabur!","Bahan biskuit, susu, dan cokelat tabur?","Bahan: biskuit susu dan cokelat tabur."]'::jsonb, '"Bahan: biskuit, susu, dan cokelat tabur."'::jsonb, 3, 10, 'Gunakan titik dua (:) setelah kata pengantar, dan koma (,) di antara rincian sebelum kata "dan".'
),
(
  'k3-bind-06-01', 'k3-bind-06', 'choose_correct', 'Saat tersesat di tempat ramai, hal pertama yang harus dilakukan agar tidak panik adalah...', '["Menangis berguling-guling","Berlari kencang tanpa arah","Tetap tenang dan mencari tempat yang aman","Menjerit-jerit"]'::jsonb, '"Tetap tenang dan mencari tempat yang aman"'::jsonb, 1, 10, 'Kepanikan membuat kita tidak bisa berpikir jernih.'
),
(
  'k3-bind-06-02', 'k3-bind-06', 'choose_correct', 'Orang yang paling aman dimintai bantuan saat kita tersesat di mal adalah...', '["Orang asing yang mengajak ke mobilnya","Petugas berseragam (Satpam/Security)","Anak kecil lainnya","Penjual asongan di luar mal"]'::jsonb, '"Petugas berseragam (Satpam/Security)"'::jsonb, 1, 10, 'Satpam memiliki pusat informasi yang bisa mengumumkan nama kita.'
),
(
  'k3-bind-06-03', 'k3-bind-06', 'choose_correct', 'Kata "Berani" artinya...', '["Tidak takut menghadapi bahaya atau kesulitan","Suka memukul orang","Takut pada segala hal","Cengeng"]'::jsonb, '"Tidak takut menghadapi bahaya atau kesulitan"'::jsonb, 1, 10, 'Berani adalah sifat ksatria dan mandiri.'
),
(
  'k3-bind-06-04', 'k3-bind-06', 'choose_correct', 'Lawan kata (antonim) dari "Berani" adalah...', '["Kuat","Pengecut / Penakut","Pintar","Tangguh"]'::jsonb, '"Pengecut / Penakut"'::jsonb, 1, 10, 'Pengecut (penakut) berlawanan dengan berani.'
),
(
  'k3-bind-06-05', 'k3-bind-06', 'choose_correct', 'Supaya mudah ditemukan saat tersesat, kita harus menghafal...', '["Nomor sepatu kita","Nama lengkap ayah/ibu dan nomor teleponnya","Nama kucing peliharaan","Judul lagu kesukaan"]'::jsonb, '"Nama lengkap ayah/ibu dan nomor teleponnya"'::jsonb, 1, 10, 'Nomor telepon orang tua sangat penting untuk dihubungi oleh petugas.'
),
(
  'k3-bind-06-06', 'k3-bind-06', 'choose_correct', 'Jika diajak pergi oleh orang yang tidak dikenal dengan iming-iming permen saat tersesat, kamu harus...', '["Ikut saja","Menolak dengan tegas dan menjauh","Menerima permennya dan menurut","Terdiam"]'::jsonb, '"Menolak dengan tegas dan menjauh"'::jsonb, 1, 10, 'Bahaya penculikan tinggi, harus berani menolak orang asing.'
),
(
  'k3-bind-06-07', 'k3-bind-06', 'choose_correct', 'Menceritakan kembali kejadian saat tersesat kepada ibu guru termasuk bercerita berdasarkan...', '["Khayalan (fiksi)","Pengalaman nyata (fakta)","Mimpi","Dongeng"]'::jsonb, '"Pengalaman nyata (fakta)"'::jsonb, 1, 10, 'Kejadian yang dialami sendiri adalah pengalaman (fakta).'
),
(
  'k3-bind-06-08', 'k3-bind-06', 'choose_correct', 'Kata dasar dari "Ketakutan" adalah...', '["Takut","Ketak","Kutan","Akut"]'::jsonb, '"Takut"'::jsonb, 1, 10, 'Ke- + takut + -an = ketakutan.'
),
(
  'k3-bind-06-09', 'k3-bind-06', 'choose_correct', 'Keberanian untuk bertanya jalan jika tersesat sangat diperlukan. Pribahasa yang pas adalah...', '["Malu bertanya sesat di jalan","Air beriak tanda tak dalam","Besar pasak dari tiang","Ada udang di balik batu"]'::jsonb, '"Malu bertanya sesat di jalan"'::jsonb, 1, 10, 'Jika malu bertanya, kita tidak akan tahu arah jalan yang benar.'
),
(
  'k3-bind-06-10', 'k3-bind-06', 'choose_correct', 'Kalimat tanya yang tepat untuk petugas satpam saat kamu tersesat adalah...', '["Di mana ayahku!?","Permisi Pak, saya terpisah dari ibu saya. Bisakah Bapak membantu saya menghubungi ibu?","Bawa saya pulang sekarang!","Apakah kamu melihat ibuku?"]'::jsonb, '"Permisi Pak, saya terpisah dari ibu saya. Bisakah Bapak membantu saya menghubungi ibu?"'::jsonb, 1, 10, 'Meminta tolong harus dengan sopan dan jelas.'
),
(
  'k3-bind-06-11', 'k3-bind-06', 'choose_correct', 'Bacalah cerita ini!
Doni terpisah dari ibunya di stasiun. Ia ingat pesan ibunya untuk tetap diam di satu tempat terang agar ibunya mudah mencari balik. Doni berdiri di dekat pos penjaga dan melaporkan diri.
Sikap Doni mencerminkan anak yang...', '["Penakut dan bodoh","Tenang, cerdas, dan berani","Sombong","Malas"]'::jsonb, '"Tenang, cerdas, dan berani"'::jsonb, 2, 10, 'Tindakan Doni sangat tepat dan sesuai prosedur keamanan.'
),
(
  'k3-bind-06-12', 'k3-bind-06', 'choose_correct', 'Kata ganti "Ia" dalam cerita (soal sebelumnya) merujuk kepada...', '["Ibu","Pos penjaga","Doni","Stasiun"]'::jsonb, '"Doni"'::jsonb, 2, 10, '"Ia ingat pesan ibunya..." Ia menggantikan kata Doni.'
),
(
  'k3-bind-06-13', 'k3-bind-06', 'choose_correct', 'Suku kata "Te" pada kata "Tersesat" berfungsi sebagai...', '["Akhiran","Awalan (Ter-)","Sisipan","Kata ganti"]'::jsonb, '"Awalan (Ter-)"'::jsonb, 2, 10, 'Kata dasarnya "sesat", mendapat awalan "ter-".'
),
(
  'k3-bind-06-14', 'k3-bind-06', 'choose_correct', 'Awalan "Ter-" pada kata "Tersesat" memiliki makna...', '["Sengaja dilakukan","Paling (superlatif)","Keadaan tanpa sengaja terjadi / dialami","Alat"]'::jsonb, '"Keadaan tanpa sengaja terjadi / dialami"'::jsonb, 2, 10, 'Tersesat berarti keadaan tidak sengaja hilang arah (mirip terjatuh, tertidur).'
),
(
  'k3-bind-06-15', 'k3-bind-06', 'choose_correct', 'Jika kamu menulis cerita tentang pengalaman tersesat, alur ceritanya sebaiknya dibuat secara...', '["Terbalik dari akhir ke awal","Urut waktu (kronologis) dari awal kejadian hingga ditemukan","Diacak saja","Hanya bagian akhirnya saja"]'::jsonb, '"Urut waktu (kronologis) dari awal kejadian hingga ditemukan"'::jsonb, 2, 10, 'Cerita pengalaman lebih mudah dipahami jika berurutan waktunya.'
),
(
  'k3-bind-06-16', 'k3-bind-06', 'choose_correct', 'Kalimat berikut yang menunjukkan Latar Tempat adalah...', '["Kejadian itu sangat menakutkan bagiku.","Malam itu hujan turun sangat deras.","Aku terpisah dari ibu saat memilih buku di toko buku Gramedia.","Syukurlah Pak Satpam sangat baik hati."]'::jsonb, '"Aku terpisah dari ibu saat memilih buku di toko buku Gramedia."'::jsonb, 2, 10, '"di toko buku Gramedia" menunjukkan latar tempat (lokasi).'
),
(
  'k3-bind-06-17', 'k3-bind-06', 'choose_correct', 'Kalimat seru yang menandakan rasa lega setelah ditemukan adalah...', '["Tolong! Aku hilang!","Syukurlah, Ibu akhirnya menemukanku!","Awas, ada orang jahat!","Di mana jalan keluarnya?"]'::jsonb, '"Syukurlah, Ibu akhirnya menemukanku!"'::jsonb, 2, 10, '"Syukurlah" adalah seruan rasa lega.'
),
(
  'k3-bind-06-18', 'k3-bind-06', 'choose_correct', 'Dalam cerita "Tersesat", pesan moral (Amanat) yang ingin disampaikan penulis kepada pembaca (anak-anak) adalah...', '["Lebih baik tidak usah jalan-jalan keluar rumah selamanya","Beranilah berjalan-jalan sendiri tanpa orang tua","Pentingnya sikap tenang, tidak mudah percaya orang asing, dan mengingat identitas diri saat terpisah","Menangis adalah jalan terbaik"]'::jsonb, '"Pentingnya sikap tenang, tidak mudah percaya orang asing, dan mengingat identitas diri saat terpisah"'::jsonb, 3, 10, 'Ini adalah poin edukasi keselamatan (safety protocol) untuk anak.'
),
(
  'k3-bind-06-19', 'k3-bind-06', 'choose_correct', 'Tanda baca titik dua (:) biasanya dipakai sesudah kata ungkapan yang memerlukan perincian. Manakah yang TEPAT?', '["Identitas diri anak: nama, alamat, nomor HP orang tua.","Identitas diri anak nama: alamat nomor HP orang tua.","Identitas: diri anak nama alamat nomor HP orang tua.","Identitas diri: anak nama alamat, nomor HP orang tua."]'::jsonb, '"Identitas diri anak: nama, alamat, nomor HP orang tua."'::jsonb, 3, 10, 'Titik dua mengawali rincian daftar yang disebutkan.'
),
(
  'k3-bind-06-20', 'k3-bind-06', 'choose_correct', 'Makna kiasan "Jago kandang" adalah berani hanya di rumah/lingkungannya sendiri, tapi penakut di luar. Lawan dari sifat "Jago kandang" dalam konteks mandiri adalah...', '["Bisa diandalkan dan mandiri beradaptasi di lingkungan baru","Penakut di semua tempat","Hanya berani pada ibu","Suka mengurung diri"]'::jsonb, '"Bisa diandalkan dan mandiri beradaptasi di lingkungan baru"'::jsonb, 3, 10, 'Anak pemberani tidak "jago kandang", ia mandiri di mana pun berada.'
),
(
  'k3-bind-07-01', 'k3-bind-07', 'choose_correct', 'Kisah "Aku dan Si Merah" kemungkinan besar bercerita tentang persahabatan anak dengan seekor hewan peliharaan atau tanaman. Sikap menjaga kelestarian makhluk hidup disebut...', '["Cinta Alam / Peduli Lingkungan","Cinta Uang","Cinta Belanja","Cinta Mainan"]'::jsonb, '"Cinta Alam / Peduli Lingkungan"'::jsonb, 1, 10, 'Menyayangi hewan/tanaman adalah wujud cinta alam.'
),
(
  'k3-bind-07-02', 'k3-bind-07', 'choose_correct', 'Membuang sampah plastik ke sungai adalah tindakan yang...', '["Sangat baik","Merusak alam dan menyebabkan banjir","Membuat sungai indah","Membantu ikan bernapas"]'::jsonb, '"Merusak alam dan menyebabkan banjir"'::jsonb, 1, 10, 'Sampah plastik mencemari air dan menyumbat sungai.'
),
(
  'k3-bind-07-03', 'k3-bind-07', 'choose_correct', 'Pohon dan tanaman hijau (flora) sangat bermanfaat bagi kita karena...', '["Menghasilkan gas beracun","Menghasilkan oksigen segar untuk bernapas","Membuat rumah menjadi kotor","Menghasilkan suara berisik"]'::jsonb, '"Menghasilkan oksigen segar untuk bernapas"'::jsonb, 1, 10, 'Tumbuhan adalah paru-paru dunia.'
),
(
  'k3-bind-07-04', 'k3-bind-07', 'choose_correct', 'Jika kamu melihat kucing jalanan kelaparan, tindakan penyayang binatang adalah...', '["Mengusirnya","Melemparnya dengan batu","Memberinya sedikit makanan atau sisa ikan","Mengikatnya"]'::jsonb, '"Memberinya sedikit makanan atau sisa ikan"'::jsonb, 1, 10, 'Memberi makan hewan lapar adalah perbuatan mulia.'
),
(
  'k3-bind-07-05', 'k3-bind-07', 'choose_correct', 'Hutan yang ditebang habis (gundul) akan menyebabkan...', '["Banyak hewan punya rumah","Tanah longsor dan hewan kehilangan habitat (rumah)","Udara menjadi segar","Sungai menjadi jernih"]'::jsonb, '"Tanah longsor dan hewan kehilangan habitat (rumah)"'::jsonb, 1, 10, 'Hutan adalah penahan air dan rumah satwa liar.'
),
(
  'k3-bind-07-06', 'k3-bind-07', 'choose_correct', 'Menanam pohon kembali di lahan yang gundul disebut...', '["Irigasi","Reboisasi / Penghijauan","Erosi","Polusi"]'::jsonb, '"Reboisasi / Penghijauan"'::jsonb, 1, 10, 'Reboisasi artinya menanam ulang.'
),
(
  'k3-bind-07-07', 'k3-bind-07', 'choose_correct', 'Sampah daun kering dan sisa sayuran (organik) paling bagus diolah menjadi...', '["Pupuk kompos penyubur tanaman","Plastik daur ulang","Besi tua","Kaca"]'::jsonb, '"Pupuk kompos penyubur tanaman"'::jsonb, 1, 10, 'Sampah organik bisa membusuk dan jadi pupuk alami.'
),
(
  'k3-bind-07-08', 'k3-bind-07', 'choose_correct', 'Makna kata "Asri" jika digunakan untuk halaman rumah adalah...', '["Panas dan gersang","Indah, sejuk, dan banyak tanaman","Gelap dan menyeramkan","Kotor penuh sampah"]'::jsonb, '"Indah, sejuk, dan banyak tanaman"'::jsonb, 1, 10, 'Asri berarti sedap dipandang mata (hijau).'
),
(
  'k3-bind-07-09', 'k3-bind-07', 'choose_correct', 'Asap hitam dari pabrik dan kendaraan bermotor menyebabkan pencemaran (polusi)...', '["Air","Suara","Udara","Tanah"]'::jsonb, '"Udara"'::jsonb, 1, 10, 'Asap mencemari atmosfer/udara.'
),
(
  'k3-bind-07-10', 'k3-bind-07', 'choose_correct', 'Memelihara hewan peliharaan (fauna) melatih kita untuk bersikap...', '["Pemalas","Disiplin dan bertanggung jawab (rajin memberi makan)","Sombong","Pemarah"]'::jsonb, '"Disiplin dan bertanggung jawab (rajin memberi makan)"'::jsonb, 1, 10, 'Hewan butuh dirawat setiap hari secara konsisten.'
),
(
  'k3-bind-07-11', 'k3-bind-07', 'choose_correct', 'Penulisan kata baku yang tepat untuk kegiatan mengolah sampah barang bekas adalah...', '["Daur ulang","Daur ulan","Dor ulang","Dawur ulang"]'::jsonb, '"Daur ulang"'::jsonb, 2, 10, 'Ejaan baku bahasa Indonesia: Daur ulang (recycle).'
),
(
  'k3-bind-07-12', 'k3-bind-07', 'choose_correct', 'Kalimat poster lingkungan hidup (slogan) yang bersifat membujuk (persuasif) adalah...', '["Di mana tempat membuang sampah?","Banjir melanda desa Sukamaju.","Hijaukan Bumimu, Selamatkan Masa Depanmu!","Pohon mangga itu tinggi sekali."]'::jsonb, '"Hijaukan Bumimu, Selamatkan Masa Depanmu!"'::jsonb, 2, 10, 'Slogan persuasif mengajak pembaca bertindak.'
),
(
  'k3-bind-07-13', 'k3-bind-07', 'choose_correct', 'Kata hubung (konjungsi) "karena" digunakan untuk menyatakan...', '["Akibat","Sebab / Alasan","Tujuan","Syarat"]'::jsonb, '"Sebab / Alasan"'::jsonb, 2, 10, 'Misal: Banjir terjadi "karena" sampah menumpuk.'
),
(
  'k3-bind-07-14', 'k3-bind-07', 'choose_correct', 'Bacalah teks ini!
Pak Ali sering menangkap burung liar di hutan untuk dijual. Suatu hari, burung-burung habis dan hama ulat perusak tanaman merajalela.
Akibat yang ditimbulkan dari tindakan Pak Ali adalah...', '["Pak Ali menjadi kaya raya","Hama merajalela karena tidak ada burung pemangsanya (keseimbangan alam rusak)","Ulat menjadi teman manusia","Hutan menjadi indah"]'::jsonb, '"Hama merajalela karena tidak ada burung pemangsanya (keseimbangan alam rusak)"'::jsonb, 2, 10, 'Ekosistem (rantai makanan) yang diputus manusia berakibat fatal.'
),
(
  'k3-bind-07-15', 'k3-bind-07', 'choose_correct', 'Sinonim kata "Habitat" hewan adalah...', '["Makanan","Tempat tinggal alami / Tempat hidup","Kebiasaan tidur","Bulu hewan"]'::jsonb, '"Tempat tinggal alami / Tempat hidup"'::jsonb, 2, 10, 'Hutan adalah habitat (rumah) bagi harimau.'
),
(
  'k3-bind-07-16', 'k3-bind-07', 'choose_correct', 'Manakah penulisan kalimat berhuruf kapital yang TEPAT?', '["aku sayang kucingku yang Kuberi nama si Merah.","Aku sayang kucingku yang kuberi nama Si Merah.","Aku Sayang Kucingku Yang Kuberi Nama Si Merah.","aku Sayang kucingku yang kuberi nama si merah."]'::jsonb, '"Aku sayang kucingku yang kuberi nama Si Merah."'::jsonb, 2, 10, 'Awal kalimat (Aku) dan nama julukan/diri peliharaan (Si Merah).'
),
(
  'k3-bind-07-17', 'k3-bind-07', 'choose_correct', 'Kalimat "Halaman rumah Udin asri." Kata sifat dalam kalimat tersebut adalah...', '["Halaman","Rumah","Udin","Asri"]'::jsonb, '"Asri"'::jsonb, 2, 10, 'Asri (indah sejuk) adalah kata sifat (adjektiva).'
),
(
  'k3-bind-07-18', 'k3-bind-07', 'choose_correct', 'Dalam cerita "Aku dan Si Merah", "Si Merah" ternyata adalah sebuah pohon tomat yang dirawat tokoh "Aku" dari biji hingga berbuah lebat. Tema (ide pokok) cerita tersebut adalah...', '["Bahaya menanam pohon","Ketekunan dan kasih sayang dalam merawat tanaman akan berbuah manis (hasil yang baik)","Pohon tomat bisa berbicara","Kemarahan alam"]'::jsonb, '"Ketekunan dan kasih sayang dalam merawat tanaman akan berbuah manis (hasil yang baik)"'::jsonb, 3, 10, 'Tema cerita anak tentang alam biasanya seputar reward atas kepedulian alam.'
),
(
  'k3-bind-07-19', 'k3-bind-07', 'choose_correct', 'Apa makna dari Majas Personifikasi (mengumpamakan benda mati seolah hidup) pada kalimat: "Angin menari-nari meniup daun Si Merah"?', '["Angin benar-benar memiliki kaki dan ikut lomba tari","Daun Si Merah bergoyang-goyang indah tertiup angin (seolah sedang menari)","Angin sedang marah","Daun sedang menangis"]'::jsonb, '"Daun Si Merah bergoyang-goyang indah tertiup angin (seolah sedang menari)"'::jsonb, 3, 10, 'Personifikasi memberi sifat manusia (menari) pada benda (angin/daun).'
),
(
  'k3-bind-07-20', 'k3-bind-07', 'choose_correct', 'Penggunaan kata depan "di" dan awalan "di-" sering keliru. Manakah kalimat yang SEMUANYA ditulis dengan TEPAT?', '["Pohon itu ditanam di kebun.","Pohon itu di tanam dikebun.","Pohon itu ditanam dikebun.","Pohon itu di tanam di kebun."]'::jsonb, '"Pohon itu ditanam di kebun."'::jsonb, 3, 10, '"ditanam" adalah kata kerja (disambung). "di kebun" adalah kata tempat (dipisah).'
),
(
  'k3-bind-08-01', 'k3-bind-08', 'choose_correct', 'Jika kamu memiliki sahabat pena (pen pal) dari negara Jepang, itu disebut persahabatan...', '["Satu rumah","Lintas budaya / Beda negara","Bermusuhan","Tetangga dekat"]'::jsonb, '"Lintas budaya / Beda negara"'::jsonb, 1, 10, 'Berasal dari bangsa dan kebudayaan asing.'
),
(
  'k3-bind-08-02', 'k3-bind-08', 'choose_correct', 'Sahabat yang tinggal di pulau seberang atau luar negeri dapat kita hubungi menggunakan media...', '["Telepati","Surat, email, atau telepon genggam (video call)","Berteriak kencang","Asap"]'::jsonb, '"Surat, email, atau telepon genggam (video call)"'::jsonb, 1, 10, 'Teknologi komunikasi menghubungkan jarak jauh.'
),
(
  'k3-bind-08-03', 'k3-bind-08', 'choose_correct', 'Sikap yang baik jika mendapat teman dari luar daerah yang bahasa daerahnya berbeda adalah...', '["Menertawakan logat bicaranya","Menghargai dan belajar kata-kata baru darinya","Menjauhinya","Memaksanya memakai bahasa kita saja"]'::jsonb, '"Menghargai dan belajar kata-kata baru darinya"'::jsonb, 1, 10, 'Perbedaan budaya memperkaya pengetahuan bahasa kita.'
),
(
  'k3-bind-08-04', 'k3-bind-08', 'choose_correct', 'Kata pembuka yang sopan dalam menulis surat untuk sahabat pena adalah...', '["Apa maumu?","Halo Sahabatku, bagaimana kabarmu di sana?","Kirimkan aku uang!","Aku tidak kenal kamu."]'::jsonb, '"Halo Sahabatku, bagaimana kabarmu di sana?"'::jsonb, 1, 10, 'Surat pribadi dibuka dengan salam dan menanyakan kabar.'
),
(
  'k3-bind-08-05', 'k3-bind-08', 'choose_correct', 'Bagian akhir surat biasanya dibubuhkan...', '["Judul","Tanda tangan dan nama pengirim","Alamat musuh","Struk belanja"]'::jsonb, '"Tanda tangan dan nama pengirim"'::jsonb, 1, 10, 'Penutup surat identik dengan identitas pengirim.'
),
(
  'k3-bind-08-06', 'k3-bind-08', 'choose_correct', 'Mempelajari budaya teman (misal Tarian, Makanan khas) membuat kita menjadi anak yang berwawasan...', '["Sempit","Luas / Pintar","Bodoh","Penakut"]'::jsonb, '"Luas / Pintar"'::jsonb, 1, 10, 'Wawasan luas didapat dari banyak bergaul lintak suku/bangsa.'
),
(
  'k3-bind-08-07', 'k3-bind-08', 'choose_correct', 'Lawan kata dari "Jauh" (seberang) adalah...', '["Tinggi","Dalam","Dekat","Pendek"]'::jsonb, '"Dekat"'::jsonb, 1, 10, 'Jauh berlawanan dengan dekat.'
),
(
  'k3-bind-08-08', 'k3-bind-08', 'choose_correct', 'Teks yang dikirim melalui kantor pos dan ditempeli prangko disebut...', '["Buku paket","Surat tradisional","Email","Telegram"]'::jsonb, '"Surat tradisional"'::jsonb, 1, 10, 'Surat fisik menggunakan layanan pos dan prangko.'
),
(
  'k3-bind-08-09', 'k3-bind-08', 'choose_correct', 'Jika teman di daerah lain sedang terkena musibah banjir, isi surat kita sebaiknya berisi...', '["Ejekan","Ucapan turut bersedih dan doa agar cepat pulih (Simpati)","Pamer mainan baru","Tagihan utang"]'::jsonb, '"Ucapan turut bersedih dan doa agar cepat pulih (Simpati)"'::jsonb, 1, 10, 'Surat bisa menjadi penghibur.'
),
(
  'k3-bind-08-10', 'k3-bind-08', 'choose_correct', 'Persahabatan sejati tidak memandang...', '["Uang, suku, atau negara asal","Buku sekolah","Cara berjalan","Rambut yang rapi"]'::jsonb, '"Uang, suku, atau negara asal"'::jsonb, 1, 10, 'Berteman harus tulus tanpa diskriminasi (syarat fisik/harta).'
),
(
  'k3-bind-08-11', 'k3-bind-08', 'choose_correct', 'Format penulisan Tempat dan Tanggal pembuatan surat yang benar adalah...', '["Jakarta 12 Agustus 2026","Jakarta, 12 Agustus 2026","jakarta 12 agustus 2026","Jakarta - 12 Agustus 2026"]'::jsonb, '"Jakarta, 12 Agustus 2026"'::jsonb, 2, 10, 'Ada koma memisahkan tempat dan tanggal, serta awal nama tempat/bulan kapital.'
),
(
  'k3-bind-08-12', 'k3-bind-08', 'choose_correct', 'Surat pribadi (surat untuk teman) menggunakan ragam bahasa...', '["Sangat resmi / Kaku seperti surat dinas","Santai, sopan, dan akrab (tidak kaku)","Kasar","Sandi morse"]'::jsonb, '"Santai, sopan, dan akrab (tidak kaku)"'::jsonb, 2, 10, 'Surat pribadi boleh menggunakan ragam bahasa sehari-hari asal sopan.'
),
(
  'k3-bind-08-13', 'k3-bind-08', 'choose_correct', 'Dalam surat balasan, Dina menceritakan tentang indahnya Pantai Kuta di kotanya. Tujuan paragraf cerita (Deskripsi) tersebut adalah...', '["Menakut-nakuti temannya","Mengenalkan kekayaan alam daerahnya kepada sahabat di seberang","Menyombongkan kekayaan ayahnya","Menyuruh temannya pindah rumah"]'::jsonb, '"Mengenalkan kekayaan alam daerahnya kepada sahabat di seberang"'::jsonb, 2, 10, 'Saling bertukar cerita kebudayaan / pariwisata daerah.'
),
(
  'k3-bind-08-14', 'k3-bind-08', 'choose_correct', 'Perbedaan utama Surat Fisik (kertas) dan Email (Surat Elektronik) adalah...', '["Email butuh prangko, surat fisik butuh pulsa","Surat fisik lebih cepat sampai hitungan detik daripada email","Email dikirim lewat internet hitungan detik, surat fisik lewat kurir butuh waktu berhari-hari","Email menggunakan merpati pos"]'::jsonb, '"Email dikirim lewat internet hitungan detik, surat fisik lewat kurir butuh waktu berhari-hari"'::jsonb, 2, 10, 'Email memanfaatkan teknologi digital cepat.'
),
(
  'k3-bind-08-15', 'k3-bind-08', 'choose_correct', 'Membaca surat dari sahabat dari provinsi Papua membuat Asep yang ada di Bandung banyak tahu tradisi Papua. Asep mendapat manfaat...', '["Nilai matematika naik","Pengetahuan lintas budaya nusantara (Literasi budaya)","Menjadi juara lari","Uang jajan"]'::jsonb, '"Pengetahuan lintas budaya nusantara (Literasi budaya)"'::jsonb, 2, 10, 'Saling bersurat adalah jembatan pertukaran informasi budaya.'
),
(
  'k3-bind-08-16', 'k3-bind-08', 'choose_correct', 'Bagian salam penutup yang sering dipakai di surat pribadi untuk teman adalah...', '["Hormat kami, / Tertanda Direktur","Salam kangen dari sahabatmu,","Wassalamualaikum Wr. Wb. (Hanya untuk resmi)","Demikian surat edaran ini"]'::jsonb, '"Salam kangen dari sahabatmu,"'::jsonb, 2, 10, 'Salam penutup bernada akrab.'
),
(
  'k3-bind-08-17', 'k3-bind-08', 'choose_correct', 'Kata tanya untuk menanyakan keadaan/kabar teman dalam surat adalah...', '["Siapa kabarmu?","Di mana kabarmu?","Berapa kabarmu?","Bagaimana kabarmu?"]'::jsonb, '"Bagaimana kabarmu?"'::jsonb, 2, 10, '"Bagaimana" (How) untuk menanyakan kondisi/keadaan.'
),
(
  'k3-bind-08-18', 'k3-bind-08', 'choose_correct', 'Dalam cerita "Sahabat dari Seberang", terjadi miskomunikasi bahasa. Tokoh A berkata "Cokot", yang di daerah A (Sunda) artinya "Ambil", tapi di daerah B (Jawa) "Cokot" artinya "Gigit". Bagaimana cara mengatasi salah paham (miskomunikasi) budaya seperti ini?', '["Langsung marah dan memukul teman","Tertawa terbahak-bahak dan mengejeknya","Saling bertanya arti kata tersebut dengan tenang dan menjelaskan maksud bahasa daerah masing-masing","Tidak mau lagi bicara selamanya"]'::jsonb, '"Saling bertanya arti kata tersebut dengan tenang dan menjelaskan maksud bahasa daerah masing-masing"'::jsonb, 3, 10, 'Toleransi linguistik: menanyakan maksud untuk menghindari cekcok.'
),
(
  'k3-bind-08-19', 'k3-bind-08', 'choose_correct', 'Bacalah penggalan surat ini: "Semoga suatu saat nanti liburan sekolah tiba, kita bisa bertemu langsung ya!"
Kalimat di atas dalam struktur surat pribadi disebut bagian...', '["Salam pembuka","Isi surat (inti)","Harapan / Penutup surat","Alamat tujuan"]'::jsonb, '"Harapan / Penutup surat"'::jsonb, 3, 10, 'Paragraf terakhir surat pribadi biasanya berisi harapan ke depan sebelum salam penutup.'
),
(
  'k3-bind-08-20', 'k3-bind-08', 'choose_correct', 'Penggunaan Tanda Baca Koma (,) dalam alamat pengiriman surat yang TEPAT adalah...', '["Untuk Sahabatku, Dito, di, Jalan Merpati 4, Surabaya","Untuk Sahabatku Dito di Jalan Merpati 4 Surabaya","Untuk Sahabatku Dito, di Jalan Merpati 4, Surabaya.","Untuk Sahabatku Dito, di Jalan Merpati 4 Surabaya,"]'::jsonb, '"Untuk Sahabatku Dito, di Jalan Merpati 4, Surabaya."'::jsonb, 3, 10, 'Koma memisahkan unsur nama, dan memisahkan jalan dengan kota.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
