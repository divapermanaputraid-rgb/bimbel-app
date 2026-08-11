
-- Migration: 072_seed_k6_bind_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bind-01 sampai 04 (Batch 1)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-bind-01-01', 'k6-bind-01', 'choose_correct', 'Teks yang berisi informasi berdasarkan pengamatan yang sudah dilakukan disebut...', '["Teks narasi","Teks deskripsi","Teks laporan hasil pengamatan","Teks eksposisi"]'::jsonb, '"Teks laporan hasil pengamatan"'::jsonb, 1, 10, 'Definisi teks laporan.'
  ),
(
    'k6-bind-01-02', 'k6-bind-01', 'choose_correct', 'Ciri utama teks laporan hasil pengamatan adalah...', '["Berisi imajinasi","Berisi fakta (faktual)","Berisi pendapat pribadi","Berisi karangan"]'::jsonb, '"Berisi fakta (faktual)"'::jsonb, 1, 10, 'Laporan harus berdasarkan fakta nyata yang diamati.'
  ),
(
    'k6-bind-01-03', 'k6-bind-01', 'choose_correct', 'Ide utama yang dibahas dalam suatu bacaan disebut...', '["Gagasan pokok (ide pokok)","Gagasan pendukung","Kesimpulan","Amanat"]'::jsonb, '"Gagasan pokok (ide pokok)"'::jsonb, 1, 10, 'Ide pokok = gagasan utama.'
  ),
(
    'k6-bind-01-04', 'k6-bind-01', 'choose_correct', 'Gagasan pokok biasanya terdapat di dalam kalimat...', '["Penjelas","Utama","Tanya","Perintah"]'::jsonb, '"Utama"'::jsonb, 1, 10, 'Kalimat utama mengandung ide pokok.'
  ),
(
    'k6-bind-01-05', 'k6-bind-01', 'choose_correct', 'Paragraf yang kalimat utamanya terletak di AWAL paragraf disebut paragraf...', '["Induktif","Deduktif","Campuran","Naratif"]'::jsonb, '"Deduktif"'::jsonb, 1, 10, 'Deduktif = depan (awal).'
  ),
(
    'k6-bind-01-06', 'k6-bind-01', 'choose_correct', 'Paragraf yang kalimat utamanya terletak di AKHIR paragraf disebut paragraf...', '["Induktif","Deduktif","Campuran","Naratif"]'::jsonb, '"Induktif"'::jsonb, 1, 10, 'Induktif = akhir.'
  ),
(
    'k6-bind-01-07', 'k6-bind-01', 'choose_correct', 'Bagian akhir dari sebuah teks laporan yang merangkum seluruh isi disebut...', '["Pendahuluan","Isi","Kesimpulan","Judul"]'::jsonb, '"Kesimpulan"'::jsonb, 1, 10, 'Kesimpulan adalah intisari dari uraian.'
  ),
(
    'k6-bind-01-08', 'k6-bind-01', 'choose_correct', 'Sebelum membuat teks laporan, kita harus melakukan...', '["Tidur","Pengamatan (observasi)","Wawancara saja","Menggambar"]'::jsonb, '"Pengamatan (observasi)"'::jsonb, 1, 10, 'Namanya juga laporan hasil pengamatan.'
  ),
(
    'k6-bind-01-09', 'k6-bind-01', 'choose_correct', 'Sesuatu yang benar-benar terjadi dan dapat dibuktikan kebenarannya disebut...', '["Mitos","Opini","Fakta","Dongeng"]'::jsonb, '"Fakta"'::jsonb, 1, 10, 'Fakta = nyata.'
  ),
(
    'k6-bind-01-10', 'k6-bind-01', 'choose_correct', 'Pendapat, pikiran, atau pendirian seseorang tentang sesuatu disebut...', '["Opini","Fakta","Berita","Laporan"]'::jsonb, '"Opini"'::jsonb, 1, 10, 'Opini bersifat subjektif.'
  ),
(
    'k6-bind-01-11', 'k6-bind-01', 'choose_correct', 'Langkah pertama dalam menyusun kesimpulan teks laporan adalah...', '["Menentukan judul baru","Membaca teks secara keseluruhan","Mencari kata sulit","Menghitung jumlah paragraf"]'::jsonb, '"Membaca teks secara keseluruhan"'::jsonb, 2, 10, 'Harus baca dulu baru bisa menyimpulkan.'
  ),
(
    'k6-bind-01-12', 'k6-bind-01', 'choose_correct', 'Kalimat yang berfungsi menjelaskan atau menguraikan kalimat utama disebut kalimat...', '["Pokok","Utama","Penjelas","Kesimpulan"]'::jsonb, '"Penjelas"'::jsonb, 2, 10, 'Kalimat penjelas mendukung kalimat utama.'
  ),
