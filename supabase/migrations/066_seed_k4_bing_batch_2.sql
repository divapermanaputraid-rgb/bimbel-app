
-- Migration: 066_seed_k4_bing_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k4-bing-07 sampai 12 (Total 120 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k4-bing-07-01', 'k4-bing-07', 'choose_correct', 'Translate: "Aku bisa membuat telur goreng."', '["I can make fried egg.","I can make fried chicken.","I make fried egg.","Can I make fried egg?"]'::jsonb, '"I can make fried egg."'::jsonb, 1, 10, 'Bisa = can. Membuat telur goreng = make fried egg.'
),
(
  'k4-bing-07-02', 'k4-bing-07', 'choose_correct', '"Can" in Indonesian means...', '["Tidak bisa","Bisa / Dapat","Harus","Boleh"]'::jsonb, '"Bisa / Dapat"'::jsonb, 1, 10, 'Can berarti memiliki kemampuan.'
),
(
  'k4-bing-07-03', 'k4-bing-07', 'choose_correct', '"Cannot" or "Can''t" in Indonesian means...', '["Tidak bisa / Tidak dapat","Bisa","Harus","Dilarang"]'::jsonb, '"Tidak bisa / Tidak dapat"'::jsonb, 1, 10, 'Cannot adalah bentuk negatif dari can.'
),
(
  'k4-bing-07-04', 'k4-bing-07', 'choose_correct', 'A: "Can you swim?"
B: "Yes, I ___."', '["can","cannot","am","do"]'::jsonb, '"can"'::jsonb, 1, 10, 'Pertanyaan "Can you" dijawab positif dengan "Yes, I can".'
),
(
  'k4-bing-07-05', 'k4-bing-07', 'choose_correct', 'A: "Can you ride a bike?"
B: "No, I ___."', '["can","can't","do","don't"]'::jsonb, '"can't"'::jsonb, 1, 10, 'Pertanyaan "Can you" dijawab negatif dengan "No, I can''t".'
),
(
  'k4-bing-07-06', 'k4-bing-07', 'choose_correct', 'Translate: "Budi tidak bisa berenang."', '["Budi can swim.","Budi cannot swims.","Budi cannot swim.","Budi is not swim."]'::jsonb, '"Budi cannot swim."'::jsonb, 1, 10, 'Tidak bisa = cannot.'
),
(
  'k4-bing-07-07', 'k4-bing-07', 'choose_correct', '"Make" in Indonesian means...', '["Membuat","Makan","Mandi","Menulis"]'::jsonb, '"Membuat"'::jsonb, 1, 10, 'Make = membuat.'
),
(
  'k4-bing-07-08', 'k4-bing-07', 'choose_correct', 'What can you do with a book?', '["I can eat it.","I can read it.","I can drink it.","I can sleep it."]'::jsonb, '"I can read it."'::jsonb, 1, 10, 'Buku dibaca (read).'
),
(
  'k4-bing-07-09', 'k4-bing-07', 'choose_correct', 'Translate: "Apakah kamu bisa menari?"', '["Can you sing?","Can you dance?","Do you dance?","Are you dance?"]'::jsonb, '"Can you dance?"'::jsonb, 1, 10, 'Apakah bisa = Can you. Menari = dance.'
),
(
  'k4-bing-07-10', 'k4-bing-07', 'choose_correct', 'A fish ___ swim in the water.', '["can","can't","is","does"]'::jsonb, '"can"'::jsonb, 1, 10, 'Ikan memiliki kemampuan berenang (can).'
),
(
  'k4-bing-07-11', 'k4-bing-07', 'choose_correct', 'Rearrange these words: make - I - can - a cake - .', '["I can make a cake.","Can I make a cake.","I make can a cake.","A cake I can make."]'::jsonb, '"I can make a cake."'::jsonb, 2, 10, 'Subjek + can + verb1.'
),
(
  'k4-bing-07-12', 'k4-bing-07', 'choose_correct', 'A bird can fly, but it ___ swim.', '["can","can't","is","does"]'::jsonb, '"can't"'::jsonb, 2, 10, 'Burung tidak bisa berenang (umumnya).'
),
(
  'k4-bing-07-13', 'k4-bing-07', 'choose_correct', 'Translate: "Mereka bisa bermain sepak bola."', '["They can play football.","We can play football.","They play football.","They can playing football."]'::jsonb, '"They can play football."'::jsonb, 2, 10, 'Mereka = They, bisa = can, bermain bola = play football.'
),
(
  'k4-bing-07-14', 'k4-bing-07', 'choose_correct', 'Choose the correct sentence!', '["She can cooks.","She can cooking.","She can cook.","She cans cook."]'::jsonb, '"She can cook."'::jsonb, 2, 10, 'Setelah "can" harus diikuti kata kerja bentuk dasar (Verb 1 tanpa s/es/ing).'
),
(
  'k4-bing-07-15', 'k4-bing-07', 'choose_correct', 'A: "___ your brother make fried rice?"
B: "Yes, he can."', '["Does","Is","Can","Do"]'::jsonb, '"Can"'::jsonb, 2, 10, 'Jawaban "Yes, he can" berarti pertanyaannya menggunakan "Can".'
),
(
  'k4-bing-07-16', 'k4-bing-07', 'choose_correct', 'What can a chef do?', '["He can cook delicious food.","He can fly an airplane.","He can catch thieves.","He can teach students."]'::jsonb, '"He can cook delicious food."'::jsonb, 2, 10, 'Koki (chef) bisa memasak.'
),
(
  'k4-bing-07-17', 'k4-bing-07', 'choose_correct', 'I ___ speak English well. (Saya bisa)', '["can","can't","am","like"]'::jsonb, '"can"'::jsonb, 2, 10, 'Bisa = can.'
),
(
  'k4-bing-07-18', 'k4-bing-07', 'choose_correct', 'Find the mistake in this sentence: "He can plays the guitar very well."', '["He","can","plays","guitar"]'::jsonb, '"plays"'::jsonb, 3, 10, 'Setelah "can" tidak boleh ada tambahan "s". Seharusnya "play".'
),
(
  'k4-bing-07-19', 'k4-bing-07', 'choose_correct', 'Read the dialogue:
Tom: "Can you help me lift this box?"
Jerry: "I am sorry, I can''t. My arm hurts."
Why does Jerry refuse?', '["Because he can lift the box.","Because he doesn't want to help.","Because his arm hurts (tangannya sakit).","Because the box is small."]'::jsonb, '"Because his arm hurts (tangannya sakit)."'::jsonb, 3, 10, 'Jerry berkata "My arm hurts".'
),
(
  'k4-bing-07-20', 'k4-bing-07', 'choose_correct', 'Translate into English: "Ibuku bisa membuat kue, tetapi ayahku tidak bisa."', '["My mother can make a cake, but my father can't.","My mother make a cake, but my father doesn't.","My mother can making a cake, but my father cannot.","My mother can make a cake, and my father can."]'::jsonb, '"My mother can make a cake, but my father can't."'::jsonb, 3, 10, 'Tetapi ayahku tidak bisa = but my father can''t.'
),
(
  'k4-bing-08-01', 'k4-bing-08', 'choose_correct', '"Time" in Indonesian means...', '["Jam","Waktu","Menit","Hari"]'::jsonb, '"Waktu"'::jsonb, 1, 10, 'Time = waktu.'
),
(
  'k4-bing-08-02', 'k4-bing-08', 'choose_correct', '"O''clock" is used when the minute hand is at...', '["6","3","9","12"]'::jsonb, '"12"'::jsonb, 1, 10, 'O''clock (tepat) digunakan saat jarum panjang menunjuk angka 12.'
),
(
  'k4-bing-08-03', 'k4-bing-08', 'choose_correct', 'What time is it? (07:00)', '["It is six o'clock.","It is seven o'clock.","It is eight o'clock.","It is nine o'clock."]'::jsonb, '"It is seven o'clock."'::jsonb, 1, 10, 'Jam 7 tepat = Seven o''clock.'
),
(
  'k4-bing-08-04', 'k4-bing-08', 'choose_correct', 'What time is it? (10:00)', '["It is ten o'clock.","It is twelve o'clock.","It is two o'clock.","It is one o'clock."]'::jsonb, '"It is ten o'clock."'::jsonb, 1, 10, 'Jam 10 tepat = Ten o''clock.'
),
(
  'k4-bing-08-05', 'k4-bing-08', 'choose_correct', '"Half past" means...', '["Lebih seperempat (15 menit)","Kurang seperempat","Lebih setengah (30 menit)","Tepat"]'::jsonb, '"Lebih setengah (30 menit)"'::jsonb, 1, 10, 'Half past = lewat 30 menit.'
),
(
  'k4-bing-08-06', 'k4-bing-08', 'choose_correct', 'What time is "Half past six"?', '["05:30","06:00","06:30","07:30"]'::jsonb, '"06:30"'::jsonb, 1, 10, 'Jam 6 lewat 30 menit.'
),
(
  'k4-bing-08-07', 'k4-bing-08', 'choose_correct', '"Be on time" means...', '["Terlambat","Tepat waktu","Cepat-cepat","Pulang"]'::jsonb, '"Tepat waktu"'::jsonb, 1, 10, 'On time = tepat pada waktunya (tidak terlambat).'
),
(
  'k4-bing-08-08', 'k4-bing-08', 'choose_correct', 'If school starts at 07:00 and you arrive at 07:15, you are...', '["Early","On time","Late","Fast"]'::jsonb, '"Late"'::jsonb, 1, 10, 'Late = terlambat.'
),
(
  'k4-bing-08-09', 'k4-bing-08', 'choose_correct', 'A: "___ is it?"
B: "It is nine o''clock."', '["What day","What color","What time","Who"]'::jsonb, '"What time"'::jsonb, 1, 10, 'Menanyakan jam menggunakan "What time".'
),
(
  'k4-bing-08-10', 'k4-bing-08', 'choose_correct', 'If you want to know the time, you ask...', '["How are you?","What is your name?","What time is it?","Where are you?"]'::jsonb, '"What time is it?"'::jsonb, 1, 10, 'Jam berapa ini = What time is it?'
),
(
  'k4-bing-08-11', 'k4-bing-08', 'choose_correct', 'Look at the clock: The short hand is on 4. The long hand is on 12. What time is it?', '["It is twelve o'clock.","It is four o'clock.","It is half past four.","It is four fifteen."]'::jsonb, '"It is four o'clock."'::jsonb, 2, 10, 'Jarum pendek di 4, panjang di 12 = jam 4 tepat.'
),
(
  'k4-bing-08-12', 'k4-bing-08', 'choose_correct', 'What time is "Half past eight"?', '["08:00","07:30","08:30","09:30"]'::jsonb, '"08:30"'::jsonb, 2, 10, 'Jam 8 lewat 30 menit.'
),
(
  'k4-bing-08-13', 'k4-bing-08', 'choose_correct', 'We use the preposition "___" for time. (Example: I go to school ___ 6 o''clock).', '["in","on","at","to"]'::jsonb, '"at"'::jsonb, 2, 10, 'Waktu spesifik (jam) didahului kata depan "at".'
),
(
  'k4-bing-08-14', 'k4-bing-08', 'choose_correct', 'Translate: "Saya bangun jam setengah enam."', '["I wake up at five o'clock.","I wake up at half past five.","I wake up at half past six.","I wake up at six o'clock."]'::jsonb, '"I wake up at half past five."'::jsonb, 2, 10, 'Setengah enam = jam 5 lewat 30 = half past five.'
),
(
  'k4-bing-08-15', 'k4-bing-08', 'choose_correct', 'If it is 09:30, you can say...', '["It is nine o'clock.","It is half past nine.","It is half past eight.","It is ten o'clock."]'::jsonb, '"It is half past nine."'::jsonb, 2, 10, 'Jam 9 lewat 30.'
),
(
  'k4-bing-08-16', 'k4-bing-08', 'choose_correct', 'A: "What time do you go to bed?"
B: "I go to bed ___ nine o''clock."', '["at","on","in","for"]'::jsonb, '"at"'::jsonb, 2, 10, 'Preposisi waktu adalah at.'
),
(
  'k4-bing-08-17', 'k4-bing-08', 'choose_correct', 'A student who is always "on time" is a ___ student.', '["bad","lazy","good and disciplined","angry"]'::jsonb, '"good and disciplined"'::jsonb, 2, 10, 'Tepat waktu adalah ciri siswa disiplin.'
),
(
  'k4-bing-08-18', 'k4-bing-08', 'choose_correct', 'Translate into English: "Pelajaran dimulai tepat jam tujuh."', '["The lesson starts at seven o'clock.","The lesson starts at half past seven.","The lesson finishes at seven o'clock.","The lesson starts on seven o'clock."]'::jsonb, '"The lesson starts at seven o'clock."'::jsonb, 3, 10, 'Dimulai = starts, jam tujuh tepat = at seven o''clock.'
),
(
  'k4-bing-08-19', 'k4-bing-08', 'choose_correct', 'Read the short text:
"Tono''s bus leaves at 06:30. Tono arrives at the bus stop at 06:45."
What happens to Tono?', '["He is early.","He is on time.","He misses the bus because he is late.","He drives the bus."]'::jsonb, '"He misses the bus because he is late."'::jsonb, 3, 10, 'Bus berangkat 06:30, Tono datang 06:45. Tono terlambat 15 menit dan ketinggalan bus.'
),
(
  'k4-bing-08-20', 'k4-bing-08', 'choose_correct', '"A quarter past two" is the same as...', '["02:15","02:30","02:45","01:15"]'::jsonb, '"02:15"'::jsonb, 3, 10, 'A quarter = seperempat (15 menit). Past = lewat. Jadi jam 2 lewat 15.'
),
(
  'k4-bing-09-01', 'k4-bing-09', 'choose_correct', '"After" in Indonesian is...', '["Sebelum","Sesudah","Pagi","Malam"]'::jsonb, '"Sesudah"'::jsonb, 1, 10, 'After = setelah/sesudah.'
),
(
  'k4-bing-09-02', 'k4-bing-09', 'choose_correct', '"Before" in Indonesian is...', '["Sesudah","Kemarin","Sebelum","Besok"]'::jsonb, '"Sebelum"'::jsonb, 1, 10, 'Before = sebelum.'
),
(
  'k4-bing-09-03', 'k4-bing-09', 'choose_correct', 'Translate: "Saya pergi sekolah setelah sarapan."', '["I go to school after breakfast.","I go to school before breakfast.","I have breakfast after school.","I don't go to school."]'::jsonb, '"I go to school after breakfast."'::jsonb, 1, 10, 'Setelah = after.'
),
(
  'k4-bing-09-04', 'k4-bing-09', 'choose_correct', 'Translate: "Saya mencuci tangan sebelum makan."', '["I wash my hands after eating.","I wash my hands before eating.","I eat before washing hands.","I eat and wash hands."]'::jsonb, '"I wash my hands before eating."'::jsonb, 1, 10, 'Sebelum = before.'
),
(
  'k4-bing-09-05', 'k4-bing-09', 'choose_correct', 'I brush my teeth ___ going to bed. (sebelum)', '["after","before","in","on"]'::jsonb, '"before"'::jsonb, 1, 10, 'Gosok gigi dilakukan sebelum tidur.'
),
(
  'k4-bing-09-06', 'k4-bing-09', 'choose_correct', 'I do my homework ___ school. (setelah)', '["after","before","at","in"]'::jsonb, '"after"'::jsonb, 1, 10, 'Mengerjakan PR dilakukan setelah pulang sekolah.'
),
(
  'k4-bing-09-07', 'k4-bing-09', 'choose_correct', 'Tuesday comes ___ Monday.', '["before","after","on","in"]'::jsonb, '"after"'::jsonb, 1, 10, 'Selasa datang setelah Senin.'
),
(
  'k4-bing-09-08', 'k4-bing-09', 'choose_correct', 'Thursday comes ___ Friday.', '["before","after","at","on"]'::jsonb, '"before"'::jsonb, 1, 10, 'Kamis datang sebelum Jumat.'
),
(
  'k4-bing-09-09', 'k4-bing-09', 'choose_correct', 'I have lunch ___ the afternoon.', '["in","on","at","after"]'::jsonb, '"in"'::jsonb, 1, 10, 'Bagian hari menggunakan in (in the afternoon).'
),
(
  'k4-bing-09-10', 'k4-bing-09', 'choose_correct', 'What do you say when you leave for school?', '["Good morning, Mom. I go to school now.","Good night.","Thank you.","I am sorry."]'::jsonb, '"Good morning, Mom. I go to school now."'::jsonb, 1, 10, 'Pamit pergi sekolah di pagi hari.'
),
(
  'k4-bing-09-11', 'k4-bing-09', 'choose_correct', 'Read: "I take a bath before having breakfast."
Which activity is done FIRST (lebih dulu)?', '["Taking a bath","Having breakfast","Going to school","Sleeping"]'::jsonb, '"Taking a bath"'::jsonb, 2, 10, 'Mandi sebelum sarapan. Berarti mandi duluan.'
),
(
  'k4-bing-09-12', 'k4-bing-09', 'choose_correct', 'Read: "I play football after school."
Which activity is done LAST (belakangan)?', '["Going to school","Playing football","Having breakfast","Sleeping"]'::jsonb, '"Playing football"'::jsonb, 2, 10, 'Bermain bola setelah sekolah. Berarti main bola belakangan.'
),
(
  'k4-bing-09-13', 'k4-bing-09', 'choose_correct', 'Rearrange: wash - hands - your - eating - before - .', '["Eating before wash your hands.","Wash your hands before eating.","Before wash your hands eating.","Your hands wash before eating."]'::jsonb, '"Wash your hands before eating."'::jsonb, 2, 10, 'Cucilah tanganmu sebelum makan.'
),
(
  'k4-bing-09-14', 'k4-bing-09', 'choose_correct', 'Translate: "Budi menonton TV setelah mengerjakan PR."', '["Budi watches TV before doing his homework.","Budi does his homework after watching TV.","Budi watches TV after doing his homework.","Budi watches TV and doing homework."]'::jsonb, '"Budi watches TV after doing his homework."'::jsonb, 2, 10, 'Nonton TV = watches TV. Setelah = after. PR = doing homework.'
),
(
  'k4-bing-09-15', 'k4-bing-09', 'choose_correct', 'What number comes after forty-nine (49)?', '["Forty-eight (48)","Fifty (50)","Fifty-one (51)","Forty (40)"]'::jsonb, '"Fifty (50)"'::jsonb, 2, 10, 'Setelah 49 adalah 50.'
),
(
  'k4-bing-09-16', 'k4-bing-09', 'choose_correct', 'What number comes before one hundred (100)?', '["Ninety-eight (98)","Ninety-nine (99)","Ninety (90)","Eighty-nine (89)"]'::jsonb, '"Ninety-nine (99)"'::jsonb, 2, 10, 'Sebelum 100 adalah 99.'
),
(
  'k4-bing-09-17', 'k4-bing-09', 'choose_correct', 'A: "What do you do after dinner?"
B: "I ___ TV."', '["sleep","watch","read","eat"]'::jsonb, '"watch"'::jsonb, 2, 10, 'Kegiatan yang pas dengan TV adalah menonton (watch).'
),
(
  'k4-bing-09-18', 'k4-bing-09', 'choose_correct', 'Read the short story:
"After coming home from school, Tono has lunch. Then, he takes a nap. After waking up, he plays football."
What does Tono do right BEFORE playing football?', '["Takes a nap","Has lunch","Goes to school","Takes a bath"]'::jsonb, '"Takes a nap"'::jsonb, 3, 10, 'Sebelum bermain bola, dia tidur siang (takes a nap).'
),
(
  'k4-bing-09-19', 'k4-bing-09', 'choose_correct', 'Choose the sentence that means the same as "I have breakfast, then I go to school".', '["I have breakfast after going to school.","I go to school before having breakfast.","I go to school after having breakfast.","I don't go to school."]'::jsonb, '"I go to school after having breakfast."'::jsonb, 3, 10, 'Makan dulu baru berangkat = Berangkat setelah makan.'
),
(
  'k4-bing-09-20', 'k4-bing-09', 'choose_correct', 'Fill in the blanks: "August comes ___ July, and September comes ___ August."', '["after / after","before / before","after / before","before / after"]'::jsonb, '"after / after"'::jsonb, 3, 10, 'Agustus setelah Juli. September setelah Agustus.'
),
(
  'k4-bing-10-01', 'k4-bing-10', 'choose_correct', '"Always" in Indonesian means...', '["Kadang-kadang","Selalu","Tidak pernah","Sering"]'::jsonb, '"Selalu"'::jsonb, 1, 10, 'Always = selalu (100%).'
),
(
  'k4-bing-10-02', 'k4-bing-10', 'choose_correct', '"Never" in Indonesian means...', '["Selalu","Kadang-kadang","Tidak pernah","Biasanya"]'::jsonb, '"Tidak pernah"'::jsonb, 1, 10, 'Never = tidak pernah (0%).'
),
(
  'k4-bing-10-03', 'k4-bing-10', 'choose_correct', '"Usually" in Indonesian means...', '["Selalu","Tidak pernah","Biasanya","Jarang"]'::jsonb, '"Biasanya"'::jsonb, 1, 10, 'Usually = biasanya.'
),
(
  'k4-bing-10-04', 'k4-bing-10', 'choose_correct', '"Get up" means...', '["Tidur","Bangun (dari tempat tidur)","Mandi","Makan"]'::jsonb, '"Bangun (dari tempat tidur)"'::jsonb, 1, 10, 'Get up = bangun tidur.'
),
(
  'k4-bing-10-05', 'k4-bing-10', 'choose_correct', 'He ___ gets up at 5 o''clock every day. (selalu)', '["never","always","sometimes","rarely"]'::jsonb, '"always"'::jsonb, 1, 10, 'Selalu = always.'
),
(
  'k4-bing-10-06', 'k4-bing-10', 'choose_correct', 'Translate: "Saya tidak pernah datang terlambat."', '["I always come late.","I never come late.","I usually come late.","I sometimes come late."]'::jsonb, '"I never come late."'::jsonb, 1, 10, 'Tidak pernah = never.'
),
(
  'k4-bing-10-07', 'k4-bing-10', 'choose_correct', 'I ___ brush my teeth before sleeping. (selalu)', '["never","always","am","is"]'::jsonb, '"always"'::jsonb, 1, 10, 'Gosok gigi sebelum tidur adalah kebiasaan baik (always).'
),
(
  'k4-bing-10-08', 'k4-bing-10', 'choose_correct', 'Budi is a good student. He ___ does his homework.', '["never","always","doesn't","isn't"]'::jsonb, '"always"'::jsonb, 1, 10, 'Siswa baik selalu (always) mengerjakan PR.'
),
(
  'k4-bing-10-09', 'k4-bing-10', 'choose_correct', 'The sun ___ rises in the East.', '["never","always","sometimes","usually"]'::jsonb, '"always"'::jsonb, 1, 10, 'Matahari 100% selalu terbit di Timur.'
),
(
  'k4-bing-10-10', 'k4-bing-10', 'choose_correct', 'A fish ___ walks on the road.', '["always","usually","never","sometimes"]'::jsonb, '"never"'::jsonb, 1, 10, 'Ikan tidak pernah (never) berjalan di jalanan.'
),
(
  'k4-bing-10-11', 'k4-bing-10', 'choose_correct', 'Choose the correct sentence form for Simple Present Tense!', '["He always get up at 5.","He always getting up at 5.","He always gets up at 5.","He is always get up at 5."]'::jsonb, '"He always gets up at 5."'::jsonb, 2, 10, 'Subjek He + Adverb + Verb(s/es) -> gets.'
),
(
  'k4-bing-10-12', 'k4-bing-10', 'choose_correct', 'Rearrange these words: late - she - is - never - .', '["She never is late.","She is late never.","She is never late.","Never she is late."]'::jsonb, '"She is never late."'::jsonb, 2, 10, 'Jika ada to be, Adverb diletakkan setelah to be: She is never late.'
),
(
  'k4-bing-10-13', 'k4-bing-10', 'choose_correct', 'Rearrange these words: always - I - early - wake up - .', '["I always wake up early.","I wake up always early.","Always I wake up early.","I wake up early always."]'::jsonb, '"I always wake up early."'::jsonb, 2, 10, 'Jika kata kerja biasa, Adverb diletakkan sebelum kata kerja: I always wake up.'
),
(
  'k4-bing-10-14', 'k4-bing-10', 'choose_correct', 'Translate: "Mereka biasanya bermain bola di hari Minggu."', '["They never play football on Sunday.","They usually play football on Sunday.","They always play football on Sunday.","They sometimes play football on Sunday."]'::jsonb, '"They usually play football on Sunday."'::jsonb, 2, 10, 'Biasanya = usually.'
),
(
  'k4-bing-10-15', 'k4-bing-10', 'choose_correct', 'What does "Sometimes" mean?', '["Selalu","Biasanya","Kadang-kadang","Tidak pernah"]'::jsonb, '"Kadang-kadang"'::jsonb, 2, 10, 'Sometimes = kadang-kadang (50%).'
),
(
  'k4-bing-10-16', 'k4-bing-10', 'choose_correct', 'A: "Do you play video games?"
B: "Yes, but not every day. I ___ play video games on weekends."', '["always","never","sometimes","am"]'::jsonb, '"sometimes"'::jsonb, 2, 10, 'Karena tidak setiap hari, jawabannya adalah kadang-kadang (sometimes).'
),
(
  'k4-bing-10-17', 'k4-bing-10', 'choose_correct', 'Siti ___ eats spicy food because she gets a stomachache.', '["always","never","usually","often"]'::jsonb, '"never"'::jsonb, 2, 10, 'Karena bikin sakit perut, masuk akal jika dia tidak pernah memakannya (never).'
),
(
  'k4-bing-10-18', 'k4-bing-10', 'choose_correct', 'Which sentence is grammatically correct?', '["My mother never cooks on Sunday.","My mother never cook on Sunday.","My mother is never cooks on Sunday.","My mother don't never cook on Sunday."]'::jsonb, '"My mother never cooks on Sunday."'::jsonb, 3, 10, 'Subjek "My mother" (She) + never + Verb-s (cooks).'
),
(
  'k4-bing-10-19', 'k4-bing-10', 'choose_correct', 'What is the correct order of frequency from 100% to 0%?', '["Always - Usually - Sometimes - Never","Never - Sometimes - Usually - Always","Usually - Always - Never - Sometimes","Always - Sometimes - Usually - Never"]'::jsonb, '"Always - Usually - Sometimes - Never"'::jsonb, 3, 10, 'Selalu, Biasanya, Kadang-kadang, Tidak pernah.'
),
(
  'k4-bing-10-20', 'k4-bing-10', 'choose_correct', 'Translate into English: "Ayahku selalu minum kopi di pagi hari."', '["My father always drinks coffee in the morning.","My father always drink coffee in the morning.","My father is always drink coffee in the morning.","My father never drinks coffee in the morning."]'::jsonb, '"My father always drinks coffee in the morning."'::jsonb, 3, 10, 'My father (He) + always + drinks.'
),
(
  'k4-bing-11-01', 'k4-bing-11', 'choose_correct', 'Translate: "Bagaimana kamu pergi ke sekolah?"', '["What do you go to school?","Where do you go to school?","How do you go to school?","Who do you go to school?"]'::jsonb, '"How do you go to school?"'::jsonb, 1, 10, 'Menanyakan cara/kendaraan menggunakan "How".'
),
(
  'k4-bing-11-02', 'k4-bing-11', 'choose_correct', '"By bus" means...', '["Naik sepeda","Naik mobil","Naik bus","Jalan kaki"]'::jsonb, '"Naik bus"'::jsonb, 1, 10, 'By bus = naik bus.'
),
(
  'k4-bing-11-03', 'k4-bing-11', 'choose_correct', '"By car" means...', '["Naik motor","Naik mobil","Naik kereta","Naik pesawat"]'::jsonb, '"Naik mobil"'::jsonb, 1, 10, 'By car = naik mobil.'
),
(
  'k4-bing-11-04', 'k4-bing-11', 'choose_correct', '"By motorcycle" means...', '["Naik sepeda","Naik sepeda motor","Naik mobil","Jalan kaki"]'::jsonb, '"Naik sepeda motor"'::jsonb, 1, 10, 'Motorcycle = sepeda motor.'
),
(
  'k4-bing-11-05', 'k4-bing-11', 'choose_correct', '"By bicycle / bike" means...', '["Naik motor","Naik mobil","Naik sepeda","Naik bus"]'::jsonb, '"Naik sepeda"'::jsonb, 1, 10, 'Bike = sepeda.'
),
(
  'k4-bing-11-06', 'k4-bing-11', 'choose_correct', '"On foot" means...', '["Naik mobil","Jalan kaki","Naik bus","Naik kereta"]'::jsonb, '"Jalan kaki"'::jsonb, 1, 10, 'Pengecualian, jalan kaki menggunakan preposisi "on" (on foot).'
),
(
  'k4-bing-11-07', 'k4-bing-11', 'choose_correct', 'A: "___ do you go to school?"
B: "I go to school by bike."', '["What","Where","How","When"]'::jsonb, '"How"'::jsonb, 1, 10, 'Menanyakan cara.'
),
(
  'k4-bing-11-08', 'k4-bing-11', 'choose_correct', 'Translate: "Saya pergi ke sekolah jalan kaki."', '["I go to school by foot.","I go to school on foot.","I go to school by walk.","I go to school on walk."]'::jsonb, '"I go to school on foot."'::jsonb, 1, 10, 'Jalan kaki = on foot.'
),
(
  'k4-bing-11-09', 'k4-bing-11', 'choose_correct', 'I go to Jakarta by ___. (Kereta api)', '["Bus","Car","Train","Plane"]'::jsonb, '"Train"'::jsonb, 1, 10, 'Kereta api = train.'
),
(
  'k4-bing-11-10', 'k4-bing-11', 'choose_correct', 'A plane flies in the...', '["Sky","Water","Road","Railway"]'::jsonb, '"Sky"'::jsonb, 1, 10, 'Pesawat (plane) terbang di langit (sky).'
),
(
  'k4-bing-11-11', 'k4-bing-11', 'choose_correct', 'A train moves on the...', '["Sky","Water","Railway / Tracks","Road"]'::jsonb, '"Railway / Tracks"'::jsonb, 2, 10, 'Kereta berjalan di atas rel.'
),
(
  'k4-bing-11-12', 'k4-bing-11', 'choose_correct', 'A ship sails on the...', '["Sky","Sea / Water","Railway","Road"]'::jsonb, '"Sea / Water"'::jsonb, 2, 10, 'Kapal (ship) berlayar di laut.'
),
(
  'k4-bing-11-13', 'k4-bing-11', 'choose_correct', 'Translate: "Budi pergi ke Surabaya naik pesawat."', '["Budi goes to Surabaya by plane.","Budi goes to Surabaya by train.","Budi goes to Surabaya by bus.","Budi goes to Surabaya by ship."]'::jsonb, '"Budi goes to Surabaya by plane."'::jsonb, 2, 10, 'Pesawat = plane.'
),
(
  'k4-bing-11-14', 'k4-bing-11', 'choose_correct', 'A: "How does your father go to work?"
B: "He ___ to work by car."', '["go","goes","going","is go"]'::jsonb, '"goes"'::jsonb, 2, 10, 'He + Verb(es) -> goes.'
),
(
  'k4-bing-11-15', 'k4-bing-11', 'choose_correct', 'Rearrange these words: school - I - to - go - bus - by - .', '["I by bus go to school.","I go to school by bus.","By bus I go to school.","I go to by bus school."]'::jsonb, '"I go to school by bus."'::jsonb, 2, 10, 'S + V + Keterangan tempat + Keterangan alat.'
),
(
  'k4-bing-11-16', 'k4-bing-11', 'choose_correct', 'Which one is NOT a land transportation (kendaraan darat)?', '["Car","Bus","Train","Ship"]'::jsonb, '"Ship"'::jsonb, 2, 10, 'Kapal (ship) adalah kendaraan air.'
),
(
  'k4-bing-11-17', 'k4-bing-11', 'choose_correct', 'What transportation has two wheels and needs an engine (mesin)?', '["Bicycle","Car","Motorcycle","Bus"]'::jsonb, '"Motorcycle"'::jsonb, 2, 10, 'Dua roda + mesin = sepeda motor.'
),
(
  'k4-bing-11-18', 'k4-bing-11', 'choose_correct', 'Choose the grammatically correct question!', '["How do she go to school?","How does she go to school?","How is she go to school?","How are she go to school?"]'::jsonb, '"How does she go to school?"'::jsonb, 3, 10, 'Subjek She menggunakan kata bantu "does" untuk pertanyaan.'
),
(
  'k4-bing-11-19', 'k4-bing-11', 'choose_correct', 'Translate into English: "Ibuku pergi ke pasar jalan kaki."', '["My mother goes to the market by foot.","My mother go to the market on foot.","My mother goes to the market on foot.","My mother is go to the market on foot."]'::jsonb, '"My mother goes to the market on foot."'::jsonb, 3, 10, 'My mother + goes. Jalan kaki = on foot.'
),
(
  'k4-bing-11-20', 'k4-bing-11', 'choose_correct', 'Find the mistake: "They goes to Bali by plane."', '["They","goes","Bali","by plane"]'::jsonb, '"goes"'::jsonb, 3, 10, 'Subjek "They" seharusnya menggunakan verb asal "go" tanpa es.'
),
(
  'k4-bing-12-01', 'k4-bing-12', 'choose_correct', 'Translate: "Dia (laki-laki) pergi ke sekolah naik sepeda."', '["He go to school by bike.","He goes to school by bike.","She goes to school by bike.","He goes to school on bike."]'::jsonb, '"He goes to school by bike."'::jsonb, 1, 10, 'He + goes, naik sepeda = by bike.'
),
(
  'k4-bing-12-02', 'k4-bing-12', 'choose_correct', 'A: "How does Tono go to school?"
B: "He goes ___." (Jalan kaki)', '["by foot","on foot","by walk","on walk"]'::jsonb, '"on foot"'::jsonb, 1, 10, 'Jalan kaki menggunakan preposisi "on" (on foot).'
),
(
  'k4-bing-12-03', 'k4-bing-12', 'choose_correct', '"He goes to school by bike." What does he ride?', '["A car","A bus","A bicycle","A motorcycle"]'::jsonb, '"A bicycle"'::jsonb, 1, 10, 'Bike = bicycle (sepeda).'
),
(
  'k4-bing-12-04', 'k4-bing-12', 'choose_correct', '"She goes to school by bus." What does she take?', '["A bus","A car","A train","A plane"]'::jsonb, '"A bus"'::jsonb, 1, 10, 'Bus = bus.'
),
(
  'k4-bing-12-05', 'k4-bing-12', 'choose_correct', 'A: "Does he go to school by car?"
B: "No, he ___."', '["don't","doesn't","isn't","aren't"]'::jsonb, '"doesn't"'::jsonb, 1, 10, 'Pertanyaan "Does he" dijawab negatif "No, he doesn''t".'
),
(
  'k4-bing-12-06', 'k4-bing-12', 'choose_correct', 'Budi is 10 years old. He usually goes to school by...', '["Plane","Ship","Bike","Train"]'::jsonb, '"Bike"'::jsonb, 1, 10, 'Anak 10 tahun biasanya bersepeda ke sekolah lokal.'
),
(
  'k4-bing-12-07', 'k4-bing-12', 'choose_correct', 'My father is a pilot. He flies a...', '["Bus","Train","Car","Plane"]'::jsonb, '"Plane"'::jsonb, 1, 10, 'Pilot mengemudikan pesawat (plane).'
),
(
  'k4-bing-12-08', 'k4-bing-12', 'choose_correct', 'The person who drives a car is a...', '["Pilot","Driver","Teacher","Doctor"]'::jsonb, '"Driver"'::jsonb, 1, 10, 'Pengemudi mobil = driver.'
),
(
  'k4-bing-12-09', 'k4-bing-12', 'choose_correct', 'The vehicle with a siren that takes sick people to the hospital is an...', '["Ambulance","Bus","Taxi","Train"]'::jsonb, '"Ambulance"'::jsonb, 1, 10, 'Kendaraan untuk orang sakit = ambulance.'
),
(
  'k4-bing-12-10', 'k4-bing-12', 'choose_correct', 'If you want to cross the sea, you take a...', '["Bus","Car","Ship / Boat","Bicycle"]'::jsonb, '"Ship / Boat"'::jsonb, 1, 10, 'Menyeberang laut menggunakan kapal (ship).'
),
(
  'k4-bing-12-11', 'k4-bing-12', 'choose_correct', 'A: "___ does your mother go to the office?"
B: "She goes by car."', '["What","Where","Who","How"]'::jsonb, '"How"'::jsonb, 2, 10, 'Menanyakan cara = How.'
),
(
  'k4-bing-12-12', 'k4-bing-12', 'choose_correct', 'Rearrange: to - She - by - goes - hospital - taxi - the.', '["She goes by taxi to the hospital.","She goes to the hospital by taxi.","To the hospital she goes by taxi.","By taxi she goes to the hospital."]'::jsonb, '"She goes to the hospital by taxi."'::jsonb, 2, 10, 'Subjek + Verb + Ket. Tempat + Ket. Alat.'
),
(
  'k4-bing-12-13', 'k4-bing-12', 'choose_correct', 'Translate: "Pak Anton pergi ke kantor naik kereta."', '["Mr. Anton goes to the office by train.","Mr. Anton go to the office by train.","Mr. Anton goes to the office by bus.","Mr. Anton is go to the office by train."]'::jsonb, '"Mr. Anton goes to the office by train."'::jsonb, 2, 10, 'Mr. Anton (He) + goes. Kereta = train.'
),
(
  'k4-bing-12-14', 'k4-bing-12', 'choose_correct', 'Read: "Ayu doesn''t have a bike. Her school is near. She goes to school on foot."
How does Ayu go to school?', '["By bike","By bus","She walks (on foot)","By car"]'::jsonb, '"She walks (on foot)"'::jsonb, 2, 10, 'Teks menyatakan "on foot" (jalan kaki).'
),
(
  'k4-bing-12-15', 'k4-bing-12', 'choose_correct', 'What is a "Helicopter"?', '["Kendaraan di atas rel","Pesawat dengan baling-baling besar di atasnya","Kapal selam","Bus tingkat"]'::jsonb, '"Pesawat dengan baling-baling besar di atasnya"'::jsonb, 2, 10, 'Helikopter adalah kendaraan udara dengan rotor baling-baling.'
),
(
  'k4-bing-12-16', 'k4-bing-12', 'choose_correct', 'You wait for a bus at the...', '["Airport","Railway station","Bus stop / Bus station","Harbor"]'::jsonb, '"Bus stop / Bus station"'::jsonb, 2, 10, 'Tempat menunggu bus = halte/terminal.'
),
(
  'k4-bing-12-17', 'k4-bing-12', 'choose_correct', 'You wait for a train at the...', '["Airport","Railway station","Bus stop","Harbor"]'::jsonb, '"Railway station"'::jsonb, 2, 10, 'Stasiun kereta api = railway station.'
),
(
  'k4-bing-12-18', 'k4-bing-12', 'choose_correct', 'Read the short text:
"My father works in a different city. Every Monday morning, he goes to the airport. He goes to work by plane."
Where does his father go on Monday morning?', '["To the railway station","To the bus stop","To the harbor","To the airport"]'::jsonb, '"To the airport"'::jsonb, 3, 10, 'Bandara (airport) adalah tempat naik pesawat (plane).'
),
(
  'k4-bing-12-19', 'k4-bing-12', 'choose_correct', 'Translate the negative sentence: "Adik perempuanku tidak pergi ke sekolah naik bus."', '["My sister doesn't goes to school by bus.","My sister don't go to school by bus.","My sister doesn't go to school by bus.","My sister not go to school by bus."]'::jsonb, '"My sister doesn't go to school by bus."'::jsonb, 3, 10, 'My sister (She) + doesn''t + go (kata kerja kembali ke bentuk dasar).'
),
(
  'k4-bing-12-20', 'k4-bing-12', 'choose_correct', 'Match the vehicle to its driver:
1. Plane -> Pilot
2. Ship -> Captain
3. Train -> ?', '["Driver","Rider","Machinist / Engineer","Sailor"]'::jsonb, '"Machinist / Engineer"'::jsonb, 3, 10, 'Pengemudi kereta api adalah masinis (engineer / train driver).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
