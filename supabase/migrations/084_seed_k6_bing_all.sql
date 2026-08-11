
-- Migration: 074_seed_k6_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bing-01 sampai 04 (Batch 1)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-bing-01-01', 'k6-bing-01', 'choose_correct', 'Bahasa Inggris dari "Utara" adalah...', '["South","East","North","West"]'::jsonb, '"North"'::jsonb, 1, 10, 'North = Utara.'
  ),
(
    'k6-bing-01-02', 'k6-bing-01', 'choose_correct', 'Bahasa Inggris dari "Selatan" adalah...', '["South","East","North","West"]'::jsonb, '"South"'::jsonb, 1, 10, 'South = Selatan.'
  ),
(
    'k6-bing-01-03', 'k6-bing-01', 'choose_correct', 'Bahasa Inggris dari "Timur" adalah...', '["South","East","North","West"]'::jsonb, '"East"'::jsonb, 1, 10, 'East = Timur.'
  ),
(
    'k6-bing-01-04', 'k6-bing-01', 'choose_correct', 'Bahasa Inggris dari "Barat" adalah...', '["South","East","North","West"]'::jsonb, '"West"'::jsonb, 1, 10, 'West = Barat.'
  ),
(
    'k6-bing-01-05', 'k6-bing-01', 'choose_correct', 'Apa arti dari "Turn left"?', '["Belok kanan","Belok kiri","Lurus terus","Berhenti"]'::jsonb, '"Belok kiri"'::jsonb, 1, 10, 'Turn left = Belok kiri.'
  ),
(
    'k6-bing-01-06', 'k6-bing-01', 'choose_correct', 'Apa arti dari "Turn right"?', '["Belok kanan","Belok kiri","Lurus terus","Berhenti"]'::jsonb, '"Belok kanan"'::jsonb, 1, 10, 'Turn right = Belok kanan.'
  ),
(
    'k6-bing-01-07', 'k6-bing-01', 'choose_correct', 'Apa arti dari "Go straight"?', '["Belok kanan","Belok kiri","Lurus terus","Berhenti"]'::jsonb, '"Lurus terus"'::jsonb, 1, 10, 'Go straight = Lurus terus.'
  ),
(
    'k6-bing-01-08', 'k6-bing-01', 'choose_correct', 'Kata "Between" artinya...', '["Di depan","Di belakang","Di antara","Di sebelah"]'::jsonb, '"Di antara"'::jsonb, 1, 10, 'Between = Di antara dua benda.'
  ),
(
    'k6-bing-01-09', 'k6-bing-01', 'choose_correct', 'Kata "Beside" artinya...', '["Di depan","Di belakang","Di antara","Di sebelah / Di samping"]'::jsonb, '"Di sebelah / Di samping"'::jsonb, 1, 10, 'Beside = Di sebelah/samping.'
  ),
(
    'k6-bing-01-10', 'k6-bing-01', 'choose_correct', 'Kata "Opposite" artinya...', '["Berseberangan / Berhadapan","Di belakang","Di antara","Di dalam"]'::jsonb, '"Berseberangan / Berhadapan"'::jsonb, 1, 10, 'Opposite = Berseberangan.'
  ),
(
    'k6-bing-01-11', 'k6-bing-01', 'choose_correct', 'Kalimat "The bank is between the post office and the school" artinya...', '["Bank ada di depan kantor pos dan sekolah","Bank ada di antara kantor pos dan sekolah","Bank ada di belakang kantor pos dan sekolah","Bank ada di samping sekolah"]'::jsonb, '"Bank ada di antara kantor pos dan sekolah"'::jsonb, 2, 10, 'Between = di antara.'
  ),
(
    'k6-bing-01-12', 'k6-bing-01', 'choose_correct', 'Budi: "Excuse me, where is the hospital?"
Ali: "It is ... the police station." (berseberangan)', '["between","next to","opposite","behind"]'::jsonb, '"opposite"'::jsonb, 2, 10, 'Opposite = berseberangan.'
  ),
(
    'k6-bing-01-13', 'k6-bing-01', 'choose_correct', 'T-junction dalam bahasa Indonesia berarti...', '["Perempatan","Pertigaan","Bundaran","Jalan buntu"]'::jsonb, '"Pertigaan"'::jsonb, 2, 10, 'T-junction = Pertigaan (membentuk huruf T).'
  ),
