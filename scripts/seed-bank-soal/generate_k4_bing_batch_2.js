const fs = require('fs');

const materials = [
  { id: 'k4-bing-07', judul: 'I Can Make Fried Egg' },
  { id: 'k4-bing-08', judul: 'Be On Time' },
  { id: 'k4-bing-09', judul: 'I Go to School after Breakfast' },
  { id: 'k4-bing-10', judul: 'He Always Gets Up at 5 O\'clock' },
  { id: 'k4-bing-11', judul: 'How Do You Go to School?' },
  { id: 'k4-bing-12', judul: 'He Goes to School by Bike' }
];

const soalData = {
  'k4-bing-07': [
    // 10 Mudah
    { soal: 'Translate: "Aku bisa membuat telur goreng."', pilihan: ['I can make fried egg.', 'I can make fried chicken.', 'I make fried egg.', 'Can I make fried egg?'], jawaban_benar: 'I can make fried egg.', level: 1, explanation: 'Bisa = can. Membuat telur goreng = make fried egg.' },
    { soal: '"Can" in Indonesian means...', pilihan: ['Tidak bisa', 'Bisa / Dapat', 'Harus', 'Boleh'], jawaban_benar: 'Bisa / Dapat', level: 1, explanation: 'Can berarti memiliki kemampuan.' },
    { soal: '"Cannot" or "Can\'t" in Indonesian means...', pilihan: ['Tidak bisa / Tidak dapat', 'Bisa', 'Harus', 'Dilarang'], jawaban_benar: 'Tidak bisa / Tidak dapat', level: 1, explanation: 'Cannot adalah bentuk negatif dari can.' },
    { soal: 'A: "Can you swim?"\nB: "Yes, I ___."', pilihan: ['can', 'cannot', 'am', 'do'], jawaban_benar: 'can', level: 1, explanation: 'Pertanyaan "Can you" dijawab positif dengan "Yes, I can".' },
    { soal: 'A: "Can you ride a bike?"\nB: "No, I ___."', pilihan: ['can', 'can\'t', 'do', 'don\'t'], jawaban_benar: 'can\'t', level: 1, explanation: 'Pertanyaan "Can you" dijawab negatif dengan "No, I can\'t".' },
    { soal: 'Translate: "Budi tidak bisa berenang."', pilihan: ['Budi can swim.', 'Budi cannot swims.', 'Budi cannot swim.', 'Budi is not swim.'], jawaban_benar: 'Budi cannot swim.', level: 1, explanation: 'Tidak bisa = cannot.' },
    { soal: '"Make" in Indonesian means...', pilihan: ['Membuat', 'Makan', 'Mandi', 'Menulis'], jawaban_benar: 'Membuat', level: 1, explanation: 'Make = membuat.' },
    { soal: 'What can you do with a book?', pilihan: ['I can eat it.', 'I can read it.', 'I can drink it.', 'I can sleep it.'], jawaban_benar: 'I can read it.', level: 1, explanation: 'Buku dibaca (read).' },
    { soal: 'Translate: "Apakah kamu bisa menari?"', pilihan: ['Can you sing?', 'Can you dance?', 'Do you dance?', 'Are you dance?'], jawaban_benar: 'Can you dance?', level: 1, explanation: 'Apakah bisa = Can you. Menari = dance.' },
    { soal: 'A fish ___ swim in the water.', pilihan: ['can', 'can\'t', 'is', 'does'], jawaban_benar: 'can', level: 1, explanation: 'Ikan memiliki kemampuan berenang (can).' },
    // 7 Sedang
    { soal: 'Rearrange these words: make - I - can - a cake - .', pilihan: ['I can make a cake.', 'Can I make a cake.', 'I make can a cake.', 'A cake I can make.'], jawaban_benar: 'I can make a cake.', level: 2, explanation: 'Subjek + can + verb1.' },
    { soal: 'A bird can fly, but it ___ swim.', pilihan: ['can', 'can\'t', 'is', 'does'], jawaban_benar: 'can\'t', level: 2, explanation: 'Burung tidak bisa berenang (umumnya).' },
    { soal: 'Translate: "Mereka bisa bermain sepak bola."', pilihan: ['They can play football.', 'We can play football.', 'They play football.', 'They can playing football.'], jawaban_benar: 'They can play football.', level: 2, explanation: 'Mereka = They, bisa = can, bermain bola = play football.' },
    { soal: 'Choose the correct sentence!', pilihan: ['She can cooks.', 'She can cooking.', 'She can cook.', 'She cans cook.'], jawaban_benar: 'She can cook.', level: 2, explanation: 'Setelah "can" harus diikuti kata kerja bentuk dasar (Verb 1 tanpa s/es/ing).' },
    { soal: 'A: "___ your brother make fried rice?"\nB: "Yes, he can."', pilihan: ['Does', 'Is', 'Can', 'Do'], jawaban_benar: 'Can', level: 2, explanation: 'Jawaban "Yes, he can" berarti pertanyaannya menggunakan "Can".' },
    { soal: 'What can a chef do?', pilihan: ['He can cook delicious food.', 'He can fly an airplane.', 'He can catch thieves.', 'He can teach students.'], jawaban_benar: 'He can cook delicious food.', level: 2, explanation: 'Koki (chef) bisa memasak.' },
    { soal: 'I ___ speak English well. (Saya bisa)', pilihan: ['can', 'can\'t', 'am', 'like'], jawaban_benar: 'can', level: 2, explanation: 'Bisa = can.' },
    // 3 Sukar
    { soal: 'Find the mistake in this sentence: "He can plays the guitar very well."', pilihan: ['He', 'can', 'plays', 'guitar'], jawaban_benar: 'plays', level: 3, explanation: 'Setelah "can" tidak boleh ada tambahan "s". Seharusnya "play".' },
    { soal: 'Read the dialogue:\nTom: "Can you help me lift this box?"\nJerry: "I am sorry, I can\'t. My arm hurts."\nWhy does Jerry refuse?', pilihan: ['Because he can lift the box.', 'Because he doesn\'t want to help.', 'Because his arm hurts (tangannya sakit).', 'Because the box is small.'], jawaban_benar: 'Because his arm hurts (tangannya sakit).', level: 3, explanation: 'Jerry berkata "My arm hurts".' },
    { soal: 'Translate into English: "Ibuku bisa membuat kue, tetapi ayahku tidak bisa."', pilihan: ['My mother can make a cake, but my father can\'t.', 'My mother make a cake, but my father doesn\'t.', 'My mother can making a cake, but my father cannot.', 'My mother can make a cake, and my father can.'], jawaban_benar: 'My mother can make a cake, but my father can\'t.', level: 3, explanation: 'Tetapi ayahku tidak bisa = but my father can\'t.' }
  ],
  'k4-bing-08': [
    // 10 Mudah
    { soal: '"Time" in Indonesian means...', pilihan: ['Jam', 'Waktu', 'Menit', 'Hari'], jawaban_benar: 'Waktu', level: 1, explanation: 'Time = waktu.' },
    { soal: '"O\'clock" is used when the minute hand is at...', pilihan: ['6', '3', '9', '12'], jawaban_benar: '12', level: 1, explanation: 'O\'clock (tepat) digunakan saat jarum panjang menunjuk angka 12.' },
    { soal: 'What time is it? (07:00)', pilihan: ['It is six o\'clock.', 'It is seven o\'clock.', 'It is eight o\'clock.', 'It is nine o\'clock.'], jawaban_benar: 'It is seven o\'clock.', level: 1, explanation: 'Jam 7 tepat = Seven o\'clock.' },
    { soal: 'What time is it? (10:00)', pilihan: ['It is ten o\'clock.', 'It is twelve o\'clock.', 'It is two o\'clock.', 'It is one o\'clock.'], jawaban_benar: 'It is ten o\'clock.', level: 1, explanation: 'Jam 10 tepat = Ten o\'clock.' },
    { soal: '"Half past" means...', pilihan: ['Lebih seperempat (15 menit)', 'Kurang seperempat', 'Lebih setengah (30 menit)', 'Tepat'], jawaban_benar: 'Lebih setengah (30 menit)', level: 1, explanation: 'Half past = lewat 30 menit.' },
    { soal: 'What time is "Half past six"?', pilihan: ['05:30', '06:00', '06:30', '07:30'], jawaban_benar: '06:30', level: 1, explanation: 'Jam 6 lewat 30 menit.' },
    { soal: '"Be on time" means...', pilihan: ['Terlambat', 'Tepat waktu', 'Cepat-cepat', 'Pulang'], jawaban_benar: 'Tepat waktu', level: 1, explanation: 'On time = tepat pada waktunya (tidak terlambat).' },
    { soal: 'If school starts at 07:00 and you arrive at 07:15, you are...', pilihan: ['Early', 'On time', 'Late', 'Fast'], jawaban_benar: 'Late', level: 1, explanation: 'Late = terlambat.' },
    { soal: 'A: "___ is it?"\nB: "It is nine o\'clock."', pilihan: ['What day', 'What color', 'What time', 'Who'], jawaban_benar: 'What time', level: 1, explanation: 'Menanyakan jam menggunakan "What time".' },
    { soal: 'If you want to know the time, you ask...', pilihan: ['How are you?', 'What is your name?', 'What time is it?', 'Where are you?'], jawaban_benar: 'What time is it?', level: 1, explanation: 'Jam berapa ini = What time is it?' },
    // 7 Sedang
    { soal: 'Look at the clock: The short hand is on 4. The long hand is on 12. What time is it?', pilihan: ['It is twelve o\'clock.', 'It is four o\'clock.', 'It is half past four.', 'It is four fifteen.'], jawaban_benar: 'It is four o\'clock.', level: 2, explanation: 'Jarum pendek di 4, panjang di 12 = jam 4 tepat.' },
    { soal: 'What time is "Half past eight"?', pilihan: ['08:00', '07:30', '08:30', '09:30'], jawaban_benar: '08:30', level: 2, explanation: 'Jam 8 lewat 30 menit.' },
    { soal: 'We use the preposition "___" for time. (Example: I go to school ___ 6 o\'clock).', pilihan: ['in', 'on', 'at', 'to'], jawaban_benar: 'at', level: 2, explanation: 'Waktu spesifik (jam) didahului kata depan "at".' },
    { soal: 'Translate: "Saya bangun jam setengah enam."', pilihan: ['I wake up at five o\'clock.', 'I wake up at half past five.', 'I wake up at half past six.', 'I wake up at six o\'clock.'], jawaban_benar: 'I wake up at half past five.', level: 2, explanation: 'Setengah enam = jam 5 lewat 30 = half past five.' },
    { soal: 'If it is 09:30, you can say...', pilihan: ['It is nine o\'clock.', 'It is half past nine.', 'It is half past eight.', 'It is ten o\'clock.'], jawaban_benar: 'It is half past nine.', level: 2, explanation: 'Jam 9 lewat 30.' },
    { soal: 'A: "What time do you go to bed?"\nB: "I go to bed ___ nine o\'clock."', pilihan: ['at', 'on', 'in', 'for'], jawaban_benar: 'at', level: 2, explanation: 'Preposisi waktu adalah at.' },
    { soal: 'A student who is always "on time" is a ___ student.', pilihan: ['bad', 'lazy', 'good and disciplined', 'angry'], jawaban_benar: 'good and disciplined', level: 2, explanation: 'Tepat waktu adalah ciri siswa disiplin.' },
    // 3 Sukar
    { soal: 'Translate into English: "Pelajaran dimulai tepat jam tujuh."', pilihan: ['The lesson starts at seven o\'clock.', 'The lesson starts at half past seven.', 'The lesson finishes at seven o\'clock.', 'The lesson starts on seven o\'clock.'], jawaban_benar: 'The lesson starts at seven o\'clock.', level: 3, explanation: 'Dimulai = starts, jam tujuh tepat = at seven o\'clock.' },
    { soal: 'Read the short text:\n"Tono\'s bus leaves at 06:30. Tono arrives at the bus stop at 06:45."\nWhat happens to Tono?', pilihan: ['He is early.', 'He is on time.', 'He misses the bus because he is late.', 'He drives the bus.'], jawaban_benar: 'He misses the bus because he is late.', level: 3, explanation: 'Bus berangkat 06:30, Tono datang 06:45. Tono terlambat 15 menit dan ketinggalan bus.' },
    { soal: '"A quarter past two" is the same as...', pilihan: ['02:15', '02:30', '02:45', '01:15'], jawaban_benar: '02:15', level: 3, explanation: 'A quarter = seperempat (15 menit). Past = lewat. Jadi jam 2 lewat 15.' }
  ],
  'k4-bing-09': [
    // 10 Mudah
    { soal: '"After" in Indonesian is...', pilihan: ['Sebelum', 'Sesudah', 'Pagi', 'Malam'], jawaban_benar: 'Sesudah', level: 1, explanation: 'After = setelah/sesudah.' },
    { soal: '"Before" in Indonesian is...', pilihan: ['Sesudah', 'Kemarin', 'Sebelum', 'Besok'], jawaban_benar: 'Sebelum', level: 1, explanation: 'Before = sebelum.' },
    { soal: 'Translate: "Saya pergi sekolah setelah sarapan."', pilihan: ['I go to school after breakfast.', 'I go to school before breakfast.', 'I have breakfast after school.', 'I don\'t go to school.'], jawaban_benar: 'I go to school after breakfast.', level: 1, explanation: 'Setelah = after.' },
    { soal: 'Translate: "Saya mencuci tangan sebelum makan."', pilihan: ['I wash my hands after eating.', 'I wash my hands before eating.', 'I eat before washing hands.', 'I eat and wash hands.'], jawaban_benar: 'I wash my hands before eating.', level: 1, explanation: 'Sebelum = before.' },
    { soal: 'I brush my teeth ___ going to bed. (sebelum)', pilihan: ['after', 'before', 'in', 'on'], jawaban_benar: 'before', level: 1, explanation: 'Gosok gigi dilakukan sebelum tidur.' },
    { soal: 'I do my homework ___ school. (setelah)', pilihan: ['after', 'before', 'at', 'in'], jawaban_benar: 'after', level: 1, explanation: 'Mengerjakan PR dilakukan setelah pulang sekolah.' },
    { soal: 'Tuesday comes ___ Monday.', pilihan: ['before', 'after', 'on', 'in'], jawaban_benar: 'after', level: 1, explanation: 'Selasa datang setelah Senin.' },
    { soal: 'Thursday comes ___ Friday.', pilihan: ['before', 'after', 'at', 'on'], jawaban_benar: 'before', level: 1, explanation: 'Kamis datang sebelum Jumat.' },
    { soal: 'I have lunch ___ the afternoon.', pilihan: ['in', 'on', 'at', 'after'], jawaban_benar: 'in', level: 1, explanation: 'Bagian hari menggunakan in (in the afternoon).' },
    { soal: 'What do you say when you leave for school?', pilihan: ['Good morning, Mom. I go to school now.', 'Good night.', 'Thank you.', 'I am sorry.'], jawaban_benar: 'Good morning, Mom. I go to school now.', level: 1, explanation: 'Pamit pergi sekolah di pagi hari.' },
    // 7 Sedang
    { soal: 'Read: "I take a bath before having breakfast."\nWhich activity is done FIRST (lebih dulu)?', pilihan: ['Taking a bath', 'Having breakfast', 'Going to school', 'Sleeping'], jawaban_benar: 'Taking a bath', level: 2, explanation: 'Mandi sebelum sarapan. Berarti mandi duluan.' },
    { soal: 'Read: "I play football after school."\nWhich activity is done LAST (belakangan)?', pilihan: ['Going to school', 'Playing football', 'Having breakfast', 'Sleeping'], jawaban_benar: 'Playing football', level: 2, explanation: 'Bermain bola setelah sekolah. Berarti main bola belakangan.' },
    { soal: 'Rearrange: wash - hands - your - eating - before - .', pilihan: ['Eating before wash your hands.', 'Wash your hands before eating.', 'Before wash your hands eating.', 'Your hands wash before eating.'], jawaban_benar: 'Wash your hands before eating.', level: 2, explanation: 'Cucilah tanganmu sebelum makan.' },
    { soal: 'Translate: "Budi menonton TV setelah mengerjakan PR."', pilihan: ['Budi watches TV before doing his homework.', 'Budi does his homework after watching TV.', 'Budi watches TV after doing his homework.', 'Budi watches TV and doing homework.'], jawaban_benar: 'Budi watches TV after doing his homework.', level: 2, explanation: 'Nonton TV = watches TV. Setelah = after. PR = doing homework.' },
    { soal: 'What number comes after forty-nine (49)?', pilihan: ['Forty-eight (48)', 'Fifty (50)', 'Fifty-one (51)', 'Forty (40)'], jawaban_benar: 'Fifty (50)', level: 2, explanation: 'Setelah 49 adalah 50.' },
    { soal: 'What number comes before one hundred (100)?', pilihan: ['Ninety-eight (98)', 'Ninety-nine (99)', 'Ninety (90)', 'Eighty-nine (89)'], jawaban_benar: 'Ninety-nine (99)', level: 2, explanation: 'Sebelum 100 adalah 99.' },
    { soal: 'A: "What do you do after dinner?"\nB: "I ___ TV."', pilihan: ['sleep', 'watch', 'read', 'eat'], jawaban_benar: 'watch', level: 2, explanation: 'Kegiatan yang pas dengan TV adalah menonton (watch).' },
    // 3 Sukar
    { soal: 'Read the short story:\n"After coming home from school, Tono has lunch. Then, he takes a nap. After waking up, he plays football."\nWhat does Tono do right BEFORE playing football?', pilihan: ['Takes a nap', 'Has lunch', 'Goes to school', 'Takes a bath'], jawaban_benar: 'Takes a nap', level: 3, explanation: 'Sebelum bermain bola, dia tidur siang (takes a nap).' },
    { soal: 'Choose the sentence that means the same as "I have breakfast, then I go to school".', pilihan: ['I have breakfast after going to school.', 'I go to school before having breakfast.', 'I go to school after having breakfast.', 'I don\'t go to school.'], jawaban_benar: 'I go to school after having breakfast.', level: 3, explanation: 'Makan dulu baru berangkat = Berangkat setelah makan.' },
    { soal: 'Fill in the blanks: "August comes ___ July, and September comes ___ August."', pilihan: ['after / after', 'before / before', 'after / before', 'before / after'], jawaban_benar: 'after / after', level: 3, explanation: 'Agustus setelah Juli. September setelah Agustus.' }
  ],
  'k4-bing-10': [
    // 10 Mudah
    { soal: '"Always" in Indonesian means...', pilihan: ['Kadang-kadang', 'Selalu', 'Tidak pernah', 'Sering'], jawaban_benar: 'Selalu', level: 1, explanation: 'Always = selalu (100%).' },
    { soal: '"Never" in Indonesian means...', pilihan: ['Selalu', 'Kadang-kadang', 'Tidak pernah', 'Biasanya'], jawaban_benar: 'Tidak pernah', level: 1, explanation: 'Never = tidak pernah (0%).' },
    { soal: '"Usually" in Indonesian means...', pilihan: ['Selalu', 'Tidak pernah', 'Biasanya', 'Jarang'], jawaban_benar: 'Biasanya', level: 1, explanation: 'Usually = biasanya.' },
    { soal: '"Get up" means...', pilihan: ['Tidur', 'Bangun (dari tempat tidur)', 'Mandi', 'Makan'], jawaban_benar: 'Bangun (dari tempat tidur)', level: 1, explanation: 'Get up = bangun tidur.' },
    { soal: 'He ___ gets up at 5 o\'clock every day. (selalu)', pilihan: ['never', 'always', 'sometimes', 'rarely'], jawaban_benar: 'always', level: 1, explanation: 'Selalu = always.' },
    { soal: 'Translate: "Saya tidak pernah datang terlambat."', pilihan: ['I always come late.', 'I never come late.', 'I usually come late.', 'I sometimes come late.'], jawaban_benar: 'I never come late.', level: 1, explanation: 'Tidak pernah = never.' },
    { soal: 'I ___ brush my teeth before sleeping. (selalu)', pilihan: ['never', 'always', 'am', 'is'], jawaban_benar: 'always', level: 1, explanation: 'Gosok gigi sebelum tidur adalah kebiasaan baik (always).' },
    { soal: 'Budi is a good student. He ___ does his homework.', pilihan: ['never', 'always', 'doesn\'t', 'isn\'t'], jawaban_benar: 'always', level: 1, explanation: 'Siswa baik selalu (always) mengerjakan PR.' },
    { soal: 'The sun ___ rises in the East.', pilihan: ['never', 'always', 'sometimes', 'usually'], jawaban_benar: 'always', level: 1, explanation: 'Matahari 100% selalu terbit di Timur.' },
    { soal: 'A fish ___ walks on the road.', pilihan: ['always', 'usually', 'never', 'sometimes'], jawaban_benar: 'never', level: 1, explanation: 'Ikan tidak pernah (never) berjalan di jalanan.' },
    // 7 Sedang
    { soal: 'Choose the correct sentence form for Simple Present Tense!', pilihan: ['He always get up at 5.', 'He always getting up at 5.', 'He always gets up at 5.', 'He is always get up at 5.'], jawaban_benar: 'He always gets up at 5.', level: 2, explanation: 'Subjek He + Adverb + Verb(s/es) -> gets.' },
    { soal: 'Rearrange these words: late - she - is - never - .', pilihan: ['She never is late.', 'She is late never.', 'She is never late.', 'Never she is late.'], jawaban_benar: 'She is never late.', level: 2, explanation: 'Jika ada to be, Adverb diletakkan setelah to be: She is never late.' },
    { soal: 'Rearrange these words: always - I - early - wake up - .', pilihan: ['I always wake up early.', 'I wake up always early.', 'Always I wake up early.', 'I wake up early always.'], jawaban_benar: 'I always wake up early.', level: 2, explanation: 'Jika kata kerja biasa, Adverb diletakkan sebelum kata kerja: I always wake up.' },
    { soal: 'Translate: "Mereka biasanya bermain bola di hari Minggu."', pilihan: ['They never play football on Sunday.', 'They usually play football on Sunday.', 'They always play football on Sunday.', 'They sometimes play football on Sunday.'], jawaban_benar: 'They usually play football on Sunday.', level: 2, explanation: 'Biasanya = usually.' },
    { soal: 'What does "Sometimes" mean?', pilihan: ['Selalu', 'Biasanya', 'Kadang-kadang', 'Tidak pernah'], jawaban_benar: 'Kadang-kadang', level: 2, explanation: 'Sometimes = kadang-kadang (50%).' },
    { soal: 'A: "Do you play video games?"\nB: "Yes, but not every day. I ___ play video games on weekends."', pilihan: ['always', 'never', 'sometimes', 'am'], jawaban_benar: 'sometimes', level: 2, explanation: 'Karena tidak setiap hari, jawabannya adalah kadang-kadang (sometimes).' },
    { soal: 'Siti ___ eats spicy food because she gets a stomachache.', pilihan: ['always', 'never', 'usually', 'often'], jawaban_benar: 'never', level: 2, explanation: 'Karena bikin sakit perut, masuk akal jika dia tidak pernah memakannya (never).' },
    // 3 Sukar
    { soal: 'Which sentence is grammatically correct?', pilihan: ['My mother never cooks on Sunday.', 'My mother never cook on Sunday.', 'My mother is never cooks on Sunday.', 'My mother don\'t never cook on Sunday.'], jawaban_benar: 'My mother never cooks on Sunday.', level: 3, explanation: 'Subjek "My mother" (She) + never + Verb-s (cooks).' },
    { soal: 'What is the correct order of frequency from 100% to 0%?', pilihan: ['Always - Usually - Sometimes - Never', 'Never - Sometimes - Usually - Always', 'Usually - Always - Never - Sometimes', 'Always - Sometimes - Usually - Never'], jawaban_benar: 'Always - Usually - Sometimes - Never', level: 3, explanation: 'Selalu, Biasanya, Kadang-kadang, Tidak pernah.' },
    { soal: 'Translate into English: "Ayahku selalu minum kopi di pagi hari."', pilihan: ['My father always drinks coffee in the morning.', 'My father always drink coffee in the morning.', 'My father is always drink coffee in the morning.', 'My father never drinks coffee in the morning.'], jawaban_benar: 'My father always drinks coffee in the morning.', level: 3, explanation: 'My father (He) + always + drinks.' }
  ],
  'k4-bing-11': [
    // 10 Mudah
    { soal: 'Translate: "Bagaimana kamu pergi ke sekolah?"', pilihan: ['What do you go to school?', 'Where do you go to school?', 'How do you go to school?', 'Who do you go to school?'], jawaban_benar: 'How do you go to school?', level: 1, explanation: 'Menanyakan cara/kendaraan menggunakan "How".' },
    { soal: '"By bus" means...', pilihan: ['Naik sepeda', 'Naik mobil', 'Naik bus', 'Jalan kaki'], jawaban_benar: 'Naik bus', level: 1, explanation: 'By bus = naik bus.' },
    { soal: '"By car" means...', pilihan: ['Naik motor', 'Naik mobil', 'Naik kereta', 'Naik pesawat'], jawaban_benar: 'Naik mobil', level: 1, explanation: 'By car = naik mobil.' },
    { soal: '"By motorcycle" means...', pilihan: ['Naik sepeda', 'Naik sepeda motor', 'Naik mobil', 'Jalan kaki'], jawaban_benar: 'Naik sepeda motor', level: 1, explanation: 'Motorcycle = sepeda motor.' },
    { soal: '"By bicycle / bike" means...', pilihan: ['Naik motor', 'Naik mobil', 'Naik sepeda', 'Naik bus'], jawaban_benar: 'Naik sepeda', level: 1, explanation: 'Bike = sepeda.' },
    { soal: '"On foot" means...', pilihan: ['Naik mobil', 'Jalan kaki', 'Naik bus', 'Naik kereta'], jawaban_benar: 'Jalan kaki', level: 1, explanation: 'Pengecualian, jalan kaki menggunakan preposisi "on" (on foot).' },
    { soal: 'A: "___ do you go to school?"\nB: "I go to school by bike."', pilihan: ['What', 'Where', 'How', 'When'], jawaban_benar: 'How', level: 1, explanation: 'Menanyakan cara.' },
    { soal: 'Translate: "Saya pergi ke sekolah jalan kaki."', pilihan: ['I go to school by foot.', 'I go to school on foot.', 'I go to school by walk.', 'I go to school on walk.'], jawaban_benar: 'I go to school on foot.', level: 1, explanation: 'Jalan kaki = on foot.' },
    { soal: 'I go to Jakarta by ___. (Kereta api)', pilihan: ['Bus', 'Car', 'Train', 'Plane'], jawaban_benar: 'Train', level: 1, explanation: 'Kereta api = train.' },
    { soal: 'A plane flies in the...', pilihan: ['Sky', 'Water', 'Road', 'Railway'], jawaban_benar: 'Sky', level: 1, explanation: 'Pesawat (plane) terbang di langit (sky).' },
    // 7 Sedang
    { soal: 'A train moves on the...', pilihan: ['Sky', 'Water', 'Railway / Tracks', 'Road'], jawaban_benar: 'Railway / Tracks', level: 2, explanation: 'Kereta berjalan di atas rel.' },
    { soal: 'A ship sails on the...', pilihan: ['Sky', 'Sea / Water', 'Railway', 'Road'], jawaban_benar: 'Sea / Water', level: 2, explanation: 'Kapal (ship) berlayar di laut.' },
    { soal: 'Translate: "Budi pergi ke Surabaya naik pesawat."', pilihan: ['Budi goes to Surabaya by plane.', 'Budi goes to Surabaya by train.', 'Budi goes to Surabaya by bus.', 'Budi goes to Surabaya by ship.'], jawaban_benar: 'Budi goes to Surabaya by plane.', level: 2, explanation: 'Pesawat = plane.' },
    { soal: 'A: "How does your father go to work?"\nB: "He ___ to work by car."', pilihan: ['go', 'goes', 'going', 'is go'], jawaban_benar: 'goes', level: 2, explanation: 'He + Verb(es) -> goes.' },
    { soal: 'Rearrange these words: school - I - to - go - bus - by - .', pilihan: ['I by bus go to school.', 'I go to school by bus.', 'By bus I go to school.', 'I go to by bus school.'], jawaban_benar: 'I go to school by bus.', level: 2, explanation: 'S + V + Keterangan tempat + Keterangan alat.' },
    { soal: 'Which one is NOT a land transportation (kendaraan darat)?', pilihan: ['Car', 'Bus', 'Train', 'Ship'], jawaban_benar: 'Ship', level: 2, explanation: 'Kapal (ship) adalah kendaraan air.' },
    { soal: 'What transportation has two wheels and needs an engine (mesin)?', pilihan: ['Bicycle', 'Car', 'Motorcycle', 'Bus'], jawaban_benar: 'Motorcycle', level: 2, explanation: 'Dua roda + mesin = sepeda motor.' },
    // 3 Sukar
    { soal: 'Choose the grammatically correct question!', pilihan: ['How do she go to school?', 'How does she go to school?', 'How is she go to school?', 'How are she go to school?'], jawaban_benar: 'How does she go to school?', level: 3, explanation: 'Subjek She menggunakan kata bantu "does" untuk pertanyaan.' },
    { soal: 'Translate into English: "Ibuku pergi ke pasar jalan kaki."', pilihan: ['My mother goes to the market by foot.', 'My mother go to the market on foot.', 'My mother goes to the market on foot.', 'My mother is go to the market on foot.'], jawaban_benar: 'My mother goes to the market on foot.', level: 3, explanation: 'My mother + goes. Jalan kaki = on foot.' },
    { soal: 'Find the mistake: "They goes to Bali by plane."', pilihan: ['They', 'goes', 'Bali', 'by plane'], jawaban_benar: 'goes', level: 3, explanation: 'Subjek "They" seharusnya menggunakan verb asal "go" tanpa es.' }
  ],
  'k4-bing-12': [
    // 10 Mudah
    { soal: 'Translate: "Dia (laki-laki) pergi ke sekolah naik sepeda."', pilihan: ['He go to school by bike.', 'He goes to school by bike.', 'She goes to school by bike.', 'He goes to school on bike.'], jawaban_benar: 'He goes to school by bike.', level: 1, explanation: 'He + goes, naik sepeda = by bike.' },
    { soal: 'A: "How does Tono go to school?"\nB: "He goes by ___." (Jalan kaki)', pilihan: ['car', 'bus', 'foot', 'bike'], jawaban_benar: 'foot', level: 1, explanation: 'Awas preposisinya. Jika sudah ada "by", salah. Tapi dalam pilihan, maksudnya on foot. Oh, jika di soal B: "He goes by ___", foot salah karena on foot. Jawaban yang pas dengan BY adalah benda. Mari ganti pilihan: A. bus, B. walk, C. on foot, D. car. Tapi di soal diminta jalan kaki. B: "He goes ___" -> "on foot". Jadi soalnya: B: "He goes ___" (Jalan kaki). Pilihan: [by foot, on foot, by walk, on walk]. Jawaban: on foot.' }, // koreksi di script
    { soal: '"He goes to school by bike." What does he ride?', pilihan: ['A car', 'A bus', 'A bicycle', 'A motorcycle'], jawaban_benar: 'A bicycle', level: 1, explanation: 'Bike = bicycle (sepeda).' },
    { soal: '"She goes to school by bus." What does she take?', pilihan: ['A bus', 'A car', 'A train', 'A plane'], jawaban_benar: 'A bus', level: 1, explanation: 'Bus = bus.' },
    { soal: 'A: "Does he go to school by car?"\nB: "No, he ___."', pilihan: ['don\'t', 'doesn\'t', 'isn\'t', 'aren\'t'], jawaban_benar: 'doesn\'t', level: 1, explanation: 'Pertanyaan "Does he" dijawab negatif "No, he doesn\'t".' },
    { soal: 'Budi is 10 years old. He usually goes to school by...', pilihan: ['Plane', 'Ship', 'Bike', 'Train'], jawaban_benar: 'Bike', level: 1, explanation: 'Anak 10 tahun biasanya bersepeda ke sekolah lokal.' },
    { soal: 'My father is a pilot. He flies a...', pilihan: ['Bus', 'Train', 'Car', 'Plane'], jawaban_benar: 'Plane', level: 1, explanation: 'Pilot mengemudikan pesawat (plane).' },
    { soal: 'The person who drives a car is a...', pilihan: ['Pilot', 'Driver', 'Teacher', 'Doctor'], jawaban_benar: 'Driver', level: 1, explanation: 'Pengemudi mobil = driver.' },
    { soal: 'The vehicle with a siren that takes sick people to the hospital is an...', pilihan: ['Ambulance', 'Bus', 'Taxi', 'Train'], jawaban_benar: 'Ambulance', level: 1, explanation: 'Kendaraan untuk orang sakit = ambulance.' },
    { soal: 'If you want to cross the sea, you take a...', pilihan: ['Bus', 'Car', 'Ship / Boat', 'Bicycle'], jawaban_benar: 'Ship / Boat', level: 1, explanation: 'Menyeberang laut menggunakan kapal (ship).' },
    // 7 Sedang
    { soal: 'A: "___ does your mother go to the office?"\nB: "She goes by car."', pilihan: ['What', 'Where', 'Who', 'How'], jawaban_benar: 'How', level: 2, explanation: 'Menanyakan cara = How.' },
    { soal: 'Rearrange: to - She - by - goes - hospital - taxi - the.', pilihan: ['She goes by taxi to the hospital.', 'She goes to the hospital by taxi.', 'To the hospital she goes by taxi.', 'By taxi she goes to the hospital.'], jawaban_benar: 'She goes to the hospital by taxi.', level: 2, explanation: 'Subjek + Verb + Ket. Tempat + Ket. Alat.' },
    { soal: 'Translate: "Pak Anton pergi ke kantor naik kereta."', pilihan: ['Mr. Anton goes to the office by train.', 'Mr. Anton go to the office by train.', 'Mr. Anton goes to the office by bus.', 'Mr. Anton is go to the office by train.'], jawaban_benar: 'Mr. Anton goes to the office by train.', level: 2, explanation: 'Mr. Anton (He) + goes. Kereta = train.' },
    { soal: 'Read: "Ayu doesn\'t have a bike. Her school is near. She goes to school on foot."\nHow does Ayu go to school?', pilihan: ['By bike', 'By bus', 'She walks (on foot)', 'By car'], jawaban_benar: 'She walks (on foot)', level: 2, explanation: 'Teks menyatakan "on foot" (jalan kaki).' },
    { soal: 'What is a "Helicopter"?', pilihan: ['Kendaraan di atas rel', 'Pesawat dengan baling-baling besar di atasnya', 'Kapal selam', 'Bus tingkat'], jawaban_benar: 'Pesawat dengan baling-baling besar di atasnya', level: 2, explanation: 'Helikopter adalah kendaraan udara dengan rotor baling-baling.' },
    { soal: 'You wait for a bus at the...', pilihan: ['Airport', 'Railway station', 'Bus stop / Bus station', 'Harbor'], jawaban_benar: 'Bus stop / Bus station', level: 2, explanation: 'Tempat menunggu bus = halte/terminal.' },
    { soal: 'You wait for a train at the...', pilihan: ['Airport', 'Railway station', 'Bus stop', 'Harbor'], jawaban_benar: 'Railway station', level: 2, explanation: 'Stasiun kereta api = railway station.' },
    // 3 Sukar
    { soal: 'Read the short text:\n"My father works in a different city. Every Monday morning, he goes to the airport. He goes to work by plane."\nWhere does his father go on Monday morning?', pilihan: ['To the railway station', 'To the bus stop', 'To the harbor', 'To the airport'], jawaban_benar: 'To the airport', level: 3, explanation: 'Bandara (airport) adalah tempat naik pesawat (plane).' },
    { soal: 'Translate the negative sentence: "Adik perempuanku tidak pergi ke sekolah naik bus."', pilihan: ['My sister doesn\'t goes to school by bus.', 'My sister don\'t go to school by bus.', 'My sister doesn\'t go to school by bus.', 'My sister not go to school by bus.'], jawaban_benar: 'My sister doesn\'t go to school by bus.', level: 3, explanation: 'My sister (She) + doesn\'t + go (kata kerja kembali ke bentuk dasar).' },
    { soal: 'Match the vehicle to its driver:\n1. Plane -> Pilot\n2. Ship -> Captain\n3. Train -> ?', pilihan: ['Driver', 'Rider', 'Machinist / Engineer', 'Sailor'], jawaban_benar: 'Machinist / Engineer', level: 3, explanation: 'Pengemudi kereta api adalah masinis (engineer / train driver).' }
  ]
};

// Koreksi soal no 2 di k4-bing-12
soalData['k4-bing-12'][1] = { 
  soal: 'A: "How does Tono go to school?"\nB: "He goes ___." (Jalan kaki)', 
  pilihan: ['by foot', 'on foot', 'by walk', 'on walk'], 
  jawaban_benar: 'on foot', 
  level: 1, 
  explanation: 'Jalan kaki menggunakan preposisi "on" (on foot).' 
};

let sql = `
-- Migration: 066_seed_k4_bing_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k4-bing-07 sampai 12 (Total 120 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];
  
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

fs.writeFileSync('supabase/migrations/066_seed_k4_bing_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/066_seed_k4_bing_batch_2.sql (120 soal real k4-bing batch 2)');