(
    'k6-bind-01-13', 'k6-bind-01', 'choose_correct', 'Perhatikan kalimat berikut: (1) Bunga Rafflesia arnoldii adalah bunga terbesar di dunia. (2) Bunga ini mengeluarkan bau busuk. (3) Bau busuk ini berguna untuk menarik lalat. Kalimat utamanya adalah nomor...', '["1","2","3","Tidak ada"]'::jsonb, '"1"'::jsonb, 2, 10, 'Kalimat 1 adalah ide utamanya, 2 dan 3 menjelaskannya.'
  ),
(
    'k6-bind-01-14', 'k6-bind-01', 'choose_correct', 'Bacalah teks ini: Harimau Sumatra adalah hewan yang dilindungi. Populasi harimau ini semakin menurun setiap tahunnya. Penyebab utamanya adalah perburuan liar dan hilangnya habitat hutan. Ide pokok paragraf tersebut adalah...', '["Penyebab menurunnya populasi","Harimau Sumatra hewan yang dilindungi","Perburuan liar harimau","Habitat hutan yang hilang"]'::jsonb, '"Harimau Sumatra hewan yang dilindungi"'::jsonb, 2, 10, 'Ide utamanya ada di kalimat pertama.'
  ),
(
    'k6-bind-01-15', 'k6-bind-01', 'choose_correct', 'Salah satu bagian yang HARUS ada dalam teks laporan hasil pengamatan adalah...', '["Dialog tokoh","Konflik cerita","Waktu dan tempat pengamatan","Pesan moral"]'::jsonb, '"Waktu dan tempat pengamatan"'::jsonb, 2, 10, 'Laporan observasi harus jelas kapan dan di mana.'
  ),
(
    'k6-bind-01-16', 'k6-bind-01', 'choose_correct', 'Cara membedakan fakta dan opini adalah...', '["Fakta bersifat objektif, opini bersifat subjektif","Fakta bersifat subjektif, opini objektif","Fakta selalu panjang, opini pendek","Keduanya sama saja"]'::jsonb, '"Fakta bersifat objektif, opini bersifat subjektif"'::jsonb, 2, 10, 'Fakta bisa dibuktikan siapapun (objektif).'
  ),
(
    'k6-bind-01-17', 'k6-bind-01', 'choose_correct', 'Struktur teks laporan hasil observasi (pengamatan) secara umum adalah...', '["Pernyataan umum, deskripsi bagian, kesimpulan","Orientasi, komplikasi, resolusi","Pembukaan, isi pidato, penutup","Tesis, argumentasi, penegasan"]'::jsonb, '"Pernyataan umum, deskripsi bagian, kesimpulan"'::jsonb, 2, 10, 'Struktur baku teks laporan observasi.'
  ),
(
    'k6-bind-01-18', 'k6-bind-01', 'choose_correct', 'Bacalah: (1) Pohon kelapa banyak tumbuh di daerah pantai. (2) Batangnya menjulang tinggi tanpa cabang. (3) Hampir semua bagian pohon ini bermanfaat bagi manusia. (4) Oleh karena itu, pohon kelapa sering disebut pohon seribu umat. Kalimat yang menunjukkan opini adalah nomor...', '["1","2","3","4"]'::jsonb, '"4"'::jsonb, 3, 10, 'Kata "sering disebut" atau "pohon seribu umat" adalah julukan / opini. 1,2,3 adalah fakta fisik.'
  ),
(
    'k6-bind-01-19', 'k6-bind-01', 'choose_correct', 'Ciri-ciri kesimpulan yang baik dari sebuah teks laporan adalah...', '["Menyalin seluruh kalimat utama","Menggunakan bahasa yang sulit","Memuat pesan yang ingin disampaikan dengan bahasa sendiri berdasarkan ide pokok","Menambahkan informasi baru yang tidak ada di teks"]'::jsonb, '"Memuat pesan yang ingin disampaikan dengan bahasa sendiri berdasarkan ide pokok"'::jsonb, 3, 10, 'Kesimpulan adalah intisari pakai bahasa sendiri, tidak boleh melenceng dari teks.'
  ),
(
    'k6-bind-01-20', 'k6-bind-01', 'choose_correct', 'Paragraf yang kalimat utamanya berada di awal dan dipertegas kembali di akhir paragraf disebut paragraf...', '["Deduktif","Induktif","Campuran (Deduktif-Induktif)","Naratif"]'::jsonb, '"Campuran (Deduktif-Induktif)"'::jsonb, 3, 10, 'Campuran = awal dan akhir.'
  ),
