const fs = require('fs');

const materials = [
  { id: 'k6-bind-01', judul: 'Teks Laporan Hasil Pengamatan' },
  { id: 'k6-bind-02', judul: 'Teks Eksplanasi' },
  { id: 'k6-bind-03', judul: 'Teks Pidato' },
  { id: 'k6-bind-04', judul: 'Teks Formulir dan Daftar Riwayat Hidup' },
  { id: 'k6-bind-05', judul: 'Teks Cerita (Fiksi)' },
  { id: 'k6-bind-06', judul: 'Surat Undangan' },
  { id: 'k6-bind-07', judul: 'Unsur Intrinsik Cerita' },
  { id: 'k6-bind-08', judul: 'Kata Baku dan Tidak Baku' }
];

const soalData = {
  'k6-bind-01': [
    // 10 Mudah
    { soal: 'Teks yang berisi informasi berdasarkan pengamatan yang sudah dilakukan disebut...', pilihan: ['Teks narasi', 'Teks deskripsi', 'Teks laporan hasil pengamatan', 'Teks eksposisi'], jawaban_benar: 'Teks laporan hasil pengamatan', level: 1, explanation: 'Definisi teks laporan.' },
    { soal: 'Ciri utama teks laporan hasil pengamatan adalah...', pilihan: ['Berisi imajinasi', 'Berisi fakta (faktual)', 'Berisi pendapat pribadi', 'Berisi karangan'], jawaban_benar: 'Berisi fakta (faktual)', level: 1, explanation: 'Laporan harus berdasarkan fakta nyata yang diamati.' },
    { soal: 'Ide utama yang dibahas dalam suatu bacaan disebut...', pilihan: ['Gagasan pokok (ide pokok)', 'Gagasan pendukung', 'Kesimpulan', 'Amanat'], jawaban_benar: 'Gagasan pokok (ide pokok)', level: 1, explanation: 'Ide pokok = gagasan utama.' },
    { soal: 'Gagasan pokok biasanya terdapat di dalam kalimat...', pilihan: ['Penjelas', 'Utama', 'Tanya', 'Perintah'], jawaban_benar: 'Utama', level: 1, explanation: 'Kalimat utama mengandung ide pokok.' },
    { soal: 'Paragraf yang kalimat utamanya terletak di AWAL paragraf disebut paragraf...', pilihan: ['Induktif', 'Deduktif', 'Campuran', 'Naratif'], jawaban_benar: 'Deduktif', level: 1, explanation: 'Deduktif = depan (awal).' },
    { soal: 'Paragraf yang kalimat utamanya terletak di AKHIR paragraf disebut paragraf...', pilihan: ['Induktif', 'Deduktif', 'Campuran', 'Naratif'], jawaban_benar: 'Induktif', level: 1, explanation: 'Induktif = akhir.' },
    { soal: 'Bagian akhir dari sebuah teks laporan yang merangkum seluruh isi disebut...', pilihan: ['Pendahuluan', 'Isi', 'Kesimpulan', 'Judul'], jawaban_benar: 'Kesimpulan', level: 1, explanation: 'Kesimpulan adalah intisari dari uraian.' },
    { soal: 'Sebelum membuat teks laporan, kita harus melakukan...', pilihan: ['Tidur', 'Pengamatan (observasi)', 'Wawancara saja', 'Menggambar'], jawaban_benar: 'Pengamatan (observasi)', level: 1, explanation: 'Namanya juga laporan hasil pengamatan.' },
    { soal: 'Sesuatu yang benar-benar terjadi dan dapat dibuktikan kebenarannya disebut...', pilihan: ['Mitos', 'Opini', 'Fakta', 'Dongeng'], jawaban_benar: 'Fakta', level: 1, explanation: 'Fakta = nyata.' },
    { soal: 'Pendapat, pikiran, atau pendirian seseorang tentang sesuatu disebut...', pilihan: ['Opini', 'Fakta', 'Berita', 'Laporan'], jawaban_benar: 'Opini', level: 1, explanation: 'Opini bersifat subjektif.' },
    // 7 Sedang
    { soal: 'Langkah pertama dalam menyusun kesimpulan teks laporan adalah...', pilihan: ['Menentukan judul baru', 'Membaca teks secara keseluruhan', 'Mencari kata sulit', 'Menghitung jumlah paragraf'], jawaban_benar: 'Membaca teks secara keseluruhan', level: 2, explanation: 'Harus baca dulu baru bisa menyimpulkan.' },
    { soal: 'Kalimat yang berfungsi menjelaskan atau menguraikan kalimat utama disebut kalimat...', pilihan: ['Pokok', 'Utama', 'Penjelas', 'Kesimpulan'], jawaban_benar: 'Penjelas', level: 2, explanation: 'Kalimat penjelas mendukung kalimat utama.' },
    { soal: 'Perhatikan kalimat berikut: (1) Bunga Rafflesia arnoldii adalah bunga terbesar di dunia. (2) Bunga ini mengeluarkan bau busuk. (3) Bau busuk ini berguna untuk menarik lalat. Kalimat utamanya adalah nomor...', pilihan: ['1', '2', '3', 'Tidak ada'], jawaban_benar: '1', level: 2, explanation: 'Kalimat 1 adalah ide utamanya, 2 dan 3 menjelaskannya.' },
    { soal: 'Bacalah teks ini: Harimau Sumatra adalah hewan yang dilindungi. Populasi harimau ini semakin menurun setiap tahunnya. Penyebab utamanya adalah perburuan liar dan hilangnya habitat hutan. Ide pokok paragraf tersebut adalah...', pilihan: ['Penyebab menurunnya populasi', 'Harimau Sumatra hewan yang dilindungi', 'Perburuan liar harimau', 'Habitat hutan yang hilang'], jawaban_benar: 'Harimau Sumatra hewan yang dilindungi', level: 2, explanation: 'Ide utamanya ada di kalimat pertama.' },
    { soal: 'Salah satu bagian yang HARUS ada dalam teks laporan hasil pengamatan adalah...', pilihan: ['Dialog tokoh', 'Konflik cerita', 'Waktu dan tempat pengamatan', 'Pesan moral'], jawaban_benar: 'Waktu dan tempat pengamatan', level: 2, explanation: 'Laporan observasi harus jelas kapan dan di mana.' },
    { soal: 'Cara membedakan fakta dan opini adalah...', pilihan: ['Fakta bersifat objektif, opini bersifat subjektif', 'Fakta bersifat subjektif, opini objektif', 'Fakta selalu panjang, opini pendek', 'Keduanya sama saja'], jawaban_benar: 'Fakta bersifat objektif, opini bersifat subjektif', level: 2, explanation: 'Fakta bisa dibuktikan siapapun (objektif).' },
    { soal: 'Struktur teks laporan hasil observasi (pengamatan) secara umum adalah...', pilihan: ['Pernyataan umum, deskripsi bagian, kesimpulan', 'Orientasi, komplikasi, resolusi', 'Pembukaan, isi pidato, penutup', 'Tesis, argumentasi, penegasan'], jawaban_benar: 'Pernyataan umum, deskripsi bagian, kesimpulan', level: 2, explanation: 'Struktur baku teks laporan observasi.' },
    // 3 Sukar
    { soal: 'Bacalah: (1) Pohon kelapa banyak tumbuh di daerah pantai. (2) Batangnya menjulang tinggi tanpa cabang. (3) Hampir semua bagian pohon ini bermanfaat bagi manusia. (4) Oleh karena itu, pohon kelapa sering disebut pohon seribu umat. Kalimat yang menunjukkan opini adalah nomor...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '4', level: 3, explanation: 'Kata "sering disebut" atau "pohon seribu umat" adalah julukan / opini. 1,2,3 adalah fakta fisik.' },
    { soal: 'Ciri-ciri kesimpulan yang baik dari sebuah teks laporan adalah...', pilihan: ['Menyalin seluruh kalimat utama', 'Menggunakan bahasa yang sulit', 'Memuat pesan yang ingin disampaikan dengan bahasa sendiri berdasarkan ide pokok', 'Menambahkan informasi baru yang tidak ada di teks'], jawaban_benar: 'Memuat pesan yang ingin disampaikan dengan bahasa sendiri berdasarkan ide pokok', level: 3, explanation: 'Kesimpulan adalah intisari pakai bahasa sendiri, tidak boleh melenceng dari teks.' },
    { soal: 'Paragraf yang kalimat utamanya berada di awal dan dipertegas kembali di akhir paragraf disebut paragraf...', pilihan: ['Deduktif', 'Induktif', 'Campuran (Deduktif-Induktif)', 'Naratif'], jawaban_benar: 'Campuran (Deduktif-Induktif)', level: 3, explanation: 'Campuran = awal dan akhir.' }
  ],
  'k6-bind-02': [
    // 10 Mudah
    { soal: 'Teks yang menjelaskan proses terjadinya suatu fenomena alam atau fenomena sosial disebut...', pilihan: ['Teks narasi', 'Teks deskripsi', 'Teks eksplanasi', 'Teks pidato'], jawaban_benar: 'Teks eksplanasi', level: 1, explanation: 'Eksplanasi = menjelaskan (explain) proses sebab-akibat.' },
    { soal: 'Teks eksplanasi selalu berisi tentang...', pilihan: ['Cerita khayalan', 'Fakta ilmiah / sebab-akibat', 'Rayuan / iklan', 'Kritik tajam'], jawaban_benar: 'Fakta ilmiah / sebab-akibat', level: 1, explanation: 'Berisi fakta mengapa dan bagaimana sesuatu terjadi.' },
    { soal: 'Bagian awal dari teks eksplanasi yang berisi penjelasan umum tentang hal yang dibahas disebut...', pilihan: ['Deretan penjelas', 'Pernyataan umum', 'Interpretasi/Kesimpulan', 'Koda'], jawaban_benar: 'Pernyataan umum', level: 1, explanation: 'Struktur pertama teks eksplanasi.' },
    { soal: 'Bagian isi teks eksplanasi yang menjelaskan sebab-akibat disebut...', pilihan: ['Deretan penjelas', 'Pernyataan umum', 'Interpretasi', 'Penutup'], jawaban_benar: 'Deretan penjelas', level: 1, explanation: 'Berisi rincian proses terjadinya.' },
    { soal: 'Bagian akhir teks eksplanasi yang berisi tanggapan atau kesimpulan penulis disebut...', pilihan: ['Deretan penjelas', 'Pernyataan umum', 'Interpretasi (Penutup)', 'Koda'], jawaban_benar: 'Interpretasi (Penutup)', level: 1, explanation: 'Interpretasi = kesimpulan singkat penulis.' },
    { soal: 'Teks eksplanasi bertujuan untuk...', pilihan: ['Menghibur pembaca', 'Menjelaskan proses terjadinya sesuatu', 'Mengajak pembaca membeli barang', 'Menggambarkan bentuk benda'], jawaban_benar: 'Menjelaskan proses terjadinya sesuatu', level: 1, explanation: 'Tujuan utama teks eksplanasi.' },
    { soal: 'Contoh judul yang tepat untuk teks eksplanasi adalah...', pilihan: ['Kelinci Kesayanganku', 'Proses Terjadinya Hujan', 'Ayo Belajar yang Rajin', 'Bawang Merah Bawang Putih'], jawaban_benar: 'Proses Terjadinya Hujan', level: 1, explanation: 'Menjelaskan fenomena alam.' },
    { soal: 'Kata tanya yang paling sering menjadi dasar sebuah teks eksplanasi adalah...', pilihan: ['Siapa dan Di mana', 'Kapan dan Berapa', 'Mengapa dan Bagaimana', 'Apa dan Siapa'], jawaban_benar: 'Mengapa dan Bagaimana', level: 1, explanation: 'Mengapa (sebab) dan Bagaimana (proses).' },
    { soal: 'Ciri kebahasaan teks eksplanasi sering menggunakan kata penghubung (konjungsi) yang menunjukkan...', pilihan: ['Waktu dan syarat', 'Sebab-akibat (kausalitas)', 'Pilihan', 'Pertentangan'], jawaban_benar: 'Sebab-akibat (kausalitas)', level: 1, explanation: 'Contoh: sehingga, karena, oleh sebab itu.' },
    { soal: 'Informasi dalam teks eksplanasi bersifat...', pilihan: ['Subjektif', 'Objektif (Faktual)', 'Fiksi', 'Mitos'], jawaban_benar: 'Objektif (Faktual)', level: 1, explanation: 'Berdasarkan ilmu pengetahuan.' },
    // 7 Sedang
    { soal: 'Manakah dari kata hubung berikut yang sering muncul di deretan penjelas teks eksplanasi?', pilihan: ['Atau, dan', 'Tetapi, namun', 'Oleh karena itu, sehingga', 'Wah, aduh'], jawaban_benar: 'Oleh karena itu, sehingga', level: 2, explanation: 'Konjungsi kausalitas (sebab-akibat).' },
    { soal: 'Perhatikan teks: "Gempa bumi terjadi karena pergeseran lempeng tektonik bumi. Gesekan antar lempeng ini melepaskan energi sangat besar." Teks tersebut termasuk bagian...', pilihan: ['Pernyataan umum', 'Deretan penjelas', 'Interpretasi', 'Pembukaan'], jawaban_benar: 'Deretan penjelas', level: 2, explanation: 'Sedang menjelaskan proses terjadinya.' },
    { soal: 'Perhatikan teks: "Global warming adalah peningkatan suhu rata-rata bumi." Teks tersebut termasuk bagian...', pilihan: ['Pernyataan umum', 'Deretan penjelas', 'Interpretasi', 'Saran'], jawaban_benar: 'Pernyataan umum', level: 2, explanation: 'Berisi definisi/pengenalan awal.' },
    { soal: 'Perhatikan teks: "Kita sebagai manusia harus mulai menghemat energi agar pemanasan global tidak semakin parah." Teks tersebut termasuk bagian...', pilihan: ['Pernyataan umum', 'Deretan penjelas', 'Interpretasi / Simpulan', 'Argumentasi'], jawaban_benar: 'Interpretasi / Simpulan', level: 2, explanation: 'Pendapat/pesan akhir dari penulis.' },
    { soal: 'Hal yang tidak boleh dimasukkan dalam menyusun teks eksplanasi adalah...', pilihan: ['Fakta ilmiah', 'Data statistik', 'Pendapat yang tidak berdasar / khayalan', 'Langkah proses'], jawaban_benar: 'Pendapat yang tidak berdasar / khayalan', level: 2, explanation: 'Teks eksplanasi harus ilmiah dan faktual.' },
    { soal: 'Topik berikut yang TIDAK cocok dibuat menjadi teks eksplanasi adalah...', pilihan: ['Proses terjadinya tsunami', 'Proses terbentuknya pelangi', 'Petualangan si Kancil di hutan', 'Proses penyaluran energi listrik'], jawaban_benar: 'Petualangan si Kancil di hutan', level: 2, explanation: 'Itu adalah dongeng (fiksi), bukan fenomena ilmiah.' },
    { soal: 'Teks eksplanasi ilmiah biasanya terdapat pada buku...', pilihan: ['Novel', 'Kumpulan dongeng', 'Buku pelajaran sains (IPA)', 'Komik'], jawaban_benar: 'Buku pelajaran sains (IPA)', level: 2, explanation: 'Sains banyak berisi teks eksplanasi.' },
    // 3 Sukar
    { soal: 'Urutan yang paling tepat dalam menulis teks eksplanasi setelah menentukan topik adalah...', pilihan: ['Menulis interpretasi - menyusun deretan penjelas - pernyataan umum', 'Mengumpulkan referensi/fakta - menyusun kerangka - mengembangkan kerangka', 'Menulis bebas lalu diedit', 'Menentukan judul lalu menulis interpretasi'], jawaban_benar: 'Mengumpulkan referensi/fakta - menyusun kerangka - mengembangkan kerangka', level: 3, explanation: 'Langkah sistematis menulis teks ilmiah.' },
    { soal: 'Apa perbedaan utama antara Teks Laporan Hasil Observasi dengan Teks Eksplanasi?', pilihan: ['Laporan berisi cerita, eksplanasi berisi laporan', 'Laporan fokus pada "apa dan seperti apa" objek diamati, eksplanasi fokus pada "mengapa dan bagaimana" proses terjadinya', 'Laporan adalah opini, eksplanasi adalah fakta', 'Tidak ada bedanya'], jawaban_benar: 'Laporan fokus pada "apa dan seperti apa" objek diamati, eksplanasi fokus pada "mengapa dan bagaimana" proses terjadinya', level: 3, explanation: 'Laporan itu deskripsi benda/keadaan, eksplanasi itu proses.' },
    { soal: 'Teks eksplanasi sering menggunakan istilah-istilah teknis/ilmiah. Istilah teknis yang tepat untuk teks eksplanasi tentang gempa bumi adalah...', pilihan: ['Abrasi, kondensasi', 'Fotosintesis, klorofil', 'Seismograf, episentrum, tektonik', 'Akor, konduktor'], jawaban_benar: 'Seismograf, episentrum, tektonik', level: 3, explanation: 'Kosakata khusus bidang geologi/gempa.' }
  ],
  'k6-bind-03': [
    // 10 Mudah
    { soal: 'Kegiatan berbicara di depan umum untuk menyampaikan pendapat atau informasi disebut...', pilihan: ['Bercerita', 'Berpidato', 'Menyanyi', 'Berdebat'], jawaban_benar: 'Berpidato', level: 1, explanation: 'Definisi pidato (orasi).' },
    { soal: 'Orang yang berpidato disebut...', pilihan: ['Orator', 'Moderator', 'Narator', 'Kreator'], jawaban_benar: 'Orator', level: 1, explanation: 'Orator = ahli pidato.' },
    { soal: 'Pendengar pidato disebut juga dengan istilah...', pilihan: ['Orator', 'Pemirsa', 'Audiensi', 'Sutradara'], jawaban_benar: 'Audiensi', level: 1, explanation: 'Audiensi / audiens = pendengar/peserta.' },
    { soal: 'Bagian pidato yang berisi ucapan "Assalamualaikum wr. wb." atau "Selamat pagi" disebut...', pilihan: ['Isi', 'Penutup', 'Salam pembuka', 'Ucapan syukur'], jawaban_benar: 'Salam pembuka', level: 1, explanation: 'Berada paling awal.' },
    { soal: 'Bagian pidato yang berisi "Pertama-tama, marilah kita panjatkan puji syukur ke hadirat Tuhan..." disebut...', pilihan: ['Salam pembuka', 'Ucapan puji syukur', 'Isi pidato', 'Penutup pidato'], jawaban_benar: 'Ucapan puji syukur', level: 1, explanation: 'Ucapan syukur kepada Tuhan.' },
    { soal: 'Inti atau hal paling penting yang ingin disampaikan dalam pidato terdapat pada bagian...', pilihan: ['Pembukaan', 'Isi pidato', 'Penutup', 'Salam penutup'], jawaban_benar: 'Isi pidato', level: 1, explanation: 'Isi adalah materi pokok pidato.' },
    { soal: 'Bagian yang berisi kesimpulan, harapan, dan permohonan maaf jika ada salah kata disebut...', pilihan: ['Pembukaan', 'Isi', 'Penutup pidato', 'Salam pembuka'], jawaban_benar: 'Penutup pidato', level: 1, explanation: 'Bagian sebelum salam penutup.' },
    { soal: '"Demikian yang dapat saya sampaikan, mohon maaf bila ada tutur kata yang kurang berkenan." Kalimat tersebut ada di bagian...', pilihan: ['Pembuka', 'Isi', 'Penutup', 'Salam pembuka'], jawaban_benar: 'Penutup', level: 1, explanation: 'Permohonan maaf ada di penutup.' },
    { soal: 'Pidato yang bertujuan untuk membujuk atau mengajak pendengar melakukan sesuatu disebut pidato...', pilihan: ['Informatif', 'Rekreatif', 'Persuasif', 'Argumentatif'], jawaban_benar: 'Persuasif', level: 1, explanation: 'Persuasif = membujuk / mengajak.' },
    { soal: 'Contoh kalimat ajakan (persuasif) dalam pidato adalah...', pilihan: ['Kemarin saya pergi ke pasar', 'Marilah kita menjaga kebersihan lingkungan!', 'Berapa harga buku itu?', 'Saya suka warna biru'], jawaban_benar: 'Marilah kita menjaga kebersihan lingkungan!', level: 1, explanation: 'Kata "Marilah", "Ayo" adalah ciri kalimat ajakan.' },
    // 7 Sedang
    { soal: 'Struktur teks pidato yang benar secara urut adalah...', pilihan: ['Isi - Penutup - Pembukaan', 'Pembukaan - Penutup - Isi', 'Pembukaan - Isi - Penutup', 'Penutup - Pembukaan - Isi'], jawaban_benar: 'Pembukaan - Isi - Penutup', level: 2, explanation: 'Urutan logis naskah pidato.' },
    { soal: '"Yang terhormat Kepala Sekolah, Yang saya hormati Bapak/Ibu Guru..." Kalimat ini disebut sebagai...', pilihan: ['Ucapan syukur', 'Sapaan penghormatan', 'Salam penutup', 'Isi pidato'], jawaban_benar: 'Sapaan penghormatan', level: 2, explanation: 'Menyapa tamu/pejabat yang hadir (dari jabatan tertinggi).' },
    { soal: 'Metode berpidato dengan cara membaca naskah/teks yang sudah disiapkan sebelumnya disebut metode...', pilihan: ['Ekstemporan', 'Impromptu', 'Naskah (Manuskrip)', 'Menghafal (Memoriter)'], jawaban_benar: 'Naskah (Manuskrip)', level: 2, explanation: 'Membaca naskah = manuskrip.' },
    { soal: 'Metode berpidato secara mendadak tanpa persiapan sama sekali disebut metode...', pilihan: ['Ekstemporan', 'Impromptu', 'Naskah', 'Menghafal'], jawaban_benar: 'Impromptu', level: 2, explanation: 'Impromptu = spontan/mendadak.' },
    { soal: 'Hal yang harus diperhatikan agar pidato terdengar menarik dan tidak membosankan adalah...', pilihan: ['Membaca teks sambil menunduk terus', 'Berbicara dengan suara sangat pelan', 'Memperhatikan intonasi, volume suara, dan kontak mata dengan audiens', 'Berbicara sangat cepat agar cepat selesai'], jawaban_benar: 'Memperhatikan intonasi, volume suara, dan kontak mata dengan audiens', level: 2, explanation: 'Kunci orasi yang baik.' },
    { soal: 'Tema pidato: "Peringatan Hari Kemerdekaan RI". Isi pidato yang paling cocok adalah...', pilihan: ['Cara menanam bunga', 'Menghargai jasa pahlawan dan mengisi kemerdekaan dengan belajar rajin', 'Dampak pemanasan global', 'Tips bermain sepak bola'], jawaban_benar: 'Menghargai jasa pahlawan dan mengisi kemerdekaan dengan belajar rajin', level: 2, explanation: 'Isi harus sesuai dengan tema acara.' },
    { soal: 'Saat menyusun teks pidato, kita sebaiknya menggunakan bahasa yang...', pilihan: ['Sopan, santun, dan mudah dipahami', 'Banyak bahasa gaul', 'Berisi sindiran kasar', 'Sangat rumit agar terlihat pintar'], jawaban_benar: 'Sopan, santun, dan mudah dipahami', level: 2, explanation: 'Agar pesan tersampaikan dengan baik kepada audiens.' },
    // 3 Sukar
    { soal: 'Metode pidato di mana orator hanya membawa catatan kecil berisi garis besar (kerangka) pidato, lalu mengembangkannya sendiri dengan kata-katanya disebut metode...', pilihan: ['Ekstemporan', 'Impromptu', 'Naskah', 'Menghafal'], jawaban_benar: 'Ekstemporan', level: 3, explanation: 'Ekstemporan adalah metode paling ideal, membawa catatan poin-poin penting saja.' },
    { soal: 'Perhatikan kalimat: "Sebagai ketua kelas yang baru, saya mengucapkan terima kasih atas kepercayaan teman-teman." Kalimat tersebut sangat tepat diucapkan pada acara...', pilihan: ['Perpisahan kelas 6', 'Pelantikan pengurus kelas / ketua kelas', 'Peringatan Hari Guru', 'Ulang tahun sekolah'], jawaban_benar: 'Pelantikan pengurus kelas / ketua kelas', level: 3, explanation: 'Konteks kalimat menunjukkan ia baru terpilih jadi ketua.' },
    { soal: 'Dalam pidato perpisahan sekolah, perwakilan siswa kelas 6 sebaiknya menyampaikan...', pilihan: ['Permintaan uang gedung', 'Ucapan terima kasih pada guru, permohonan maaf, dan pesan untuk adik kelas', 'Ajakan membolos sekolah', 'Kritik tajam kepada kepala sekolah'], jawaban_benar: 'Ucapan terima kasih pada guru, permohonan maaf, dan pesan untuk adik kelas', level: 3, explanation: 'Isi standar pidato perpisahan kelulusan.' }
  ],
  'k6-bind-04': [
    // 10 Mudah
    { soal: 'Lembar yang berisi data diri seseorang untuk tujuan tertentu (seperti mendaftar sekolah, membuka tabungan) disebut...', pilihan: ['Brosur', 'Poster', 'Formulir', 'Kuitansi'], jawaban_benar: 'Formulir', level: 1, explanation: 'Formulir adalah lembaran isian data.' },
    { soal: 'Daftar riwayat hidup (Curriculum Vitae) biasanya digunakan untuk...', pilihan: ['Membeli barang', 'Melamar pekerjaan atau pendaftaran anggota', 'Membayar pajak', 'Menulis surat ke teman'], jawaban_benar: 'Melamar pekerjaan atau pendaftaran anggota', level: 1, explanation: 'Riwayat hidup = data diri lengkap untuk melamar.' },
    { soal: 'Data berikut yang BUKAN termasuk data diri pokok dalam formulir adalah...', pilihan: ['Nama lengkap', 'Tempat dan tanggal lahir', 'Alamat rumah', 'Warna kucing peliharaan'], jawaban_benar: 'Warna kucing peliharaan', level: 1, explanation: 'Tidak relevan dengan data identitas diri pokok.' },
    { soal: 'Pengisian formulir pendaftaran ujian / lembar jawaban komputer (LJK) biasanya harus menggunakan...', pilihan: ['Pensil 2B', 'Spidol', 'Crayon', 'Kapur'], jawaban_benar: 'Pensil 2B', level: 1, explanation: 'Agar bisa dibaca oleh mesin scanner (OMR).' },
    { soal: 'Dalam formulir, bagian "TTL" singkatan dari...', pilihan: ['Tinggi, Tegap, Lincah', 'Tempat, Tanggal Lahir', 'Tanda Terima Laporan', 'Tahun, Tanggal, Lahir'], jawaban_benar: 'Tempat, Tanggal Lahir', level: 1, explanation: 'Singkatan baku di formulir.' },
    { soal: 'Untuk menulis nama lengkap di formulir resmi, sebaiknya menggunakan huruf...', pilihan: ['Huruf tegak bersambung (latin)', 'Huruf kecil semua', 'Huruf cetak / kapital agar jelas', 'Huruf gaul'], jawaban_benar: 'Huruf cetak / kapital agar jelas', level: 1, explanation: 'Agar mudah dibaca dan tidak salah eja.' },
    { soal: 'Di bagian paling bawah formulir atau daftar riwayat hidup, biasanya terdapat tempat untuk...', pilihan: ['Menulis pantun', 'Tanda tangan dan nama terang', 'Menggambar', 'Menempel prangko'], jawaban_benar: 'Tanda tangan dan nama terang', level: 1, explanation: 'Sebagai bukti persetujuan / keabsahan data.' },
    { soal: 'Pada kolom "Agama", jika kamu beragama Islam, maka ditulis...', pilihan: ['Kristen', 'Buddha', 'Islam', 'Hindu'], jawaban_benar: 'Islam', level: 1, explanation: 'Sesuai data nyata.' },
    { soal: 'Kode pos pada alamat rumah berfungsi untuk...', pilihan: ['Mencari alamat email', 'Menunjukkan jumlah anggota keluarga', 'Mempermudah penyortiran dan pengiriman surat/barang', 'Nomor telepon rumah'], jawaban_benar: 'Mempermudah penyortiran dan pengiriman surat/barang', level: 1, explanation: 'Kode pos = kode wilayah PT Pos Indonesia.' },
    { soal: 'Informasi sekolah yang pernah ditempuh (SD, SMP, dst) dicantumkan pada daftar riwayat hidup di bagian...', pilihan: ['Data Pribadi', 'Riwayat Pendidikan', 'Pengalaman Kerja', 'Hobi'], jawaban_benar: 'Riwayat Pendidikan', level: 1, explanation: 'Bagian sekolah = Riwayat pendidikan.' },
    // 7 Sedang
    { soal: 'Tujuan utama pengisian formulir dengan jujur dan benar adalah...', pilihan: ['Agar formulir terlihat penuh', 'Agar data yang tercatat valid dan dapat dipertanggungjawabkan', 'Agar dipuji petugas', 'Agar mendapatkan hadiah'], jawaban_benar: 'Agar data yang tercatat valid dan dapat dipertanggungjawabkan', level: 2, explanation: 'Formulir adalah dokumen resmi.' },
    { soal: 'Jika kamu mengisi formulir pengiriman barang lewat kantor pos atau kurir, hal yang paling penting dan tidak boleh salah adalah...', pilihan: ['Nama pengirim saja', 'Nama dan alamat lengkap PENGIRIM dan PENERIMA', 'Warna bungkus paket', 'Berat petugas kurir'], jawaban_benar: 'Nama dan alamat lengkap PENGIRIM dan PENERIMA', level: 2, explanation: 'Agar paket sampai ke tujuan dan bisa diretur jika gagal.' },
    { soal: 'Teks daftar riwayat hidup yang ditulis dalam bentuk paragraf cerita (bukan poin-poin kolom) disebut daftar riwayat hidup bentuk...', pilihan: ['Tabel', 'Bagan', 'Naratif / Paragraf', 'Matriks'], jawaban_benar: 'Naratif / Paragraf', level: 2, explanation: 'Naratif = diceritakan dalam bentuk paragraf.' },
    { soal: 'Slip penyetoran / penarikan uang di Bank termasuk ke dalam jenis...', pilihan: ['Brosur', 'Formulir', 'Surat pribadi', 'Daftar riwayat hidup'], jawaban_benar: 'Formulir', level: 2, explanation: 'Memiliki isian kolom yang harus dilengkapi nasabah.' },
    { soal: 'Saat mengisi Lembar Jawaban Komputer (LJK), kesalahan pengisian dapat diperbaiki dengan cara...', pilihan: ['Mencoretnya dengan pulpen', 'Menghapusnya dengan karet penghapus pensil sampai benar-benar bersih', 'Melubangi kertasnya', 'Membuat kertas baru sendiri'], jawaban_benar: 'Menghapusnya dengan karet penghapus pensil sampai benar-benar bersih', level: 2, explanation: 'Kotoran pensil bisa dibaca salah oleh mesin.' },
    { soal: 'Tanda bukti bahwa kita sudah membayar atau menyerahkan sejumlah uang dalam bentuk lembaran kertas kecil disebut...', pilihan: ['Formulir', 'Wesel', 'Kuitansi', 'Sertifikat'], jawaban_benar: 'Kuitansi', level: 2, explanation: 'Kuitansi adalah tanda bukti pembayaran.' },
    { soal: 'Wesel pos digunakan untuk keperluan...', pilihan: ['Mengirim barang', 'Mengirim uang tunai lewat pos', 'Mendaftar sekolah', 'Melamar kerja'], jawaban_benar: 'Mengirim uang tunai lewat pos', level: 2, explanation: 'Wesel = layanan kirim uang PT Pos.' },
    // 3 Sukar
    { soal: 'Daftar Riwayat Hidup sering disebut juga CV. CV merupakan singkatan dari bahasa Inggris, yaitu...', pilihan: ['Curriculum Vitae', 'Current Visi', 'Career Visual', 'Company Value'], jawaban_benar: 'Curriculum Vitae', level: 3, explanation: 'Curriculum Vitae (CV) = jalan hidup / riwayat hidup.' },
    { soal: 'Pada formulir pendaftaran Lomba Cerdas Cermat, tertulis isian: "Prestasi yang pernah diraih: ...". Jika kamu belum pernah juara, apa yang sebaiknya ditulis?', pilihan: ['Dibiarkan kosong (atau diisi strip "-")', 'Mengarang juara palsu', 'Menulis marah-marah', 'Mencoret formulirnya'], jawaban_benar: 'Dibiarkan kosong (atau diisi strip "-")', level: 3, explanation: 'Harus jujur, isi strip (-) menandakan kolom tidak terlewat tapi memang kosong.' },
    { soal: 'Jika kamu mengisi blanko (slip) penyetoran uang di bank sebesar Rp1.250.000,00, maka pada kolom "Terbilang" harus ditulis dengan huruf, yaitu...', pilihan: ['Satu dua lima nol', 'Satu juta dua ratus lima puluh', 'Satu juta dua ratus lima puluh ribu rupiah', 'Satu dua ratus lima puluh ribu'], jawaban_benar: 'Satu juta dua ratus lima puluh ribu rupiah', level: 3, explanation: 'Terbilang harus menuliskan nominal uang secara lengkap dengan ejaan huruf yang benar.' }
  ]
};

let sql = `
-- Migration: 072_seed_k6_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bind-01 sampai 04 (Batch 1)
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

fs.writeFileSync('supabase/migrations/072_seed_k6_bind_all.sql', sql);
console.log('Seed file generated: supabase/migrations/072_seed_k6_bind_all.sql (Batch 1 k6-bind)');
