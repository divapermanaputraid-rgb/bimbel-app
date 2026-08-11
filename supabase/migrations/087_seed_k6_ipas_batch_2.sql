
-- Migration: 077_seed_k6_ipas_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k6-ipas-05 sampai 08 (Batch 2)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-ipas-05-01', 'k6-ipas-05', 'choose_correct', 'Pusat tata surya kita adalah...', '["Bumi","Bulan","Matahari","Bintang Sirius"]'::jsonb, '"Matahari"'::jsonb, 1, 10, 'Matahari adalah bintang pusat tata surya.'
  ),
(
    'k6-ipas-05-02', 'k6-ipas-05', 'choose_correct', 'Planet yang jaraknya paling dekat dengan matahari adalah...', '["Venus","Bumi","Merkurius","Mars"]'::jsonb, '"Merkurius"'::jsonb, 1, 10, 'Urutan: Merkurius, Venus, Bumi, Mars...'
  ),
(
    'k6-ipas-05-03', 'k6-ipas-05', 'choose_correct', 'Planet terbesar dalam tata surya kita adalah...', '["Bumi","Saturnus","Jupiter","Uranus"]'::jsonb, '"Jupiter"'::jsonb, 1, 10, 'Jupiter adalah raksasa gas terbesar.'
  ),
(
    'k6-ipas-05-04', 'k6-ipas-05', 'choose_correct', 'Planet yang dijuluki "Planet Merah" adalah...', '["Venus","Mars","Jupiter","Merkurius"]'::jsonb, '"Mars"'::jsonb, 1, 10, 'Permukaan Mars mengandung besi oksida (karat) sehingga tampak merah.'
  ),
(
    'k6-ipas-05-05', 'k6-ipas-05', 'choose_correct', 'Planet yang memiliki cincin sangat indah dan terlihat jelas adalah...', '["Jupiter","Uranus","Neptunus","Saturnus"]'::jsonb, '"Saturnus"'::jsonb, 1, 10, 'Saturnus terkenal dengan sistem cincinnya yang besar.'
  ),
(
    'k6-ipas-05-06', 'k6-ipas-05', 'choose_correct', 'Benda langit yang mengelilingi planet (seperti Bulan mengelilingi Bumi) disebut...', '["Komet","Asteroid","Satelit","Meteor"]'::jsonb, '"Satelit"'::jsonb, 1, 10, 'Bulan adalah satelit alami Bumi.'
  ),
(
    'k6-ipas-05-07', 'k6-ipas-05', 'choose_correct', 'Benda langit bercahaya yang memiliki ekor memanjang (bintang berekor) disebut...', '["Meteor","Asteroid","Komet","Satelit"]'::jsonb, '"Komet"'::jsonb, 1, 10, 'Komet terbentuk dari es dan debu.'
  ),
(
    'k6-ipas-05-08', 'k6-ipas-05', 'choose_correct', 'Batu ruang angkasa yang jatuh dan terbakar saat memasuki atmosfer bumi (bintang jatuh) disebut...', '["Meteor","Meteorit","Komet","Asteroid"]'::jsonb, '"Meteor"'::jsonb, 1, 10, 'Meteor = kilatan cahayanya.'
  ),
(
    'k6-ipas-05-09', 'k6-ipas-05', 'choose_correct', 'Gerakan Bumi mengelilingi Matahari disebut...', '["Rotasi Bumi","Revolusi Bumi","Gerhana Matahari","Orbit"]'::jsonb, '"Revolusi Bumi"'::jsonb, 1, 10, 'Revolusi = mengelilingi.'
  ),
(
    'k6-ipas-05-10', 'k6-ipas-05', 'choose_correct', 'Rotasi Bumi (Bumi berputar pada porosnya) menyebabkan terjadinya...', '["Pergantian musim","Siang dan malam","Gerhana bulan","Tahun kabisat"]'::jsonb, '"Siang dan malam"'::jsonb, 1, 10, 'Bumi berputar, bagian menghadap matahari jadi siang.'
  ),
(
    'k6-ipas-05-11', 'k6-ipas-05', 'choose_correct', 'Planet yang mengalami "Efek Rumah Kaca" sangat ekstrem sehingga menjadi planet TERPANAS di tata surya (meski bukan yang terdekat dari matahari) adalah...', '["Merkurius","Venus","Mars","Jupiter"]'::jsonb, '"Venus"'::jsonb, 2, 10, 'Atmosfer Venus sangat tebal oleh CO2 menahan panas matahari.'
  ),
(
    'k6-ipas-05-12', 'k6-ipas-05', 'choose_correct', 'Kumpulan ribuan batuan (Asteroid) dalam tata surya sebagian besar terletak di Sabuk Asteroid, yaitu di antara orbit planet...', '["Bumi dan Mars","Mars dan Jupiter","Jupiter dan Saturnus","Venus dan Bumi"]'::jsonb, '"Mars dan Jupiter"'::jsonb, 2, 10, 'Sabuk asteroid memisahkan planet dalam (batuan) dan luar (gas).'
  ),