(
    'k6-bind-02-01', 'k6-bind-02', 'choose_correct', 'Teks yang menjelaskan proses terjadinya suatu fenomena alam atau fenomena sosial disebut...', '["Teks narasi","Teks deskripsi","Teks eksplanasi","Teks pidato"]'::jsonb, '"Teks eksplanasi"'::jsonb, 1, 10, 'Eksplanasi = menjelaskan (explain) proses sebab-akibat.'
  ),
(
    'k6-bind-02-02', 'k6-bind-02', 'choose_correct', 'Teks eksplanasi selalu berisi tentang...', '["Cerita khayalan","Fakta ilmiah / sebab-akibat","Rayuan / iklan","Kritik tajam"]'::jsonb, '"Fakta ilmiah / sebab-akibat"'::jsonb, 1, 10, 'Berisi fakta mengapa dan bagaimana sesuatu terjadi.'
  ),
(
    'k6-bind-02-03', 'k6-bind-02', 'choose_correct', 'Bagian awal dari teks eksplanasi yang berisi penjelasan umum tentang hal yang dibahas disebut...', '["Deretan penjelas","Pernyataan umum","Interpretasi/Kesimpulan","Koda"]'::jsonb, '"Pernyataan umum"'::jsonb, 1, 10, 'Struktur pertama teks eksplanasi.'
  ),
(
    'k6-bind-02-04', 'k6-bind-02', 'choose_correct', 'Bagian isi teks eksplanasi yang menjelaskan sebab-akibat disebut...', '["Deretan penjelas","Pernyataan umum","Interpretasi","Penutup"]'::jsonb, '"Deretan penjelas"'::jsonb, 1, 10, 'Berisi rincian proses terjadinya.'
  ),
(
    'k6-bind-02-05', 'k6-bind-02', 'choose_correct', 'Bagian akhir teks eksplanasi yang berisi tanggapan atau kesimpulan penulis disebut...', '["Deretan penjelas","Pernyataan umum","Interpretasi (Penutup)","Koda"]'::jsonb, '"Interpretasi (Penutup)"'::jsonb, 1, 10, 'Interpretasi = kesimpulan singkat penulis.'
  ),
(
    'k6-bind-02-06', 'k6-bind-02', 'choose_correct', 'Teks eksplanasi bertujuan untuk...', '["Menghibur pembaca","Menjelaskan proses terjadinya sesuatu","Mengajak pembaca membeli barang","Menggambarkan bentuk benda"]'::jsonb, '"Menjelaskan proses terjadinya sesuatu"'::jsonb, 1, 10, 'Tujuan utama teks eksplanasi.'
  ),
(
    'k6-bind-02-07', 'k6-bind-02', 'choose_correct', 'Contoh judul yang tepat untuk teks eksplanasi adalah...', '["Kelinci Kesayanganku","Proses Terjadinya Hujan","Ayo Belajar yang Rajin","Bawang Merah Bawang Putih"]'::jsonb, '"Proses Terjadinya Hujan"'::jsonb, 1, 10, 'Menjelaskan fenomena alam.'
  ),
(
    'k6-bind-02-08', 'k6-bind-02', 'choose_correct', 'Kata tanya yang paling sering menjadi dasar sebuah teks eksplanasi adalah...', '["Siapa dan Di mana","Kapan dan Berapa","Mengapa dan Bagaimana","Apa dan Siapa"]'::jsonb, '"Mengapa dan Bagaimana"'::jsonb, 1, 10, 'Mengapa (sebab) dan Bagaimana (proses).'
  ),
(
    'k6-bind-02-09', 'k6-bind-02', 'choose_correct', 'Ciri kebahasaan teks eksplanasi sering menggunakan kata penghubung (konjungsi) yang menunjukkan...', '["Waktu dan syarat","Sebab-akibat (kausalitas)","Pilihan","Pertentangan"]'::jsonb, '"Sebab-akibat (kausalitas)"'::jsonb, 1, 10, 'Contoh: sehingga, karena, oleh sebab itu.'
  ),
(
    'k6-bind-02-10', 'k6-bind-02', 'choose_correct', 'Informasi dalam teks eksplanasi bersifat...', '["Subjektif","Objektif (Faktual)","Fiksi","Mitos"]'::jsonb, '"Objektif (Faktual)"'::jsonb, 1, 10, 'Berdasarkan ilmu pengetahuan.'
  ),
(
    'k6-bind-02-11', 'k6-bind-02', 'choose_correct', 'Manakah dari kata hubung berikut yang sering muncul di deretan penjelas teks eksplanasi?', '["Atau, dan","Tetapi, namun","Oleh karena itu, sehingga","Wah, aduh"]'::jsonb, '"Oleh karena itu, sehingga"'::jsonb, 2, 10, 'Konjungsi kausalitas (sebab-akibat).'
  ),
