const fs = require('fs');

const materials = [
  { id: 'k5-bind-01', judul: 'Aku yang Unik' },
  { id: 'k5-bind-02', judul: 'Buku Jendela Dunia' },
  { id: 'k5-bind-03', judul: 'Ekspresi Diri Melalui Hobi' },
  { id: 'k5-bind-04', judul: 'Belajar Berwirausaha' },
  { id: 'k5-bind-05', judul: 'Menjadi Warga Dunia' },
  { id: 'k5-bind-06', judul: 'Cinta Indonesia' },
  { id: 'k5-bind-07', judul: 'Sayangi Bumi' },
  { id: 'k5-bind-08', judul: 'Bergerak Bersama' }
];

const soalData = {
  'k5-bind-01': [
    // 10 Mudah
    { soal: 'Kata "Unik" dalam konteks diri sendiri memiliki arti...', pilihan: ['Jelek', 'Aneh', 'Berbeda dari yang lain (khas/istimewa)', 'Sama persis dengan orang lain'], jawaban_benar: 'Berbeda dari yang lain (khas/istimewa)', level: 1, explanation: 'Unik adalah keistimewaan yang tidak ada duanya.' },
    { soal: 'Puisi yang berisi ungkapan perasaan tentang diri sendiri disebut puisi...', pilihan: ['Pantun', 'Karmina', 'Akrostik (atau puisi personal)', 'Syair'], jawaban_benar: 'Akrostik (atau puisi personal)', level: 1, explanation: 'Puisi personal menceritakan "Aku". (Akrostik jika huruf awal merangkai nama).' },
    { soal: 'Teks yang berisi biodata diri (nama, tempat lahir, hobi, dsb) secara tertulis disebut...', pilihan: ['Daftar riwayat hidup (Curriculum Vitae)', 'Resep masakan', 'Surat cinta', 'Brosur'], jawaban_benar: 'Daftar riwayat hidup (Curriculum Vitae)', level: 1, explanation: 'CV memuat data diri lengkap.' },
    { soal: 'Antonim (lawan kata) dari kata "Percaya Diri" adalah...', pilihan: ['Berani', 'Malu / Minder', 'Hebat', 'Sombong'], jawaban_benar: 'Malu / Minder', level: 1, explanation: 'Minder berarti kurang percaya diri.' },
    { soal: 'Sinonim (persamaan kata) dari "Gembira" adalah...', pilihan: ['Sedih', 'Menangis', 'Bahagia / Senang', 'Marah'], jawaban_benar: 'Bahagia / Senang', level: 1, explanation: 'Keduanya mengekspresikan rasa suka cita.' },
    { soal: 'Kata depan "di" yang menunjukkan tempat harus ditulis...', pilihan: ['Disambung dengan kata setelahnya', 'Dipisah dari kata setelahnya', 'Diberi tanda petik', 'Ditulis kapital semua'], jawaban_benar: 'Dipisah dari kata setelahnya', level: 1, explanation: 'Contoh: di rumah, di sekolah.' },
    { soal: 'Kata kerja pasif biasanya diawali dengan imbuhan...', pilihan: ['me-', 'ber-', 'di-', 'pe-'], jawaban_benar: 'di-', level: 1, explanation: 'Contoh: dimakan, dibaca (disambung).' },
    { soal: 'Manakah kalimat yang menggunakan awalan "di-" sebagai kata kerja pasif?', pilihan: ['Buku itu dibaca Budi.', 'Budi pergi ke pasar.', 'Budi sedang di taman.', 'Budi tidur di kamar.'], jawaban_benar: 'Buku itu dibaca Budi.', level: 1, explanation: 'dibaca (disambung) = kata kerja pasif.' },
    { soal: 'Kata "Mandiri" berasal dari kata dasar...', pilihan: ['Mandi', 'Diri', 'Man', 'Dir'], jawaban_benar: 'Diri', level: 1, explanation: 'Diri + imbuhan.' },
    { soal: 'Tanda baca koma (,) berfungsi untuk...', pilihan: ['Mengakhiri kalimat', 'Jeda sebentar (memisahkan rincian/anak kalimat)', 'Menunjukkan keterkejutan', 'Menanyakan sesuatu'], jawaban_benar: 'Jeda sebentar (memisahkan rincian/anak kalimat)', level: 1, explanation: 'Koma menandai jeda.' },
    // 7 Sedang
    { soal: 'Bacalah puisi ini!\nA...ku suka membaca\nN...anti aku mau jadi dokter\nD...i sekolah aku belajar rajin\nI...tulah aku!\nPuisi di atas disebut puisi...', pilihan: ['Bebas', 'Akrostik', 'Pantun', 'Syair'], jawaban_benar: 'Akrostik', level: 2, explanation: 'Huruf awalnya jika dibaca ke bawah membentuk kata (ANDI).' },
    { soal: 'Manakah kalimat majemuk setara yang menyatakan hubungan PERTENTANGAN?', pilihan: ['Andi pintar, tetapi ia malas membaca.', 'Andi pintar dan ia rajin membaca.', 'Andi pintar karena ia rajin membaca.', 'Andi membaca buku, lalu ia tidur.'], jawaban_benar: 'Andi pintar, tetapi ia malas membaca.', level: 2, explanation: '"Tetapi" adalah konjungsi pertentangan.' },
    { soal: 'Imbuhan "pe-" pada kata "Penyanyi" memiliki makna...', pilihan: ['Alat untuk', 'Orang yang melakukan pekerjaan', 'Sifat', 'Tempat'], jawaban_benar: 'Orang yang melakukan pekerjaan', level: 2, explanation: 'Penyanyi = orang yang menyanyi.' },
    { soal: 'Kata "Menyapu" jika diurai menjadi awalan dan kata dasar adalah...', pilihan: ['me- + nyapu', 'men- + sapu', 'me- + sapu', 'meny- + apu'], jawaban_benar: 'me- + sapu', level: 2, explanation: 'Awalan me- bertemu huruf S meluluh menjadi meny- (me- + sapu -> menyapu).' },
    { soal: 'Jika kamu menulis deskripsi diri, kalimat mana yang paling mendeskripsikan sifat/karakter (bukan fisik)?', pilihan: ['Aku berambut ikal.', 'Aku mudah bergaul dan suka menolong teman.', 'Kulitku sawo matang.', 'Tinggiku 130 cm.'], jawaban_benar: 'Aku mudah bergaul dan suka menolong teman.', level: 2, explanation: 'Sifat berkaitan dengan karakter batin.' },
    { soal: 'Penulisan tempat dan tanggal lahir yang benar pada formulir riwayat hidup adalah...', pilihan: ['Bandung 12 agustus 2012', 'Bandung, 12 Agustus 2012', 'bandung, 12 Agustus 2012', 'Bandung-12-Agustus-2012'], jawaban_benar: 'Bandung, 12 Agustus 2012', level: 2, explanation: 'Kapital awal, koma setelah kota.' },
    { soal: 'Sinonim kata "Beragam" adalah...', pilihan: ['Seragam', 'Bermacam-macam (Bervariasi)', 'Satu warna', 'Berbeda-beda tapi jelek'], jawaban_benar: 'Bermain-macam (Bervariasi)', level: 2, explanation: 'Maaf opsi benarnya B. Bermacam-macam.' },
    // 3 Sukar
    { soal: 'Kata majemuk "Keras kepala" memiliki makna kiasan (idiom) yaitu...', pilihan: ['Kepalanya terbentur batu', 'Tidak mau mendengarkan nasihat orang lain (Bandel)', 'Pintar sekali', 'Suka memakai helm'], jawaban_benar: 'Tidak mau mendengarkan nasihat orang lain (Bandel)', level: 3, explanation: 'Keras kepala = tidak mau dinasihati.' },
    { soal: 'Dalam kaidah peluluhan awalan me-, kata "Pesona" jika diberi awalan me- akan menjadi...', pilihan: ['Mepesona', 'Mempesona', 'Memesona', 'Mengesona'], jawaban_benar: 'Memesona', level: 3, explanation: 'Awalan me- bertemu kata dasar huruf awal K, T, S, P (KTSP) akan luluh (P luluh jadi m -> memesona).' },
    { soal: 'Paragraf yang letak gagasan utamanya berada di awal dan di akhir paragraf (sebagai penegasan ulang) disebut paragraf...', pilihan: ['Deduktif', 'Induktif', 'Campuran', 'Deskriptif'], jawaban_benar: 'Campuran', level: 3, explanation: 'Paragraf campuran menegaskan ulang ide pokok di kalimat penutup.' }
  ],
  'k5-bind-02': [
    // 10 Mudah
    { soal: '"Buku adalah Jendela Dunia". Makna dari kiasan tersebut adalah...', pilihan: ['Buku dibuat dari kaca jendela', 'Buku bisa dipakai untuk melihat rumah tetangga', 'Dengan membaca buku, kita bisa mengetahui banyak ilmu dan informasi tentang dunia luar', 'Buku harganya mahal'], jawaban_benar: 'Dengan membaca buku, kita bisa mengetahui banyak ilmu dan informasi tentang dunia luar', level: 1, explanation: 'Buku membuka wawasan luas ke seluruh dunia.' },
    { soal: 'Buku yang berisi cerita khayalan (tidak nyata) seperti dongeng atau novel disebut buku...', pilihan: ['Nonfiksi', 'Fiksi', 'Kamus', 'Ensiklopedia'], jawaban_benar: 'Fiksi', level: 1, explanation: 'Fiksi = imajinasi/rekaan.' },
    { soal: 'Buku yang berisi fakta, informasi nyata, dan ilmu pengetahuan (seperti buku sejarah, sains) disebut buku...', pilihan: ['Fiksi', 'Nonfiksi', 'Komik', 'Kumpulan dongeng'], jawaban_benar: 'Nonfiksi', level: 1, explanation: 'Nonfiksi = berdasar fakta.' },
    { soal: 'Orang yang menulis buku disebut...', pilihan: ['Penerbit', 'Penulis (Pengarang)', 'Ilustrator', 'Editor'], jawaban_benar: 'Penulis (Pengarang)', level: 1, explanation: 'Penulis/Author menciptakan karya tulis.' },
    { soal: 'Orang yang menggambar gambar-gambar di dalam buku cerita disebut...', pilihan: ['Penulis', 'Editor', 'Ilustrator', 'Penerbit'], jawaban_benar: 'Ilustrator', level: 1, explanation: 'Ilustrator bertugas membuat ilustrasi visual.' },
    { soal: 'Halaman paling belakang (atau awal) buku yang berisi arti kata-kata sulit secara alfabetis disebut...', pilihan: ['Daftar isi', 'Glosarium', 'Sampul', 'Biodata'], jawaban_benar: 'Glosarium', level: 1, explanation: 'Glosarium semacam kamus mini di dalam buku.' },
    { soal: 'Bagian depan buku yang berisi judul, nama penulis, dan gambar menarik disebut...', pilihan: ['Sampul (Cover)', 'Daftar isi', 'Isi buku', 'Punggung buku'], jawaban_benar: 'Sampul (Cover)', level: 1, explanation: 'Cover adalah wajah buku.' },
    { soal: 'Halaman yang memuat daftar judul bab beserta nomor halamannya agar pembaca mudah mencari disebut...', pilihan: ['Kata pengantar', 'Daftar pustaka', 'Daftar isi', 'Glosarium'], jawaban_benar: 'Daftar isi', level: 1, explanation: 'Daftar isi sebagai pemandu navigasi bacaan.' },
    { soal: 'Kata "Membaca" termasuk ke dalam jenis kata...', pilihan: ['Benda', 'Sifat', 'Kerja (Verba)', 'Keterangan'], jawaban_benar: 'Kerja (Verba)', level: 1, explanation: 'Menyatakan suatu tindakan.' },
    { soal: 'Buku kumpulan peta dunia disebut...', pilihan: ['Kamus', 'Ensiklopedia', 'Atlas', 'Novel'], jawaban_benar: 'Atlas', level: 1, explanation: 'Atlas = buku kumpulan peta.' },
    // 7 Sedang
    { soal: 'Kalimat "Tono membaca buku fiksi, sedangkan Ani membaca buku nonfiksi." adalah contoh kalimat majemuk...', pilihan: ['Setara penjumlahan', 'Setara pertentangan', 'Bertingkat sebab-akibat', 'Bertingkat syarat'], jawaban_benar: 'Setara pertentangan', level: 2, explanation: '"Sedangkan" adalah konjungsi pertentangan (membandingkan Tono dan Ani).' },
    { soal: 'Bagian akhir buku nonfiksi yang berisi daftar judul buku lain yang dijadikan sumber referensi oleh penulis disebut...', pilihan: ['Daftar isi', 'Daftar pustaka', 'Glosarium', 'Indeks'], jawaban_benar: 'Daftar pustaka', level: 2, explanation: 'Daftar pustaka merinci sumber rujukan.' },
    { soal: 'Daftar kata/istilah penting di bagian akhir buku (biasanya nonfiksi) yang disusun alfabetis beserta nomor halamannya (untuk mencari cepat letak kata tersebut) disebut...', pilihan: ['Indeks', 'Glosarium', 'Daftar isi', 'Daftar pustaka'], jawaban_benar: 'Indeks', level: 2, explanation: 'Indeks merujuk letak halaman (misal: Fotosintesis .... hal 23, 40).' },
    { soal: 'Teks ulasan yang berisi penilaian (kelebihan dan kekurangan) sebuah buku untuk memberi rekomendasi kepada calon pembaca disebut...', pilihan: ['Ringkasan', 'Resensi (Teks Ulasan)', 'Sinopsis', 'Biografi'], jawaban_benar: 'Resensi (Teks Ulasan)', level: 2, explanation: 'Resensi menilai kualitas karya.' },
    { soal: 'Unsur buku fiksi yang memuat pesan moral atau nilai-nilai baik yang ingin disampaikan pengarang disebut...', pilihan: ['Tema', 'Alur', 'Amanat', 'Latar'], jawaban_benar: 'Amanat', level: 2, explanation: 'Amanat = pesan.' },
    { soal: 'Kata "Perpustakaan" jika diuraikan menurut asal katanya (Pustaka) memiliki arti terkait dengan...', pilihan: ['Ruang kosong', 'Kumpulan buku atau kitab', 'Gedung olahraga', 'Pasar'], jawaban_benar: 'Kumpulan buku atau kitab', level: 2, explanation: 'Pustaka artinya kitab/buku.' },
    { soal: 'Jika kamu menulis resensi buku, kalimat yang menyatakan "Kelebihan Buku" contohnya adalah...', pilihan: ['Buku ini banyak salah ketik.', 'Harga buku ini terlalu mahal.', 'Bahasa yang digunakan sangat mudah dipahami dan ilustrasinya sangat indah.', 'Kertas buku ini mudah robek.'], jawaban_benar: 'Bahasa yang digunakan sangat mudah dipahami dan ilustrasinya sangat indah.', level: 2, explanation: 'Menilai keunggulan karya.' },
    // 3 Sukar
    { soal: 'Kata "Fiksi" berasal dari bahasa asing yang berarti "sesuatu yang dibentuk/dibuat-buat". Dalam sebuah novel, sudut pandang orang pertama ditandai dengan penggunaan kata ganti...', pilihan: ['Dia / Mereka', 'Aku / Saya', 'Kamu / Engkau', 'Budi / Andi'], jawaban_benar: 'Aku / Saya', level: 3, explanation: 'Sudut pandang orang pertama (First person POV) menggunakan "Aku".' },
    { soal: 'Kalimat "Buku itu menceritakan tentang..." sering dipakai dalam sinopsis. Kata "menceritakan tentang" sebenarnya KURANG EFEKTIF (Pemborosan kata). Bentuk baku yang efektif adalah...', pilihan: ['Menceritakan tentang...', 'Mencerita tentang...', 'Bercerita...', 'Menceritakan... (tanpa kata tentang)'], jawaban_benar: 'Menceritakan... (tanpa kata tentang)', level: 3, explanation: 'Bentuk bakunya: "Buku itu menceritakan..." ATAU "Buku itu bercerita tentang...". Tidak boleh "menceritakan tentang".' },
    { soal: 'Apa bedanya "Sinopsis" dan "Resensi"?', pilihan: ['Sama persis tidak ada beda', 'Sinopsis adalah buku utuh, Resensi adalah buku separuh', 'Sinopsis hanya ringkasan jalan cerita, sedangkan Resensi memuat ringkasan ditambah penilaian kelebihan & kekurangan buku', 'Sinopsis berisi penilaian, Resensi berisi jalan cerita'], jawaban_benar: 'Sinopsis hanya ringkasan jalan cerita, sedangkan Resensi memuat ringkasan ditambah penilaian kelebihan & kekurangan buku', level: 3, explanation: 'Resensi mengkaji/mengkritik karya, sementara sinopsis hanya merangkum.' }
  ],
  'k5-bind-03': [
    // 10 Mudah
    { soal: 'Kegiatan yang sangat disukai dan sering dilakukan untuk bersenang-senang di waktu luang disebut...', pilihan: ['Hobi', 'Hukuman', 'PR', 'Tugas'], jawaban_benar: 'Hobi', level: 1, explanation: 'Hobi adalah kegemaran.' },
    { soal: 'Surat pribadi adalah surat yang ditulis untuk...', pilihan: ['Kepala Dinas', 'Presiden', 'Teman, sahabat, atau keluarga', 'Perusahaan'], jawaban_benar: 'Teman, sahabat, atau keluarga', level: 1, explanation: 'Surat pribadi ditujukan untuk kerabat (informal).' },
    { soal: 'Bagian surat pribadi yang berisi menanyakan kabar ("Halo Budi, bagaimana kabarmu di sana?") disebut...', pilihan: ['Salam penutup', 'Isi surat', 'Pembuka surat', 'Tempat dan tanggal'], jawaban_benar: 'Pembuka surat', level: 1, explanation: 'Kalimat sapaan/kabar di awal surat.' },
    { soal: 'Hobi merawat tanaman hias akan membuat lingkungan rumah menjadi...', pilihan: ['Gersang', 'Asri dan segar', 'Banjir', 'Banyak nyamuk'], jawaban_benar: 'Asri dan segar', level: 1, explanation: 'Tanaman memproduksi oksigen.' },
    { soal: 'Antonim (lawan kata) dari kata "Bosan" saat melakukan sesuatu adalah...', pilihan: ['Malas', 'Senang / Antusias', 'Tidur', 'Marah'], jawaban_benar: 'Senang / Antusias', level: 1, explanation: 'Bosan berlawanan dengan semangat/antusias.' },
    { soal: 'Jika kamu memiliki hobi menggambar dan rajin berlatih, suatu saat kamu bisa menjadi seorang...', pilihan: ['Penyanyi', 'Pelukis / Ilustrator', 'Masinis', 'Dokter bedah'], jawaban_benar: 'Pelukis / Ilustrator', level: 1, explanation: 'Profesi turunan dari menggambar.' },
    { soal: 'Kata depan "ke" digunakan untuk menunjukkan...', pilihan: ['Tempat asal', 'Tujuan pergerakan/arah', 'Cara melakukan', 'Nama orang'], jawaban_benar: 'Tujuan pergerakan/arah', level: 1, explanation: 'Contoh: Pergi ke pasar.' },
    { soal: 'Penulisan kata depan "ke" yang BENAR adalah...', pilihan: ['kemanapun', 'ke sekolah', 'kesekolah', 'keSana'], jawaban_benar: 'ke sekolah', level: 1, explanation: 'Kata depan tempat harus dipisah.' },
    { soal: 'Ekspresi wajah yang menunjukkan perasaan bahagia saat melakukan hobi adalah...', pilihan: ['Cemberut', 'Menangis', 'Tersenyum / Tertawa', 'Melotot'], jawaban_benar: 'Tersenyum / Tertawa', level: 1, explanation: 'Senyum = bahagia.' },
    { soal: 'Kata "Menyanyi" berasal dari kata dasar...', pilihan: ['Nyanyi', 'Menya', 'Sanyi', 'Nyi'], jawaban_benar: 'Nyanyi', level: 1, explanation: 'Kata dasar nyanyi.' },
    // 7 Sedang
    { soal: 'Surat resmi (seperti surat dari sekolah ke wali murid) memiliki ciri khas yang TIDAK dimiliki surat pribadi, yaitu adanya...', pilihan: ['Kop Surat (Kepala Surat), Nomor Surat, dan Stempel resmi', 'Nama pengirim', 'Salam penutup', 'Tempat dan tanggal penulisan'], jawaban_benar: 'Kop Surat (Kepala Surat), Nomor Surat, dan Stempel resmi', level: 2, explanation: 'Surat resmi / dinas memiliki atribut instansi.' },
    { soal: 'Apa fungsi prangko pada surat yang dikirim lewat pos?', pilihan: ['Sebagai hiasan agar surat cantik', 'Sebagai bukti bahwa biaya pengiriman surat (ongkos pos) telah dibayar lunas', 'Sebagai alat perekat amplop', 'Biar suratnya tidak hilang'], jawaban_benar: 'Sebagai bukti bahwa biaya pengiriman surat (ongkos pos) telah dibayar lunas', level: 2, explanation: 'Prangko = bea cukai pos.' },
    { soal: 'Kata "Ekspresi" dalam kamus bermakna...', pilihan: ['Perasaan sedih saja', 'Cepat dan kilat', 'Pengungkapan / proses menyatakan maksud, gagasan, atau perasaan', 'Kereta api super cepat'], jawaban_benar: 'Pengungkapan / proses menyatakan maksud, gagasan, atau perasaan', level: 2, explanation: 'Ekspresi (expression).' },
    { soal: 'Kalimat majemuk setara dengan kata hubung "Serta" digunakan untuk menyatakan...', pilihan: ['Pemilihan', 'Penggabungan yang sejajar', 'Pertentangan', 'Akibat'], jawaban_benar: 'Penggabungan yang sejajar', level: 2, explanation: '"Serta" sama fungsinya dengan "dan".' },
    { soal: 'Jika kamu mempunyai sahabat pena (pen pal) di negara Inggris, bahasa yang paling tepat digunakan untuk menulis surat kepadanya adalah...', pilihan: ['Bahasa Jawa', 'Bahasa Indonesia', 'Bahasa Inggris', 'Bahasa isyarat'], jawaban_benar: 'Bahasa Inggris', level: 2, explanation: 'Bahasa internasional atau bahasa negara tujuan.' },
    { soal: 'Kata "Hobi" merupakan kata serapan dari bahasa asing (Hobby). Contoh kalimat efektif yang menggunakan kata hobi adalah...', pilihan: ['Hobi saya adalah hobi membaca buku.', 'Saya hobinya adalah membaca buku.', 'Hobi saya membaca buku.', 'Adapun hobi saya yaitu adalah membaca buku.'], jawaban_benar: 'Hobi saya membaca buku.', level: 2, explanation: 'Kalimat paling singkat dan padat (efektif).' },
    { soal: 'Lengkapi lirik / pantun tentang hobi ini:\nKe pasar membeli ragi,\nJangan lupa membeli duku.\nJika ada waktu luang di pagi hari,\nMari kita membaca ____.', pilihan: ['Koran', 'Buku', 'Berita', 'Surat'], jawaban_benar: 'Buku', level: 2, explanation: 'Sajaknya harus rima dengan duku (u-u).' },
    // 3 Sukar
    { soal: 'Email (Surat Elektronik) adalah cara modern berkirim surat. Dalam kolom penulisan Email, terdapat baris "Subject" (Subjek). Apa fungsi baris Subjek ini?', pilihan: ['Untuk menulis nama penerima', 'Untuk menulis isi pesan panjang', 'Sebagai Judul Surat atau Inti Singkat Tujuan Email', 'Untuk menempel prangko'], jawaban_benar: 'Sebagai Judul Surat atau Inti Singkat Tujuan Email', level: 3, explanation: 'Subjek = Perihal / Judul email.' },
    { soal: 'Majas Litotes adalah majas merendahkan diri walau sebenarnya lebih dari itu. Manakah kalimat surat yang mengandung majas litotes saat mengirim karya lukisan (hobi) ke teman?', pilihan: ['Lukisanku ini paling hebat di dunia.', 'Terimalah coretan jelekku ini sebagai kenang-kenangan.', 'Tolong buang lukisan ini.', 'Lukisanku sangat mahal harganya.'], jawaban_benar: 'Terimalah coretan jelekku ini sebagai kenang-kenangan.', level: 3, explanation: 'Menyebut "coretan jelek" padahal itu karya lukisan utuh (merendah).' },
    { soal: 'Kata ganti "Kami" dan "Kita" berbeda penggunaannya. "Kita" melibatkan orang yang diajak bicara, sedangkan "Kami"...', pilihan: ['Tidak melibatkan orang yang diajak bicara', 'Melibatkan seluruh dunia', 'Sama saja dengan kita', 'Hanya untuk satu orang'], jawaban_benar: 'Tidak melibatkan orang yang diajak bicara', level: 3, explanation: 'Kami = eksklusif (pembicara + kelompoknya, pendengar tidak ikut). Kita = inklusif.' }
  ],
  'k5-bind-04': [
    // 10 Mudah
    { soal: 'Wirausaha berasal dari kata "Wira" yang berarti pahlawan/berani, dan "Usaha". Orang yang melakukan wirausaha (membuka usaha sendiri) disebut...', pilihan: ['Konsumen', 'Wirausahawan (Pengusaha)', 'Karyawan', 'Polisi'], jawaban_benar: 'Wirausahawan (Pengusaha)', level: 1, explanation: 'Wirausahawan menciptakan lapangan kerja.' },
    { soal: 'Untuk menawarkan barang dagangan agar laku, wirausahawan harus membuat...', pilihan: ['Puisi sedih', 'Surat peringatan', 'Iklan (Promosi)', 'Buku harian'], jawaban_benar: 'Iklan (Promosi)', level: 1, explanation: 'Promosi mengenalkan produk ke pasar.' },
    { soal: 'Jika jualan kue donatnya belum laku, sifat seorang wirausahawan yang baik adalah...', pilihan: ['Menangis seharian', 'Pantang menyerah dan mencoba strategi jualan baru', 'Menyalahkan pembeli', 'Berhenti jualan selamanya'], jawaban_benar: 'Pantang menyerah dan mencoba strategi jualan baru', level: 1, explanation: 'Mental tangguh wajib bagi wirausaha.' },
    { soal: 'Modal awal berupa uang untuk membuka usaha disebut...', pilihan: ['Keuntungan', 'Kerugian', 'Modal', 'Hutang'], jawaban_benar: 'Modal', level: 1, explanation: 'Modal (capital).' },
    { soal: 'Uang lebih yang didapat dari hasil penjualan dikurangi modal disebut...', pilihan: ['Rugi', 'Modal', 'Laba (Keuntungan)', 'Gaji'], jawaban_benar: 'Laba (Keuntungan)', level: 1, explanation: 'Laba (profit).' },
    { soal: 'Jika uang hasil penjualan LEBIH SEDIKIT dari modal yang dikeluarkan, maka pedagang tersebut mengalami...', pilihan: ['Laba', 'Rugi', 'Sukses', 'Kaya'], jawaban_benar: 'Rugi', level: 1, explanation: 'Kerugian (loss).' },
    { soal: 'Teks yang menyajikan fakta-fakta tentang cara kerja usaha keripik pisang Pak Ali disebut teks...', pilihan: ['Fiksi (Khayalan)', 'Nonfiksi (Faktual)', 'Puisi', 'Mitos'], jawaban_benar: 'Nonfiksi (Faktual)', level: 1, explanation: 'Kisah nyata pengusaha adalah fakta.' },
    { soal: 'Kalimat iklan yang baik harus bersifat persuasif. Artinya...', pilihan: ['Membosankan', 'Membujuk dan menarik minat orang', 'Menakut-nakuti', 'Menghina produk lain'], jawaban_benar: 'Membujuk dan menarik minat orang', level: 1, explanation: 'Persuasif = ajakan halus yang meyakinkan.' },
    { soal: 'Kata "Membeli" antonimnya (lawan kata) adalah...', pilihan: ['Menyewa', 'Meminjam', 'Menjual', 'Membuang'], jawaban_benar: 'Menjual', level: 1, explanation: 'Beli vs Jual.' },
    { soal: 'Kata dasar "Menjual" adalah...', pilihan: ['Jual', 'Menj', 'Ual', 'Menju'], jawaban_benar: 'Jual', level: 1, explanation: 'Kata dasar jual.' },
    // 7 Sedang
    { soal: 'Dalam berwirausaha, "Inovasi" sangat penting. Makna kata Inovasi adalah...', pilihan: ['Meniru persis produk orang lain', 'Menyerah kalah', 'Penciptaan atau penemuan ide/produk baru yang lebih baik', 'Membuang barang rusak'], jawaban_benar: 'Penciptaan atau penemuan ide/produk baru yang lebih baik', level: 2, explanation: 'Inovasi membedakan produk kita dari pesaing.' },
    { soal: 'Pembuat iklan sering menggunakan kalimat "Slogan". Contoh slogan produk kebersihan adalah...', pilihan: ['Harganya dua ribu rupiah.', 'Sabun ini dibuat di Jakarta.', 'Kuman Mati, Keluarga Terlindungi!', 'Beli di warung terdekat.'], jawaban_benar: 'Kuman Mati, Keluarga Terlindungi!', level: 2, explanation: 'Slogan: singkat, padat, mudah diingat, kuat pesannya.' },
    { soal: 'Teks wawancara antara siswa (S) dan Pengusaha (P). \nS: "___ Bapak memulai usaha kripik ini?"\nP: "Sejak tahun 2015."\nKata tanya yang tepat adalah...', pilihan: ['Di mana', 'Siapa', 'Kapan', 'Berapa'], jawaban_benar: 'Kapan', level: 2, explanation: 'Jawaban berupa tahun (waktu), pertanyaannya "Kapan".' },
    { soal: 'Sikap "Kreatif" dalam wirausaha berarti...', pilihan: ['Mempunyai daya cipta dan ide-ide unik (out of the box)', 'Bekerja sesuai perintah atasan saja', 'Meminjam banyak uang ke bank', 'Suka tidur siang'], jawaban_benar: 'Mempunyai daya cipta dan ide-ide unik (out of the box)', level: 2, explanation: 'Kreativitas menciptakan nilai tambah.' },
    { soal: 'Penulisan nilai mata uang (Rupiah) yang baku adalah...', pilihan: ['Rp. 50.000', 'RP 50,000', 'Rp50.000,00', 'rupiah 50.000'], jawaban_benar: 'Rp50.000,00', level: 2, explanation: 'Tanpa titik/spasi setelah Rp, pakai koma nol nol di belakang (standar PUEBI).' },
    { soal: 'Kalimat: "Pak Budi memproduksi tempe, KEMUDIAN ia memasarkannya ke warung-warung." Kata KEMUDIAN merupakan konjungsi...', pilihan: ['Pertentangan', 'Syarat', 'Urutan waktu (Temporal)', 'Tujuan'], jawaban_benar: 'Urutan waktu (Temporal)', level: 2, explanation: 'Menunjukkan langkah selanjutnya.' },
    { soal: 'Kata "Pelanggan" memiliki sinonim...', pilihan: ['Pedagang', 'Produsen', 'Pembeli / Konsumen', 'Distributor'], jawaban_benar: 'Pembeli / Konsumen', level: 2, explanation: 'Orang yang rutin membeli (customer).' },
    // 3 Sukar
    { soal: 'Jika kamu menulis brosur promosi produk "Jus Mangga Asli", elemen persuasif yang paling efektif mempengaruhi logika pembeli adalah...', pilihan: ['Hanya menulis: "Jus Mangga Enak"', 'Memberikan jaminan bukti: "100% Mangga Asli, Tanpa Pemanis Buatan, Kaya Vitamin C untuk Kekebalan Tubuhmu!"', 'Menggunakan kata ancaman: "Beli atau kamu menyesal!"', 'Menulis nama pembuatnya besar-besar'], jawaban_benar: 'Memberikan jaminan bukti: "100% Mangga Asli, Tanpa Pemanis Buatan, Kaya Vitamin C untuk Kekebalan Tubuhmu!"', level: 3, explanation: 'Argumen kesehatan dan jaminan mutu (value proposition) sangat kuat menarik konsumen.' },
    { soal: 'Dalam kaidah kalimat majemuk bertingkat hubungan SYARAT, kalimat yang tepat adalah...', pilihan: ['Jika usaha ini untung besar, maka saya akan menyumbangkan sebagiannya untuk yatim piatu.', 'Usaha ini untung besar karena saya bekerja keras.', 'Saya bekerja keras atau saya tidak untung.', 'Saya bekerja keras, lalu saya menyumbang uang.'], jawaban_benar: 'Jika usaha ini untung besar, maka saya akan menyumbangkan sebagiannya untuk yatim piatu.', level: 3, explanation: 'Konjungsi syarat: Jika ... maka ... (apabila ...).' },
    { soal: 'Terdapat kiasan "Gulung tikar" dalam dunia usaha. Kalimat: "Karena sepi pembeli saat pandemi, restoran itu akhirnya gulung tikar." Makna gulung tikar adalah...', pilihan: ['Restorannya menggulung karpet kotor', 'Bangkrut atau tutup usaha', 'Berpindah tempat', 'Mendapat untung besar'], jawaban_benar: 'Bangkrut atau tutup usaha', level: 3, explanation: 'Idiom untuk bangkrut total.' }
  ]
};

let sql = `
-- Migration: 069_seed_k5_bind_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k5-bind-01 sampai 04 (Total 80 soal)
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

fs.writeFileSync('supabase/migrations/069_seed_k5_bind_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/069_seed_k5_bind_batch_1.sql (80 soal real k5-bind batch 1)');