(
    'k6-ipas-05-13', 'k6-ipas-05', 'choose_correct', 'Bulan juga melakukan gerakan. Bulan berputar pada porosnya, mengelilingi Bumi, dan bersama Bumi mengelilingi Matahari. Akibat dari periode rotasi dan revolusi Bulan yang sama persis (sekitar 29 hari) adalah...', '["Terjadi pasang surut air laut sangat ekstrem","Wajah bulan yang terlihat dari Bumi selalu sama/itu-itu saja","Gerhana matahari terjadi setiap bulan","Bulan sering terlihat berwarna merah"]'::jsonb, '"Wajah bulan yang terlihat dari Bumi selalu sama/itu-itu saja"'::jsonb, 2, 10, 'Tidal locking membuat wajah sisi jauh Bulan (dark side) tak pernah terlihat dari Bumi.'
  ),
(
    'k6-ipas-05-14', 'k6-ipas-05', 'choose_correct', 'Peristiwa ketika Matahari, Bumi, dan Bulan berada pada satu garis lurus, dengan posisi Bumi di tengah disebut...', '["Gerhana Matahari total","Gerhana Bulan","Pasang perbani","Revolusi Bulan"]'::jsonb, '"Gerhana Bulan"'::jsonb, 2, 10, 'Bumi menghalangi cahaya matahari ke bulan.'
  ),
(
    'k6-ipas-05-15', 'k6-ipas-05', 'choose_correct', 'Sisa-sisa meteor yang tidak habis terbakar di atmosfer dan berhasil menabrak permukaan Bumi disebut...', '["Meteor","Meteoroid","Meteorit","Komet"]'::jsonb, '"Meteorit"'::jsonb, 2, 10, 'Meteorit (akhiran -it) = batunya yang sudah jatuh.'
  ),
(
    'k6-ipas-05-16', 'k6-ipas-05', 'choose_correct', 'Tahun Kabisat terjadi setiap 4 tahun sekali, di mana bulan Februari berjumlah 29 hari. Hal ini disebabkan karena...', '["Revolusi Bumi lamanya 365 1/4 hari","Rotasi Bumi kadang melambat","Bulan revolusi 29 hari","Gravitasi matahari lebih kuat setiap 4 tahun"]'::jsonb, '"Revolusi Bumi lamanya 365 1/4 hari"'::jsonb, 2, 10, 'Kelebihan 1/4 hari dikumpulkan selama 4 tahun menjadi 1 hari penuh (kabisat).'
  ),
(
    'k6-ipas-05-17', 'k6-ipas-05', 'choose_correct', 'Astronot pertama yang berhasil menginjakkan kaki di Bulan (misi Apollo 11) adalah...', '["Yuri Gagarin","Neil Armstrong","Buzz Lightyear","Albert Einstein"]'::jsonb, '"Neil Armstrong"'::jsonb, 2, 10, 'Tahun 1969.'
  ),
(
    'k6-ipas-05-18', 'k6-ipas-05', 'choose_correct', 'Berdasarkan sabuk asteroid, planet di tata surya dibagi menjadi Planet Dalam dan Planet Luar. Yang BUKAN termasuk Planet Dalam (Terestrial) adalah...', '["Merkurius","Venus","Bumi","Jupiter"]'::jsonb, '"Jupiter"'::jsonb, 3, 10, 'Planet dalam (batu): Merkurius, Venus, Bumi, Mars. Planet luar (gas raksasa): Jupiter, Saturnus, Uranus, Neptunus.'
  ),
(
    'k6-ipas-05-19', 'k6-ipas-05', 'choose_correct', 'Mengapa Pluto saat ini tidak lagi diklasifikasikan sebagai planet utama dalam tata surya, melainkan sebagai "Dwarf Planet" (Planet Kerdil)?', '["Karena ukurannya menyusut","Karena orbitnya memotong orbit Neptunus dan belum \"membersihkan\" lingkungan orbitnya dari benda angkasa lain","Karena pluto meledak","Karena jaraknya terlalu jauh dan beku"]'::jsonb, '"Karena orbitnya memotong orbit Neptunus dan belum \"membersihkan\" lingkungan orbitnya dari benda angkasa lain"'::jsonb, 3, 10, 'Syarat ke-3 planet (membersihkan lingkungan orbit) tidak dipenuhi Pluto.'
  ),
(
    'k6-ipas-05-20', 'k6-ipas-05', 'choose_correct', 'Daerah bayangan inti (sangat gelap) yang terbentuk di belakang Bumi saat gerhana disebut...', '["Penumbra","Korona","Umbra","Fosfor"]'::jsonb, '"Umbra"'::jsonb, 3, 10, 'Umbra = bayangan inti gelap. Penumbra = bayangan samar/sebagian.'
  ),
(
    'k6-ipas-06-01', 'k6-ipas-06', 'choose_correct', 'Sumber energi utama dan terbesar bagi bumi adalah...', '["Batu bara","Minyak bumi","Matahari","Listrik PLN"]'::jsonb, '"Matahari"'::jsonb, 1, 10, 'Panas dan cahaya matahari menghidupi bumi.'
  ),
(
    'k6-ipas-06-02', 'k6-ipas-06', 'choose_correct', 'Bahan bakar fosil (seperti minyak bumi dan batu bara) termasuk ke dalam sumber energi yang...', '["Dapat diperbarui","Tidak dapat diperbarui","Kekal","Ramah lingkungan"]'::jsonb, '"Tidak dapat diperbarui"'::jsonb, 1, 10, 'Butuh jutaan tahun untuk terbentuk kembali.'
  ),