(
    'k6-bind-02-12', 'k6-bind-02', 'choose_correct', 'Perhatikan teks: "Gempa bumi terjadi karena pergeseran lempeng tektonik bumi. Gesekan antar lempeng ini melepaskan energi sangat besar." Teks tersebut termasuk bagian...', '["Pernyataan umum","Deretan penjelas","Interpretasi","Pembukaan"]'::jsonb, '"Deretan penjelas"'::jsonb, 2, 10, 'Sedang menjelaskan proses terjadinya.'
  ),
(
    'k6-bind-02-13', 'k6-bind-02', 'choose_correct', 'Perhatikan teks: "Global warming adalah peningkatan suhu rata-rata bumi." Teks tersebut termasuk bagian...', '["Pernyataan umum","Deretan penjelas","Interpretasi","Saran"]'::jsonb, '"Pernyataan umum"'::jsonb, 2, 10, 'Berisi definisi/pengenalan awal.'
  ),
(
    'k6-bind-02-14', 'k6-bind-02', 'choose_correct', 'Perhatikan teks: "Kita sebagai manusia harus mulai menghemat energi agar pemanasan global tidak semakin parah." Teks tersebut termasuk bagian...', '["Pernyataan umum","Deretan penjelas","Interpretasi / Simpulan","Argumentasi"]'::jsonb, '"Interpretasi / Simpulan"'::jsonb, 2, 10, 'Pendapat/pesan akhir dari penulis.'
  ),
(
    'k6-bind-02-15', 'k6-bind-02', 'choose_correct', 'Hal yang tidak boleh dimasukkan dalam menyusun teks eksplanasi adalah...', '["Fakta ilmiah","Data statistik","Pendapat yang tidak berdasar / khayalan","Langkah proses"]'::jsonb, '"Pendapat yang tidak berdasar / khayalan"'::jsonb, 2, 10, 'Teks eksplanasi harus ilmiah dan faktual.'
  ),
(
    'k6-bind-02-16', 'k6-bind-02', 'choose_correct', 'Topik berikut yang TIDAK cocok dibuat menjadi teks eksplanasi adalah...', '["Proses terjadinya tsunami","Proses terbentuknya pelangi","Petualangan si Kancil di hutan","Proses penyaluran energi listrik"]'::jsonb, '"Petualangan si Kancil di hutan"'::jsonb, 2, 10, 'Itu adalah dongeng (fiksi), bukan fenomena ilmiah.'
  ),
(
    'k6-bind-02-17', 'k6-bind-02', 'choose_correct', 'Teks eksplanasi ilmiah biasanya terdapat pada buku...', '["Novel","Kumpulan dongeng","Buku pelajaran sains (IPA)","Komik"]'::jsonb, '"Buku pelajaran sains (IPA)"'::jsonb, 2, 10, 'Sains banyak berisi teks eksplanasi.'
  ),
(
    'k6-bind-02-18', 'k6-bind-02', 'choose_correct', 'Urutan yang paling tepat dalam menulis teks eksplanasi setelah menentukan topik adalah...', '["Menulis interpretasi - menyusun deretan penjelas - pernyataan umum","Mengumpulkan referensi/fakta - menyusun kerangka - mengembangkan kerangka","Menulis bebas lalu diedit","Menentukan judul lalu menulis interpretasi"]'::jsonb, '"Mengumpulkan referensi/fakta - menyusun kerangka - mengembangkan kerangka"'::jsonb, 3, 10, 'Langkah sistematis menulis teks ilmiah.'
  ),
(
    'k6-bind-02-19', 'k6-bind-02', 'choose_correct', 'Apa perbedaan utama antara Teks Laporan Hasil Observasi dengan Teks Eksplanasi?', '["Laporan berisi cerita, eksplanasi berisi laporan","Laporan fokus pada \"apa dan seperti apa\" objek diamati, eksplanasi fokus pada \"mengapa dan bagaimana\" proses terjadinya","Laporan adalah opini, eksplanasi adalah fakta","Tidak ada bedanya"]'::jsonb, '"Laporan fokus pada \"apa dan seperti apa\" objek diamati, eksplanasi fokus pada \"mengapa dan bagaimana\" proses terjadinya"'::jsonb, 3, 10, 'Laporan itu deskripsi benda/keadaan, eksplanasi itu proses.'
  ),
(
    'k6-bind-02-20', 'k6-bind-02', 'choose_correct', 'Teks eksplanasi sering menggunakan istilah-istilah teknis/ilmiah. Istilah teknis yang tepat untuk teks eksplanasi tentang gempa bumi adalah...', '["Abrasi, kondensasi","Fotosintesis, klorofil","Seismograf, episentrum, tektonik","Akor, konduktor"]'::jsonb, '"Seismograf, episentrum, tektonik"'::jsonb, 3, 10, 'Kosakata khusus bidang geologi/gempa.'
  ),