(
    'k6-bing-01-14', 'k6-bing-01', 'choose_correct', 'Crossroad dalam bahasa Indonesia berarti...', '["Perempatan","Pertigaan","Bundaran","Jalan buntu"]'::jsonb, '"Perempatan"'::jsonb, 2, 10, 'Crossroad / intersection = Perempatan.'
  ),
(
    'k6-bing-01-15', 'k6-bing-01', 'choose_correct', 'Roundabout dalam bahasa Indonesia berarti...', '["Perempatan","Pertigaan","Bundaran","Jalan tol"]'::jsonb, '"Bundaran"'::jsonb, 2, 10, 'Roundabout = Bundaran.'
  ),
(
    'k6-bing-01-16', 'k6-bing-01', 'choose_correct', 'Jika kamu melihat rambu lalu lintas bertuliskan "Stop", apa yang harus kamu lakukan?', '["Jalan terus","Belok kiri","Berhenti","Belok kanan"]'::jsonb, '"Berhenti"'::jsonb, 2, 10, 'Stop = Berhenti.'
  ),
(
    'k6-bing-01-17', 'k6-bing-01', 'choose_correct', 'Jika ada orang bertanya: "Could you tell me the way to the library?", artinya dia sedang meminta...', '["Uang","Buku","Petunjuk arah ke perpustakaan","Makanan"]'::jsonb, '"Petunjuk arah ke perpustakaan"'::jsonb, 2, 10, '"The way to..." = petunjuk jalan/arah ke...'
  ),
(
    'k6-bing-01-18', 'k6-bing-01', 'choose_correct', 'A: "Excuse me, how can I get to the museum?"
B: "Go straight ahead, then ... at the T-junction. The museum is on your right."', '["turn left","turn around","turn down","turn off"]'::jsonb, '"turn left"'::jsonb, 3, 10, 'Di pertigaan kita bisa belok kiri (turn left) atau kanan (turn right).'
  ),
(
    'k6-bing-01-19', 'k6-bing-01', 'choose_correct', 'What is the opposite of "North-East"?', '["South-West","North-West","South-East","West"]'::jsonb, '"South-West"'::jsonb, 3, 10, 'Timur Laut berlawanan dengan Barat Daya (South-West).'
  ),
(
    'k6-bing-01-20', 'k6-bing-01', 'choose_correct', '"The hospital is located at the corner of Maple Street and Oak Avenue." "At the corner of" artinya...', '["Di tengah-tengah","Di ujung / Di sudut","Di seberang","Di belakang"]'::jsonb, '"Di ujung / Di sudut"'::jsonb, 3, 10, 'At the corner = Di sudut/pojok.'
  ),
(
    'k6-bing-02-01', 'k6-bing-02', 'choose_correct', 'Bahasa Inggris dari "Hari libur" adalah...', '["Weekday","Holiday","Workday","School day"]'::jsonb, '"Holiday"'::jsonb, 1, 10, 'Holiday = Hari libur.'
  ),
(
    'k6-bing-02-02', 'k6-bing-02', 'choose_correct', 'Apa arti dari kata "Beach"?', '["Gunung","Danau","Pantai","Hutan"]'::jsonb, '"Pantai"'::jsonb, 1, 10, 'Beach = Pantai.'
  ),
(
    'k6-bing-02-03', 'k6-bing-02', 'choose_correct', 'Apa arti dari kata "Mountain"?', '["Gunung","Danau","Pantai","Sungai"]'::jsonb, '"Gunung"'::jsonb, 1, 10, 'Mountain = Gunung.'
  ),
(
    'k6-bing-02-04', 'k6-bing-02', 'choose_correct', 'Kata kerja untuk "Berenang" adalah...', '["Running","Reading","Swimming","Cooking"]'::jsonb, '"Swimming"'::jsonb, 1, 10, 'Swim/swimming = berenang.'
  ),
(
    'k6-bing-02-05', 'k6-bing-02', 'choose_correct', 'I went to the ... to see many animals. (Saya pergi ke ... untuk melihat banyak hewan)', '["Zoo","Hospital","Bank","Post office"]'::jsonb, '"Zoo"'::jsonb, 1, 10, 'Zoo = Kebun binatang.'
  ),
