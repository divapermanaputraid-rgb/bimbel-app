
-- Migration: 069_seed_k5_bind_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bind-01 sampai 04 (Total 80 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k5-bind-01-01', 'k5-bind-01', 'choose_correct', 'Kata "Unik" dalam konteks diri sendiri memiliki arti...', '["Jelek","Aneh","Berbeda dari yang lain (khas/istimewa)","Sama persis dengan orang lain"]'::jsonb, '"Berbeda dari yang lain (khas/istimewa)"'::jsonb, 1, 10, 'Unik adalah keistimewaan yang tidak ada duanya.'
),
(
  'k5-bind-01-02', 'k5-bind-01', 'choose_correct', 'Puisi yang berisi ungkapan perasaan tentang diri sendiri disebut puisi...', '["Pantun","Karmina","Akrostik (atau puisi personal)","Syair"]'::jsonb, '"Akrostik (atau puisi personal)"'::jsonb, 1, 10, 'Puisi personal menceritakan "Aku". (Akrostik jika huruf awal merangkai nama).'
),
(
  'k5-bind-01-03', 'k5-bind-01', 'choose_correct', 'Teks yang berisi biodata diri (nama, tempat lahir, hobi, dsb) secara tertulis disebut...', '["Daftar riwayat hidup (Curriculum Vitae)","Resep masakan","Surat cinta","Brosur"]'::jsonb, '"Daftar riwayat hidup (Curriculum Vitae)"'::jsonb, 1, 10, 'CV memuat data diri lengkap.'
),
(
  'k5-bind-01-04', 'k5-bind-01', 'choose_correct', 'Antonim (lawan kata) dari kata "Percaya Diri" adalah...', '["Berani","Malu / Minder","Hebat","Sombong"]'::jsonb, '"Malu / Minder"'::jsonb, 1, 10, 'Minder berarti kurang percaya diri.'
),
(
  'k5-bind-01-05', 'k5-bind-01', 'choose_correct', 'Sinonim (persamaan kata) dari "Gembira" adalah...', '["Sedih","Menangis","Bahagia / Senang","Marah"]'::jsonb, '"Bahagia / Senang"'::jsonb, 1, 10, 'Keduanya mengekspresikan rasa suka cita.'
),
(
  'k5-bind-01-06', 'k5-bind-01', 'choose_correct', 'Kata depan "di" yang menunjukkan tempat harus ditulis...', '["Disambung dengan kata setelahnya","Dipisah dari kata setelahnya","Diberi tanda petik","Ditulis kapital semua"]'::jsonb, '"Dipisah dari kata setelahnya"'::jsonb, 1, 10, 'Contoh: di rumah, di sekolah.'
),
(
  'k5-bind-01-07', 'k5-bind-01', 'choose_correct', 'Kata kerja pasif biasanya diawali dengan imbuhan...', '["me-","ber-","di-","pe-"]'::jsonb, '"di-"'::jsonb, 1, 10, 'Contoh: dimakan, dibaca (disambung).'
),
(
  'k5-bind-01-08', 'k5-bind-01', 'choose_correct', 'Manakah kalimat yang menggunakan awalan "di-" sebagai kata kerja pasif?', '["Buku itu dibaca Budi.","Budi pergi ke pasar.","Budi sedang di taman.","Budi tidur di kamar."]'::jsonb, '"Buku itu dibaca Budi."'::jsonb, 1, 10, 'dibaca (disambung) = kata kerja pasif.'
),
(
  'k5-bind-01-09', 'k5-bind-01', 'choose_correct', 'Kata "Mandiri" berasal dari kata dasar...', '["Mandi","Diri","Man","Dir"]'::jsonb, '"Diri"'::jsonb, 1, 10, 'Diri + imbuhan.'
),
(
  'k5-bind-01-10', 'k5-bind-01', 'choose_correct', 'Tanda baca koma (,) berfungsi untuk...', '["Mengakhiri kalimat","Jeda sebentar (memisahkan rincian/anak kalimat)","Menunjukkan keterkejutan","Menanyakan sesuatu"]'::jsonb, '"Jeda sebentar (memisahkan rincian/anak kalimat)"'::jsonb, 1, 10, 'Koma menandai jeda.'
),
(
  'k5-bind-01-11', 'k5-bind-01', 'choose_correct', 'Bacalah puisi ini!
A...ku suka membaca
N...anti aku mau jadi dokter
D...i sekolah aku belajar rajin
I...tulah aku!
Puisi di atas disebut puisi...', '["Bebas","Akrostik","Pantun","Syair"]'::jsonb, '"Akrostik"'::jsonb, 2, 10, 'Huruf awalnya jika dibaca ke bawah membentuk kata (ANDI).'
),
(
  'k5-bind-01-12', 'k5-bind-01', 'choose_correct', 'Manakah kalimat majemuk setara yang menyatakan hubungan PERTENTANGAN?', '["Andi pintar, tetapi ia malas membaca.","Andi pintar dan ia rajin membaca.","Andi pintar karena ia rajin membaca.","Andi membaca buku, lalu ia tidur."]'::jsonb, '"Andi pintar, tetapi ia malas membaca."'::jsonb, 2, 10, '"Tetapi" adalah konjungsi pertentangan.'
),
(
  'k5-bind-01-13', 'k5-bind-01', 'choose_correct', 'Imbuhan "pe-" pada kata "Penyanyi" memiliki makna...', '["Alat untuk","Orang yang melakukan pekerjaan","Sifat","Tempat"]'::jsonb, '"Orang yang melakukan pekerjaan"'::jsonb, 2, 10, 'Penyanyi = orang yang menyanyi.'
),
(
  'k5-bind-01-14', 'k5-bind-01', 'choose_correct', 'Kata "Menyapu" jika diurai menjadi awalan dan kata dasar adalah...', '["me- + nyapu","men- + sapu","me- + sapu","meny- + apu"]'::jsonb, '"me- + sapu"'::jsonb, 2, 10, 'Awalan me- bertemu huruf S meluluh menjadi meny- (me- + sapu -> menyapu).'
),
(
  'k5-bind-01-15', 'k5-bind-01', 'choose_correct', 'Jika kamu menulis deskripsi diri, kalimat mana yang paling mendeskripsikan sifat/karakter (bukan fisik)?', '["Aku berambut ikal.","Aku mudah bergaul dan suka menolong teman.","Kulitku sawo matang.","Tinggiku 130 cm."]'::jsonb, '"Aku mudah bergaul dan suka menolong teman."'::jsonb, 2, 10, 'Sifat berkaitan dengan karakter batin.'
),
(
  'k5-bind-01-16', 'k5-bind-01', 'choose_correct', 'Penulisan tempat dan tanggal lahir yang benar pada formulir riwayat hidup adalah...', '["Bandung 12 agustus 2012","Bandung, 12 Agustus 2012","bandung, 12 Agustus 2012","Bandung-12-Agustus-2012"]'::jsonb, '"Bandung, 12 Agustus 2012"'::jsonb, 2, 10, 'Kapital awal, koma setelah kota.'
),
(
  'k5-bind-01-17', 'k5-bind-01', 'choose_correct', 'Sinonim kata "Beragam" adalah...', '["Seragam","Bermacam-macam (Bervariasi)","Satu warna","Berbeda-beda tapi jelek"]'::jsonb, '"Bermain-macam (Bervariasi)"'::jsonb, 2, 10, 'Maaf opsi benarnya B. Bermacam-macam.'
),
(
  'k5-bind-01-18', 'k5-bind-01', 'choose_correct', 'Kata majemuk "Keras kepala" memiliki makna kiasan (idiom) yaitu...', '["Kepalanya terbentur batu","Tidak mau mendengarkan nasihat orang lain (Bandel)","Pintar sekali","Suka memakai helm"]'::jsonb, '"Tidak mau mendengarkan nasihat orang lain (Bandel)"'::jsonb, 3, 10, 'Keras kepala = tidak mau dinasihati.'
),
(
  'k5-bind-01-19', 'k5-bind-01', 'choose_correct', 'Dalam kaidah peluluhan awalan me-, kata "Pesona" jika diberi awalan me- akan menjadi...', '["Mepesona","Mempesona","Memesona","Mengesona"]'::jsonb, '"Memesona"'::jsonb, 3, 10, 'Awalan me- bertemu kata dasar huruf awal K, T, S, P (KTSP) akan luluh (P luluh jadi m -> memesona).'
),
(
  'k5-bind-01-20', 'k5-bind-01', 'choose_correct', 'Paragraf yang letak gagasan utamanya berada di awal dan di akhir paragraf (sebagai penegasan ulang) disebut paragraf...', '["Deduktif","Induktif","Campuran","Deskriptif"]'::jsonb, '"Campuran"'::jsonb, 3, 10, 'Paragraf campuran menegaskan ulang ide pokok di kalimat penutup.'
),
(
  'k5-bind-02-01', 'k5-bind-02', 'choose_correct', '"Buku adalah Jendela Dunia". Makna dari kiasan tersebut adalah...', '["Buku dibuat dari kaca jendela","Buku bisa dipakai untuk melihat rumah tetangga","Dengan membaca buku, kita bisa mengetahui banyak ilmu dan informasi tentang dunia luar","Buku harganya mahal"]'::jsonb, '"Dengan membaca buku, kita bisa mengetahui banyak ilmu dan informasi tentang dunia luar"'::jsonb, 1, 10, 'Buku membuka wawasan luas ke seluruh dunia.'
),
(
  'k5-bind-02-02', 'k5-bind-02', 'choose_correct', 'Buku yang berisi cerita khayalan (tidak nyata) seperti dongeng atau novel disebut buku...', '["Nonfiksi","Fiksi","Kamus","Ensiklopedia"]'::jsonb, '"Fiksi"'::jsonb, 1, 10, 'Fiksi = imajinasi/rekaan.'
),
(
  'k5-bind-02-03', 'k5-bind-02', 'choose_correct', 'Buku yang berisi fakta, informasi nyata, dan ilmu pengetahuan (seperti buku sejarah, sains) disebut buku...', '["Fiksi","Nonfiksi","Komik","Kumpulan dongeng"]'::jsonb, '"Nonfiksi"'::jsonb, 1, 10, 'Nonfiksi = berdasar fakta.'
),
(
  'k5-bind-02-04', 'k5-bind-02', 'choose_correct', 'Orang yang menulis buku disebut...', '["Penerbit","Penulis (Pengarang)","Ilustrator","Editor"]'::jsonb, '"Penulis (Pengarang)"'::jsonb, 1, 10, 'Penulis/Author menciptakan karya tulis.'
),
(
  'k5-bind-02-05', 'k5-bind-02', 'choose_correct', 'Orang yang menggambar gambar-gambar di dalam buku cerita disebut...', '["Penulis","Editor","Ilustrator","Penerbit"]'::jsonb, '"Ilustrator"'::jsonb, 1, 10, 'Ilustrator bertugas membuat ilustrasi visual.'
),
(
  'k5-bind-02-06', 'k5-bind-02', 'choose_correct', 'Halaman paling belakang (atau awal) buku yang berisi arti kata-kata sulit secara alfabetis disebut...', '["Daftar isi","Glosarium","Sampul","Biodata"]'::jsonb, '"Glosarium"'::jsonb, 1, 10, 'Glosarium semacam kamus mini di dalam buku.'
),
(
  'k5-bind-02-07', 'k5-bind-02', 'choose_correct', 'Bagian depan buku yang berisi judul, nama penulis, dan gambar menarik disebut...', '["Sampul (Cover)","Daftar isi","Isi buku","Punggung buku"]'::jsonb, '"Sampul (Cover)"'::jsonb, 1, 10, 'Cover adalah wajah buku.'
),
(
  'k5-bind-02-08', 'k5-bind-02', 'choose_correct', 'Halaman yang memuat daftar judul bab beserta nomor halamannya agar pembaca mudah mencari disebut...', '["Kata pengantar","Daftar pustaka","Daftar isi","Glosarium"]'::jsonb, '"Daftar isi"'::jsonb, 1, 10, 'Daftar isi sebagai pemandu navigasi bacaan.'
),
(
  'k5-bind-02-09', 'k5-bind-02', 'choose_correct', 'Kata "Membaca" termasuk ke dalam jenis kata...', '["Benda","Sifat","Kerja (Verba)","Keterangan"]'::jsonb, '"Kerja (Verba)"'::jsonb, 1, 10, 'Menyatakan suatu tindakan.'
),
(
  'k5-bind-02-10', 'k5-bind-02', 'choose_correct', 'Buku kumpulan peta dunia disebut...', '["Kamus","Ensiklopedia","Atlas","Novel"]'::jsonb, '"Atlas"'::jsonb, 1, 10, 'Atlas = buku kumpulan peta.'
),
(
  'k5-bind-02-11', 'k5-bind-02', 'choose_correct', 'Kalimat "Tono membaca buku fiksi, sedangkan Ani membaca buku nonfiksi." adalah contoh kalimat majemuk...', '["Setara penjumlahan","Setara pertentangan","Bertingkat sebab-akibat","Bertingkat syarat"]'::jsonb, '"Setara pertentangan"'::jsonb, 2, 10, '"Sedangkan" adalah konjungsi pertentangan (membandingkan Tono dan Ani).'
),
(
  'k5-bind-02-12', 'k5-bind-02', 'choose_correct', 'Bagian akhir buku nonfiksi yang berisi daftar judul buku lain yang dijadikan sumber referensi oleh penulis disebut...', '["Daftar isi","Daftar pustaka","Glosarium","Indeks"]'::jsonb, '"Daftar pustaka"'::jsonb, 2, 10, 'Daftar pustaka merinci sumber rujukan.'
),
(
  'k5-bind-02-13', 'k5-bind-02', 'choose_correct', 'Daftar kata/istilah penting di bagian akhir buku (biasanya nonfiksi) yang disusun alfabetis beserta nomor halamannya (untuk mencari cepat letak kata tersebut) disebut...', '["Indeks","Glosarium","Daftar isi","Daftar pustaka"]'::jsonb, '"Indeks"'::jsonb, 2, 10, 'Indeks merujuk letak halaman (misal: Fotosintesis .... hal 23, 40).'
),
(
  'k5-bind-02-14', 'k5-bind-02', 'choose_correct', 'Teks ulasan yang berisi penilaian (kelebihan dan kekurangan) sebuah buku untuk memberi rekomendasi kepada calon pembaca disebut...', '["Ringkasan","Resensi (Teks Ulasan)","Sinopsis","Biografi"]'::jsonb, '"Resensi (Teks Ulasan)"'::jsonb, 2, 10, 'Resensi menilai kualitas karya.'
),
(
  'k5-bind-02-15', 'k5-bind-02', 'choose_correct', 'Unsur buku fiksi yang memuat pesan moral atau nilai-nilai baik yang ingin disampaikan pengarang disebut...', '["Tema","Alur","Amanat","Latar"]'::jsonb, '"Amanat"'::jsonb, 2, 10, 'Amanat = pesan.'
),
(
  'k5-bind-02-16', 'k5-bind-02', 'choose_correct', 'Kata "Perpustakaan" jika diuraikan menurut asal katanya (Pustaka) memiliki arti terkait dengan...', '["Ruang kosong","Kumpulan buku atau kitab","Gedung olahraga","Pasar"]'::jsonb, '"Kumpulan buku atau kitab"'::jsonb, 2, 10, 'Pustaka artinya kitab/buku.'
),
(
  'k5-bind-02-17', 'k5-bind-02', 'choose_correct', 'Jika kamu menulis resensi buku, kalimat yang menyatakan "Kelebihan Buku" contohnya adalah...', '["Buku ini banyak salah ketik.","Harga buku ini terlalu mahal.","Bahasa yang digunakan sangat mudah dipahami dan ilustrasinya sangat indah.","Kertas buku ini mudah robek."]'::jsonb, '"Bahasa yang digunakan sangat mudah dipahami dan ilustrasinya sangat indah."'::jsonb, 2, 10, 'Menilai keunggulan karya.'
),
(
  'k5-bind-02-18', 'k5-bind-02', 'choose_correct', 'Kata "Fiksi" berasal dari bahasa asing yang berarti "sesuatu yang dibentuk/dibuat-buat". Dalam sebuah novel, sudut pandang orang pertama ditandai dengan penggunaan kata ganti...', '["Dia / Mereka","Aku / Saya","Kamu / Engkau","Budi / Andi"]'::jsonb, '"Aku / Saya"'::jsonb, 3, 10, 'Sudut pandang orang pertama (First person POV) menggunakan "Aku".'
),
(
  'k5-bind-02-19', 'k5-bind-02', 'choose_correct', 'Kalimat "Buku itu menceritakan tentang..." sering dipakai dalam sinopsis. Kata "menceritakan tentang" sebenarnya KURANG EFEKTIF (Pemborosan kata). Bentuk baku yang efektif adalah...', '["Menceritakan tentang...","Mencerita tentang...","Bercerita...","Menceritakan... (tanpa kata tentang)"]'::jsonb, '"Menceritakan... (tanpa kata tentang)"'::jsonb, 3, 10, 'Bentuk bakunya: "Buku itu menceritakan..." ATAU "Buku itu bercerita tentang...". Tidak boleh "menceritakan tentang".'
),
(
  'k5-bind-02-20', 'k5-bind-02', 'choose_correct', 'Apa bedanya "Sinopsis" dan "Resensi"?', '["Sama persis tidak ada beda","Sinopsis adalah buku utuh, Resensi adalah buku separuh","Sinopsis hanya ringkasan jalan cerita, sedangkan Resensi memuat ringkasan ditambah penilaian kelebihan & kekurangan buku","Sinopsis berisi penilaian, Resensi berisi jalan cerita"]'::jsonb, '"Sinopsis hanya ringkasan jalan cerita, sedangkan Resensi memuat ringkasan ditambah penilaian kelebihan & kekurangan buku"'::jsonb, 3, 10, 'Resensi mengkaji/mengkritik karya, sementara sinopsis hanya merangkum.'
),
(
  'k5-bind-03-01', 'k5-bind-03', 'choose_correct', 'Kegiatan yang sangat disukai dan sering dilakukan untuk bersenang-senang di waktu luang disebut...', '["Hobi","Hukuman","PR","Tugas"]'::jsonb, '"Hobi"'::jsonb, 1, 10, 'Hobi adalah kegemaran.'
),
(
  'k5-bind-03-02', 'k5-bind-03', 'choose_correct', 'Surat pribadi adalah surat yang ditulis untuk...', '["Kepala Dinas","Presiden","Teman, sahabat, atau keluarga","Perusahaan"]'::jsonb, '"Teman, sahabat, atau keluarga"'::jsonb, 1, 10, 'Surat pribadi ditujukan untuk kerabat (informal).'
),
(
  'k5-bind-03-03', 'k5-bind-03', 'choose_correct', 'Bagian surat pribadi yang berisi menanyakan kabar ("Halo Budi, bagaimana kabarmu di sana?") disebut...', '["Salam penutup","Isi surat","Pembuka surat","Tempat dan tanggal"]'::jsonb, '"Pembuka surat"'::jsonb, 1, 10, 'Kalimat sapaan/kabar di awal surat.'
),
(
  'k5-bind-03-04', 'k5-bind-03', 'choose_correct', 'Hobi merawat tanaman hias akan membuat lingkungan rumah menjadi...', '["Gersang","Asri dan segar","Banjir","Banyak nyamuk"]'::jsonb, '"Asri dan segar"'::jsonb, 1, 10, 'Tanaman memproduksi oksigen.'
),
(
  'k5-bind-03-05', 'k5-bind-03', 'choose_correct', 'Antonim (lawan kata) dari kata "Bosan" saat melakukan sesuatu adalah...', '["Malas","Senang / Antusias","Tidur","Marah"]'::jsonb, '"Senang / Antusias"'::jsonb, 1, 10, 'Bosan berlawanan dengan semangat/antusias.'
),
(
  'k5-bind-03-06', 'k5-bind-03', 'choose_correct', 'Jika kamu memiliki hobi menggambar dan rajin berlatih, suatu saat kamu bisa menjadi seorang...', '["Penyanyi","Pelukis / Ilustrator","Masinis","Dokter bedah"]'::jsonb, '"Pelukis / Ilustrator"'::jsonb, 1, 10, 'Profesi turunan dari menggambar.'
),
(
  'k5-bind-03-07', 'k5-bind-03', 'choose_correct', 'Kata depan "ke" digunakan untuk menunjukkan...', '["Tempat asal","Tujuan pergerakan/arah","Cara melakukan","Nama orang"]'::jsonb, '"Tujuan pergerakan/arah"'::jsonb, 1, 10, 'Contoh: Pergi ke pasar.'
),
(
  'k5-bind-03-08', 'k5-bind-03', 'choose_correct', 'Penulisan kata depan "ke" yang BENAR adalah...', '["kemanapun","ke sekolah","kesekolah","keSana"]'::jsonb, '"ke sekolah"'::jsonb, 1, 10, 'Kata depan tempat harus dipisah.'
),
(
  'k5-bind-03-09', 'k5-bind-03', 'choose_correct', 'Ekspresi wajah yang menunjukkan perasaan bahagia saat melakukan hobi adalah...', '["Cemberut","Menangis","Tersenyum / Tertawa","Melotot"]'::jsonb, '"Tersenyum / Tertawa"'::jsonb, 1, 10, 'Senyum = bahagia.'
),
(
  'k5-bind-03-10', 'k5-bind-03', 'choose_correct', 'Kata "Menyanyi" berasal dari kata dasar...', '["Nyanyi","Menya","Sanyi","Nyi"]'::jsonb, '"Nyanyi"'::jsonb, 1, 10, 'Kata dasar nyanyi.'
),
(
  'k5-bind-03-11', 'k5-bind-03', 'choose_correct', 'Surat resmi (seperti surat dari sekolah ke wali murid) memiliki ciri khas yang TIDAK dimiliki surat pribadi, yaitu adanya...', '["Kop Surat (Kepala Surat), Nomor Surat, dan Stempel resmi","Nama pengirim","Salam penutup","Tempat dan tanggal penulisan"]'::jsonb, '"Kop Surat (Kepala Surat), Nomor Surat, dan Stempel resmi"'::jsonb, 2, 10, 'Surat resmi / dinas memiliki atribut instansi.'
),
(
  'k5-bind-03-12', 'k5-bind-03', 'choose_correct', 'Apa fungsi prangko pada surat yang dikirim lewat pos?', '["Sebagai hiasan agar surat cantik","Sebagai bukti bahwa biaya pengiriman surat (ongkos pos) telah dibayar lunas","Sebagai alat perekat amplop","Biar suratnya tidak hilang"]'::jsonb, '"Sebagai bukti bahwa biaya pengiriman surat (ongkos pos) telah dibayar lunas"'::jsonb, 2, 10, 'Prangko = bea cukai pos.'
),
(
  'k5-bind-03-13', 'k5-bind-03', 'choose_correct', 'Kata "Ekspresi" dalam kamus bermakna...', '["Perasaan sedih saja","Cepat dan kilat","Pengungkapan / proses menyatakan maksud, gagasan, atau perasaan","Kereta api super cepat"]'::jsonb, '"Pengungkapan / proses menyatakan maksud, gagasan, atau perasaan"'::jsonb, 2, 10, 'Ekspresi (expression).'
),
(
  'k5-bind-03-14', 'k5-bind-03', 'choose_correct', 'Kalimat majemuk setara dengan kata hubung "Serta" digunakan untuk menyatakan...', '["Pemilihan","Penggabungan yang sejajar","Pertentangan","Akibat"]'::jsonb, '"Penggabungan yang sejajar"'::jsonb, 2, 10, '"Serta" sama fungsinya dengan "dan".'
),
(
  'k5-bind-03-15', 'k5-bind-03', 'choose_correct', 'Jika kamu mempunyai sahabat pena (pen pal) di negara Inggris, bahasa yang paling tepat digunakan untuk menulis surat kepadanya adalah...', '["Bahasa Jawa","Bahasa Indonesia","Bahasa Inggris","Bahasa isyarat"]'::jsonb, '"Bahasa Inggris"'::jsonb, 2, 10, 'Bahasa internasional atau bahasa negara tujuan.'
),
(
  'k5-bind-03-16', 'k5-bind-03', 'choose_correct', 'Kata "Hobi" merupakan kata serapan dari bahasa asing (Hobby). Contoh kalimat efektif yang menggunakan kata hobi adalah...', '["Hobi saya adalah hobi membaca buku.","Saya hobinya adalah membaca buku.","Hobi saya membaca buku.","Adapun hobi saya yaitu adalah membaca buku."]'::jsonb, '"Hobi saya membaca buku."'::jsonb, 2, 10, 'Kalimat paling singkat dan padat (efektif).'
),
(
  'k5-bind-03-17', 'k5-bind-03', 'choose_correct', 'Lengkapi lirik / pantun tentang hobi ini:
Ke pasar membeli ragi,
Jangan lupa membeli duku.
Jika ada waktu luang di pagi hari,
Mari kita membaca ____.', '["Koran","Buku","Berita","Surat"]'::jsonb, '"Buku"'::jsonb, 2, 10, 'Sajaknya harus rima dengan duku (u-u).'
),
(
  'k5-bind-03-18', 'k5-bind-03', 'choose_correct', 'Email (Surat Elektronik) adalah cara modern berkirim surat. Dalam kolom penulisan Email, terdapat baris "Subject" (Subjek). Apa fungsi baris Subjek ini?', '["Untuk menulis nama penerima","Untuk menulis isi pesan panjang","Sebagai Judul Surat atau Inti Singkat Tujuan Email","Untuk menempel prangko"]'::jsonb, '"Sebagai Judul Surat atau Inti Singkat Tujuan Email"'::jsonb, 3, 10, 'Subjek = Perihal / Judul email.'
),
(
  'k5-bind-03-19', 'k5-bind-03', 'choose_correct', 'Majas Litotes adalah majas merendahkan diri walau sebenarnya lebih dari itu. Manakah kalimat surat yang mengandung majas litotes saat mengirim karya lukisan (hobi) ke teman?', '["Lukisanku ini paling hebat di dunia.","Terimalah coretan jelekku ini sebagai kenang-kenangan.","Tolong buang lukisan ini.","Lukisanku sangat mahal harganya."]'::jsonb, '"Terimalah coretan jelekku ini sebagai kenang-kenangan."'::jsonb, 3, 10, 'Menyebut "coretan jelek" padahal itu karya lukisan utuh (merendah).'
),
(
  'k5-bind-03-20', 'k5-bind-03', 'choose_correct', 'Kata ganti "Kami" dan "Kita" berbeda penggunaannya. "Kita" melibatkan orang yang diajak bicara, sedangkan "Kami"...', '["Tidak melibatkan orang yang diajak bicara","Melibatkan seluruh dunia","Sama saja dengan kita","Hanya untuk satu orang"]'::jsonb, '"Tidak melibatkan orang yang diajak bicara"'::jsonb, 3, 10, 'Kami = eksklusif (pembicara + kelompoknya, pendengar tidak ikut). Kita = inklusif.'
),
(
  'k5-bind-04-01', 'k5-bind-04', 'choose_correct', 'Wirausaha berasal dari kata "Wira" yang berarti pahlawan/berani, dan "Usaha". Orang yang melakukan wirausaha (membuka usaha sendiri) disebut...', '["Konsumen","Wirausahawan (Pengusaha)","Karyawan","Polisi"]'::jsonb, '"Wirausahawan (Pengusaha)"'::jsonb, 1, 10, 'Wirausahawan menciptakan lapangan kerja.'
),
(
  'k5-bind-04-02', 'k5-bind-04', 'choose_correct', 'Untuk menawarkan barang dagangan agar laku, wirausahawan harus membuat...', '["Puisi sedih","Surat peringatan","Iklan (Promosi)","Buku harian"]'::jsonb, '"Iklan (Promosi)"'::jsonb, 1, 10, 'Promosi mengenalkan produk ke pasar.'
),
(
  'k5-bind-04-03', 'k5-bind-04', 'choose_correct', 'Jika jualan kue donatnya belum laku, sifat seorang wirausahawan yang baik adalah...', '["Menangis seharian","Pantang menyerah dan mencoba strategi jualan baru","Menyalahkan pembeli","Berhenti jualan selamanya"]'::jsonb, '"Pantang menyerah dan mencoba strategi jualan baru"'::jsonb, 1, 10, 'Mental tangguh wajib bagi wirausaha.'
),
(
  'k5-bind-04-04', 'k5-bind-04', 'choose_correct', 'Modal awal berupa uang untuk membuka usaha disebut...', '["Keuntungan","Kerugian","Modal","Hutang"]'::jsonb, '"Modal"'::jsonb, 1, 10, 'Modal (capital).'
),
(
  'k5-bind-04-05', 'k5-bind-04', 'choose_correct', 'Uang lebih yang didapat dari hasil penjualan dikurangi modal disebut...', '["Rugi","Modal","Laba (Keuntungan)","Gaji"]'::jsonb, '"Laba (Keuntungan)"'::jsonb, 1, 10, 'Laba (profit).'
),
(
  'k5-bind-04-06', 'k5-bind-04', 'choose_correct', 'Jika uang hasil penjualan LEBIH SEDIKIT dari modal yang dikeluarkan, maka pedagang tersebut mengalami...', '["Laba","Rugi","Sukses","Kaya"]'::jsonb, '"Rugi"'::jsonb, 1, 10, 'Kerugian (loss).'
),
(
  'k5-bind-04-07', 'k5-bind-04', 'choose_correct', 'Teks yang menyajikan fakta-fakta tentang cara kerja usaha keripik pisang Pak Ali disebut teks...', '["Fiksi (Khayalan)","Nonfiksi (Faktual)","Puisi","Mitos"]'::jsonb, '"Nonfiksi (Faktual)"'::jsonb, 1, 10, 'Kisah nyata pengusaha adalah fakta.'
),
(
  'k5-bind-04-08', 'k5-bind-04', 'choose_correct', 'Kalimat iklan yang baik harus bersifat persuasif. Artinya...', '["Membosankan","Membujuk dan menarik minat orang","Menakut-nakuti","Menghina produk lain"]'::jsonb, '"Membujuk dan menarik minat orang"'::jsonb, 1, 10, 'Persuasif = ajakan halus yang meyakinkan.'
),
(
  'k5-bind-04-09', 'k5-bind-04', 'choose_correct', 'Kata "Membeli" antonimnya (lawan kata) adalah...', '["Menyewa","Meminjam","Menjual","Membuang"]'::jsonb, '"Menjual"'::jsonb, 1, 10, 'Beli vs Jual.'
),
(
  'k5-bind-04-10', 'k5-bind-04', 'choose_correct', 'Kata dasar "Menjual" adalah...', '["Jual","Menj","Ual","Menju"]'::jsonb, '"Jual"'::jsonb, 1, 10, 'Kata dasar jual.'
),
(
  'k5-bind-04-11', 'k5-bind-04', 'choose_correct', 'Dalam berwirausaha, "Inovasi" sangat penting. Makna kata Inovasi adalah...', '["Meniru persis produk orang lain","Menyerah kalah","Penciptaan atau penemuan ide/produk baru yang lebih baik","Membuang barang rusak"]'::jsonb, '"Penciptaan atau penemuan ide/produk baru yang lebih baik"'::jsonb, 2, 10, 'Inovasi membedakan produk kita dari pesaing.'
),
(
  'k5-bind-04-12', 'k5-bind-04', 'choose_correct', 'Pembuat iklan sering menggunakan kalimat "Slogan". Contoh slogan produk kebersihan adalah...', '["Harganya dua ribu rupiah.","Sabun ini dibuat di Jakarta.","Kuman Mati, Keluarga Terlindungi!","Beli di warung terdekat."]'::jsonb, '"Kuman Mati, Keluarga Terlindungi!"'::jsonb, 2, 10, 'Slogan: singkat, padat, mudah diingat, kuat pesannya.'
),
(
  'k5-bind-04-13', 'k5-bind-04', 'choose_correct', 'Teks wawancara antara siswa (S) dan Pengusaha (P). 
S: "___ Bapak memulai usaha kripik ini?"
P: "Sejak tahun 2015."
Kata tanya yang tepat adalah...', '["Di mana","Siapa","Kapan","Berapa"]'::jsonb, '"Kapan"'::jsonb, 2, 10, 'Jawaban berupa tahun (waktu), pertanyaannya "Kapan".'
),
(
  'k5-bind-04-14', 'k5-bind-04', 'choose_correct', 'Sikap "Kreatif" dalam wirausaha berarti...', '["Mempunyai daya cipta dan ide-ide unik (out of the box)","Bekerja sesuai perintah atasan saja","Meminjam banyak uang ke bank","Suka tidur siang"]'::jsonb, '"Mempunyai daya cipta dan ide-ide unik (out of the box)"'::jsonb, 2, 10, 'Kreativitas menciptakan nilai tambah.'
),
(
  'k5-bind-04-15', 'k5-bind-04', 'choose_correct', 'Penulisan nilai mata uang (Rupiah) yang baku adalah...', '["Rp. 50.000","RP 50,000","Rp50.000,00","rupiah 50.000"]'::jsonb, '"Rp50.000,00"'::jsonb, 2, 10, 'Tanpa titik/spasi setelah Rp, pakai koma nol nol di belakang (standar PUEBI).'
),
(
  'k5-bind-04-16', 'k5-bind-04', 'choose_correct', 'Kalimat: "Pak Budi memproduksi tempe, KEMUDIAN ia memasarkannya ke warung-warung." Kata KEMUDIAN merupakan konjungsi...', '["Pertentangan","Syarat","Urutan waktu (Temporal)","Tujuan"]'::jsonb, '"Urutan waktu (Temporal)"'::jsonb, 2, 10, 'Menunjukkan langkah selanjutnya.'
),
(
  'k5-bind-04-17', 'k5-bind-04', 'choose_correct', 'Kata "Pelanggan" memiliki sinonim...', '["Pedagang","Produsen","Pembeli / Konsumen","Distributor"]'::jsonb, '"Pembeli / Konsumen"'::jsonb, 2, 10, 'Orang yang rutin membeli (customer).'
),
(
  'k5-bind-04-18', 'k5-bind-04', 'choose_correct', 'Jika kamu menulis brosur promosi produk "Jus Mangga Asli", elemen persuasif yang paling efektif mempengaruhi logika pembeli adalah...', '["Hanya menulis: \"Jus Mangga Enak\"","Memberikan jaminan bukti: \"100% Mangga Asli, Tanpa Pemanis Buatan, Kaya Vitamin C untuk Kekebalan Tubuhmu!\"","Menggunakan kata ancaman: \"Beli atau kamu menyesal!\"","Menulis nama pembuatnya besar-besar"]'::jsonb, '"Memberikan jaminan bukti: \"100% Mangga Asli, Tanpa Pemanis Buatan, Kaya Vitamin C untuk Kekebalan Tubuhmu!\""'::jsonb, 3, 10, 'Argumen kesehatan dan jaminan mutu (value proposition) sangat kuat menarik konsumen.'
),
(
  'k5-bind-04-19', 'k5-bind-04', 'choose_correct', 'Dalam kaidah kalimat majemuk bertingkat hubungan SYARAT, kalimat yang tepat adalah...', '["Jika usaha ini untung besar, maka saya akan menyumbangkan sebagiannya untuk yatim piatu.","Usaha ini untung besar karena saya bekerja keras.","Saya bekerja keras atau saya tidak untung.","Saya bekerja keras, lalu saya menyumbang uang."]'::jsonb, '"Jika usaha ini untung besar, maka saya akan menyumbangkan sebagiannya untuk yatim piatu."'::jsonb, 3, 10, 'Konjungsi syarat: Jika ... maka ... (apabila ...).'
),
(
  'k5-bind-04-20', 'k5-bind-04', 'choose_correct', 'Terdapat kiasan "Gulung tikar" dalam dunia usaha. Kalimat: "Karena sepi pembeli saat pandemi, restoran itu akhirnya gulung tikar." Makna gulung tikar adalah...', '["Restorannya menggulung karpet kotor","Bangkrut atau tutup usaha","Berpindah tempat","Mendapat untung besar"]'::jsonb, '"Bangkrut atau tutup usaha"'::jsonb, 3, 10, 'Idiom untuk bangkrut total.'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