(
    'k6-bind-03-01', 'k6-bind-03', 'choose_correct', 'Kegiatan berbicara di depan umum untuk menyampaikan pendapat atau informasi disebut...', '["Bercerita","Berpidato","Menyanyi","Berdebat"]'::jsonb, '"Berpidato"'::jsonb, 1, 10, 'Definisi pidato (orasi).'
  ),
(
    'k6-bind-03-02', 'k6-bind-03', 'choose_correct', 'Orang yang berpidato disebut...', '["Orator","Moderator","Narator","Kreator"]'::jsonb, '"Orator"'::jsonb, 1, 10, 'Orator = ahli pidato.'
  ),
(
    'k6-bind-03-03', 'k6-bind-03', 'choose_correct', 'Pendengar pidato disebut juga dengan istilah...', '["Orator","Pemirsa","Audiensi","Sutradara"]'::jsonb, '"Audiensi"'::jsonb, 1, 10, 'Audiensi / audiens = pendengar/peserta.'
  ),
(
    'k6-bind-03-04', 'k6-bind-03', 'choose_correct', 'Bagian pidato yang berisi ucapan "Assalamualaikum wr. wb." atau "Selamat pagi" disebut...', '["Isi","Penutup","Salam pembuka","Ucapan syukur"]'::jsonb, '"Salam pembuka"'::jsonb, 1, 10, 'Berada paling awal.'
  ),
(
    'k6-bind-03-05', 'k6-bind-03', 'choose_correct', 'Bagian pidato yang berisi "Pertama-tama, marilah kita panjatkan puji syukur ke hadirat Tuhan..." disebut...', '["Salam pembuka","Ucapan puji syukur","Isi pidato","Penutup pidato"]'::jsonb, '"Ucapan puji syukur"'::jsonb, 1, 10, 'Ucapan syukur kepada Tuhan.'
  ),
(
    'k6-bind-03-06', 'k6-bind-03', 'choose_correct', 'Inti atau hal paling penting yang ingin disampaikan dalam pidato terdapat pada bagian...', '["Pembukaan","Isi pidato","Penutup","Salam penutup"]'::jsonb, '"Isi pidato"'::jsonb, 1, 10, 'Isi adalah materi pokok pidato.'
  ),
(
    'k6-bind-03-07', 'k6-bind-03', 'choose_correct', 'Bagian yang berisi kesimpulan, harapan, dan permohonan maaf jika ada salah kata disebut...', '["Pembukaan","Isi","Penutup pidato","Salam pembuka"]'::jsonb, '"Penutup pidato"'::jsonb, 1, 10, 'Bagian sebelum salam penutup.'
  ),
(
    'k6-bind-03-08', 'k6-bind-03', 'choose_correct', '"Demikian yang dapat saya sampaikan, mohon maaf bila ada tutur kata yang kurang berkenan." Kalimat tersebut ada di bagian...', '["Pembuka","Isi","Penutup","Salam pembuka"]'::jsonb, '"Penutup"'::jsonb, 1, 10, 'Permohonan maaf ada di penutup.'
  ),
(
    'k6-bind-03-09', 'k6-bind-03', 'choose_correct', 'Pidato yang bertujuan untuk membujuk atau mengajak pendengar melakukan sesuatu disebut pidato...', '["Informatif","Rekreatif","Persuasif","Argumentatif"]'::jsonb, '"Persuasif"'::jsonb, 1, 10, 'Persuasif = membujuk / mengajak.'
  ),
(
    'k6-bind-03-10', 'k6-bind-03', 'choose_correct', 'Contoh kalimat ajakan (persuasif) dalam pidato adalah...', '["Kemarin saya pergi ke pasar","Marilah kita menjaga kebersihan lingkungan!","Berapa harga buku itu?","Saya suka warna biru"]'::jsonb, '"Marilah kita menjaga kebersihan lingkungan!"'::jsonb, 1, 10, 'Kata "Marilah", "Ayo" adalah ciri kalimat ajakan.'
  ),
(
    'k6-bind-03-11', 'k6-bind-03', 'choose_correct', 'Struktur teks pidato yang benar secara urut adalah...', '["Isi - Penutup - Pembukaan","Pembukaan - Penutup - Isi","Pembukaan - Isi - Penutup","Penutup - Pembukaan - Isi"]'::jsonb, '"Pembukaan - Isi - Penutup"'::jsonb, 2, 10, 'Urutan logis naskah pidato.'
  ),