(
    'k6-bing-02-06', 'k6-bing-02', 'choose_correct', 'We can play sand and build a sandcastle at the...', '["Mountain","Beach","Museum","Library"]'::jsonb, '"Beach"'::jsonb, 1, 10, 'Bermain pasir (sand) dan istana pasir (sandcastle) dilakukan di pantai (beach).'
  ),
(
    'k6-bing-02-07', 'k6-bing-02', 'choose_correct', 'Museum dalam bahasa Indonesia berarti...', '["Perpustakaan","Museum","Rumah sakit","Taman"]'::jsonb, '"Museum"'::jsonb, 1, 10, 'Museum = Museum (tempat menyimpan benda bersejarah).'
  ),
(
    'k6-bing-02-08', 'k6-bing-02', 'choose_correct', 'Amusement park artinya...', '["Taman bermain / Taman hiburan","Kebun binatang","Pantai","Gunung"]'::jsonb, '"Taman bermain / Taman hiburan"'::jsonb, 1, 10, 'Amusement park = Taman hiburan (seperti Dufan).'
  ),
(
    'k6-bing-02-09', 'k6-bing-02', 'choose_correct', 'Apa yang biasanya kamu bawa saat pergi ke pantai?', '["Jacket and gloves","Swimsuit and sunglasses","Books and pencil","Laptop"]'::jsonb, '"Swimsuit and sunglasses"'::jsonb, 1, 10, 'Pakaian renang (swimsuit) dan kacamata hitam (sunglasses).'
  ),
(
    'k6-bing-02-10', 'k6-bing-02', 'choose_correct', 'Apa bahasa Inggrisnya "Berkemah"?', '["Swimming","Camping","Reading","Fishing"]'::jsonb, '"Camping"'::jsonb, 1, 10, 'Camping = Berkemah.'
  ),
(
    'k6-bing-02-11', 'k6-bing-02', 'choose_correct', 'My family and I went to the countryside to enjoy the fresh air. "Countryside" artinya...', '["Pedesaan","Perkotaan","Pantai","Gunung"]'::jsonb, '"Pedesaan"'::jsonb, 2, 10, 'Countryside = Pedesaan.'
  ),
(
    'k6-bing-02-12', 'k6-bing-02', 'choose_correct', 'During the holiday, I ... my grandparents in the village.', '["visited","visiting","visit","visits"]'::jsonb, '"visited"'::jsonb, 2, 10, 'Bercerita masa liburan (past tense), gunakan Verb 2 (visited).'
  ),
(
    'k6-bing-02-13', 'k6-bing-02', 'choose_correct', 'We took a lot of ... with our camera at the Borobudur temple.', '["books","pictures","food","money"]'::jsonb, '"pictures"'::jsonb, 2, 10, 'Mengambil gambar/foto = take pictures.'
  ),
(
    'k6-bing-02-14', 'k6-bing-02', 'choose_correct', 'I bought some ... for my friends as a memory from Bali.', '["vegetables","souvenirs","tickets","shoes"]'::jsonb, '"souvenirs"'::jsonb, 2, 10, 'Souvenir = oleh-oleh / cenderamata.'
  ),
(
    'k6-bing-02-15', 'k6-bing-02', 'choose_correct', 'If you want to read old books and learn history, you should go to the...', '["Market","Zoo","Museum","Restaurant"]'::jsonb, '"Museum"'::jsonb, 2, 10, 'Museum tempat belajar sejarah dan melihat barang kuno.'
  ),
(
    'k6-bing-02-16', 'k6-bing-02', 'choose_correct', 'What did you do last holiday? I ... fishing with my father.', '["go","went","going","goes"]'::jsonb, '"went"'::jsonb, 2, 10, 'Past tense dari "go" adalah "went".'
  ),
(
    'k6-bing-02-17', 'k6-bing-02', 'choose_correct', 'To go to an island across the sea, we usually take a...', '["Train","Bus","Ship / Boat","Bicycle"]'::jsonb, '"Ship / Boat"'::jsonb, 2, 10, 'Menyeberang laut menggunakan kapal (ship) atau perahu (boat).'
  ),
