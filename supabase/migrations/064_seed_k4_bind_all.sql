
-- Migration: 064_seed_k4_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k4-bind-01 sampai 08 (Total 160 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k4-bind-01-01', 'k4-bind-01', 'choose_correct', 'Sebagai anak yang "Sudah Besar" (kelas 4 SD), kita diharapkan bisa melakukan tugas ringan sendiri, seperti...', '["Membayar pajak","Merapikan tempat tidur sendiri","Menyetir mobil","Bekerja mencari uang"]'::jsonb, '"Merapikan tempat tidur sendiri"'::jsonb, 1, 10, 'Merapikan tempat tidur adalah bentuk tanggung jawab kemandirian dasar.'
),
(
  'k4-bind-01-02', 'k4-bind-01', 'choose_correct', 'Kata sifat yang menggambarkan anak yang bisa mengerjakan tugasnya sendiri tanpa disuruh adalah...', '["Pemalas","Mandiri","Cengeng","Manja"]'::jsonb, '"Mandiri"'::jsonb, 1, 10, 'Mandiri berarti tidak bergantung pada orang lain.'
),
(
  'k4-bind-01-03', 'k4-bind-01', 'choose_correct', 'Buku cerita harian yang ditulis sendiri tentang kejadian sehari-hari disebut...', '["Kamus","Buku harian (Diary)","Koran","Majalah"]'::jsonb, '"Buku harian (Diary)"'::jsonb, 1, 10, 'Buku harian mencatat pengalaman pribadi penulis.'
),
(
  'k4-bind-01-04', 'k4-bind-01', 'choose_correct', 'Surat yang dikirim melalui internet disebut...', '["Surat pos","Telegram","Surat Elektronik (Surel / Email)","Wesel"]'::jsonb, '"Surat Elektronik (Surel / Email)"'::jsonb, 1, 10, 'Email adalah kependekan dari Electronic Mail.'
),
(
  'k4-bind-01-05', 'k4-bind-01', 'choose_correct', 'Dalam kamus, kata-kata disusun berdasarkan urutan...', '["Alfabet (A-Z)","Panjang kata","Seringnya dipakai","Kesukaan pembuat kamus"]'::jsonb, '"Alfabet (A-Z)"'::jsonb, 1, 10, 'Kamus disusun secara alfabetis agar mudah dicari.'
),
(
  'k4-bind-01-06', 'k4-bind-01', 'choose_correct', 'Kalimat "Budi membaca buku" adalah contoh kalimat yang memiliki unsur Subjek, Predikat, dan Objek. "Budi" berkedudukan sebagai...', '["Predikat","Subjek","Objek","Keterangan"]'::jsonb, '"Subjek"'::jsonb, 1, 10, 'Subjek adalah pelaku dalam kalimat.'
),
(
  'k4-bind-01-07', 'k4-bind-01', 'choose_correct', 'Pada kalimat "Siti menyiram tanaman", yang berkedudukan sebagai Objek adalah...', '["Siti","menyiram","tanaman","Siti menyiram"]'::jsonb, '"tanaman"'::jsonb, 1, 10, 'Objek adalah sasaran tindakan (yang disiram).'
),
(
  'k4-bind-01-08', 'k4-bind-01', 'choose_correct', 'Kata dasar dari "membaca" adalah...', '["Beca","Baca","Memb","Membaca"]'::jsonb, '"Baca"'::jsonb, 1, 10, 'Membaca berasal dari awalan me- dan kata dasar baca.'
),
(
  'k4-bind-01-09', 'k4-bind-01', 'choose_correct', 'Kalimat Transitif adalah kalimat yang membutuhkan...', '["Titik","Objek","Tanda tanya","Subjek saja"]'::jsonb, '"Objek"'::jsonb, 1, 10, 'Kalimat transitif harus ada objeknya agar maknanya jelas.'
),
(
  'k4-bind-01-10', 'k4-bind-01', 'choose_correct', 'Kata kerja "Tidur" tidak membutuhkan objek (misal: "Budi tidur"). Kalimat ini disebut kalimat...', '["Transitif","Intransitif","Perintah","Tanya"]'::jsonb, '"Intransitif"'::jsonb, 1, 10, 'Intransitif adalah kalimat tanpa objek.'
),
(
  'k4-bind-01-11', 'k4-bind-01', 'choose_correct', 'Manakah di bawah ini yang merupakan kalimat TRANSITIF?', '["Andi berlari kencang.","Siti menangis tersedu-sedu.","Budi menendang bola.","Kucing itu sedang tidur."]'::jsonb, '"Budi menendang bola."'::jsonb, 2, 10, '"bola" bertindak sebagai objek dari kata kerja "menendang".'
),
(
  'k4-bind-01-12', 'k4-bind-01', 'choose_correct', 'Manakah di bawah ini yang merupakan kalimat INTRANSITIF?', '["Dina memakan apel.","Burung itu terbang tinggi.","Ayah mencuci motor.","Ibu membeli sayur."]'::jsonb, '"Burung itu terbang tinggi."'::jsonb, 2, 10, '"terbang" tidak memerlukan objek penderita.'
),
(
  'k4-bind-01-13', 'k4-bind-01', 'choose_correct', 'Kalimat "Adik menangis di kamar". "di kamar" berkedudukan sebagai...', '["Subjek","Predikat","Objek","Keterangan Tempat"]'::jsonb, '"Keterangan Tempat"'::jsonb, 2, 10, 'Menjelaskan lokasi kejadian.'
),
(
  'k4-bind-01-14', 'k4-bind-01', 'choose_correct', 'Kata "Fobia" dalam kamus berarti...', '["Rasa senang yang berlebihan","Ketakutan yang sangat berlebihan terhadap suatu benda atau keadaan","Keberanian luar biasa","Hobi mengumpulkan barang"]'::jsonb, '"Ketakutan yang sangat berlebihan terhadap suatu benda atau keadaan"'::jsonb, 2, 10, 'Fobia adalah ketakutan ekstrem tak wajar.'
),
(
  'k4-bind-01-15', 'k4-bind-01', 'choose_correct', 'Untuk mencari arti kata "Kemandirian" di dalam kamus, kita harus mencari pada awalan huruf...', '["K","E","M","D"]'::jsonb, '"K"'::jsonb, 2, 10, 'Dicari berdasarkan kata dasarnya (Mandiri) atau langsung ke huruf K (Kemandirian).'
),
(
  'k4-bind-01-16', 'k4-bind-01', 'choose_correct', 'Penggunaan tanda kutip ("...") biasanya dipakai untuk...', '["Mengakhiri kalimat","Memisahkan kalimat setara","Mengapit petikan langsung dari pembicaraan (kalimat langsung)","Menyingkat kata"]'::jsonb, '"Mengapit petikan langsung dari pembicaraan (kalimat langsung)"'::jsonb, 2, 10, 'Tanda kutip dipakai pada dialog atau kalimat langsung.'
),
(
  'k4-bind-01-17', 'k4-bind-01', 'choose_correct', 'Jika kamu menulis surat elektronik (Email) kepada gurumu, bahasa yang digunakan sebaiknya...', '["Bahasa gaul (slang)","Baku, sopan, dan santun","Kasar","Campuran bahasa daerah"]'::jsonb, '"Baku, sopan, dan santun"'::jsonb, 2, 10, 'Email ke sosok otoritas (guru) harus formal/sopan.'
),
(
  'k4-bind-01-18', 'k4-bind-01', 'choose_correct', 'Apa fungsi kalimat utama dalam sebuah paragraf?', '["Sebagai kalimat penutup saja","Memuat ide pokok atau gagasan utama yang menjadi inti dari paragraf tersebut","Hanya untuk hiasan tulisan","Berisi rincian contoh-contoh"]'::jsonb, '"Memuat ide pokok atau gagasan utama yang menjadi inti dari paragraf tersebut"'::jsonb, 3, 10, 'Kalimat utama adalah jiwa/inti paragraf.'
),
(
  'k4-bind-01-19', 'k4-bind-01', 'choose_correct', 'Kata berawalan "me-" jika dirangkai dengan kata dasar berawalan huruf K, P, T, S (contoh: me- + potong), huruf awalnya akan...', '["Tetap (mepotong)","Luluh / Melebur menjadi \"memotong\"","Berubah menjadi huruf R (merotong)","Ditambah huruf X"]'::jsonb, '"Luluh / Melebur menjadi \"memotong\""'::jsonb, 3, 10, 'K,P,T,S meluluh jika bertemu awalan me- / pe-.'
),
(
  'k4-bind-01-20', 'k4-bind-01', 'choose_correct', 'Dalam cerita "Sudah Besar", tak jarang anak yang baru pubertas mengalami perubahan emosi. Dalam menulis buku harian (diary), fungsi psikologis yang didapat adalah...', '["Menyebarkan rahasia ke seluruh dunia","Sebagai sarana curhat (katarsis) melepaskan beban emosi secara tertulis","Membuat buku harian jadi kotor","Meminta uang"]'::jsonb, '"Sebagai sarana curhat (katarsis) melepaskan beban emosi secara tertulis"'::jsonb, 3, 10, 'Diary therapy baik untuk kesehatan mental anak.'
),
(
  'k4-bind-02-01', 'k4-bind-02', 'choose_correct', '"Di bawah atap" bermakna kita hidup di dalam satu rumah. Sesama anggota keluarga harus saling...', '["Menyalahkan","Membenci","Tolong-menolong","Mendiamkan"]'::jsonb, '"Tolong-menolong"'::jsonb, 1, 10, 'Kerukunan adalah kunci keluarga bahagia.'
),
(
  'k4-bind-02-02', 'k4-bind-02', 'choose_correct', 'Kata yang menghubungkan dua kalimat setara (seperti dan, tetapi, atau) disebut...', '["Kata kerja","Kata penghubung (Konjungsi)","Kata benda","Kata sifat"]'::jsonb, '"Kata penghubung (Konjungsi)"'::jsonb, 1, 10, 'Konjungsi merangkai kata/kalimat.'
),
(
  'k4-bind-02-03', 'k4-bind-02', 'choose_correct', 'Kalimat majemuk yang memakai kata hubung "dan" menyatakan...', '["Pilihan","Pertentangan","Penambahan / Gabungan yang sejalan","Sebab-akibat"]'::jsonb, '"Penambahan / Gabungan yang sejalan"'::jsonb, 1, 10, '"Dan" menggabungkan dua hal yang setara.'
),
(
  'k4-bind-02-04', 'k4-bind-02', 'choose_correct', 'Kata hubung "tetapi" digunakan untuk menyatakan...', '["Pilihan","Pertentangan","Penambahan","Syarat"]'::jsonb, '"Pertentangan"'::jsonb, 1, 10, '"Tetapi" mempertentangkan dua kondisi (misal: kecil tetapi kuat).'
),
(
  'k4-bind-02-05', 'k4-bind-02', 'choose_correct', 'Kata hubung "atau" digunakan untuk menyatakan...', '["Pilihan","Pertentangan","Penambahan","Akibat"]'::jsonb, '"Pilihan"'::jsonb, 1, 10, 'Memilih satu di antara beberapa opsi.'
),
(
  'k4-bind-02-06', 'k4-bind-02', 'choose_correct', 'Gabungkan kalimat ini: "Budi suka apel. Andi suka jeruk." (keduanya sejalan/beda orang tapi rukun)', '["Budi suka apel atau Andi suka jeruk","Budi suka apel tetapi Andi suka jeruk","Budi suka apel dan Andi suka jeruk","Budi suka apel karena Andi suka jeruk"]'::jsonb, '"Budi suka apel dan Andi suka jeruk"'::jsonb, 1, 10, 'Digabung dengan konjungsi penambahan.'
),
(
  'k4-bind-02-07', 'k4-bind-02', 'choose_correct', 'Lengkapilah! "Ayah ingin pergi memancing, ... hari hujan deras."', '["Dan","Atau","Tetapi","Karena"]'::jsonb, '"Tetapi"'::jsonb, 1, 10, 'Hujan deras menghalangi niat ayah (pertentangan).'
),
(
  'k4-bind-02-08', 'k4-bind-02', 'choose_correct', 'Lengkapilah! "Kamu mau minum teh ... susu?"', '["Dan","Atau","Tetapi","Sehingga"]'::jsonb, '"Atau"'::jsonb, 1, 10, 'Kalimat tanya menawarkan pilihan.'
),
(
  'k4-bind-02-09', 'k4-bind-02', 'choose_correct', 'Kata tanya "Di mana" digunakan untuk menanyakan...', '["Waktu","Orang","Tempat","Alasan"]'::jsonb, '"Teman"'::jsonb, 1, 10, 'Maaf, jawabannya Tempat.'
),
(
  'k4-bind-02-10', 'k4-bind-02', 'choose_correct', 'Kata tanya "Kapan" digunakan untuk menanyakan...', '["Tempat","Waktu","Orang","Cara"]'::jsonb, '"Waktu"'::jsonb, 1, 10, 'Kapan = When (waktu).'
),
(
  'k4-bind-02-11', 'k4-bind-02', 'choose_correct', 'Kata "di" yang disambung dengan kata dasarnya berfungsi sebagai...', '["Kata depan penunjuk tempat","Awalan pembentuk kata kerja pasif","Kata penghubung","Kata seru"]'::jsonb, '"Awalan pembentuk kata kerja pasif"'::jsonb, 2, 10, 'Contoh: dimakan, dipukul (kata kerja pasif).'
),
(
  'k4-bind-02-12', 'k4-bind-02', 'choose_correct', 'Penulisan kata depan "di" yang TEPAT di bawah ini adalah...', '["Buku itu disekolah.","Buku itu di sekolah.","Ikan itu di goreng.","Ikan itu di Goreng."]'::jsonb, '"Buku itu di sekolah."'::jsonb, 2, 10, '"di sekolah" menunjuk tempat, jadi dipisah.'
),
(
  'k4-bind-02-13', 'k4-bind-02', 'choose_correct', 'Teks yang berisi pendapat, pandangan, atau argumen penulis terhadap suatu masalah disebut teks...', '["Narasi","Deskripsi","Persuasi","Argumentasi"]'::jsonb, '"Argumentasi"'::jsonb, 2, 10, 'Argumentasi berisi alasan untuk meyakinkan pembaca.'
),
(
  'k4-bind-02-14', 'k4-bind-02', 'choose_correct', 'Jika kamu menulis teks argumentasi, selain pendapat/ide, kamu WAJIB menyertakan...', '["Gambar lucu","Alasan / Bukti kuat yang mendukung pendapatmu","Dongeng","Puisi"]'::jsonb, '"Alasan / Bukti kuat yang mendukung pendapatmu"'::jsonb, 2, 10, 'Argumen tanpa bukti hanyalah omong kosong.'
),
(
  'k4-bind-02-15', 'k4-bind-02', 'choose_correct', 'Kata tanya "Bagaimana" digunakan untuk menanyakan...', '["Tempat kejadian","Waktu kejadian","Cara, keadaan, atau proses terjadinya sesuatu","Nama orang"]'::jsonb, '"Cara, keadaan, atau proses terjadinya sesuatu"'::jsonb, 2, 10, 'Bagaimana = How (menanyakan proses/cara).'
),
(
  'k4-bind-02-16', 'k4-bind-02', 'choose_correct', 'Lengkapilah kalimat majemuk ini: "Rina adalah anak yang pintar, ... ia tidak pernah sombong."', '["Karena","Dan","Tetapi","Atau"]'::jsonb, '"Tetapi"'::jsonb, 2, 10, 'Pintar tapi tidak sombong adalah pertentangan sifat positif.'
),
(
  'k4-bind-02-17', 'k4-bind-02', 'choose_correct', 'Wawancara (Interview) adalah kegiatan tanya jawab dengan seseorang (narasumber). Orang yang mengajukan pertanyaan disebut...', '["Narasumber","Pewawancara","Kameramen","Penonton"]'::jsonb, '"Pewawancara"'::jsonb, 2, 10, 'Pewawancara (Interviewer) adalah yang bertanya.'
),
(
  'k4-bind-02-18', 'k4-bind-02', 'choose_correct', 'Manakah contoh kalimat majemuk bertingkat (anak kalimat dan induk kalimat)?', '["Budi menangis dan Dina tertawa.","Kamu pilih es krim atau cokelat?","Ibu tidak pergi ke pasar karena hari hujan deras.","Ayah lelah tetapi ia tetap bekerja."]'::jsonb, '"Ibu tidak pergi ke pasar karena hari hujan deras."'::jsonb, 3, 10, '"karena" merupakan konjungsi sebab-akibat (majemuk bertingkat).'
),
(
  'k4-bind-02-19', 'k4-bind-02', 'choose_correct', 'Dalam melakukan Wawancara, etika pertama yang harus dilakukan pewawancara adalah...', '["Langsung memberikan pertanyaan sulit","Meminta uang kepada narasumber","Memperkenalkan diri dan menjelaskan tujuan wawancara","Memotong pembicaraan narasumber"]'::jsonb, '"Memperkenalkan diri dan menjelaskan tujuan wawancara"'::jsonb, 3, 10, 'Etika wawancara dimulai dengan perkenalan (SOP).'
),
(
  'k4-bind-02-20', 'k4-bind-02', 'choose_correct', 'Penggunaan awalan "di-" dan kata depan "di" sering salah. Manakah kalimat yang SEMUANYA benar?', '["Bolanya ditendang di lapangan.","Bolanya di tendang dilapangan.","Bolanya ditendang dilapangan.","Bolanya di tendang di lapangan."]'::jsonb, '"Bolanya ditendang di lapangan."'::jsonb, 3, 10, 'ditendang (kata kerja pasif, sambung). di lapangan (tempat, pisah).'
),
(
  'k4-bind-03-01', 'k4-bind-03', 'choose_correct', '"Lihat sekitar" mengajak kita waspada di jalan. Tempat menyeberang pejalan kaki yang diberi garis-garis putih disebut...', '["Trotoar","Zebra cross","Halte","Taman"]'::jsonb, '"Zebra cross"'::jsonb, 1, 10, 'Zebra cross dirancang untuk penyeberangan aman.'
),
(
  'k4-bind-03-02', 'k4-bind-03', 'choose_correct', 'Lampu lalu lintas menyala KUNING artinya kendaraan harus...', '["Jalan cepat","Berhenti total","Hati-hati / bersiap berhenti","Mundur"]'::jsonb, '"Hati-hati / bersiap berhenti"'::jsonb, 1, 10, 'Kuning tanda transisi ke merah.'
),
(
  'k4-bind-03-03', 'k4-bind-03', 'choose_correct', 'Teks yang berisi petunjuk letak suatu tempat agar kita tidak tersesat disebut...', '["Denah / Peta","Resep","Puisi","Kamus"]'::jsonb, '"Denah / Peta"'::jsonb, 1, 10, 'Denah memudahkan pencarian lokasi.'
),
(
  'k4-bind-03-04', 'k4-bind-03', 'choose_correct', 'Arah mata angin yang selalu menunjuk ke bagian ATAS pada peta adalah arah...', '["Selatan","Utara","Timur","Barat"]'::jsonb, '"Utara"'::jsonb, 1, 10, 'Utara adalah standar patokan atas pada peta.'
),
(
  'k4-bind-03-05', 'k4-bind-03', 'choose_correct', 'Kalimat yang berisi perintah atau larangan yang tegas dinamakan kalimat...', '["Tanya","Perintah / Imperatif","Berita","Pujian"]'::jsonb, '"Perintah / Imperatif"'::jsonb, 1, 10, 'Kalimat perintah (imperatif) ditandai dengan tanda seru (!).'
),
(
  'k4-bind-03-06', 'k4-bind-03', 'choose_correct', 'Mana yang merupakan kalimat larangan?', '["Ayo kita pergi!","Tolong ambilkan buku.","Jangan buang sampah sembarangan!","Siapa namamu?"]'::jsonb, '"Jangan buang sampah sembarangan!"'::jsonb, 1, 10, '"Jangan" adalah penanda larangan.'
),
(
  'k4-bind-03-07', 'k4-bind-03', 'choose_correct', 'Tanda baca yang mengakhiri kalimat perintah adalah...', '["Titik (.)","Koma (,)","Tanya (?)","Seru (!)"]'::jsonb, '"Seru (!)"'::jsonb, 1, 10, 'Tanda seru menandakan penekanan/perintah.'
),
(
  'k4-bind-03-08', 'k4-bind-03', 'choose_correct', 'Orang yang mengemudikan kereta api disebut...', '["Pilot","Masinis","Nakhoda","Sopir"]'::jsonb, '"Masinis"'::jsonb, 1, 10, 'Masinis adalah pengemudi kereta api.'
),
(
  'k4-bind-03-09', 'k4-bind-03', 'choose_correct', 'Surat Izin Mengemudi (SIM) wajib dimiliki oleh orang yang ingin mengendarai...', '["Sepeda","Kereta dorong","Kendaraan bermotor (Motor/Mobil)","Kuda"]'::jsonb, '"Kendaraan bermotor (Motor/Mobil)"'::jsonb, 1, 10, 'SIM adalah bukti legalitas mengemudi kendaraan bermotor.'
),
(
  'k4-bind-03-10', 'k4-bind-03', 'choose_correct', 'Kata "Awas!" termasuk jenis kata...', '["Tanya","Kerja","Benda","Seru (Interjeksi)"]'::jsonb, '"Seru (Interjeksi)"'::jsonb, 1, 10, 'Kata seru dipakai untuk mengekspresikan peringatan.'
),
(
  'k4-bind-03-11', 'k4-bind-03', 'choose_correct', 'Apa makna dari rambu lalu lintas berbentuk lingkaran merah dengan garis putih (atau strip min di tengahnya)?', '["Boleh parkir","Dilarang masuk / Dilarang lewat","Rumah sakit","Banyak anak-anak"]'::jsonb, '"Dilarang masuk / Dilarang lewat"'::jsonb, 2, 10, 'Strip merah putih adalah tanda dilarang melintas (verboden).'
),
(
  'k4-bind-03-12', 'k4-bind-03', 'choose_correct', 'Kata awalan "ber-" jika digabung dengan kata dasar "sepeda" menjadi...', '["Bersepeda","Besepeda","Bersepedah","Mensepeda"]'::jsonb, '"Bersepeda"'::jsonb, 2, 10, 'Ber- + sepeda = bersepeda.'
),
(
  'k4-bind-03-13', 'k4-bind-03', 'choose_correct', 'Awalan "ber-" dapat bermakna "memakai atau menggunakan". Manakah kalimat yang awalan ber- nya bermakna memakai?', '["Budi berkeringat banyak.","Ayah berdasi hitam.","Kaca itu berdebu.","Andi berlari kencang."]'::jsonb, '"Ayah berdasi hitam."'::jsonb, 2, 10, 'Berdasi = memakai dasi.'
),
(
  'k4-bind-03-14', 'k4-bind-03', 'choose_correct', 'Awalan "ber-" yang bermakna "memiliki" terdapat pada kalimat...', '["Ular itu berbisa.","Ibu berbelanja.","Siti bersepatu.","Adik bernyanyi."]'::jsonb, '"Ular itu berbisa."'::jsonb, 2, 10, 'Berbisa = memiliki bisa.'
),
(
  'k4-bind-03-15', 'k4-bind-03', 'choose_correct', 'Paragraf yang menggambarkan suatu objek atau tempat secara jelas sehingga pembaca seolah melihat langsung disebut paragraf...', '["Narasi","Persuasi","Deskripsi","Argumentasi"]'::jsonb, '"Deskripsi"'::jsonb, 2, 10, 'Deskripsi menggambarkan ciri-ciri fisik.'
),
(
  'k4-bind-03-16', 'k4-bind-03', 'choose_correct', 'Jika kamu menjelaskan arah dari rumah ke sekolah: "Keluar gang, belok kanan, lalu lurus sampai perempatan." Ini adalah contoh teks...', '["Puisi","Petunjuk arah (Panduan ruang)","Dongeng","Berita"]'::jsonb, '"Petunjuk arah (Panduan ruang)"'::jsonb, 2, 10, 'Panduan navigasi arah.'
),
(
  'k4-bind-03-17', 'k4-bind-03', 'choose_correct', 'Singkatan dari "Lampu Pengatur Lalu Lintas" secara resmi di Indonesia sering disebut...', '["Zebra Cross","Trotoar","APILL (Alat Pemberi Isyarat Lalu Lintas)","Halte"]'::jsonb, '"APILL (Alat Pemberi Isyarat Lalu Lintas)"'::jsonb, 2, 10, 'APILL adalah singkatan resmi dari lampu merah.'
),
(
  'k4-bind-03-18', 'k4-bind-03', 'choose_correct', 'Perhatikan kalimat majemuk ini: "Sopir bus itu mengerem mendadak sehingga penumpangnya terkejut." Kata penghubung "sehingga" menyatakan hubungan...', '["Pilihan","Sebab-akibat","Pertentangan","Waktu"]'::jsonb, '"Sebab-akibat"'::jsonb, 3, 10, 'Sebabnya mengerem mendadak, akibatnya penumpang terkejut.'
),
(
  'k4-bind-03-19', 'k4-bind-03', 'choose_correct', 'Makna kiasan (idiom) "Rambu-rambu kehidupan" berarti...', '["Lampu merah yang dipasang di dalam rumah","Aturan moral dan agama yang menuntun manusia agar tidak tersesat dalam hidup","Hiasan dinding jalanan","Tongkat pramuka"]'::jsonb, '"Aturan moral dan agama yang menuntun manusia agar tidak tersesat dalam hidup"'::jsonb, 3, 10, 'Rambu adalah pedoman/peringatan untuk keselamatan jalan maupun hidup.'
),
(
  'k4-bind-03-20', 'k4-bind-03', 'choose_correct', 'Manakah penulisan kalimat langsung yang TEPAT?', '["Pak Polisi berkata, \"Tunjukkan SIM Anda!\".","Pak Polisi berkata: Tunjukkan SIM Anda!","Pak Polisi berkata \"tunjukkan SIM Anda!\"","\"Tunjukkan SIM Anda\"! kata Pak Polisi"]'::jsonb, '"Pak Polisi berkata, \"Tunjukkan SIM Anda!\"."'::jsonb, 3, 10, 'Diawali koma, tanda kutip ganda, huruf awal kapital, diakhiri tanda seru/titik dalam kutip.'
),
(
  'k4-bind-04-01', 'k4-bind-04', 'choose_correct', 'Kata "Meliuk" artinya...', '["Bergerak lurus kaku","Membungkuk","Melentingkan/melengkungkan tubuh ke kiri dan kanan (seperti ditiup angin)","Terjatuh"]'::jsonb, '"Melentingkan/melengkungkan tubuh ke kiri dan kanan (seperti ditiup angin)"'::jsonb, 1, 10, 'Liuk adalah gerak lengkung yang fleksibel.'
),
(
  'k4-bind-04-02', 'k4-bind-04', 'choose_correct', 'Kata "Menerjang" artinya...', '["Menyerang atau menubruk dengan keras","Mundur pelan-pelan","Menangis","Tidur nyenyak"]'::jsonb, '"Menyerang atau menubruk dengan keras"'::jsonb, 1, 10, 'Terjang berarti menabrak/menyerang dengan kekuatan.'
),
(
  'k4-bind-04-03', 'k4-bind-04', 'choose_correct', 'Gagasan utama (ide pokok) sebuah paragraf dapat kita temukan di dalam...', '["Kalimat penjelas","Kalimat utama","Judul buku","Daftar isi"]'::jsonb, '"Kalimat utama"'::jsonb, 1, 10, 'Kalimat utama memuat gagasan utama.'
),
(
  'k4-bind-04-04', 'k4-bind-04', 'choose_correct', 'Teks Wawancara disusun dalam bentuk...', '["Puisi","Tanya Jawab (Dialog)","Dongeng","Pantun"]'::jsonb, '"Tanya Jawab (Dialog)"'::jsonb, 1, 10, 'Wawancara memuat Q&A (Tanya-Jawab).'
),
(
  'k4-bind-04-05', 'k4-bind-04', 'choose_correct', 'Pewawancara mengajukan pertanyaan, sedangkan orang yang menjawab pertanyaan disebut...', '["Narasumber","Kameramen","Sutradara","Penulis"]'::jsonb, '"Narasumber"'::jsonb, 1, 10, 'Narasumber adalah sumber informasi.'
),
(
  'k4-bind-04-06', 'k4-bind-04', 'choose_correct', 'Kata tanya untuk menanyakan ALASAN adalah...', '["Apa","Siapa","Mengapa","Kapan"]'::jsonb, '"Mengapa"'::jsonb, 1, 10, 'Mengapa menuntut jawaban berupa alasan (karena).'
),
(
  'k4-bind-04-07', 'k4-bind-04', 'choose_correct', 'Kata tanya "Siapa" digunakan untuk menanyakan...', '["Waktu","Tempat","Orang / Tokoh","Benda"]'::jsonb, '"Orang / Tokoh"'::jsonb, 1, 10, 'Siapa (Who) menanyakan orang.'
),
(
  'k4-bind-04-08', 'k4-bind-04', 'choose_correct', 'Lawan kata dari "Menyerang" adalah...', '["Bertahan","Memukul","Maju","Marah"]'::jsonb, '"Bertahan"'::jsonb, 1, 10, 'Defensi (bertahan) adalah kebalikan ofensif (menyerang).'
),
(
  'k4-bind-04-09', 'k4-bind-04', 'choose_correct', 'Gerakan tari yang enerjik dan kuat sering disebut gerakan yang...', '["Lemas","Dinamis","Sedih","Kaku"]'::jsonb, '"Dinamis"'::jsonb, 1, 10, 'Dinamis berarti penuh tenaga dan berubah-ubah.'
),
(
  'k4-bind-04-10', 'k4-bind-04', 'choose_correct', 'Jika narasumber sedang bicara, sikap kita sebagai pewawancara adalah...', '["Mendengarkan dan mencatat dengan seksama","Memotong pembicaraannya","Bermain HP","Tidur"]'::jsonb, '"Mendengarkan dan mencatat dengan seksama"'::jsonb, 1, 10, 'Menyimak adalah etika jurnalistik/wawancara.'
),
(
  'k4-bind-04-11', 'k4-bind-04', 'choose_correct', 'Teks Narasi memiliki unsur-unsur pembangun cerita (unsur intrinsik). Yang BUKAN unsur intrinsik adalah...', '["Tokoh","Latar (Tempat/Waktu)","Harga buku","Alur (Jalan cerita)"]'::jsonb, '"Harga buku"'::jsonb, 2, 10, 'Harga buku bukan unsur cerita.'
),
(
  'k4-bind-04-12', 'k4-bind-04', 'choose_correct', 'Paragraf yang kalimat utamanya berada di AWAL paragraf disebut paragraf...', '["Induktif","Deduktif","Campuran","Deskriptif"]'::jsonb, '"Deduktif"'::jsonb, 2, 10, 'Deduktif dari umum (awal) ke khusus.'
),
(
  'k4-bind-04-13', 'k4-bind-04', 'choose_correct', 'Paragraf yang kalimat utamanya berada di AKHIR paragraf disebut paragraf...', '["Induktif","Deduktif","Campuran","Narasi"]'::jsonb, '"Induktif"'::jsonb, 2, 10, 'Induktif dari khusus ke umum (kesimpulan di akhir).'
),
(
  'k4-bind-04-14', 'k4-bind-04', 'choose_correct', 'Wawancara yang baik membutuhkan "Daftar Pertanyaan". Kata tanya yang sering digunakan disingkat menjadi 5W+1H, yaitu...', '["Apa, Siapa, Kapan, Di mana, Mengapa, Bagaimana","Apa, Apa lagi, Apa terus, Siapa","Mengapa, Kenapa, Gimanakah","Berapa harganya?"]'::jsonb, '"Apa, Siapa, Kapan, Di mana, Mengapa, Bagaimana"'::jsonb, 2, 10, 'What, Who, When, Where, Why, How.'
),
(
  'k4-bind-04-15', 'k4-bind-04', 'choose_correct', 'Kata penghubung (konjungsi) "Karena" dan "Oleh sebab itu" menunjukkan hubungan...', '["Waktu","Syarat","Sebab - Akibat","Pertentangan"]'::jsonb, '"Sebab - Akibat"'::jsonb, 2, 10, 'Menunjukkan kausalitas.'
),
(
  'k4-bind-04-16', 'k4-bind-04', 'choose_correct', 'Apa kepanjangan dari KBBI yang sering kita pakai untuk mencari arti kata?', '["Kamus Besar Bahasa Indonesia","Kumpulan Buku Bahasa Inggris","Katalog Benda Benda Indonesia","Kamus Bahasa Baru Indonesia"]'::jsonb, '"Kamus Besar Bahasa Indonesia"'::jsonb, 2, 10, 'KBBI adalah rujukan utama bahasa Indonesia.'
),
(
  'k4-bind-04-17', 'k4-bind-04', 'choose_correct', 'Majas Metafora adalah majas yang membandingkan benda mati seolah memiliki sifat makhluk hidup. Contohnya adalah...', '["Budi berlari seperti kuda.","Angin malam memeluk tubuhku yang kedinginan.","Rambutnya seputih kapas.","Kaca itu pecah."]'::jsonb, '"Angin malam memeluk tubuhku yang kedinginan."'::jsonb, 2, 10, 'Angin (benda mati) diumpamakan bisa memeluk (sifat hidup).'
),
(
  'k4-bind-04-18', 'k4-bind-04', 'choose_correct', 'Dalam laporan hasil wawancara, teknik menuliskan percakapan panjang menjadi satu paragraf cerita utuh yang singkat disebut dengan teknik...', '["Berdialog","Menulis narasi/merangkum","Menyalin persis","Mendikte"]'::jsonb, '"Menulis narasi/merangkum"'::jsonb, 3, 10, 'Merangkum esensi wawancara ke dalam paragraf naratif memudahkan pembaca.'
),
(
  'k4-bind-04-19', 'k4-bind-04', 'choose_correct', 'Lengkapilah kalimat rumpang ini dengan majas hiperbola (melebih-lebihkan): "Suara teriakan suporter sepak bola itu terdengar sampai..."', '["Telingaku","Membelah angkasa","Kamar sebelah","Lapangan"]'::jsonb, '"Membelah angkasa"'::jsonb, 3, 10, 'Membelah angkasa adalah efek melebih-lebihkan agar dramatis.'
),
(
  'k4-bind-04-20', 'k4-bind-04', 'choose_correct', 'Gaya bahasa (majas) "Personifikasi" terdapat pada kalimat...', '["Bapak memukul meja dengan keras.","Pena menari-nari di atas kertas putihku.","Budi secepat kilat.","Gunung itu sangat tinggi."]'::jsonb, '"Pena menari-nari di atas kertas putihku."'::jsonb, 3, 10, 'Pena diumpamakan bisa menari (memberi sifat manusia pada benda mati/personifikasi).'
),
(
  'k4-bind-05-01', 'k4-bind-05', 'choose_correct', 'Kata "Bertukar" barang di zaman dahulu sebelum ada uang disebut...', '["Kredit","Barter","Beli","Sewa"]'::jsonb, '"Barter"'::jsonb, 1, 10, 'Barter adalah menukar barang dengan barang.'
),
(
  'k4-bind-05-02', 'k4-bind-05', 'choose_correct', 'Alat tukar yang sah dan digunakan manusia zaman sekarang untuk membeli barang adalah...', '["Daun","Batu","Uang","Cangkang kerang"]'::jsonb, '"Uang"'::jsonb, 1, 10, 'Uang adalah alat pembayaran resmi.'
),
(
  'k4-bind-05-03', 'k4-bind-05', 'choose_correct', 'Teks yang berisi urutan cara membuat atau memakai sesuatu disebut teks...', '["Puisi","Narasi","Prosedur","Deskripsi"]'::jsonb, '"Prosedur"'::jsonb, 1, 10, 'Prosedur berisi tahapan/langkah.'
),
(
  'k4-bind-05-04', 'k4-bind-05', 'choose_correct', 'Kata hubung (konjungsi) antar kalimat yang biasa ada di teks prosedur adalah...', '["Dan, tetapi","Pertama, kemudian, selanjutnya, terakhir","Karena, sehingga","Namun, melainkan"]'::jsonb, '"Pertama, kemudian, selanjutnya, terakhir"'::jsonb, 1, 10, 'Konjungsi urutan (sekuensial).'
),
(
  'k4-bind-05-05', 'k4-bind-05', 'choose_correct', 'Orang yang pekerjaannya menjual barang di pasar disebut...', '["Pembeli","Pedagang","Kurir","Polisi"]'::jsonb, '"Pedagang"'::jsonb, 1, 10, 'Pedagang / penjual.'
),
(
  'k4-bind-05-06', 'k4-bind-05', 'choose_correct', 'Orang yang menukarkan uangnya untuk mendapatkan barang disebut...', '["Pedagang","Pembeli","Distributor","Bankir"]'::jsonb, '"Pembeli"'::jsonb, 1, 10, 'Pembeli / konsumen.'
),
(
  'k4-bind-05-07', 'k4-bind-05', 'choose_correct', 'Untuk mengetahui sisa uang kembalian, kita harus melakukan proses...', '["Penambahan","Pengurangan (Uang kita dikurangi harga barang)","Perkalian","Pembagian"]'::jsonb, '"Pengurangan (Uang kita dikurangi harga barang)"'::jsonb, 1, 10, 'Uang kembali = Uang bayar - Harga barang.'
),
(
  'k4-bind-05-08', 'k4-bind-05', 'choose_correct', 'Brosur atau selebaran yang ditempel untuk menawarkan barang dagangan disebut...', '["Kamus","Iklan","Puisi","Buku harian"]'::jsonb, '"Iklan"'::jsonb, 1, 10, 'Iklan bertujuan mempromosikan produk.'
),
(
  'k4-bind-05-09', 'k4-bind-05', 'choose_correct', 'Uang kertas seratus ribu rupiah berwarna...', '["Ungu","Merah","Hijau","Biru"]'::jsonb, '"Merah"'::jsonb, 1, 10, 'Pecahan Rp 100.000 berwarna merah.'
),
(
  'k4-bind-05-10', 'k4-bind-05', 'choose_correct', 'Menyimpan uang untuk keperluan masa depan disebut...', '["Meminjam","Mencuri","Menabung","Membeli"]'::jsonb, '"Menabung"'::jsonb, 1, 10, 'Menabung menahan sifat boros.'
),
(
  'k4-bind-05-11', 'k4-bind-05', 'choose_correct', 'Teks Prosedur menggunakan kalimat Perintah (Imperatif). Contoh kalimat perintah dalam cara membuat teh adalah...', '["Saya suka teh manis.","Tuangkan air panas ke dalam gelas!","Apakah kamu suka teh?","Teh ini sangat panas."]'::jsonb, '"Tuangkan air panas ke dalam gelas!"'::jsonb, 2, 10, '"Tuangkan" adalah kata kerja imperatif.'
),
(
  'k4-bind-05-12', 'k4-bind-05', 'choose_correct', 'Apa tujuan utama dari Teks Iklan?', '["Menakut-nakuti pembaca","Menyembunyikan informasi","Membujuk dan menarik perhatian orang agar membeli atau menggunakan suatu produk/jasa","Menceritakan dongeng hewan"]'::jsonb, '"Membujuk dan menarik perhatian orang agar membeli atau menggunakan suatu produk/jasa"'::jsonb, 2, 10, 'Iklan bersifat persuasif komersial.'
),
(
  'k4-bind-05-13', 'k4-bind-05', 'choose_correct', 'Kata "Diskon" sering ada dalam iklan. Diskon artinya...', '["Barang palsu","Potongan harga (harga menjadi lebih murah)","Harga menjadi dua kali lipat","Barang beracun"]'::jsonb, '"Potongan harga (harga menjadi lebih murah)"'::jsonb, 2, 10, 'Discount / rabat.'
),
(
  'k4-bind-05-14', 'k4-bind-05', 'choose_correct', 'Uang giral adalah uang berbentuk surat berharga atau saldo di bank. Contoh dari aktivitas memakai uang elektronik (giral) saat ini adalah...', '["Membayar pakai uang koin","Membayar pakai uang kertas","Membayar menggunakan scan QRIS (E-Wallet) melalui HP","Membayar pakai ayam"]'::jsonb, '"Membayar menggunakan scan QRIS (E-Wallet) melalui HP"'::jsonb, 2, 10, 'E-Wallet memotong saldo rekening digital.'
),
(
  'k4-bind-05-15', 'k4-bind-05', 'choose_correct', 'Lengkapilah kalimat iklan berikut ini agar menarik: "Minum Jus Jeruk Segar, tubuh ... !"', '["Lemah lunglai","Sehat dan ceria","Jadi ngantuk","Sakit perut"]'::jsonb, '"Sehat dan ceria"'::jsonb, 2, 10, 'Iklan butuh kata-kata bernuansa positif.'
),
(
  'k4-bind-05-16', 'k4-bind-05', 'choose_correct', 'Dalam cerita tentang asal mula uang, sebelum manusia menemukan uang koin emas/perak, mereka menggunakan kerang cowrie berharga sebagai alat ukur tukar. Apa kelemahan utama sistem barter murni sehingga uang diciptakan?', '["Barangnya terlalu bagus","Sulit menemukan orang yang butuh barang kita dan memiliki barang yang kita butuhkan pada saat bersamaan (Double coincidence of wants)","Barang barter terlalu ringan","Semua orang kaya"]'::jsonb, '"Sulit menemukan orang yang butuh barang kita dan memiliki barang yang kita butuhkan pada saat bersamaan (Double coincidence of wants)"'::jsonb, 2, 10, 'Barter butuh kecocokan ganda yang sangat sulit terjadi.'
),
(
  'k4-bind-05-17', 'k4-bind-05', 'choose_correct', 'Orang tua kita mencari uang dengan cara...', '["Meminta","Bekerja sesuai keahliannya (sebagai karyawan, pedagang, petani, dll)","Menunggu di rumah","Mencetak sendiri"]'::jsonb, '"Bekerja sesuai keahliannya (sebagai karyawan, pedagang, petani, dll)"'::jsonb, 2, 10, 'Pendapatan (income) diperoleh dari balas jasa kerja.'
),
(
  'k4-bind-05-18', 'k4-bind-05', 'choose_correct', 'Kalimat persuasif dalam iklan harus singkat, padat, dan jelas. Manakah kalimat iklan yang paling efektif untuk produk sabun mandi?', '["Sabun ini warnanya merah dan harumnya bunga mawar dari gunung.","Pakailah sabun kami karena kami membuatnya dari bahan-bahan yang susah dicari.","Kulit Bersih, Kuman Mati, Harum Sepanjang Hari. Pakai Sabun Mawar!","Sabun ini harganya lima ribu rupiah."]'::jsonb, '"Kulit Bersih, Kuman Mati, Harum Sepanjang Hari. Pakai Sabun Mawar!"'::jsonb, 3, 10, 'Singkat, menonjolkan manfaat, persuasif.'
),
(
  'k4-bind-05-19', 'k4-bind-05', 'choose_correct', 'Sistem ekonomi modern mengenal "Kuitansi" atau "Struk". Apa fungsi lembaran kertas struk tersebut saat kita berbelanja?', '["Sebagai bungkus makanan","Sebagai bukti sah pembayaran dan rincian transaksi","Sebagai tiket masuk","Sebagai kertas gambar"]'::jsonb, '"Sebagai bukti sah pembayaran dan rincian transaksi"'::jsonb, 3, 10, 'Struk bukti kita sudah melunasi tagihan.'
),
(
  'k4-bind-05-20', 'k4-bind-05', 'choose_correct', 'Penggunaan kata depan dan awalan. Mana yang BENAR?', '["Uangnya disita oleh pak polisi.","Uangnya di sita oleh pak polisi.","Uangnya disita di pak polisi.","Uangnya di sita di pak polisi."]'::jsonb, '"Uangnya disita oleh pak polisi."'::jsonb, 3, 10, 'disita (kata kerja, disambung).'
),
(
  'k4-bind-06-01', 'k4-bind-06', 'choose_correct', 'Kata "Satu Titik" bisa bermakna kita harus fokus pada satu tujuan. Cerita pendek fiksi yang mengisahkan perjalanan tokohnya (biasanya hewan) disebut...', '["Puisi","Fabel","Resep","Peta"]'::jsonb, '"Fabel"'::jsonb, 1, 10, 'Fabel menggunakan tokoh hewan yang bertingkah seperti manusia.'
),
(
  'k4-bind-06-02', 'k4-bind-06', 'choose_correct', 'Dalam cerita Fabel, hewan-hewan tersebut dapat...', '["Menghilang","Berbicara dan berpikir seperti manusia","Makan besi","Menjadi batu"]'::jsonb, '"Berbicara dan berpikir seperti manusia"'::jsonb, 1, 10, 'Ciri khas fabel adalah personifikasi satwa.'
),
(
  'k4-bind-06-03', 'k4-bind-06', 'choose_correct', 'Tokoh jahat atau tokoh yang melawan kebaikan dalam cerita disebut tokoh...', '["Protagonis","Antagonis","Tritagonis","Figuran"]'::jsonb, '"Antagonis"'::jsonb, 1, 10, 'Antagonis = peran penentang (jahat/jahil).'
),
(
  'k4-bind-06-04', 'k4-bind-06', 'choose_correct', 'Tokoh utama yang baik dan menjadi pusat cerita disebut tokoh...', '["Protagonis","Antagonis","Sutradara","Kameramen"]'::jsonb, '"Protagonis"'::jsonb, 1, 10, 'Protagonis = peran utama (biasanya baik).'
),
(
  'k4-bind-06-05', 'k4-bind-06', 'choose_correct', 'Pesan moral atau nasihat yang bisa kita ambil dari sebuah cerita disebut...', '["Judul","Alur","Latar","Amanat"]'::jsonb, '"Amanat"'::jsonb, 1, 10, 'Amanat adalah hikmah cerita.'
),
(
  'k4-bind-06-06', 'k4-bind-06', 'choose_correct', 'Latar tempat adalah unsur cerita yang menjelaskan...', '["Siapa yang jahat","Kapan terjadinya cerita","Di mana cerita itu terjadi (misal: di hutan, di sungai)","Cara membuat kue"]'::jsonb, '"Di mana cerita itu terjadi (misal: di hutan, di sungai)"'::jsonb, 1, 10, 'Latar tempat = lokasi kejadian.'
),
(
  'k4-bind-06-07', 'k4-bind-06', 'choose_correct', 'Kata "Titik" pada akhir kalimat digunakan untuk...', '["Bertanya","Mengakhiri kalimat berita/pernyataan","Berteriak","Memisahkan kata"]'::jsonb, '"Mengakhiri kalimat berita/pernyataan"'::jsonb, 1, 10, 'Tanda titik (.) penutup kalimat standar.'
),
(
  'k4-bind-06-08', 'k4-bind-06', 'choose_correct', 'Cerita "Si Kancil Anak Nakal" adalah contoh dari...', '["Fabel","Legenda","Mitos","Sejarah"]'::jsonb, '"Fabel"'::jsonb, 1, 10, 'Kancil adalah hewan.'
),
(
  'k4-bind-06-09', 'k4-bind-06', 'choose_correct', 'Kata sifat yang menggambarkan Kancil dalam banyak fabel Indonesia adalah...', '["Besar dan kuat","Cerdik dan banyak akal","Lambat dan pemalas","Jahat dan menyeramkan"]'::jsonb, '"Cerdik dan banyak akal"'::jsonb, 1, 10, 'Kancil ikon hewan licik/cerdik.'
),
(
  'k4-bind-06-10', 'k4-bind-06', 'choose_correct', 'Alur (plot) cerita adalah...', '["Rangkaian/urutan peristiwa dalam cerita dari awal sampai akhir","Nama penulis buku","Gambar di dalam buku","Harga buku"]'::jsonb, '"Rangkaian/urutan peristiwa dalam cerita dari awal sampai akhir"'::jsonb, 1, 10, 'Jalan cerita disebut alur.'
),
(
  'k4-bind-06-11', 'k4-bind-06', 'choose_correct', 'Manakah dari kata-kata berikut yang merupakan "Kata Sifat" (Adjektiva)?', '["Berlari","Cantik / Cerdik","Buku","Di atas"]'::jsonb, '"Cantik / Cerdik"'::jsonb, 2, 10, 'Menyatakan keadaan/sifat suatu benda/orang.'
),
(
  'k4-bind-06-12', 'k4-bind-06', 'choose_correct', 'Dalam fabel Kelinci dan Kura-Kura, sifat kelinci yang membuatnya kalah lomba lari adalah...', '["Rajin","Rendah hati","Sombong dan meremehkan musuh","Penyabar"]'::jsonb, '"Sombong dan meremehkan musuh"'::jsonb, 2, 10, 'Kelinci tidur di tengah lomba karena meremehkan lambatnya kura-kura.'
),
(
  'k4-bind-06-13', 'k4-bind-06', 'choose_correct', 'Pesan moral (Amanat) dari fabel Kelinci dan Kura-Kura adalah...', '["Orang lambat pasti mati","Kesombongan akan membawa kekalahan, dan ketekunan pasti membuahkan hasil","Kelinci hewan terbaik","Jangan ikut lomba"]'::jsonb, '"Kesombongan akan membawa kekalahan, dan ketekunan pasti membuahkan hasil"'::jsonb, 2, 10, 'Pesan agar tidak arogan.'
),
(
  'k4-bind-06-14', 'k4-bind-06', 'choose_correct', 'Penulisan huruf kapital yang BENAR untuk judul karangan adalah...', '["Kancil dan buaya yang bodoh","Kancil Dan Buaya Yang Bodoh","Kancil dan Buaya yang Bodoh","kancil dan buaya yang bodoh"]'::jsonb, '"Kancil dan Buaya yang Bodoh"'::jsonb, 2, 10, 'Tiap kata diawali kapital, kecuali kata depan/hubung (dan, yang).'
),
(
  'k4-bind-06-15', 'k4-bind-06', 'choose_correct', 'Teks "Satu Titik" mengajarkan fokus. Sinonim dari kata "Fokus" adalah...', '["Berpencar","Pemusatan perhatian","Berisik","Bermain-main"]'::jsonb, '"Pemusatan perhatian"'::jsonb, 2, 10, 'Fokus = konsentrasi penuh.'
),
(
  'k4-bind-06-16', 'k4-bind-06', 'choose_correct', 'Jika kamu menulis ulang cerita fabel menggunakan kata-katamu sendiri secara lebih ringkas, artinya kamu sedang membuat...', '["Puisi","Ringkasan / Sinopsis","Resep","Peta"]'::jsonb, '"Ringkasan / Sinopsis"'::jsonb, 2, 10, 'Sinopsis adalah inti sari cerita.'
),
(
  'k4-bind-06-17', 'k4-bind-06', 'choose_correct', 'Kata penghubung (konjungsi) penanda Alur Waktu yang sering digunakan dalam fabel adalah...', '["Tetapi, atau","Pada suatu hari, lalu, akhirnya","Karena, sebab","Bukan, melainkan"]'::jsonb, '"Pada suatu hari, lalu, akhirnya"'::jsonb, 2, 10, 'Menunjukkan sekuen kronologis cerita.'
),
(
  'k4-bind-06-18', 'k4-bind-06', 'choose_correct', 'Cerita rakyat fabel di Indonesia sangat kental dengan pesan moral yang tersirat. Apa yang dimaksud dengan pesan "Tersirat"?', '["Pesan yang ditulis jelas di akhir cerita dengan kalimat \"Pesan moralnya adalah...\"","Pesan yang tersembunyi di balik perilaku dan kejadian tokoh, sehingga pembaca harus menyimpulkannya sendiri","Pesan yang salah","Pesan yang disiarkan di radio"]'::jsonb, '"Pesan yang tersembunyi di balik perilaku dan kejadian tokoh, sehingga pembaca harus menyimpulkannya sendiri"'::jsonb, 3, 10, 'Tersirat = implisit (tidak tertulis langsung). Tersurat = eksplisit.'
),
(
  'k4-bind-06-19', 'k4-bind-06', 'choose_correct', 'Majas Metafora sering dipakai di fabel. Kalimat "Kancil adalah si otak kancil di hutan itu" (ini berulang/aneh). Kalimat "Kancil adalah bintang kejora di hutan gelap itu". Apa maksudnya?', '["Kancil benar-benar sebuah bintang di langit","Kancil adalah sosok yang cerdas dan menjadi penerang/solusi bagi hewan lain","Kancil suka keluar malam","Kancil memakan bintang"]'::jsonb, '"Kancil adalah sosok yang cerdas dan menjadi penerang/solusi bagi hewan lain"'::jsonb, 3, 10, 'Bintang kejora = sosok yang bersinar terang memandu.'
),
(
  'k4-bind-06-20', 'k4-bind-06', 'choose_correct', 'Dalam struktur narasi (alur), bagian awal cerita tempat penulis memperkenalkan nama tokoh, sifat, dan latar tempat disebut bagian...', '["Klimaks","Resolusi","Orientasi (Pengenalan)","Komplikasi"]'::jsonb, '"Orientasi (Pengenalan)"'::jsonb, 3, 10, 'Orientasi adalah pembukaan.'
),
(
  'k4-bind-07-01', 'k4-bind-07', 'choose_correct', 'Cerita turun-temurun dari nenek moyang yang diyakini pernah terjadi dan berkaitan dengan asal-usul suatu tempat disebut...', '["Legenda","Fabel","Resep","Berita"]'::jsonb, '"Legenda"'::jsonb, 1, 10, 'Legenda (contoh: Tangkuban Perahu).'
),
(
  'k4-bind-07-02', 'k4-bind-07', 'choose_correct', 'Legenda "Tangkuban Perahu" menceritakan asal-usul sebuah gunung yang bentuknya mirip perahu terbalik. Gunung ini berada di provinsi...', '["Sumatera Utara","Jawa Barat","Jawa Timur","Papua"]'::jsonb, '"Jawa Barat"'::jsonb, 1, 10, 'Sangkuriang (Jawa Barat).'
),
(
  'k4-bind-07-03', 'k4-bind-07', 'choose_correct', 'Legenda "Malin Kundang" menceritakan tentang seorang anak laki-laki yang dikutuk menjadi batu karena...', '["Durhaka (tidak mengakui ibunya yang miskin)","Suka mencuri","Tidur terus","Tidak mau makan"]'::jsonb, '"Durhaka (tidak mengakui ibunya yang miskin)"'::jsonb, 1, 10, 'Pesan moral menghormati orang tua.'
),
(
  'k4-bind-07-04', 'k4-bind-07', 'choose_correct', 'Legenda "Danau Toba" dan "Pulau Samosir" adalah cerita asal-usul dari provinsi...', '["Bali","Sumatera Utara","Sulawesi Selatan","Kalimantan Timur"]'::jsonb, '"Sumatera Utara"'::jsonb, 1, 10, 'Danau Toba berada di Sumut.'
),
(
  'k4-bind-07-05', 'k4-bind-07', 'choose_correct', 'Dalam mencari asal-usul kata di Kamus Besar Bahasa Indonesia (KBBI), kata "Kemerdekaan" harus dicari dari huruf awal...', '["K","E","M","D"]'::jsonb, '"M"'::jsonb, 1, 10, 'Kata dasarnya adalah "Merdeka".'
),
(
  'k4-bind-07-06', 'k4-bind-07', 'choose_correct', 'Imbuhan "Asal" dan "Usul" jika digabungkan menjadi Asal-usul, penulisannya menggunakan tanda...', '["Titik (.)","Hubung (-)","Tanya (?)","Koma (,)"]'::jsonb, '"Hubung (-)"'::jsonb, 1, 10, 'Kata majemuk atau ulang dihubungkan tanda (-).'
),
(
  'k4-bind-07-07', 'k4-bind-07', 'choose_correct', 'Tokoh pahlawan di legenda yang baik hati dan membela kebenaran disebut tokoh...', '["Antagonis","Protagonis","Figuran","Jahat"]'::jsonb, '"Protagonis"'::jsonb, 1, 10, 'Protagonis = peran utama.'
),
(
  'k4-bind-07-08', 'k4-bind-07', 'choose_correct', 'Mitos adalah cerita rakyat yang biasanya berkaitan dengan hal-hal...', '["Masak-memasak","Gaib, dewa-dewa, atau roh halus yang dipercaya sakral","Bermain bola","Sekolah"]'::jsonb, '"Gaib, dewa-dewa, atau roh halus yang dipercaya sakral"'::jsonb, 1, 10, 'Mitos (mite) erat dengan mistik.'
),
(
  'k4-bind-07-09', 'k4-bind-07', 'choose_correct', 'Pesan moral legenda Malin Kundang adalah...', '["Kita harus mencari uang banyak ke kota","Anak tidak boleh melupakan dan durhaka kepada ibu kandungnya","Kita harus mengutuk orang","Kita harus berubah jadi batu"]'::jsonb, '"Anak tidak boleh melupakan dan durhaka kepada ibu kandungnya"'::jsonb, 1, 10, 'Pesan berbakti pada orang tua.'
),
(
  'k4-bind-07-10', 'k4-bind-07', 'choose_correct', 'Cerita rakyat (dongeng) biasanya disebarkan pada zaman dahulu melalui...', '["Internet","Dongeng lisan dari mulut ke mulut","Buku cetak","Televisi"]'::jsonb, '"Dongeng lisan dari mulut ke mulut"'::jsonb, 1, 10, 'Sastra lisan (tutur).'
),
(
  'k4-bind-07-11', 'k4-bind-07', 'choose_correct', 'Dongeng "Bawang Merah dan Bawang Putih" bercerita tentang dua saudara tiri yang berbeda sifat. Bawang Putih memiliki sifat...', '["Pemarah","Sombong","Sabar dan baik hati","Pemalas"]'::jsonb, '"Sabar dan baik hati"'::jsonb, 2, 10, 'Bawang Putih adalah tokoh protagonis.'
),
(
  'k4-bind-07-12', 'k4-bind-07', 'choose_correct', 'Dongeng tentang asal-usul nama kota Surabaya berasal dari perkelahian dua ekor hewan legenda, yaitu...', '["Harimau dan Singa","Kancil dan Buaya","Ikan Sura (Hiu) dan Baya (Buaya)","Naga dan Burung Elang"]'::jsonb, '"Ikan Sura (Hiu) dan Baya (Buaya)"'::jsonb, 2, 10, 'Sura dan Baya menjadi ikon kota Surabaya.'
),
(
  'k4-bind-07-13', 'k4-bind-07', 'choose_correct', 'Kalimat "Dahulu kala, hiduplah seorang raja yang adil." biasanya terdapat pada bagian ... dalam sebuah legenda.', '["Akhir (Resolusi)","Pesan moral","Awal (Orientasi/Pengenalan)","Konflik (Masalah)"]'::jsonb, '"Awal (Orientasi/Pengenalan)"'::jsonb, 2, 10, 'Orientasi mengenalkan waktu dan tokoh.'
),
(
  'k4-bind-07-14', 'k4-bind-07', 'choose_correct', 'Majas hiperbola (melebih-lebihkan) sering ada di legenda, contohnya...', '["Sangkuriang menendang perahu itu.","Sangkuriang sangat sakti hingga bisa menendang perahu besar hingga terbang melesat menutupi gunung.","Sangkuriang tidur siang.","Sangkuriang lari."]'::jsonb, '"Sangkuriang sangat sakti hingga bisa menendang perahu besar hingga terbang melesat menutupi gunung."'::jsonb, 2, 10, 'Menendang perahu jadi gunung adalah kiasan hiperbola/mitologis.'
),
(
  'k4-bind-07-15', 'k4-bind-07', 'choose_correct', 'Cerita "Terjadinya Selat Bali" mengisahkan Manik Angkeran yang serakah. Sifat serakah membawa akibat buruk. "Serakah" berarti...', '["Ingin memiliki segalanya dan tidak pernah puas","Suka menolong","Dermawan","Pintar menabung"]'::jsonb, '"Ingin memiliki segalanya dan tidak pernah puas"'::jsonb, 2, 10, 'Serakah (tamak).'
),
(
  'k4-bind-07-16', 'k4-bind-07', 'choose_correct', 'Kata "Mitos" dan "Legenda" sering disamakan, padahal ada perbedaannya. Legenda menceritakan...', '["Kehidupan dewa-dewi di langit","Asal-usul suatu tempat, benda, atau sejarah lokal yang dianggap pernah terjadi oleh masyarakat","Cara membuat masakan daerah","Hewan yang bisa bicara"]'::jsonb, '"Asal-usul suatu tempat, benda, atau sejarah lokal yang dianggap pernah terjadi oleh masyarakat"'::jsonb, 2, 10, 'Legenda = sejarah rakyat (folk history).'
),
(
  'k4-bind-07-17', 'k4-bind-07', 'choose_correct', 'Teks legenda termasuk ke dalam jenis teks fiksi, yang artinya...', '["Teks berita koran","Kisah nyata sejarah 100% akurat","Cerita rekaan (imajinasi/khayalan penulis atau masyarakat masa lalu)","Laporan penelitian"]'::jsonb, '"Cerita rekaan (imajinasi/khayalan penulis atau masyarakat masa lalu)"'::jsonb, 2, 10, 'Fiksi bukan fakta sejarah murni, melainkan dibumbui mitos.'
),
(
  'k4-bind-07-18', 'k4-bind-07', 'choose_correct', 'Legenda asal mula Rawa Pening menceritakan sosok Baru Klinting. Dalam legenda nusantara, kutukan atau kejadian ajaib biasanya terjadi karena suatu sebab utama. Apa pemicu (Komplikasi) yang paling sering muncul di legenda?', '["Tokoh utamanya terlalu baik","Tokoh melanggar pantangan adat, janji, atau berbuat zalim dan sombong","Tokohnya pindah rumah","Cuaca sedang buruk"]'::jsonb, '"Tokoh melanggar pantangan adat, janji, atau berbuat zalim dan sombong"'::jsonb, 3, 10, 'Hukuman alam / dewa datang akibat kesombongan (hubris).'
),
(
  'k4-bind-07-19', 'k4-bind-07', 'choose_correct', 'Dalam kaidah penulisan kalimat, penulisan nama geografi (nama tempat) yang tidak diikuti nama dirinya ditulis dengan huruf...', '["Kapital (Huruf Besar)","Kecil","Cetak Miring","Tebal"]'::jsonb, '"Kecil"'::jsonb, 3, 10, 'Contoh: Ia pergi ke "danau" (kecil). Berbeda jika diikuti nama: Ia pergi ke "Danau Toba" (Kapital).'
),
(
  'k4-bind-07-20', 'k4-bind-07', 'choose_correct', 'Cerita rakyat sering kali anonim (anonymous). Artinya adalah...', '["Ceritanya tidak memiliki judul","Pengarang atau pembuat pertama ceritanya tidak diketahui secara pasti namanya karena disebar dari mulut ke mulut","Ceritanya sangat membosankan","Ceritanya pendek"]'::jsonb, '"Pengarang atau pembuat pertama ceritanya tidak diketahui secara pasti namanya karena disebar dari mulut ke mulut"'::jsonb, 3, 10, 'Karya sastra lama banyak yang anonim.'
),
(
  'k4-bind-08-01', 'k4-bind-08', 'choose_correct', '"Sehatlah Ragaku" mengingatkan kita tentang kebersihan. Kapan waktu yang paling wajib untuk mencuci tangan dengan sabun?', '["Sebelum mandi","Sebelum makan dan setelah dari toilet","Setelah mandi","Saat tidur"]'::jsonb, '"Sebelum makan dan setelah dari toilet"'::jsonb, 1, 10, 'Tangan adalah perantara kuman ke mulut.'
),
(
  'k4-bind-08-02', 'k4-bind-08', 'choose_correct', 'Kata "Raga" bersinonim (memiliki arti yang sama) dengan...', '["Jiwa","Hati","Tubuh / Badan","Pikiran"]'::jsonb, '"Tubuh / Badan"'::jsonb, 1, 10, 'Raga = fisik/tubuh.'
),
(
  'k4-bind-08-03', 'k4-bind-08', 'choose_correct', 'Teks instruksi yang ada di kemasan obat (misal: "Minum 3x sehari sesudah makan") disebut label...', '["Iklan","Dosis / Aturan pakai","Cerita","Puisi"]'::jsonb, '"Dosis / Aturan pakai"'::jsonb, 1, 10, 'Aturan obat sangat penting agar tidak overdosis.'
),
(
  'k4-bind-08-04', 'k4-bind-08', 'choose_correct', 'Kata "Resep" dokter digunakan untuk...', '["Membuat kue","Catatan obat yang harus dibeli di apotek","Buku cerita","Menagih hutang"]'::jsonb, '"Catatan obat yang harus dibeli di apotek"'::jsonb, 1, 10, 'Resep medis.'
),
(
  'k4-bind-08-05', 'k4-bind-08', 'choose_correct', 'Olahraga teratur membuat tubuh kita mengeluarkan banyak keringat. Keringat yang keluar berfungsi untuk...', '["Membuat baju basah saja","Membuang kotoran / racun dan mendinginkan suhu tubuh","Membawa kuman","Menambah berat badan"]'::jsonb, '"Membuang kotoran / racun dan mendinginkan suhu tubuh"'::jsonb, 1, 10, 'Sistem ekskresi (keringat) menyehatkan tubuh.'
),
(
  'k4-bind-08-06', 'k4-bind-08', 'choose_correct', 'Jika kamu sakit batuk, saat batuk sebaiknya kamu...', '["Menghadap ke wajah teman","Berteriak","Menutup mulut dengan tisu atau lipatan lengan siku","Membuka mulut lebar-lebar"]'::jsonb, '"Menutup mulut dengan tisu atau lipatan lengan siku"'::jsonb, 1, 10, 'Etika batuk mencegah penularan virus.'
),
(
  'k4-bind-08-07', 'k4-bind-08', 'choose_correct', 'Kalimat persuasi (ajakan) untuk hidup sehat adalah...', '["Buanglah sampah sembarangan!","Ayo, biasakan cuci tangan pakai sabun demi kesehatan kita!","Tidurlah sepanjang hari!","Jangan makan sayur!"]'::jsonb, '"Ayo, biasakan cuci tangan pakai sabun demi kesehatan kita!"'::jsonb, 1, 10, 'Mengajak berbuat kebaikan.'
),
(
  'k4-bind-08-08', 'k4-bind-08', 'choose_correct', 'Kata sifat (adjektiva) yang menggambarkan tubuh yang bebas penyakit adalah...', '["Lemah","Lemas","Sehat","Sakit"]'::jsonb, '"Sehat"'::jsonb, 1, 10, 'Sehat (healthy).'
),
(
  'k4-bind-08-09', 'k4-bind-08', 'choose_correct', 'Rumah yang sehat harus memiliki Jendela dan Ventilasi. Apa fungsi ventilasi?', '["Untuk hiasan rumah","Sebagai tempat keluar masuknya udara segar dan cahaya matahari","Biar rumah banyak debu","Untuk jalan kucing"]'::jsonb, '"Sebagai tempat keluar masuknya udara segar dan cahaya matahari"'::jsonb, 1, 10, 'Sirkulasi udara mencegah kelembapan kuman.'
),
(
  'k4-bind-08-10', 'k4-bind-08', 'choose_correct', 'Poster kesehatan "Isi Piringku" mengajarkan kita makan makanan yang...', '["Hanya nasi saja","Hanya daging saja","Bergizi seimbang (ada nasi, sayur, lauk, dan buah)","Banyak permen"]'::jsonb, '"Bergizi seimbang (ada nasi, sayur, lauk, dan buah)"'::jsonb, 1, 10, 'Gizi seimbang pilar kesehatan.'
),
(
  'k4-bind-08-11', 'k4-bind-08', 'choose_correct', 'Poster merupakan media publikasi yang memadukan antara... dan...', '["Suara dan video","Tulisan singkat (slogan) dan gambar yang menarik","Patung dan relief","Hanya tulisan panjang 10 halaman"]'::jsonb, '"Tulisan singkat (slogan) dan gambar yang menarik"'::jsonb, 2, 10, 'Poster didesain agar dibaca cepat.'
),
(
  'k4-bind-08-12', 'k4-bind-08', 'choose_correct', 'Kata "Apotek" adalah kata baku, sedangkan kata yang TIDAK BAKU (sering diucapkan salah) adalah...', '["Apoteker","Apotik","Klinik","Rumah sakit"]'::jsonb, '"Apotik"'::jsonb, 2, 10, 'Menurut KBBI, yang benar adalah Apotek (penjaganya Apoteker).'
),
(
  'k4-bind-08-13', 'k4-bind-08', 'choose_correct', 'Dalam menulis brosur UKS (Usaha Kesehatan Sekolah), kalimat yang digunakan harus...', '["Panjang dan membosankan","Jelas, informatif, dan mudah dipahami anak-anak","Berisi rumus matematika","Mengandung rahasia"]'::jsonb, '"Jelas, informatif, dan mudah dipahami anak-anak"'::jsonb, 2, 10, 'Tujuan brosur UKS adalah edukasi kesehatan.'
),
(
  'k4-bind-08-14', 'k4-bind-08', 'choose_correct', 'Kalimat "Karena kurang tidur, tubuh Rio menjadi lemas." Kata "Karena" menunjukkan...', '["Akibat","Sebab (Alasan)","Waktu","Tempat"]'::jsonb, '"Sebab (Alasan)"'::jsonb, 2, 10, 'Penyebab tubuh lemas adalah kurang tidur.'
),
(
  'k4-bind-08-15', 'k4-bind-08', 'choose_correct', 'Antonim (lawan kata) dari kata "Kotor" yang berkaitan dengan kesehatan adalah...', '["Bau","Bersih / Higienis","Kuman","Penyakit"]'::jsonb, '"Bersih / Higienis"'::jsonb, 2, 10, 'Higienis = bebas dari kotoran/kuman.'
),
(
  'k4-bind-08-16', 'k4-bind-08', 'choose_correct', 'Jika temanmu membuang sampah sembarangan di kelas, teguran yang paling baik (sopan namun tegas) adalah...', '["Hei jorok, ambil sampahmu!","Tolong buang sampahnya ke tempat sampah ya, agar kelas kita tidak jadi sarang nyamuk.","Menendang sampahnya ke luar kelas","Diam saja"]'::jsonb, '"Tolong buang sampahnya ke tempat sampah ya, agar kelas kita tidak jadi sarang nyamuk."'::jsonb, 2, 10, 'Menegur dengan alasan yang logis tanpa merendahkan.'
),
(
  'k4-bind-08-17', 'k4-bind-08', 'choose_correct', 'Kata "Imunisasi" berarti pengebalan (vaksin). Imbuhan "-isasi" diserap dari bahasa asing (-ization). Imbuhan ini biasanya memiliki makna...', '["Alat pemotong","Proses menjadi atau pemberian sesuatu","Orang yang sakit","Tempat yang sepi"]'::jsonb, '"Proses menjadi atau pemberian sesuatu"'::jsonb, 2, 10, 'Imunisasi = proses memberi kekebalan (imun).'
),
(
  'k4-bind-08-18', 'k4-bind-08', 'choose_correct', 'Di tengah pandemi atau wabah penyakit, pemerintah sering memasang Slogan kesehatan. Apa yang dimaksud dengan Slogan?', '["Cerita rakyat tentang penyakit","Perkataan atau kalimat pendek yang menarik, mencolok, dan mudah diingat untuk menjelaskan tujuan suatu ideologi/kampanye","Daftar harga obat","Lagu dangdut"]'::jsonb, '"Perkataan atau kalimat pendek yang menarik, mencolok, dan mudah diingat untuk menjelaskan tujuan suatu ideologi/kampanye"'::jsonb, 3, 10, 'Slogan = motto singkat, misal "Mencegah lebih baik daripada mengobati".'
),
(
  'k4-bind-08-19', 'k4-bind-08', 'choose_correct', 'Dalam menulis Laporan Observasi (pengamatan) kebersihan kantin sekolah, struktur teks yang benar harus memuat...', '["Awal cerita fiktif dan akhir tragis","Judul, waktu pengamatan, tempat, hasil pengamatan (fakta), dan kesimpulan","Resep masakan ibu kantin","Keluhan tentang harga makanan"]'::jsonb, '"Judul, waktu pengamatan, tempat, hasil pengamatan (fakta), dan kesimpulan"'::jsonb, 3, 10, 'Laporan observasi harus objektif berdasarkan fakta (faktual).'
),
(
  'k4-bind-08-20', 'k4-bind-08', 'choose_correct', 'Pepatah kuno berbunyi "Mens sana in corpore sano" (Di dalam tubuh yang sehat terdapat jiwa yang kuat). Jika ditulis dalam kalimat bahasa Indonesia baku dengan konjungsi syarat, kalimatnya menjadi...', '["Tubuh sehat maka jiwa menangis.","Jika tubuh sehat, maka jiwa/pikiran pun akan kuat.","Walaupun tubuh sehat, jiwa kuat.","Tubuh sehat karena jiwa kuat."]'::jsonb, '"Jika tubuh sehat, maka jiwa/pikiran pun akan kuat."'::jsonb, 3, 10, 'Kondisi fisik prima memfasilitasi mental yang sehat.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
