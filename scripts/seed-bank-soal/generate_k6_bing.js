const fs = require('fs');

const materials = [
  { id: 'k6-bing-01', judul: 'Arah dan Lokasi' },
  { id: 'k6-bing-02', judul: 'Aktivitas Hari Libur' },
  { id: 'k6-bing-03', judul: 'Transportasi' },
  { id: 'k6-bing-04', judul: 'Meminta Bantuan' },
  { id: 'k6-bing-05', judul: 'Pekerjaan' },
  { id: 'k6-bing-06', judul: 'Hobi' },
  { id: 'k6-bing-07', judul: 'Masa Lampau (Past Tense)' },
  { id: 'k6-bing-08', judul: 'Bagian Tubuh' }
];

const soalData = {
  'k6-bing-01': [
    // 10 Mudah
    { soal: 'Bahasa Inggris dari "Utara" adalah...', pilihan: ['South', 'East', 'North', 'West'], jawaban_benar: 'North', level: 1, explanation: 'North = Utara.' },
    { soal: 'Bahasa Inggris dari "Selatan" adalah...', pilihan: ['South', 'East', 'North', 'West'], jawaban_benar: 'South', level: 1, explanation: 'South = Selatan.' },
    { soal: 'Bahasa Inggris dari "Timur" adalah...', pilihan: ['South', 'East', 'North', 'West'], jawaban_benar: 'East', level: 1, explanation: 'East = Timur.' },
    { soal: 'Bahasa Inggris dari "Barat" adalah...', pilihan: ['South', 'East', 'North', 'West'], jawaban_benar: 'West', level: 1, explanation: 'West = Barat.' },
    { soal: 'Apa arti dari "Turn left"?', pilihan: ['Belok kanan', 'Belok kiri', 'Lurus terus', 'Berhenti'], jawaban_benar: 'Belok kiri', level: 1, explanation: 'Turn left = Belok kiri.' },
    { soal: 'Apa arti dari "Turn right"?', pilihan: ['Belok kanan', 'Belok kiri', 'Lurus terus', 'Berhenti'], jawaban_benar: 'Belok kanan', level: 1, explanation: 'Turn right = Belok kanan.' },
    { soal: 'Apa arti dari "Go straight"?', pilihan: ['Belok kanan', 'Belok kiri', 'Lurus terus', 'Berhenti'], jawaban_benar: 'Lurus terus', level: 1, explanation: 'Go straight = Lurus terus.' },
    { soal: 'Kata "Between" artinya...', pilihan: ['Di depan', 'Di belakang', 'Di antara', 'Di sebelah'], jawaban_benar: 'Di antara', level: 1, explanation: 'Between = Di antara dua benda.' },
    { soal: 'Kata "Beside" artinya...', pilihan: ['Di depan', 'Di belakang', 'Di antara', 'Di sebelah / Di samping'], jawaban_benar: 'Di sebelah / Di samping', level: 1, explanation: 'Beside = Di sebelah/samping.' },
    { soal: 'Kata "Opposite" artinya...', pilihan: ['Berseberangan / Berhadapan', 'Di belakang', 'Di antara', 'Di dalam'], jawaban_benar: 'Berseberangan / Berhadapan', level: 1, explanation: 'Opposite = Berseberangan.' },
    // 7 Sedang
    { soal: 'Kalimat "The bank is between the post office and the school" artinya...', pilihan: ['Bank ada di depan kantor pos dan sekolah', 'Bank ada di antara kantor pos dan sekolah', 'Bank ada di belakang kantor pos dan sekolah', 'Bank ada di samping sekolah'], jawaban_benar: 'Bank ada di antara kantor pos dan sekolah', level: 2, explanation: 'Between = di antara.' },
    { soal: 'Budi: "Excuse me, where is the hospital?"\nAli: "It is ... the police station." (berseberangan)', pilihan: ['between', 'next to', 'opposite', 'behind'], jawaban_benar: 'opposite', level: 2, explanation: 'Opposite = berseberangan.' },
    { soal: 'T-junction dalam bahasa Indonesia berarti...', pilihan: ['Perempatan', 'Pertigaan', 'Bundaran', 'Jalan buntu'], jawaban_benar: 'Pertigaan', level: 2, explanation: 'T-junction = Pertigaan (membentuk huruf T).' },
    { soal: 'Crossroad dalam bahasa Indonesia berarti...', pilihan: ['Perempatan', 'Pertigaan', 'Bundaran', 'Jalan buntu'], jawaban_benar: 'Perempatan', level: 2, explanation: 'Crossroad / intersection = Perempatan.' },
    { soal: 'Roundabout dalam bahasa Indonesia berarti...', pilihan: ['Perempatan', 'Pertigaan', 'Bundaran', 'Jalan tol'], jawaban_benar: 'Bundaran', level: 2, explanation: 'Roundabout = Bundaran.' },
    { soal: 'Jika kamu melihat rambu lalu lintas bertuliskan "Stop", apa yang harus kamu lakukan?', pilihan: ['Jalan terus', 'Belok kiri', 'Berhenti', 'Belok kanan'], jawaban_benar: 'Berhenti', level: 2, explanation: 'Stop = Berhenti.' },
    { soal: 'Jika ada orang bertanya: "Could you tell me the way to the library?", artinya dia sedang meminta...', pilihan: ['Uang', 'Buku', 'Petunjuk arah ke perpustakaan', 'Makanan'], jawaban_benar: 'Petunjuk arah ke perpustakaan', level: 2, explanation: '"The way to..." = petunjuk jalan/arah ke...' },
    // 3 Sukar
    { soal: 'A: "Excuse me, how can I get to the museum?"\nB: "Go straight ahead, then ... at the T-junction. The museum is on your right."', pilihan: ['turn left', 'turn around', 'turn down', 'turn off'], jawaban_benar: 'turn left', level: 3, explanation: 'Di pertigaan kita bisa belok kiri (turn left) atau kanan (turn right).' },
    { soal: 'What is the opposite of "North-East"?', pilihan: ['South-West', 'North-West', 'South-East', 'West'], jawaban_benar: 'South-West', level: 3, explanation: 'Timur Laut berlawanan dengan Barat Daya (South-West).' },
    { soal: '"The hospital is located at the corner of Maple Street and Oak Avenue." "At the corner of" artinya...', pilihan: ['Di tengah-tengah', 'Di ujung / Di sudut', 'Di seberang', 'Di belakang'], jawaban_benar: 'Di ujung / Di sudut', level: 3, explanation: 'At the corner = Di sudut/pojok.' }
  ],
  'k6-bing-02': [
    // 10 Mudah
    { soal: 'Bahasa Inggris dari "Hari libur" adalah...', pilihan: ['Weekday', 'Holiday', 'Workday', 'School day'], jawaban_benar: 'Holiday', level: 1, explanation: 'Holiday = Hari libur.' },
    { soal: 'Apa arti dari kata "Beach"?', pilihan: ['Gunung', 'Danau', 'Pantai', 'Hutan'], jawaban_benar: 'Pantai', level: 1, explanation: 'Beach = Pantai.' },
    { soal: 'Apa arti dari kata "Mountain"?', pilihan: ['Gunung', 'Danau', 'Pantai', 'Sungai'], jawaban_benar: 'Gunung', level: 1, explanation: 'Mountain = Gunung.' },
    { soal: 'Kata kerja untuk "Berenang" adalah...', pilihan: ['Running', 'Reading', 'Swimming', 'Cooking'], jawaban_benar: 'Swimming', level: 1, explanation: 'Swim/swimming = berenang.' },
    { soal: 'I went to the ... to see many animals. (Saya pergi ke ... untuk melihat banyak hewan)', pilihan: ['Zoo', 'Hospital', 'Bank', 'Post office'], jawaban_benar: 'Zoo', level: 1, explanation: 'Zoo = Kebun binatang.' },
    { soal: 'We can play sand and build a sandcastle at the...', pilihan: ['Mountain', 'Beach', 'Museum', 'Library'], jawaban_benar: 'Beach', level: 1, explanation: 'Bermain pasir (sand) dan istana pasir (sandcastle) dilakukan di pantai (beach).' },
    { soal: 'Museum dalam bahasa Indonesia berarti...', pilihan: ['Perpustakaan', 'Museum', 'Rumah sakit', 'Taman'], jawaban_benar: 'Museum', level: 1, explanation: 'Museum = Museum (tempat menyimpan benda bersejarah).' },
    { soal: 'Amusement park artinya...', pilihan: ['Taman bermain / Taman hiburan', 'Kebun binatang', 'Pantai', 'Gunung'], jawaban_benar: 'Taman bermain / Taman hiburan', level: 1, explanation: 'Amusement park = Taman hiburan (seperti Dufan).' },
    { soal: 'Apa yang biasanya kamu bawa saat pergi ke pantai?', pilihan: ['Jacket and gloves', 'Swimsuit and sunglasses', 'Books and pencil', 'Laptop'], jawaban_benar: 'Swimsuit and sunglasses', level: 1, explanation: 'Pakaian renang (swimsuit) dan kacamata hitam (sunglasses).' },
    { soal: 'Apa bahasa Inggrisnya "Berkemah"?', pilihan: ['Swimming', 'Camping', 'Reading', 'Fishing'], jawaban_benar: 'Camping', level: 1, explanation: 'Camping = Berkemah.' },
    // 7 Sedang
    { soal: 'My family and I went to the countryside to enjoy the fresh air. "Countryside" artinya...', pilihan: ['Pedesaan', 'Perkotaan', 'Pantai', 'Gunung'], jawaban_benar: 'Pedesaan', level: 2, explanation: 'Countryside = Pedesaan.' },
    { soal: 'During the holiday, I ... my grandparents in the village.', pilihan: ['visited', 'visiting', 'visit', 'visits'], jawaban_benar: 'visited', level: 2, explanation: 'Bercerita masa liburan (past tense), gunakan Verb 2 (visited).' },
    { soal: 'We took a lot of ... with our camera at the Borobudur temple.', pilihan: ['books', 'pictures', 'food', 'money'], jawaban_benar: 'pictures', level: 2, explanation: 'Mengambil gambar/foto = take pictures.' },
    { soal: 'I bought some ... for my friends as a memory from Bali.', pilihan: ['vegetables', 'souvenirs', 'tickets', 'shoes'], jawaban_benar: 'souvenirs', level: 2, explanation: 'Souvenir = oleh-oleh / cenderamata.' },
    { soal: 'If you want to read old books and learn history, you should go to the...', pilihan: ['Market', 'Zoo', 'Museum', 'Restaurant'], jawaban_benar: 'Museum', level: 2, explanation: 'Museum tempat belajar sejarah dan melihat barang kuno.' },
    { soal: 'What did you do last holiday? I ... fishing with my father.', pilihan: ['go', 'went', 'going', 'goes'], jawaban_benar: 'went', level: 2, explanation: 'Past tense dari "go" adalah "went".' },
    { soal: 'To go to an island across the sea, we usually take a...', pilihan: ['Train', 'Bus', 'Ship / Boat', 'Bicycle'], jawaban_benar: 'Ship / Boat', level: 2, explanation: 'Menyeberang laut menggunakan kapal (ship) atau perahu (boat).' },
    // 3 Sukar
    { soal: 'Arrange these words into a good sentence: (1) holiday - (2) wonderful - (3) had - (4) I - (5) a', pilihan: ['4 - 3 - 5 - 2 - 1', '4 - 3 - 2 - 1 - 5', '1 - 3 - 4 - 5 - 2', '2 - 1 - 4 - 3 - 5'], jawaban_benar: '4 - 3 - 5 - 2 - 1', level: 3, explanation: 'I (4) had (3) a (5) wonderful (2) holiday (1).' },
    { soal: 'Read the text: "Last Sunday, Rani went to the botanical garden. She saw many kinds of plants and flowers." Where did Rani go?', pilihan: ['To the zoo', 'To the beach', 'To the botanical garden', 'To the museum'], jawaban_benar: 'To the botanical garden', level: 3, explanation: 'Botanical garden = Kebun raya (tempat melihat tanaman/bunga).' },
    { soal: '"The scenery from the top of the mountain was breathtaking." The synonym of "breathtaking" is...', pilihan: ['Ugly', 'Boring', 'Very beautiful / amazing', 'Scary'], jawaban_benar: 'Very beautiful / amazing', level: 3, explanation: 'Breathtaking = sangat indah / memukau.' }
  ],
  'k6-bing-03': [
    // 10 Mudah
    { soal: 'Apa bahasa Inggris dari "Mobil"?', pilihan: ['Bus', 'Car', 'Train', 'Bicycle'], jawaban_benar: 'Car', level: 1, explanation: 'Car = Mobil.' },
    { soal: 'Apa bahasa Inggris dari "Sepeda"?', pilihan: ['Motorcycle', 'Car', 'Bicycle / Bike', 'Train'], jawaban_benar: 'Bicycle / Bike', level: 1, explanation: 'Bicycle = Sepeda.' },
    { soal: 'Apa bahasa Inggris dari "Pesawat terbang"?', pilihan: ['Ship', 'Train', 'Airplane', 'Helicopter'], jawaban_benar: 'Airplane', level: 1, explanation: 'Airplane / Plane = Pesawat terbang.' },
    { soal: 'Apa bahasa Inggris dari "Kapal laut"?', pilihan: ['Ship', 'Boat', 'Train', 'Car'], jawaban_benar: 'Ship', level: 1, explanation: 'Ship = Kapal laut besar. Boat = Perahu.' },
    { soal: 'Apa bahasa Inggris dari "Kereta api"?', pilihan: ['Bus', 'Train', 'Truck', 'Motorcycle'], jawaban_benar: 'Train', level: 1, explanation: 'Train = Kereta api.' },
    { soal: 'Kendaraan yang memiliki dua roda dan menggunakan mesin adalah...', pilihan: ['Bicycle', 'Car', 'Motorcycle', 'Train'], jawaban_benar: 'Motorcycle', level: 1, explanation: 'Motorcycle = Sepeda motor.' },
    { soal: 'Kendaraan panjang yang membawa banyak penumpang di jalan raya adalah...', pilihan: ['Car', 'Bicycle', 'Bus', 'Truck'], jawaban_benar: 'Bus', level: 1, explanation: 'Bus membawa banyak penumpang di jalan darat.' },
    { soal: 'Orang yang mengemudikan pesawat terbang disebut...', pilihan: ['Driver', 'Pilot', 'Sailor', 'Captain'], jawaban_benar: 'Pilot', level: 1, explanation: 'Pilot mengemudikan pesawat.' },
    { soal: 'Orang yang mengemudikan mobil atau bus disebut...', pilihan: ['Driver', 'Pilot', 'Sailor', 'Captain'], jawaban_benar: 'Driver', level: 1, explanation: 'Driver = Sopir/Pengemudi.' },
    { soal: 'Orang yang mengemudikan kapal laut disebut...', pilihan: ['Driver', 'Pilot', 'Captain / Sailor', 'Engineer'], jawaban_benar: 'Captain / Sailor', level: 1, explanation: 'Captain (Kapten kapal) atau Sailor (Pelaut).' },
    // 7 Sedang
    { soal: 'Dimanakah kamu bisa naik kereta api?', pilihan: ['Airport', 'Harbor', 'Railway station', 'Bus stop'], jawaban_benar: 'Railway station', level: 2, explanation: 'Railway station = Stasiun kereta api.' },
    { soal: 'Dimanakah kamu bisa naik pesawat terbang?', pilihan: ['Airport', 'Harbor', 'Railway station', 'Bus station'], jawaban_benar: 'Airport', level: 2, explanation: 'Airport = Bandara.' },
    { soal: 'Dimanakah kamu bisa naik kapal laut?', pilihan: ['Airport', 'Harbor / Port', 'Railway station', 'Bus stop'], jawaban_benar: 'Harbor / Port', level: 2, explanation: 'Harbor / Port = Pelabuhan.' },
    { soal: 'Kendaraan apa yang bergerak di bawah air?', pilihan: ['Helicopter', 'Submarine', 'Ferry', 'Yacht'], jawaban_benar: 'Submarine', level: 2, explanation: 'Submarine = Kapal selam.' },
    { soal: 'A ... is used to carry sick or injured people to the hospital.', pilihan: ['Police car', 'Fire engine', 'Ambulance', 'Taxi'], jawaban_benar: 'Ambulance', level: 2, explanation: 'Ambulance membawa orang sakit ke rumah sakit.' },
    { soal: 'A ... is used by firefighters to put out fires.', pilihan: ['Police car', 'Fire engine / Fire truck', 'Ambulance', 'Bus'], jawaban_benar: 'Fire engine / Fire truck', level: 2, explanation: 'Fire engine = Mobil pemadam kebakaran.' },
    { soal: '"How do you go to school?" "I go to school ... bus."', pilihan: ['in', 'on', 'by', 'at'], jawaban_benar: 'by', level: 2, explanation: 'By bus = naik bus (menggunakan alat transportasi).' },
    // 3 Sukar
    { soal: 'Which one is a traditional transportation in Indonesia?', pilihan: ['Subway', 'Pedicab (Becak)', 'Monorail', 'Bullet train'], jawaban_benar: 'Pedicab (Becak)', level: 3, explanation: 'Pedicab = Becak.' },
    { soal: 'If you want to cross a river with a car, you should take a...', pilihan: ['Submarine', 'Canoe', 'Ferry', 'Yacht'], jawaban_benar: 'Ferry', level: 3, explanation: 'Ferry = Kapal penyeberangan (bisa memuat mobil).' },
    { soal: 'Arrange: (1) school - (2) usually - (3) I - (4) by - (5) go to - (6) bicycle', pilihan: ['3 - 2 - 5 - 1 - 4 - 6', '3 - 5 - 2 - 1 - 4 - 6', '2 - 3 - 5 - 1 - 4 - 6', '3 - 2 - 1 - 5 - 4 - 6'], jawaban_benar: '3 - 2 - 5 - 1 - 4 - 6', level: 3, explanation: 'I (3) usually (2) go to (5) school (1) by (4) bicycle (6).' }
  ],
  'k6-bing-04': [
    // 10 Mudah
    { soal: 'Kalimat mana yang digunakan untuk meminta bantuan?', pilihan: ['Can you help me, please?', 'I am helping you.', 'Do you want to help?', 'I don\'t need help.'], jawaban_benar: 'Can you help me, please?', level: 1, explanation: 'Can you help me = Bisakah kamu menolong saya.' },
    { soal: 'Apa respon yang sopan jika kamu BISA membantu seseorang?', pilihan: ['No, I can\'t.', 'Of course. / Sure.', 'I am busy.', 'Go away.'], jawaban_benar: 'Of course. / Sure.', level: 1, explanation: 'Of course / Sure = Tentu saja.' },
    { soal: 'Apa respon yang sopan jika kamu TIDAK BISA membantu seseorang?', pilihan: ['No way!', 'I don\'t care.', 'I am sorry, I can\'t. I am busy.', 'Do it yourself.'], jawaban_benar: 'I am sorry, I can\'t. I am busy.', level: 1, explanation: 'Minta maaf dulu lalu berikan alasan.' },
    { soal: 'Jika kamu kepanasan dan ingin seseorang membuka jendela, kamu bilang...', pilihan: ['Close the door, please.', 'Could you open the window, please?', 'Turn off the fan.', 'Open the book.'], jawaban_benar: 'Could you open the window, please?', level: 1, explanation: 'Open the window = Buka jendela.' },
    { soal: 'Jika ruangan gelap, kamu bisa meminta tolong dengan mengatakan...', pilihan: ['Could you turn on the light, please?', 'Could you turn off the light, please?', 'Close the window.', 'Open the door.'], jawaban_benar: 'Could you turn on the light, please?', level: 1, explanation: 'Turn on the light = Nyalakan lampu.' },
    { soal: 'Jika kamu ingin meminjam pensil temanmu, kamu bilang...', pilihan: ['May I borrow your pencil, please?', 'Can I buy your pencil?', 'Give me your pen!', 'I have a pencil.'], jawaban_benar: 'May I borrow your pencil, please?', level: 1, explanation: 'Borrow = meminjam.' },
    { soal: '"Would you mind cleaning the whiteboard?" artinya...', pilihan: ['Maukah kamu menghapus papan tulis?', 'Maukah kamu menulis di papan tulis?', 'Tolong bawa papan tulis ini.', 'Jangan hapus papan tulis.'], jawaban_benar: 'Maukah kamu menghapus papan tulis?', level: 1, explanation: 'Clean the whiteboard = menghapus/membersihkan papan tulis.' },
    { soal: '"Could you pass me the salt, please?" Kata "pass" artinya...', pilihan: ['Membuang', 'Membeli', 'Mengoper / Mengambilkan', 'Memakan'], jawaban_benar: 'Mengoper / Mengambilkan', level: 1, explanation: 'Pass me = operkan ke saya / ambilkan.' },
    { soal: 'Setelah seseorang membantu kita, kita harus mengucapkan...', pilihan: ['Sorry', 'Thank you', 'You are welcome', 'Never mind'], jawaban_benar: 'Thank you', level: 1, explanation: 'Thank you = Terima kasih.' },
    { soal: 'Jika seseorang mengucapkan "Thank you", kita menjawab...', pilihan: ['Sorry', 'Thank you', 'You are welcome', 'Excuse me'], jawaban_benar: 'You are welcome', level: 1, explanation: 'You are welcome = Sama-sama.' },
    // 7 Sedang
    { soal: 'A: "It is very cold here. ..." \nB: "Sure, no problem."\nKalimat yang tepat untuk A adalah...', pilihan: ['Could you turn on the fan, please?', 'Could you close the window, please?', 'Could you open the door, please?', 'Could you turn on the AC, please?'], jawaban_benar: 'Could you close the window, please?', level: 2, explanation: 'Kedinginan -> minta tutup jendela (close the window).' },
    { soal: 'A: "Could you lend me your dictionary?"\nB: "... I am using it right now."\nRespon B yang tepat adalah...', pilihan: ['Yes, of course.', 'Sure, here it is.', 'I am sorry, I can\'t.', 'Thank you.'], jawaban_benar: 'I am sorry, I can\'t.', level: 2, explanation: 'B sedang memakainya, jadi tidak bisa meminjamkan (I am sorry, I can\'t).' },
    { soal: 'Budi membawa banyak buku dan terlihat kesulitan. Kamu ingin MENAWARKAN bantuan. Kamu bilang...', pilihan: ['Can you help me?', 'May I help you?', 'Don\'t bring the books.', 'Can I borrow your books?'], jawaban_benar: 'May I help you?', level: 2, explanation: 'May I help you = Bolehkah saya membantumu? (Menawarkan bantuan).' },
    { soal: '"Would you mind ... the door?" (Pilih kata kerja yang tepat)', pilihan: ['open', 'opens', 'opening', 'opened'], jawaban_benar: 'opening', level: 2, explanation: 'Setelah "Would you mind" selalu diikuti V-ing (opening).' },
    { soal: '"Could you ... me the dictionary?" (Pilih kata kerja yang tepat)', pilihan: ['pass', 'passing', 'passes', 'passed'], jawaban_benar: 'pass', level: 2, explanation: 'Setelah modals (Could/Can) diikuti Verb dasar (pass).' },
    { soal: 'Mom: "..., please?"\nSon: "Alright, Mom. I\'ll do it." (Membantu mencuci piring)', pilihan: ['Can you watch TV', 'Could you wash the dishes', 'Would you mind playing games', 'Can you sweep the floor'], jawaban_benar: 'Could you wash the dishes', level: 2, explanation: 'Wash the dishes = mencuci piring.' },
    { soal: 'A: "Can you help me lift this heavy box?"\nB: "..." (Setuju membantu)', pilihan: ['No, thanks.', 'Certainly.', 'I\'m sorry.', 'Never mind.'], jawaban_benar: 'Certainly.', level: 2, explanation: 'Certainly = Tentu saja.' },
    // 3 Sukar
    { soal: 'You are at a restaurant and you drop your spoon. How do you ask the waiter for a new one?', pilihan: ['Give me a spoon!', 'I drop my spoon.', 'Could you bring me another spoon, please?', 'Where is the spoon?'], jawaban_benar: 'Could you bring me another spoon, please?', level: 3, explanation: 'Permintaan yang sopan untuk meminta sendok baru.' },
    { soal: 'A: "Would you mind helping me with my math homework?"\nB: "Not at all."\nApa maksud dari ucapan B?', pilihan: ['B tidak mau membantu.', 'B keberatan membantu.', 'B tidak keberatan dan mau membantu.', 'B tidak bisa matematika.'], jawaban_benar: 'B tidak keberatan dan mau membantu.', level: 3, explanation: '"Not at all" sebagai jawaban "Would you mind" berarti "Sama sekali tidak (keberatan)", jadi ia mau.' },
    { soal: 'Arrange these words: (1) me - (2) you - (3) the - (4) pass - (5) could - (6) salt - (7) please?', pilihan: ['5 - 2 - 4 - 1 - 3 - 6 - 7', '5 - 1 - 4 - 2 - 3 - 6 - 7', '2 - 5 - 4 - 1 - 3 - 6 - 7', '4 - 1 - 3 - 6 - 5 - 2 - 7'], jawaban_benar: '5 - 2 - 4 - 1 - 3 - 6 - 7', level: 3, explanation: 'Could (5) you (2) pass (4) me (1) the (3) salt (6) please (7)?' }
  ]
};

let sql = `
-- Migration: 074_seed_k6_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bing-01 sampai 04 (Batch 1)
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

fs.writeFileSync('supabase/migrations/074_seed_k6_bing_all.sql', sql);
console.log('Seed file generated: supabase/migrations/074_seed_k6_bing_all.sql (Batch 1 k6-bing)');