(
    'k6-ipas-06-03', 'k6-ipas-06', 'choose_correct', 'Contoh sumber energi yang DILUAR bahan bakar fosil dan DAPAT diperbarui adalah...', '["Minyak tanah","Batu bara","Angin dan air","Gas alam / elpiji"]'::jsonb, '"Angin dan air"'::jsonb, 1, 10, 'Energi angin, air, matahari tidak akan habis.'
  ),
(
    'k6-ipas-06-04', 'k6-ipas-06', 'choose_correct', 'Kendaraan bermotor sebagian besar membutuhkan energi yang berasal dari...', '["Air","Sinar matahari","Minyak bumi (BBM)","Batu bara"]'::jsonb, '"Minyak bumi (BBM)"'::jsonb, 1, 10, 'Bensin dan solar hasil olahan minyak bumi.'
  ),
(
    'k6-ipas-06-05', 'k6-ipas-06', 'choose_correct', 'Kegiatan mematikan lampu di siang hari merupakan salah satu upaya...', '["Penghematan energi","Pemborosan energi","Penciptaan energi","Pendistribusian energi"]'::jsonb, '"Penghematan energi"'::jsonb, 1, 10, 'Hemat listrik.'
  ),
(
    'k6-ipas-06-06', 'k6-ipas-06', 'choose_correct', 'Alat yang digunakan untuk mengubah energi cahaya matahari menjadi energi listrik disebut...', '["Kincir angin","Generator","Panel surya (Solar cell)","Dinamo sepeda"]'::jsonb, '"Panel surya (Solar cell)"'::jsonb, 1, 10, 'Panel surya.'
  ),
(
    'k6-ipas-06-07', 'k6-ipas-06', 'choose_correct', 'Energi panas bumi yang berasal dari dalam perut bumi dapat dimanfaatkan untuk pembangkit listrik. Energi ini disebut energi...', '["Geotermal","Biogas","Biomassa","Hidroelektrik"]'::jsonb, '"Geotermal"'::jsonb, 1, 10, 'Geo = bumi, Thermal = panas.'
  ),
(
    'k6-ipas-06-08', 'k6-ipas-06', 'choose_correct', 'Gas kotoran hewan ternak (sapi, kerbau) dapat ditampung dan diolah menjadi bahan bakar gas untuk memasak. Energi ini disebut...', '["Biofuel","Biogas","Biosolar","Geotermal"]'::jsonb, '"Biogas"'::jsonb, 1, 10, 'Gas metana dari kotoran hewan.'
  ),
(
    'k6-ipas-06-09', 'k6-ipas-06', 'choose_correct', 'Pembangkit Listrik Tenaga Air (PLTA) bekerja dengan memanfaatkan energi...', '["Panas air","Gerak / Aliran air","Cahaya air","Kimia air"]'::jsonb, '"Gerak / Aliran air"'::jsonb, 1, 10, 'Aliran air bendungan memutar turbin.'
  ),
(
    'k6-ipas-06-10', 'k6-ipas-06', 'choose_correct', 'Minyak bumi, gas alam, dan batu bara terbentuk dari sisa-sisa makhluk hidup (hewan, tumbuhan purba) yang terpendam selama...', '["Beberapa hari","Beberapa bulan","Puluhan tahun","Jutaan tahun"]'::jsonb, '"Jutaan tahun"'::jsonb, 1, 10, 'Karena itu disebut tidak dapat diperbarui (butuh waktu sangat lama).'
  ),
(
    'k6-ipas-06-11', 'k6-ipas-06', 'choose_correct', 'Penggunaan bahan bakar fosil secara terus-menerus berdampak buruk bagi lingkungan, terutama menyebabkan...', '["Suhu bumi menjadi sangat dingin","Polusi udara dan pemanasan global (Global Warming)","Udara menjadi lebih bersih","Menipisnya lapisan tanah"]'::jsonb, '"Polusi udara dan pemanasan global (Global Warming)"'::jsonb, 2, 10, 'Menghasilkan gas rumah kaca (CO2).'
  ),
(
    'k6-ipas-06-12', 'k6-ipas-06', 'choose_correct', 'Energi alternatif dari minyak nabati (seperti kelapa sawit, jarak) yang bisa digunakan untuk menggantikan solar pada mesin diesel disebut...', '["Bioetanol","Biodiesel (Biosolar)","Biogas","Biomassa"]'::jsonb, '"Biodiesel (Biosolar)"'::jsonb, 2, 10, 'Biosolar terbuat dari tumbuhan sawit.'
  ),
(
    'k6-ipas-06-13', 'k6-ipas-06', 'choose_correct', 'Bahan bakar etanol (Bioetanol) dapat digunakan untuk menggantikan bensin. Bioetanol dibuat dari proses fermentasi tumbuhan yang mengandung...', '["Gula / Karbohidrat (seperti singkong, tebu)","Protein hewani","Lemak nabati","Daun kering"]'::jsonb, '"Gula / Karbohidrat (seperti singkong, tebu)"'::jsonb, 2, 10, 'Singkong / tebu difermentasi jadi alkohol (etanol).'
  ),
(
    'k6-ipas-06-14', 'k6-ipas-06', 'choose_correct', 'Di negara Belanda, kincir angin banyak digunakan. Pembangkit Listrik Tenaga Angin (Bayu) sering disingkat menjadi...', '["PLTA","PLTU","PLTB","PLTG"]'::jsonb, '"PLTB"'::jsonb, 2, 10, 'PLTB (Pembangkit Listrik Tenaga Bayu/Angin).'
  ),