(
    'k6-bind-03-12', 'k6-bind-03', 'choose_correct', '"Yang terhormat Kepala Sekolah, Yang saya hormati Bapak/Ibu Guru..." Kalimat ini disebut sebagai...', '["Ucapan syukur","Sapaan penghormatan","Salam penutup","Isi pidato"]'::jsonb, '"Sapaan penghormatan"'::jsonb, 2, 10, 'Menyapa tamu/pejabat yang hadir (dari jabatan tertinggi).'
  ),
(
    'k6-bind-03-13', 'k6-bind-03', 'choose_correct', 'Metode berpidato dengan cara membaca naskah/teks yang sudah disiapkan sebelumnya disebut metode...', '["Ekstemporan","Impromptu","Naskah (Manuskrip)","Menghafal (Memoriter)"]'::jsonb, '"Naskah (Manuskrip)"'::jsonb, 2, 10, 'Membaca naskah = manuskrip.'
  ),
(
    'k6-bind-03-14', 'k6-bind-03', 'choose_correct', 'Metode berpidato secara mendadak tanpa persiapan sama sekali disebut metode...', '["Ekstemporan","Impromptu","Naskah","Menghafal"]'::jsonb, '"Impromptu"'::jsonb, 2, 10, 'Impromptu = spontan/mendadak.'
  ),
(
    'k6-bind-03-15', 'k6-bind-03', 'choose_correct', 'Hal yang harus diperhatikan agar pidato terdengar menarik dan tidak membosankan adalah...', '["Membaca teks sambil menunduk terus","Berbicara dengan suara sangat pelan","Memperhatikan intonasi, volume suara, dan kontak mata dengan audiens","Berbicara sangat cepat agar cepat selesai"]'::jsonb, '"Memperhatikan intonasi, volume suara, dan kontak mata dengan audiens"'::jsonb, 2, 10, 'Kunci orasi yang baik.'
  ),
(
    'k6-bind-03-16', 'k6-bind-03', 'choose_correct', 'Tema pidato: "Peringatan Hari Kemerdekaan RI". Isi pidato yang paling cocok adalah...', '["Cara menanam bunga","Menghargai jasa pahlawan dan mengisi kemerdekaan dengan belajar rajin","Dampak pemanasan global","Tips bermain sepak bola"]'::jsonb, '"Menghargai jasa pahlawan dan mengisi kemerdekaan dengan belajar rajin"'::jsonb, 2, 10, 'Isi harus sesuai dengan tema acara.'
  ),
(
    'k6-bind-03-17', 'k6-bind-03', 'choose_correct', 'Saat menyusun teks pidato, kita sebaiknya menggunakan bahasa yang...', '["Sopan, santun, dan mudah dipahami","Banyak bahasa gaul","Berisi sindiran kasar","Sangat rumit agar terlihat pintar"]'::jsonb, '"Sopan, santun, dan mudah dipahami"'::jsonb, 2, 10, 'Agar pesan tersampaikan dengan baik kepada audiens.'
  ),
(
    'k6-bind-03-18', 'k6-bind-03', 'choose_correct', 'Metode pidato di mana orator hanya membawa catatan kecil berisi garis besar (kerangka) pidato, lalu mengembangkannya sendiri dengan kata-katanya disebut metode...', '["Ekstemporan","Impromptu","Naskah","Menghafal"]'::jsonb, '"Ekstemporan"'::jsonb, 3, 10, 'Ekstemporan adalah metode paling ideal, membawa catatan poin-poin penting saja.'
  ),
(
    'k6-bind-03-19', 'k6-bind-03', 'choose_correct', 'Perhatikan kalimat: "Sebagai ketua kelas yang baru, saya mengucapkan terima kasih atas kepercayaan teman-teman." Kalimat tersebut sangat tepat diucapkan pada acara...', '["Perpisahan kelas 6","Pelantikan pengurus kelas / ketua kelas","Peringatan Hari Guru","Ulang tahun sekolah"]'::jsonb, '"Pelantikan pengurus kelas / ketua kelas"'::jsonb, 3, 10, 'Konteks kalimat menunjukkan ia baru terpilih jadi ketua.'
  ),
(
    'k6-bind-03-20', 'k6-bind-03', 'choose_correct', 'Dalam pidato perpisahan sekolah, perwakilan siswa kelas 6 sebaiknya menyampaikan...', '["Permintaan uang gedung","Ucapan terima kasih pada guru, permohonan maaf, dan pesan untuk adik kelas","Ajakan membolos sekolah","Kritik tajam kepada kepala sekolah"]'::jsonb, '"Ucapan terima kasih pada guru, permohonan maaf, dan pesan untuk adik kelas"'::jsonb, 3, 10, 'Isi standar pidato perpisahan kelulusan.'
  ),
(
    'k6-bind-04-01', 'k6-bind-04', 'choose_correct', 'Lembar yang berisi data diri seseorang untuk tujuan tertentu (seperti mendaftar sekolah, membuka tabungan) disebut...', '["Brosur","Poster","Formulir","Kuitansi"]'::jsonb, '"Formulir"'::jsonb, 1, 10, 'Formulir adalah lembaran isian data.'
  ),