(
    'k6-bing-02-18', 'k6-bing-02', 'choose_correct', 'Arrange these words into a good sentence: (1) holiday - (2) wonderful - (3) had - (4) I - (5) a', '["4 - 3 - 5 - 2 - 1","4 - 3 - 2 - 1 - 5","1 - 3 - 4 - 5 - 2","2 - 1 - 4 - 3 - 5"]'::jsonb, '"4 - 3 - 5 - 2 - 1"'::jsonb, 3, 10, 'I (4) had (3) a (5) wonderful (2) holiday (1).'
  ),
(
    'k6-bing-02-19', 'k6-bing-02', 'choose_correct', 'Read the text: "Last Sunday, Rani went to the botanical garden. She saw many kinds of plants and flowers." Where did Rani go?', '["To the zoo","To the beach","To the botanical garden","To the museum"]'::jsonb, '"To the botanical garden"'::jsonb, 3, 10, 'Botanical garden = Kebun raya (tempat melihat tanaman/bunga).'
  ),
(
    'k6-bing-02-20', 'k6-bing-02', 'choose_correct', '"The scenery from the top of the mountain was breathtaking." The synonym of "breathtaking" is...', '["Ugly","Boring","Very beautiful / amazing","Scary"]'::jsonb, '"Very beautiful / amazing"'::jsonb, 3, 10, 'Breathtaking = sangat indah / memukau.'
  ),
(
    'k6-bing-03-01', 'k6-bing-03', 'choose_correct', 'Apa bahasa Inggris dari "Mobil"?', '["Bus","Car","Train","Bicycle"]'::jsonb, '"Car"'::jsonb, 1, 10, 'Car = Mobil.'
  ),
(
    'k6-bing-03-02', 'k6-bing-03', 'choose_correct', 'Apa bahasa Inggris dari "Sepeda"?', '["Motorcycle","Car","Bicycle / Bike","Train"]'::jsonb, '"Bicycle / Bike"'::jsonb, 1, 10, 'Bicycle = Sepeda.'
  ),
(
    'k6-bing-03-03', 'k6-bing-03', 'choose_correct', 'Apa bahasa Inggris dari "Pesawat terbang"?', '["Ship","Train","Airplane","Helicopter"]'::jsonb, '"Airplane"'::jsonb, 1, 10, 'Airplane / Plane = Pesawat terbang.'
  ),
(
    'k6-bing-03-04', 'k6-bing-03', 'choose_correct', 'Apa bahasa Inggris dari "Kapal laut"?', '["Ship","Boat","Train","Car"]'::jsonb, '"Ship"'::jsonb, 1, 10, 'Ship = Kapal laut besar. Boat = Perahu.'
  ),
(
    'k6-bing-03-05', 'k6-bing-03', 'choose_correct', 'Apa bahasa Inggris dari "Kereta api"?', '["Bus","Train","Truck","Motorcycle"]'::jsonb, '"Train"'::jsonb, 1, 10, 'Train = Kereta api.'
  ),
(
    'k6-bing-03-06', 'k6-bing-03', 'choose_correct', 'Kendaraan yang memiliki dua roda dan menggunakan mesin adalah...', '["Bicycle","Car","Motorcycle","Train"]'::jsonb, '"Motorcycle"'::jsonb, 1, 10, 'Motorcycle = Sepeda motor.'
  ),
(
    'k6-bing-03-07', 'k6-bing-03', 'choose_correct', 'Kendaraan panjang yang membawa banyak penumpang di jalan raya adalah...', '["Car","Bicycle","Bus","Truck"]'::jsonb, '"Bus"'::jsonb, 1, 10, 'Bus membawa banyak penumpang di jalan darat.'
  ),
(
    'k6-bing-03-08', 'k6-bing-03', 'choose_correct', 'Orang yang mengemudikan pesawat terbang disebut...', '["Driver","Pilot","Sailor","Captain"]'::jsonb, '"Pilot"'::jsonb, 1, 10, 'Pilot mengemudikan pesawat.'
  ),