(
    'k6-ipas-06-15', 'k6-ipas-06', 'choose_correct', 'Krisis energi dunia diprediksi akan terjadi jika...', '["Manusia menemukan panel surya yang murah","Cadangan minyak bumi habis dan tidak beralih ke energi alternatif","Manusia berhenti menggunakan listrik","Angin berhenti bertiup selamanya"]'::jsonb, '"Cadangan minyak bumi habis dan tidak beralih ke energi alternatif"'::jsonb, 2, 10, 'Ketergantungan tinggi pada fosil memicu krisis jika habis.'
  ),
(
    'k6-ipas-06-16', 'k6-ipas-06', 'choose_correct', 'Kelemahan utama menggunakan panel surya (PLTS) sebagai sumber listrik di rumah saat ini adalah...', '["Sangat berisik","Hanya menghasilkan listrik saat ada matahari (siang) dan harga baterai mahal","Menyebabkan polusi udara parah","Bisa meledak kena air hujan"]'::jsonb, '"Hanya menghasilkan listrik saat ada matahari (siang) dan harga baterai mahal"'::jsonb, 2, 10, 'Cuaca mendung/malam tidak produksi, butuh penyimpan (baterai/aki) yang mahal.'
  ),
(
    'k6-ipas-06-17', 'k6-ipas-06', 'choose_correct', 'Benda di rumah yang paling besar mengonsumsi (memakan) energi listrik adalah alat yang menggunakan elemen pemanas atau pendingin kuat, seperti...', '["Lampu LED dan Radio","AC (Pendingin ruangan) dan Setrika","Kipas angin kecil","Pengisi daya HP (Charger)"]'::jsonb, '"AC (Pendingin ruangan) dan Setrika"'::jsonb, 2, 10, 'Elemen pemanas/pendingin butuh daya Watt besar.'
  ),
(
    'k6-ipas-06-18', 'k6-ipas-06', 'choose_correct', 'Energi Biomassa merupakan energi alternatif yang berasal dari...', '["Sinar radiasi matahari","Uranium dan Plutonium","Bahan organik (seperti kayu bakar, limbah pertanian, kotoran)","Reaksi kimia air laut"]'::jsonb, '"Bahan organik (seperti kayu bakar, limbah pertanian, kotoran)"'::jsonb, 3, 10, 'Biomassa adalah materi biologis dari organisme hidup/belum lama mati.'
  ),
(
    'k6-ipas-06-19', 'k6-ipas-06', 'choose_correct', 'Pembangkit Listrik Tenaga Nuklir (PLTN) menghasilkan energi listrik sangat besar hanya dengan bahan bakar (Uranium) yang sangat sedikit. Namun, PLTN sangat berisiko karena...', '["Membutuhkan sinar matahari terus menerus","Limbah radioaktifnya sangat berbahaya dan jika bocor menyebabkan radiasi mematikan","Asapnya paling tebal dan hitam di dunia","Bahan bakarnya mudah terbakar jika kena air"]'::jsonb, '"Limbah radioaktifnya sangat berbahaya dan jika bocor menyebabkan radiasi mematikan"'::jsonb, 3, 10, 'Radiasi nuklir merusak sel dan gen (mutasi/kanker).'
  ),
(
    'k6-ipas-06-20', 'k6-ipas-06', 'choose_correct', 'Perubahan energi yang terjadi pada Pembangkit Listrik Tenaga Air (PLTA) secara berurutan adalah...', '["Energi Potensial Air -> Energi Kinetik Turbin -> Energi Listrik Generator","Energi Panas Air -> Energi Listrik -> Energi Gerak","Energi Kimia Air -> Energi Panas -> Energi Listrik","Energi Listrik -> Energi Kinetik Air -> Energi Potensial"]'::jsonb, '"Energi Potensial Air -> Energi Kinetik Turbin -> Energi Listrik Generator"'::jsonb, 3, 10, 'Air dari tempat tinggi (potensial) jatuh mengalir (kinetik/gerak) memutar turbin, generator mengubah jadi listrik.'
  ),
(
    'k6-ipas-07-01', 'k6-ipas-07', 'choose_correct', 'Bencana alam yang berupa guncangan hebat di permukaan bumi akibat pergeseran lempeng disebut...', '["Banjir","Gempa bumi","Tanah longsor","Gunung meletus"]'::jsonb, '"Gempa bumi"'::jsonb, 1, 10, 'Definisi gempa tektonik.'
  ),
(
    'k6-ipas-07-02', 'k6-ipas-07', 'choose_correct', 'Gempa bumi yang terjadi karena aktivitas gunung berapi (sebelum atau saat meletus) disebut gempa...', '["Tektonik","Vulkanik","Runtuhan","Tsunami"]'::jsonb, '"Vulkanik"'::jsonb, 1, 10, 'Vulkanik berhubungan dengan magma (volcano).'
  ),
(
    'k6-ipas-07-03', 'k6-ipas-07', 'choose_correct', 'Alat ukur yang digunakan untuk mencatat dan mengukur getaran gempa bumi adalah...', '["Barometer","Termometer","Seismograf","Anemometer"]'::jsonb, '"Seismograf"'::jsonb, 1, 10, 'Seismograf merekam gelombang seismik.'
  ),