(
    'k6-bind-04-02', 'k6-bind-04', 'choose_correct', 'Daftar riwayat hidup (Curriculum Vitae) biasanya digunakan untuk...', '["Membeli barang","Melamar pekerjaan atau pendaftaran anggota","Membayar pajak","Menulis surat ke teman"]'::jsonb, '"Melamar pekerjaan atau pendaftaran anggota"'::jsonb, 1, 10, 'Riwayat hidup = data diri lengkap untuk melamar.'
  ),
(
    'k6-bind-04-03', 'k6-bind-04', 'choose_correct', 'Data berikut yang BUKAN termasuk data diri pokok dalam formulir adalah...', '["Nama lengkap","Tempat dan tanggal lahir","Alamat rumah","Warna kucing peliharaan"]'::jsonb, '"Warna kucing peliharaan"'::jsonb, 1, 10, 'Tidak relevan dengan data identitas diri pokok.'
  ),
(
    'k6-bind-04-04', 'k6-bind-04', 'choose_correct', 'Pengisian formulir pendaftaran ujian / lembar jawaban komputer (LJK) biasanya harus menggunakan...', '["Pensil 2B","Spidol","Crayon","Kapur"]'::jsonb, '"Pensil 2B"'::jsonb, 1, 10, 'Agar bisa dibaca oleh mesin scanner (OMR).'
  ),
(
    'k6-bind-04-05', 'k6-bind-04', 'choose_correct', 'Dalam formulir, bagian "TTL" singkatan dari...', '["Tinggi, Tegap, Lincah","Tempat, Tanggal Lahir","Tanda Terima Laporan","Tahun, Tanggal, Lahir"]'::jsonb, '"Tempat, Tanggal Lahir"'::jsonb, 1, 10, 'Singkatan baku di formulir.'
  ),
(
    'k6-bind-04-06', 'k6-bind-04', 'choose_correct', 'Untuk menulis nama lengkap di formulir resmi, sebaiknya menggunakan huruf...', '["Huruf tegak bersambung (latin)","Huruf kecil semua","Huruf cetak / kapital agar jelas","Huruf gaul"]'::jsonb, '"Huruf cetak / kapital agar jelas"'::jsonb, 1, 10, 'Agar mudah dibaca dan tidak salah eja.'
  ),
(
    'k6-bind-04-07', 'k6-bind-04', 'choose_correct', 'Di bagian paling bawah formulir atau daftar riwayat hidup, biasanya terdapat tempat untuk...', '["Menulis pantun","Tanda tangan dan nama terang","Menggambar","Menempel prangko"]'::jsonb, '"Tanda tangan dan nama terang"'::jsonb, 1, 10, 'Sebagai bukti persetujuan / keabsahan data.'
  ),
(
    'k6-bind-04-08', 'k6-bind-04', 'choose_correct', 'Pada kolom "Agama", jika kamu beragama Islam, maka ditulis...', '["Kristen","Buddha","Islam","Hindu"]'::jsonb, '"Islam"'::jsonb, 1, 10, 'Sesuai data nyata.'
  ),
(
    'k6-bind-04-09', 'k6-bind-04', 'choose_correct', 'Kode pos pada alamat rumah berfungsi untuk...', '["Mencari alamat email","Menunjukkan jumlah anggota keluarga","Mempermudah penyortiran dan pengiriman surat/barang","Nomor telepon rumah"]'::jsonb, '"Mempermudah penyortiran dan pengiriman surat/barang"'::jsonb, 1, 10, 'Kode pos = kode wilayah PT Pos Indonesia.'
  ),
(
    'k6-bind-04-10', 'k6-bind-04', 'choose_correct', 'Informasi sekolah yang pernah ditempuh (SD, SMP, dst) dicantumkan pada daftar riwayat hidup di bagian...', '["Data Pribadi","Riwayat Pendidikan","Pengalaman Kerja","Hobi"]'::jsonb, '"Riwayat Pendidikan"'::jsonb, 1, 10, 'Bagian sekolah = Riwayat pendidikan.'
  ),
(
    'k6-bind-04-11', 'k6-bind-04', 'choose_correct', 'Tujuan utama pengisian formulir dengan jujur dan benar adalah...', '["Agar formulir terlihat penuh","Agar data yang tercatat valid dan dapat dipertanggungjawabkan","Agar dipuji petugas","Agar mendapatkan hadiah"]'::jsonb, '"Agar data yang tercatat valid dan dapat dipertanggungjawabkan"'::jsonb, 2, 10, 'Formulir adalah dokumen resmi.'
  ),