(
    'k6-bing-03-09', 'k6-bing-03', 'choose_correct', 'Orang yang mengemudikan mobil atau bus disebut...', '["Driver","Pilot","Sailor","Captain"]'::jsonb, '"Driver"'::jsonb, 1, 10, 'Driver = Sopir/Pengemudi.'
  ),
(
    'k6-bing-03-10', 'k6-bing-03', 'choose_correct', 'Orang yang mengemudikan kapal laut disebut...', '["Driver","Pilot","Captain / Sailor","Engineer"]'::jsonb, '"Captain / Sailor"'::jsonb, 1, 10, 'Captain (Kapten kapal) atau Sailor (Pelaut).'
  ),
(
    'k6-bing-03-11', 'k6-bing-03', 'choose_correct', 'Dimanakah kamu bisa naik kereta api?', '["Airport","Harbor","Railway station","Bus stop"]'::jsonb, '"Railway station"'::jsonb, 2, 10, 'Railway station = Stasiun kereta api.'
  ),
(
    'k6-bing-03-12', 'k6-bing-03', 'choose_correct', 'Dimanakah kamu bisa naik pesawat terbang?', '["Airport","Harbor","Railway station","Bus station"]'::jsonb, '"Airport"'::jsonb, 2, 10, 'Airport = Bandara.'
  ),
(
    'k6-bing-03-13', 'k6-bing-03', 'choose_correct', 'Dimanakah kamu bisa naik kapal laut?', '["Airport","Harbor / Port","Railway station","Bus stop"]'::jsonb, '"Harbor / Port"'::jsonb, 2, 10, 'Harbor / Port = Pelabuhan.'
  ),
(
    'k6-bing-03-14', 'k6-bing-03', 'choose_correct', 'Kendaraan apa yang bergerak di bawah air?', '["Helicopter","Submarine","Ferry","Yacht"]'::jsonb, '"Submarine"'::jsonb, 2, 10, 'Submarine = Kapal selam.'
  ),
(
    'k6-bing-03-15', 'k6-bing-03', 'choose_correct', 'A ... is used to carry sick or injured people to the hospital.', '["Police car","Fire engine","Ambulance","Taxi"]'::jsonb, '"Ambulance"'::jsonb, 2, 10, 'Ambulance membawa orang sakit ke rumah sakit.'
  ),
(
    'k6-bing-03-16', 'k6-bing-03', 'choose_correct', 'A ... is used by firefighters to put out fires.', '["Police car","Fire engine / Fire truck","Ambulance","Bus"]'::jsonb, '"Fire engine / Fire truck"'::jsonb, 2, 10, 'Fire engine = Mobil pemadam kebakaran.'
  ),
(
    'k6-bing-03-17', 'k6-bing-03', 'choose_correct', '"How do you go to school?" "I go to school ... bus."', '["in","on","by","at"]'::jsonb, '"by"'::jsonb, 2, 10, 'By bus = naik bus (menggunakan alat transportasi).'
  ),
(
    'k6-bing-03-18', 'k6-bing-03', 'choose_correct', 'Which one is a traditional transportation in Indonesia?', '["Subway","Pedicab (Becak)","Monorail","Bullet train"]'::jsonb, '"Pedicab (Becak)"'::jsonb, 3, 10, 'Pedicab = Becak.'
  ),
(
    'k6-bing-03-19', 'k6-bing-03', 'choose_correct', 'If you want to cross a river with a car, you should take a...', '["Submarine","Canoe","Ferry","Yacht"]'::jsonb, '"Ferry"'::jsonb, 3, 10, 'Ferry = Kapal penyeberangan (bisa memuat mobil).'
  ),
(
    'k6-bing-03-20', 'k6-bing-03', 'choose_correct', 'Arrange: (1) school - (2) usually - (3) I - (4) by - (5) go to - (6) bicycle', '["3 - 2 - 5 - 1 - 4 - 6","3 - 5 - 2 - 1 - 4 - 6","2 - 3 - 5 - 1 - 4 - 6","3 - 2 - 1 - 5 - 4 - 6"]'::jsonb, '"3 - 2 - 5 - 1 - 4 - 6"'::jsonb, 3, 10, 'I (3) usually (2) go to (5) school (1) by (4) bicycle (6).'
  ),