(
    'k6-ipas-07-04', 'k6-ipas-07', 'choose_correct', 'Jika terjadi gempa bumi saat kamu berada di dalam kelas (gedung), tindakan pertama yang paling tepat adalah...', '["Berteriak dan lari panik berdesakan ke pintu","Bersembunyi berlindung di bawah meja yang kuat sambil memegang kaki meja","Loncat dari jendela","Berdiri diam di tengah ruangan"]'::jsonb, '"Bersembunyi berlindung di bawah meja yang kuat sambil memegang kaki meja"'::jsonb, 1, 10, 'Drop, Cover, and Hold on (merunduk, berlindung di bawah meja).'
  ),
(
    'k6-ipas-07-05', 'k6-ipas-07', 'choose_correct', 'Gelombang laut raksasa yang menyapu daratan, yang biasanya dipicu oleh gempa bumi di dasar laut disebut...', '["Banjir rob","Angin topan","Tsunami","Badai"]'::jsonb, '"Tsunami"'::jsonb, 1, 10, 'Tsunami dari bahasa Jepang.'
  ),
(
    'k6-ipas-07-06', 'k6-ipas-07', 'choose_correct', 'Tanda-tanda akan terjadinya tsunami jika kamu berada di pantai setelah terasa gempa bumi kuat adalah...', '["Air laut tiba-tiba surut / mundur sangat jauh ke tengah laut","Banyak ikan melompat ke darat menari","Air laut menjadi hangat","Langit mendadak gelap gulita"]'::jsonb, '"Air laut tiba-tiba surut / mundur sangat jauh ke tengah laut"'::jsonb, 1, 10, 'Air laut surut drastis adalah tanda peringatan alam akan ada hempasan air balik.'
  ),
(
    'k6-ipas-07-07', 'k6-ipas-07', 'choose_correct', 'Hutan yang ditebang habis (gundul) akan kehilangan kemampuan menyerap air hujan, sehingga memicu bencana alam berupa...', '["Gempa bumi","Gunung meletus","Banjir bandang dan tanah longsor","Angin puting beliung"]'::jsonb, '"Banjir bandang dan tanah longsor"'::jsonb, 1, 10, 'Akar pohon mengikat air tanah.'
  ),
(
    'k6-ipas-07-08', 'k6-ipas-07', 'choose_correct', 'Lahar panas yang keluar dari gunung berapi saat meletus berasal dari cairan batuan panas di dalam perut bumi yang disebut...', '["Lumpur","Magma","Asap","Kawah"]'::jsonb, '"Magma"'::jsonb, 1, 10, 'Magma (di dalam bumi), Lahar/Lava (setelah keluar).'
  ),
(
    'k6-ipas-07-09', 'k6-ipas-07', 'choose_correct', 'Bencana kekeringan panjang (musim kemarau ekstrem) dapat menyebabkan kesulitan mendapatkan air bersih dan memicu terjadinya...', '["Tsunami","Kebakaran hutan","Banjir","Gunung meletus"]'::jsonb, '"Kebakaran hutan"'::jsonb, 1, 10, 'Daun kering gesekan angin / panas ekstrem mudah memicu api.'
  ),
(
    'k6-ipas-07-10', 'k6-ipas-07', 'choose_correct', 'Cara mencegah terjadinya banjir di daerah perkotaan adalah...', '["Membuang sampah ke sungai besar","Menutup saluran air (selokan)","Membuat sumur resapan / biopori dan membersihkan sungai","Menebang pohon di taman kota"]'::jsonb, '"Membuat sumur resapan / biopori dan membersihkan sungai"'::jsonb, 1, 10, 'Saluran air bersih dan biopori mempercepat resapan air.'
  ),
(
    'k6-ipas-07-11', 'k6-ipas-07', 'choose_correct', 'BMKG adalah lembaga pemerintah yang bertugas memberikan informasi terkait cuaca dan gempa bumi. BMKG singkatan dari...', '["Badan Manajemen Kebencanaan Geologi","Badan Meteorologi, Klimatologi, dan Geofisika","Biro Mengatasi Kemarau dan Gempa","Badan Militer Keamanan Gempa"]'::jsonb, '"Badan Meteorologi, Klimatologi, dan Geofisika"'::jsonb, 2, 10, 'Info resmi bencana hidrometeorologi & geologi.'
  ),
(
    'k6-ipas-07-12', 'k6-ipas-07', 'choose_correct', 'Gempa bumi tektonik yang sering terjadi di Indonesia, seperti di sepanjang pantai barat Sumatra dan selatan Jawa, dipicu oleh...', '["Ledakan tambang bawah laut","Tumbukan antara Lempeng Indo-Australia dan Lempeng Eurasia","Pembangunan gedung tinggi","Aktivitas Gunung Krakatau"]'::jsonb, '"Tumbukan antara Lempeng Indo-Australia dan Lempeng Eurasia"'::jsonb, 2, 10, 'Zona subduksi dua lempeng besar bumi.'
  ),
(
    'k6-ipas-07-13', 'k6-ipas-07', 'choose_correct', 'Salah satu manfaat gunung berapi setelah selesai meletus (dalam jangka waktu lama) bagi penduduk sekitar adalah...', '["Menyebabkan polusi udara selamanya","Abu vulkanik (material erupsi) membuat tanah pertanian menjadi sangat subur","Membuat iklim menjadi panas","Menutup aliran sungai"]'::jsonb, '"Abu vulkanik (material erupsi) membuat tanah pertanian menjadi sangat subur"'::jsonb, 2, 10, 'Abu vulkanik kaya mineral hara tanaman.'
  ),