(
    'k6-bind-04-12', 'k6-bind-04', 'choose_correct', 'Jika kamu mengisi formulir pengiriman barang lewat kantor pos atau kurir, hal yang paling penting dan tidak boleh salah adalah...', '["Nama pengirim saja","Nama dan alamat lengkap PENGIRIM dan PENERIMA","Warna bungkus paket","Berat petugas kurir"]'::jsonb, '"Nama dan alamat lengkap PENGIRIM dan PENERIMA"'::jsonb, 2, 10, 'Agar paket sampai ke tujuan dan bisa diretur jika gagal.'
  ),
(
    'k6-bind-04-13', 'k6-bind-04', 'choose_correct', 'Teks daftar riwayat hidup yang ditulis dalam bentuk paragraf cerita (bukan poin-poin kolom) disebut daftar riwayat hidup bentuk...', '["Tabel","Bagan","Naratif / Paragraf","Matriks"]'::jsonb, '"Naratif / Paragraf"'::jsonb, 2, 10, 'Naratif = diceritakan dalam bentuk paragraf.'
  ),
(
    'k6-bind-04-14', 'k6-bind-04', 'choose_correct', 'Slip penyetoran / penarikan uang di Bank termasuk ke dalam jenis...', '["Brosur","Formulir","Surat pribadi","Daftar riwayat hidup"]'::jsonb, '"Formulir"'::jsonb, 2, 10, 'Memiliki isian kolom yang harus dilengkapi nasabah.'
  ),
(
    'k6-bind-04-15', 'k6-bind-04', 'choose_correct', 'Saat mengisi Lembar Jawaban Komputer (LJK), kesalahan pengisian dapat diperbaiki dengan cara...', '["Mencoretnya dengan pulpen","Menghapusnya dengan karet penghapus pensil sampai benar-benar bersih","Melubangi kertasnya","Membuat kertas baru sendiri"]'::jsonb, '"Menghapusnya dengan karet penghapus pensil sampai benar-benar bersih"'::jsonb, 2, 10, 'Kotoran pensil bisa dibaca salah oleh mesin.'
  ),
(
    'k6-bind-04-16', 'k6-bind-04', 'choose_correct', 'Tanda bukti bahwa kita sudah membayar atau menyerahkan sejumlah uang dalam bentuk lembaran kertas kecil disebut...', '["Formulir","Wesel","Kuitansi","Sertifikat"]'::jsonb, '"Kuitansi"'::jsonb, 2, 10, 'Kuitansi adalah tanda bukti pembayaran.'
  ),
(
    'k6-bind-04-17', 'k6-bind-04', 'choose_correct', 'Wesel pos digunakan untuk keperluan...', '["Mengirim barang","Mengirim uang tunai lewat pos","Mendaftar sekolah","Melamar kerja"]'::jsonb, '"Mengirim uang tunai lewat pos"'::jsonb, 2, 10, 'Wesel = layanan kirim uang PT Pos.'
  ),
(
    'k6-bind-04-18', 'k6-bind-04', 'choose_correct', 'Daftar Riwayat Hidup sering disebut juga CV. CV merupakan singkatan dari bahasa Inggris, yaitu...', '["Curriculum Vitae","Current Visi","Career Visual","Company Value"]'::jsonb, '"Curriculum Vitae"'::jsonb, 3, 10, 'Curriculum Vitae (CV) = jalan hidup / riwayat hidup.'
  ),
(
    'k6-bind-04-19', 'k6-bind-04', 'choose_correct', 'Pada formulir pendaftaran Lomba Cerdas Cermat, tertulis isian: "Prestasi yang pernah diraih: ...". Jika kamu belum pernah juara, apa yang sebaiknya ditulis?', '["Dibiarkan kosong (atau diisi strip \"-\")","Mengarang juara palsu","Menulis marah-marah","Mencoret formulirnya"]'::jsonb, '"Dibiarkan kosong (atau diisi strip \"-\")"'::jsonb, 3, 10, 'Harus jujur, isi strip (-) menandakan kolom tidak terlewat tapi memang kosong.'
  ),
(
    'k6-bind-04-20', 'k6-bind-04', 'choose_correct', 'Jika kamu mengisi blanko (slip) penyetoran uang di bank sebesar Rp1.250.000,00, maka pada kolom "Terbilang" harus ditulis dengan huruf, yaitu...', '["Satu dua lima nol","Satu juta dua ratus lima puluh","Satu juta dua ratus lima puluh ribu rupiah","Satu dua ratus lima puluh ribu"]'::jsonb, '"Satu juta dua ratus lima puluh ribu rupiah"'::jsonb, 3, 10, 'Terbilang harus menuliskan nominal uang secara lengkap dengan ejaan huruf yang benar.'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