(
    'k6-bing-04-01', 'k6-bing-04', 'choose_correct', 'Kalimat mana yang digunakan untuk meminta bantuan?', '["Can you help me, please?","I am helping you.","Do you want to help?","I don't need help."]'::jsonb, '"Can you help me, please?"'::jsonb, 1, 10, 'Can you help me = Bisakah kamu menolong saya.'
  ),
(
    'k6-bing-04-02', 'k6-bing-04', 'choose_correct', 'Apa respon yang sopan jika kamu BISA membantu seseorang?', '["No, I can't.","Of course. / Sure.","I am busy.","Go away."]'::jsonb, '"Of course. / Sure."'::jsonb, 1, 10, 'Of course / Sure = Tentu saja.'
  ),
(
    'k6-bing-04-03', 'k6-bing-04', 'choose_correct', 'Apa respon yang sopan jika kamu TIDAK BISA membantu seseorang?', '["No way!","I don't care.","I am sorry, I can't. I am busy.","Do it yourself."]'::jsonb, '"I am sorry, I can't. I am busy."'::jsonb, 1, 10, 'Minta maaf dulu lalu berikan alasan.'
  ),
(
    'k6-bing-04-04', 'k6-bing-04', 'choose_correct', 'Jika kamu kepanasan dan ingin seseorang membuka jendela, kamu bilang...', '["Close the door, please.","Could you open the window, please?","Turn off the fan.","Open the book."]'::jsonb, '"Could you open the window, please?"'::jsonb, 1, 10, 'Open the window = Buka jendela.'
  ),
(
    'k6-bing-04-05', 'k6-bing-04', 'choose_correct', 'Jika ruangan gelap, kamu bisa meminta tolong dengan mengatakan...', '["Could you turn on the light, please?","Could you turn off the light, please?","Close the window.","Open the door."]'::jsonb, '"Could you turn on the light, please?"'::jsonb, 1, 10, 'Turn on the light = Nyalakan lampu.'
  ),
(
    'k6-bing-04-06', 'k6-bing-04', 'choose_correct', 'Jika kamu ingin meminjam pensil temanmu, kamu bilang...', '["May I borrow your pencil, please?","Can I buy your pencil?","Give me your pen!","I have a pencil."]'::jsonb, '"May I borrow your pencil, please?"'::jsonb, 1, 10, 'Borrow = meminjam.'
  ),
(
    'k6-bing-04-07', 'k6-bing-04', 'choose_correct', '"Would you mind cleaning the whiteboard?" artinya...', '["Maukah kamu menghapus papan tulis?","Maukah kamu menulis di papan tulis?","Tolong bawa papan tulis ini.","Jangan hapus papan tulis."]'::jsonb, '"Maukah kamu menghapus papan tulis?"'::jsonb, 1, 10, 'Clean the whiteboard = menghapus/membersihkan papan tulis.'
  ),
(
    'k6-bing-04-08', 'k6-bing-04', 'choose_correct', '"Could you pass me the salt, please?" Kata "pass" artinya...', '["Membuang","Membeli","Mengoper / Mengambilkan","Memakan"]'::jsonb, '"Mengoper / Mengambilkan"'::jsonb, 1, 10, 'Pass me = operkan ke saya / ambilkan.'
  ),
(
    'k6-bing-04-09', 'k6-bing-04', 'choose_correct', 'Setelah seseorang membantu kita, kita harus mengucapkan...', '["Sorry","Thank you","You are welcome","Never mind"]'::jsonb, '"Thank you"'::jsonb, 1, 10, 'Thank you = Terima kasih.'
  ),
(
    'k6-bing-04-10', 'k6-bing-04', 'choose_correct', 'Jika seseorang mengucapkan "Thank you", kita menjawab...', '["Sorry","Thank you","You are welcome","Excuse me"]'::jsonb, '"You are welcome"'::jsonb, 1, 10, 'You are welcome = Sama-sama.'
  ),
(
    'k6-bing-04-11', 'k6-bing-04', 'choose_correct', 'A: "It is very cold here. ..." 
B: "Sure, no problem."
Kalimat yang tepat untuk A adalah...', '["Could you turn on the fan, please?","Could you close the window, please?","Could you open the door, please?","Could you turn on the AC, please?"]'::jsonb, '"Could you close the window, please?"'::jsonb, 2, 10, 'Kedinginan -> minta tutup jendela (close the window).'
  ),