(
    'k6-ipas-07-14', 'k6-ipas-07', 'choose_correct', 'Pusat titik gempa yang terletak di dalam perut bumi (di bawah tanah tempat pergeseran terjadi) disebut...', '["Episentrum","Hiposentrum","Seismik","Sesar"]'::jsonb, '"Hiposentrum"'::jsonb, 2, 10, 'Hipo = bawah/dalam.'
  ),
(
    'k6-ipas-07-15', 'k6-ipas-07', 'choose_correct', 'Pusat gempa yang diproyeksikan (ditarik lurus) tepat di permukaan bumi (di atas peta) disebut...', '["Hiposentrum","Episentrum","Magnitude","Skala Richter"]'::jsonb, '"Episentrum"'::jsonb, 2, 10, 'Epi = atas/permukaan.'
  ),
(
    'k6-ipas-07-16', 'k6-ipas-07', 'choose_correct', 'Awan panas bergulung-gulung bersuhu ratusan derajat celcius yang turun dengan cepat dari gunung berapi (biasa dikenal dengan sebutan "Wedhus Gembel" di G. Merapi) sangat berbahaya dan mematikan. Istilah ilmiahnya adalah...', '["Lahar dingin","Aliran piroklastik","Lava pijar","Hujan abu"]'::jsonb, '"Aliran piroklastik"'::jsonb, 2, 10, 'Piroklastik = campuran gas panas, debu, bongkahan batu.'
  ),
(
    'k6-ipas-07-17', 'k6-ipas-07', 'choose_correct', 'Jika kamu tinggal di daerah pantai pesisir dan mendengar sirine peringatan dini tsunami berbunyi setelah gempa, langkah darurat yang harus diambil adalah...', '["Lari melihat pantai apakah airnya surut","Segera berlari (evakuasi) ke tempat yang lebih tinggi (bukit/gedung evakuasi)","Bersembunyi di bawah meja di dalam rumah","Mengambil barang-barang berharga dulu"]'::jsonb, '"Segera berlari (evakuasi) ke tempat yang lebih tinggi (bukit/gedung evakuasi)"'::jsonb, 2, 10, 'Evakuasi vertikal (naik) sangat penting untuk selamat dari gelombang.'
  ),
(
    'k6-ipas-07-18', 'k6-ipas-07', 'choose_correct', 'Indonesia langganan bencana karena diapit 3 lempeng besar. Selain lempeng Eurasia dan Indo-Australia, lempeng besar ke-3 yang berada di timur Indonesia adalah...', '["Lempeng Nazca","Lempeng Pasifik","Lempeng Filipina","Lempeng Afrika"]'::jsonb, '"Lempeng Pasifik"'::jsonb, 3, 10, 'Pasifik menumbuk dari timur (Papua, Maluku utara).'
  ),
(
    'k6-ipas-07-19', 'k6-ipas-07', 'choose_correct', 'Mitigasi Bencana adalah...', '["Memberikan bantuan makanan setelah bencana terjadi","Serangkaian upaya untuk mengurangi risiko bencana (seperti sosialisasi, tata ruang, bangunan tahan gempa)","Mencari korban yang hilang","Mendoakan agar bencana tidak terjadi"]'::jsonb, '"Serangkaian upaya untuk mengurangi risiko bencana (seperti sosialisasi, tata ruang, bangunan tahan gempa)"'::jsonb, 3, 10, 'Mitigasi = pengurangan risiko sebelum (tindakan preventif).'
  ),
(
    'k6-ipas-07-20', 'k6-ipas-07', 'choose_correct', 'Angin puting beliung (Tornado kecil) darat sering terjadi masa pancaroba. Cara menyelamatkan diri jika melihat angin puting beliung besar mendekat saat berada di lapangan terbuka adalah...', '["Berlindung di bawah pohon besar yang rindang","Lari bersembunyi di selokan/parit terendah dan tengkurap menutupi kepala","Masuk ke dalam mobil dan diam","Berdiri diam sambil memegang tiang listrik"]'::jsonb, '"Lari bersembunyi di selokan/parit terendah dan tengkurap menutupi kepala"'::jsonb, 3, 10, 'Pohon/tiang bisa tumbang, mobil bisa terlempar. Tempat terendah (parit) paling aman dari puing beterbangan.'
  ),
(
    'k6-ipas-08-01', 'k6-ipas-08', 'choose_correct', 'Salah satu tujuan pembuatan Proyek IPAS di kelas 6 adalah untuk...', '["Bermain-main saja","Menerapkan pengetahuan sains (IPA) dan sosial (IPS) yang sudah dipelajari untuk memecahkan masalah nyata","Menghabiskan waktu libur","Menonton video"]'::jsonb, '"Menerapkan pengetahuan sains (IPA) dan sosial (IPS) yang sudah dipelajari untuk memecahkan masalah nyata"'::jsonb, 1, 10, 'Proyek bertujuan untuk praktik langsung (problem solving).'
  ),
(
    'k6-ipas-08-02', 'k6-ipas-08', 'choose_correct', 'Langkah pertama sebelum memulai proyek (seperti membuat karya daur ulang) adalah...', '["Langsung membuat","Mempresentasikan","Merencanakan dan mencari ide (brainstorming)","Mengevaluasi"]'::jsonb, '"Merencanakan dan mencari ide (brainstorming)"'::jsonb, 1, 10, 'Perencanaan matang menentukan keberhasilan proyek.'
  ),