(
    'k6-bing-04-12', 'k6-bing-04', 'choose_correct', 'A: "Could you lend me your dictionary?"
B: "... I am using it right now."
Respon B yang tepat adalah...', '["Yes, of course.","Sure, here it is.","I am sorry, I can't.","Thank you."]'::jsonb, '"I am sorry, I can't."'::jsonb, 2, 10, 'B sedang memakainya, jadi tidak bisa meminjamkan (I am sorry, I can''t).'
  ),
(
    'k6-bing-04-13', 'k6-bing-04', 'choose_correct', 'Budi membawa banyak buku dan terlihat kesulitan. Kamu ingin MENAWARKAN bantuan. Kamu bilang...', '["Can you help me?","May I help you?","Don't bring the books.","Can I borrow your books?"]'::jsonb, '"May I help you?"'::jsonb, 2, 10, 'May I help you = Bolehkah saya membantumu? (Menawarkan bantuan).'
  ),
(
    'k6-bing-04-14', 'k6-bing-04', 'choose_correct', '"Would you mind ... the door?" (Pilih kata kerja yang tepat)', '["open","opens","opening","opened"]'::jsonb, '"opening"'::jsonb, 2, 10, 'Setelah "Would you mind" selalu diikuti V-ing (opening).'
  ),
(
    'k6-bing-04-15', 'k6-bing-04', 'choose_correct', '"Could you ... me the dictionary?" (Pilih kata kerja yang tepat)', '["pass","passing","passes","passed"]'::jsonb, '"pass"'::jsonb, 2, 10, 'Setelah modals (Could/Can) diikuti Verb dasar (pass).'
  ),
(
    'k6-bing-04-16', 'k6-bing-04', 'choose_correct', 'Mom: "..., please?"
Son: "Alright, Mom. I''ll do it." (Membantu mencuci piring)', '["Can you watch TV","Could you wash the dishes","Would you mind playing games","Can you sweep the floor"]'::jsonb, '"Could you wash the dishes"'::jsonb, 2, 10, 'Wash the dishes = mencuci piring.'
  ),
(
    'k6-bing-04-17', 'k6-bing-04', 'choose_correct', 'A: "Can you help me lift this heavy box?"
B: "..." (Setuju membantu)', '["No, thanks.","Certainly.","I'm sorry.","Never mind."]'::jsonb, '"Certainly."'::jsonb, 2, 10, 'Certainly = Tentu saja.'
  ),
(
    'k6-bing-04-18', 'k6-bing-04', 'choose_correct', 'You are at a restaurant and you drop your spoon. How do you ask the waiter for a new one?', '["Give me a spoon!","I drop my spoon.","Could you bring me another spoon, please?","Where is the spoon?"]'::jsonb, '"Could you bring me another spoon, please?"'::jsonb, 3, 10, 'Permintaan yang sopan untuk meminta sendok baru.'
  ),
(
    'k6-bing-04-19', 'k6-bing-04', 'choose_correct', 'A: "Would you mind helping me with my math homework?"
B: "Not at all."
Apa maksud dari ucapan B?', '["B tidak mau membantu.","B keberatan membantu.","B tidak keberatan dan mau membantu.","B tidak bisa matematika."]'::jsonb, '"B tidak keberatan dan mau membantu."'::jsonb, 3, 10, '"Not at all" sebagai jawaban "Would you mind" berarti "Sama sekali tidak (keberatan)", jadi ia mau.'
  ),
(
    'k6-bing-04-20', 'k6-bing-04', 'choose_correct', 'Arrange these words: (1) me - (2) you - (3) the - (4) pass - (5) could - (6) salt - (7) please?', '["5 - 2 - 4 - 1 - 3 - 6 - 7","5 - 1 - 4 - 2 - 3 - 6 - 7","2 - 5 - 4 - 1 - 3 - 6 - 7","4 - 1 - 3 - 6 - 5 - 2 - 7"]'::jsonb, '"5 - 2 - 4 - 1 - 3 - 6 - 7"'::jsonb, 3, 10, 'Could (5) you (2) pass (4) me (1) the (3) salt (6) please (7)?'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