(
    'k6-ipas-08-03', 'k6-ipas-08', 'choose_correct', 'Barang-barang bekas seperti botol plastik dan kardus dapat dimanfaatkan untuk dibuat mainan atau pot bunga. Kegiatan ini mendukung program...', '["Penghijauan","Reboisasi","Daur ulang (Recycle)","Urbanisasi"]'::jsonb, '"Daur ulang (Recycle)"'::jsonb, 1, 10, 'Mengubah barang bekas jadi benda berguna.'
  ),
(
    'k6-ipas-08-04', 'k6-ipas-08', 'choose_correct', 'Dalam mengerjakan proyek kelompok, sikap yang paling dibutuhkan adalah...', '["Egois (ingin menang sendiri)","Kerja sama dan pembagian tugas yang adil","Saling menyalahkan jika gagal","Mengerjakan semuanya sendirian"]'::jsonb, '"Kerja sama dan pembagian tugas yang adil"'::jsonb, 1, 10, 'Gotong royong kunci proyek kelompok.'
  ),
(
    'k6-ipas-08-05', 'k6-ipas-08', 'choose_correct', 'Saat melakukan percobaan menanam biji kacang hijau di tempat terang dan gelap (Proyek pertumbuhan tanaman), tempat terang dan gelap merupakan...', '["Tujuan penelitian","Alat dan bahan","Perlakuan beda (variabel bebas)","Kesimpulan"]'::jsonb, '"Perlakuan beda (variabel bebas)"'::jsonb, 1, 10, 'Kondisi yang sengaja dibedakan untuk dilihat efeknya.'
  ),
(
    'k6-ipas-08-06', 'k6-ipas-08', 'choose_correct', 'Hasil dari proyek atau penelitian biasanya dituliskan secara urut ke dalam sebuah...', '["Surat pribadi","Laporan Proyek","Buku harian","Puisi"]'::jsonb, '"Laporan Proyek"'::jsonb, 1, 10, 'Laporan berisi tujuan, alat, langkah, hasil, dan kesimpulan.'
  ),
(
    'k6-ipas-08-07', 'k6-ipas-08', 'choose_correct', 'Menunjukkan hasil proyek (misal poster kampanye lingkungan) kepada teman sekelas sambil menjelaskannya di depan kelas disebut...', '["Diskusi","Debat","Presentasi","Wawancara"]'::jsonb, '"Presentasi"'::jsonb, 1, 10, 'Presentasi = menyajikan / memaparkan karya.'
  ),
(
    'k6-ipas-08-08', 'k6-ipas-08', 'choose_correct', 'Jika hasil proyek roket air buatan kelompokmu tidak bisa terbang jauh, apa yang sebaiknya dilakukan?', '["Menangis dan menyerah","Membuangnya","Mencari penyebabnya (evaluasi) dan memperbaikinya","Menyalahkan teman sekelompok"]'::jsonb, '"Mencari penyebabnya (evaluasi) dan memperbaikinya"'::jsonb, 1, 10, 'Evaluasi kegagalan adalah bagian dari belajar (Trial and Error).'
  ),
(
    'k6-ipas-08-09', 'k6-ipas-08', 'choose_correct', 'Membuat pupuk kompos (Proyek IPAS) berguna untuk memecahkan masalah lingkungan terkait...', '["Sampah plastik","Polusi udara asap motor","Sampah organik (daun kering, sisa sayur) yang menumpuk","Air limbah pabrik"]'::jsonb, '"Sampah organik (daun kering, sisa sayur) yang menumpuk"'::jsonb, 1, 10, 'Kompos berasal dari sampah organik.'
  ),
(
    'k6-ipas-08-10', 'k6-ipas-08', 'choose_correct', 'Kampanye menghemat air di sekolah dapat dilakukan dengan proyek membuat...', '["Layang-layang","Poster tempel peringatan menutup kran air","Membuat perahu botol","Menanam pohon"]'::jsonb, '"Poster tempel peringatan menutup kran air"'::jsonb, 1, 10, 'Poster efektif untuk kampanye.'
  ),
(
    'k6-ipas-08-11', 'k6-ipas-08', 'choose_correct', 'Dalam tahapan metode ilmiah (scientific method), setelah merumuskan masalah dan sebelum melakukan eksperimen, kita harus membuat...', '["Laporan","Kesimpulan akhir","Hipotesis (Dugaan sementara)","Presentasi"]'::jsonb, '"Hipotesis (Dugaan sementara)"'::jsonb, 2, 10, 'Hipotesis adalah jawaban sementara yang akan diuji.'
  ),
(
    'k6-ipas-08-12', 'k6-ipas-08', 'choose_correct', 'Pada percobaan membuat kincir air dari sendok plastik, hal yang membuktikan adanya "Perubahan Energi" adalah...', '["Kincir air hanya diam saat kena air","Air dari botol menjadi habis","Pancaran air (energi potensial/gerak) membuat baling-baling kincir berputar (energi kinetik mekanis)","Plastik menjadi basah"]'::jsonb, '"Pancaran air (energi potensial/gerak) membuat baling-baling kincir berputar (energi kinetik mekanis)"'::jsonb, 2, 10, 'Air memutar turbin kincir.'
  ),
(
    'k6-ipas-08-13', 'k6-ipas-08', 'choose_correct', 'Kelompok Budi membuat proyek Penyaring Air Sederhana menggunakan botol bekas, kerikil, pasir, ijuk, dan arang. Fungsi arang dalam alat penyaring air tersebut adalah...', '["Menyaring kotoran besar (daun)","Memberi warna hitam pada air","Menyerap kotoran halus, bau, dan racun agar air lebih jernih","Mendinginkan air"]'::jsonb, '"Menyerap kotoran halus, bau, dan racun agar air lebih jernih"'::jsonb, 2, 10, 'Karbon aktif / arang sifatnya menyerap (adsorpsi) bau dan warna.'
  ),
(
    'k6-ipas-08-14', 'k6-ipas-08', 'choose_correct', 'Proyek Kampanye Hemat Energi listrik akan sangat berdampak pada lingkungan global karena...', '["Menghemat uang jajan ayah","Mengurangi penggunaan bahan bakar fosil di pembangkit listrik sehingga menurunkan polusi dan efek rumah kaca","Membuat lampu lebih awet","Agar rumah tidak kepanasan"]'::jsonb, '"Mengurangi penggunaan bahan bakar fosil di pembangkit listrik sehingga menurunkan polusi dan efek rumah kaca"'::jsonb, 2, 10, 'Dampak besarnya adalah mengurangi emisi karbon pembangkit listrik PLN.'
  ),
(
    'k6-ipas-08-15', 'k6-ipas-08', 'choose_correct', 'Saat kelompokmu menguji ketahanan jembatan stik es krim buatan kalian, jembatan tersebut patah saat diberi beban 1 kg batu. Ini merupakan contoh pengumpulan data...', '["Kualitatif","Kuantitatif","Deskriptif","Asumsi"]'::jsonb, '"Kuantitatif"'::jsonb, 2, 10, 'Kuantitatif karena berupa angka ukur yang jelas (1 kg).'
  ),
(
    'k6-ipas-08-16', 'k6-ipas-08', 'choose_correct', 'Dalam Laporan Proyek, bagian yang membahas teori-teori dasar dari buku pelajaran yang mendukung proyek (misalnya teori tuas untuk proyek membuat katapel) ditulis di bagian...', '["Tujuan Penelitian","Alat dan Bahan","Tinjauan Pustaka / Landasan Teori","Hasil Pengamatan"]'::jsonb, '"Tinjauan Pustaka / Landasan Teori"'::jsonb, 2, 10, 'Berisi teori referensi.'
  ),
(
    'k6-ipas-08-17', 'k6-ipas-08', 'choose_correct', 'Tahapan Refleksi (Reflection) pada akhir proyek artinya...', '["Membuang sisa bahan proyek","Menilai apa yang sudah baik, apa yang kurang, dan pelajaran apa yang didapat selama proyek","Menjual hasil karya","Beristirahat tidur"]'::jsonb, '"Menilai apa yang sudah baik, apa yang kurang, dan pelajaran apa yang didapat selama proyek"'::jsonb, 2, 10, 'Refleksi = merenungkan pengalaman belajar.'
  ),
(
    'k6-ipas-08-18', 'k6-ipas-08', 'choose_correct', 'Sebuah proyek meneliti pengaruh cahaya terhadap arah tumbuh tunas (fototropisme). Tunas A di dalam kotak gelap total. Tunas B di kotak dengan satu lubang cahaya. Tunas A yang gelap merupakan variabel kontrol. Fungsi variabel kontrol adalah...', '["Sebagai pajangan saja","Sebagai pembanding kondisi alami (tanpa perlakuan) untuk melihat jelas efek perlakuan di pot B","Untuk digagalkan tumbuh","Untuk menyerap pupuk lebih banyak"]'::jsonb, '"Sebagai pembanding kondisi alami (tanpa perlakuan) untuk melihat jelas efek perlakuan di pot B"'::jsonb, 3, 10, 'Variabel kontrol/tetap adalah standar baku pembanding eksperimen.'
  ),
(
    'k6-ipas-08-19', 'k6-ipas-08', 'choose_correct', 'Kelompok IPA membuat alat peraga "Gunung Meletus" menggunakan campuran baking soda (soda kue) dan cuka (asam asetat). Busa/gelembung gas yang meluap menyerupai magma erupsi sebenarnya adalah gas...', '["Oksigen (O2)","Karbon Dioksida (CO2)","Helium","Nitrogen"]'::jsonb, '"Karbon Dioksida (CO2)"'::jsonb, 3, 10, 'Reaksi asam cuka + natrium bikarbonat menghasilkan gas CO2.'
  ),
(
    'k6-ipas-08-20', 'k6-ipas-08', 'choose_correct', 'STEM (Science, Technology, Engineering, and Mathematics) adalah pendekatan populer dalam proyek IPA sekolah. Saat siswa mendesain bentuk aerodinamis sayap roket air dari karton agar terbang stabil, siswa tersebut sedang menerapkan unsur...', '["Science (Sains murni)","Mathematics (Matematika)","Engineering (Rekayasa/Teknik)","Technology (Teknologi komputasi)"]'::jsonb, '"Engineering (Rekayasa/Teknik)"'::jsonb, 3, 10, 'Mendesain struktur dan bentuk untuk memecahkan masalah fisika adalah proses Engineering.'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
