
-- Migration: 065_seed_k4_bing_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k4-bing-01 sampai 06 (Total 120 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k4-bing-01-01', 'k4-bing-01', 'choose_correct', 'Translate: "Apa yang sedang kamu lakukan?"', '["What do you do?","What are you doing?","How are you?","Where are you?"]'::jsonb, '"What are you doing?"'::jsonb, 1, 10, '"What are you doing?" menanyakan aktivitas yang SEDANG dilakukan.'
),
(
  'k4-bing-01-02', 'k4-bing-01', 'choose_correct', 'A: "What are you doing?"
B: "I am ___ a book." (Membaca)', '["reading","writing","playing","sleeping"]'::jsonb, '"reading"'::jsonb, 1, 10, 'Membaca = reading.'
),
(
  'k4-bing-01-03', 'k4-bing-01', 'choose_correct', 'A: "What is he doing?"
B: "He is ___." (Tidur)', '["sleeping","eating","running","swimming"]'::jsonb, '"sleeping"'::jsonb, 1, 10, 'Tidur = sleeping.'
),
(
  'k4-bing-01-04', 'k4-bing-01', 'choose_correct', 'Translate: "Saya sedang makan."', '["I am eating.","I eat.","I ate.","I will eat."]'::jsonb, '"I am eating."'::jsonb, 1, 10, 'Sedang makan = am eating.'
),
(
  'k4-bing-01-05', 'k4-bing-01', 'choose_correct', 'What is she doing? She is ___ a song. (Menyanyi)', '["singing","dancing","reading","drawing"]'::jsonb, '"singing"'::jsonb, 1, 10, 'Menyanyi = singing.'
),
(
  'k4-bing-01-06', 'k4-bing-01', 'choose_correct', '"Writing" in Indonesian is...', '["Membaca","Menulis","Berlari","Melompat"]'::jsonb, '"Menulis"'::jsonb, 1, 10, 'Write = menulis, writing = sedang menulis.'
),
(
  'k4-bing-01-07', 'k4-bing-01', 'choose_correct', '"Playing football" in Indonesian is...', '["Bermain basket","Bermain tenis","Bermain sepak bola","Bermain voli"]'::jsonb, '"Bermain sepak bola"'::jsonb, 1, 10, 'Playing football = sedang bermain sepak bola.'
),
(
  'k4-bing-01-08', 'k4-bing-01', 'choose_correct', 'A: "Are you reading?"
B: "Yes, I ___."', '["do","am","are","is"]'::jsonb, '"am"'::jsonb, 1, 10, 'Pertanyaan "Are you" untuk diri sendiri dijawab "Yes, I am".'
),
(
  'k4-bing-01-09', 'k4-bing-01', 'choose_correct', 'Translate: "Mereka sedang bermain."', '["They are playing.","We are playing.","He is playing.","She is playing."]'::jsonb, '"They are playing."'::jsonb, 1, 10, 'Mereka = They. Sedang bermain = are playing.'
),
(
  'k4-bing-01-10', 'k4-bing-01', 'choose_correct', '"Watching TV" in Indonesian is...', '["Mendengarkan musik","Membaca buku","Menonton TV","Tidur siang"]'::jsonb, '"Menonton TV"'::jsonb, 1, 10, 'Watching = sedang menonton.'
),
(
  'k4-bing-01-11', 'k4-bing-01', 'choose_correct', 'Choose the correct sentence!', '["She are reading.","He am sleeping.","They is playing.","I am writing."]'::jsonb, '"I am writing."'::jsonb, 2, 10, 'To be yang tepat: I am, She is, He is, They are.'
),
(
  'k4-bing-01-12', 'k4-bing-01', 'choose_correct', 'Rearrange these words: doing - What - they - are - ?', '["Are they doing What?","What are they doing?","What they are doing?","Doing what are they?"]'::jsonb, '"What are they doing?"'::jsonb, 2, 10, 'Kalimat tanya: What + to be (are) + S (they) + V-ing (doing).'
),
(
  'k4-bing-01-13', 'k4-bing-01', 'choose_correct', 'A: "Is Budi swimming?"
B: "No, he ___."', '["isn't","aren't","don't","doesn't"]'::jsonb, '"isn't"'::jsonb, 2, 10, 'Jawaban negatif untuk "Is he" adalah "No, he isn''t".'
),
(
  'k4-bing-01-14', 'k4-bing-01', 'choose_correct', 'Read: "Mother is in the kitchen. She is cooking fried rice."
What is Mother doing?', '["She is sleeping.","She is watching TV.","She is cooking.","She is reading."]'::jsonb, '"She is cooking."'::jsonb, 2, 10, 'Teks menyatakan "She is cooking".'
),
(
  'k4-bing-01-15', 'k4-bing-01', 'choose_correct', 'We use verb + "-ing" (like reading, playing) to show that an action is...', '["Finished (sudah selesai)","Happening now (sedang terjadi sekarang)","Never happened (tidak pernah terjadi)","Will happen (akan terjadi)"]'::jsonb, '"Happening now (sedang terjadi sekarang)"'::jsonb, 2, 10, 'V-ing (Present Continuous) = sedang berlangsung saat ini.'
),
(
  'k4-bing-01-16', 'k4-bing-01', 'choose_correct', 'My sister ___ drawing a picture.', '["am","is","are","do"]'::jsonb, '"is"'::jsonb, 2, 10, 'My sister (She) menggunakan "is".'
),
(
  'k4-bing-01-17', 'k4-bing-01', 'choose_correct', 'A: "What are ___ doing?"
B: "We are studying English."', '["they","you","she","he"]'::jsonb, '"you"'::jsonb, 2, 10, 'Jawaban "We" (kami), berarti pertanyaannya adalah "you" (kalian).'
),
(
  'k4-bing-01-18', 'k4-bing-01', 'choose_correct', 'Translate to English: "Burung-burung itu sedang terbang di langit."', '["The birds are fly in the sky.","The birds is flying in the sky.","The birds are flying in the sky.","The birds fly in the sky."]'::jsonb, '"The birds are flying in the sky."'::jsonb, 3, 10, 'Burung jamak (birds) -> are + flying.'
),
(
  'k4-bing-01-19', 'k4-bing-01', 'choose_correct', 'Look at the picture in your mind: A boy is sitting with a book in his hands, looking at the pages. What is he doing?', '["He is writing a letter.","He is reading a book.","He is singing a song.","He is sleeping on the bed."]'::jsonb, '"He is reading a book."'::jsonb, 3, 10, 'Duduk melihat halaman buku berarti sedang membaca (reading).'
),
(
  'k4-bing-01-20', 'k4-bing-01', 'choose_correct', 'Which sentence is a negative Present Continuous Tense?', '["I don't play football.","She isn't sleeping right now.","He didn't read the book.","They will not come."]'::jsonb, '"She isn't sleeping right now."'::jsonb, 3, 10, 'S + to be + not + V-ing.'
),
(
  'k4-bing-02-01', 'k4-bing-02', 'choose_correct', 'What number is "Twenty"?', '["10","12","20","22"]'::jsonb, '"20"'::jsonb, 1, 10, 'Twenty = 20.'
),
(
  'k4-bing-02-02', 'k4-bing-02', 'choose_correct', 'What number is "Thirty"?', '["3","13","30","33"]'::jsonb, '"30"'::jsonb, 1, 10, 'Thirty = 30.'
),
(
  'k4-bing-02-03', 'k4-bing-02', 'choose_correct', 'What number is "Fifty"?', '["5","15","50","55"]'::jsonb, '"50"'::jsonb, 1, 10, 'Fifty = 50.'
),
(
  'k4-bing-02-04', 'k4-bing-02', 'choose_correct', 'How do you say "45" in English?', '["Four five","Forty-five","Fourteen-five","Fifty-four"]'::jsonb, '"Forty-five"'::jsonb, 1, 10, '40 = forty, 5 = five. 45 = forty-five.'
),
(
  'k4-bing-02-05', 'k4-bing-02', 'choose_correct', 'How do you say "67" in English?', '["Sixty-seven","Six seven","Seventy-six","Sixteen-seven"]'::jsonb, '"Sixty-seven"'::jsonb, 1, 10, '60 = sixty, 7 = seven. 67 = sixty-seven.'
),
(
  'k4-bing-02-06', 'k4-bing-02', 'choose_correct', 'How do you say "100" in English?', '["One zero zero","One ten","One hundred","Ten ten"]'::jsonb, '"One hundred"'::jsonb, 1, 10, '100 = one hundred.'
),
(
  'k4-bing-02-07', 'k4-bing-02', 'choose_correct', 'A: "How many books are there?"
B: "There are ___ (35) books."', '["thirty-five","twenty-five","fifty-three","thirteen-five"]'::jsonb, '"thirty-five"'::jsonb, 1, 10, '35 = thirty-five.'
),
(
  'k4-bing-02-08', 'k4-bing-02', 'choose_correct', 'Translate: "Ada 40 kursi di kelas."', '["There are forty chairs in the classroom.","There is forty chairs in the classroom.","There are fourteen chairs in the classroom.","There are four chairs in the classroom."]'::jsonb, '"There are forty chairs in the classroom."'::jsonb, 1, 10, '40 = forty. Karena jamak pakai There are.'
),
(
  'k4-bing-02-09', 'k4-bing-02', 'choose_correct', 'What number comes after 59?', '["Fifty-eight","Sixty","Sixty-one","Seventy"]'::jsonb, '"Sixty"'::jsonb, 1, 10, 'Setelah 59 adalah 60 (Sixty).'
),
(
  'k4-bing-02-10', 'k4-bing-02', 'choose_correct', 'What number comes before 90?', '["Eighty-eight","Eighty-nine","Ninety-one","Eighty"]'::jsonb, '"Eighty-nine"'::jsonb, 1, 10, 'Sebelum 90 adalah 89 (Eighty-nine).'
),
(
  'k4-bing-02-11', 'k4-bing-02', 'choose_correct', 'What is 30 + 20 in English?', '["Forty","Fifty","Sixty","Seventy"]'::jsonb, '"Fifty"'::jsonb, 2, 10, '30 + 20 = 50 (Fifty).'
),
(
  'k4-bing-02-12', 'k4-bing-02', 'choose_correct', 'What is 100 - 25 in English?', '["Sixty-five","Seventy-five","Eighty-five","Ninety-five"]'::jsonb, '"Seventy-five"'::jsonb, 2, 10, '100 - 25 = 75 (Seventy-five).'
),
(
  'k4-bing-02-13', 'k4-bing-02', 'choose_correct', 'I have 42 marbles. My brother gives me 10 marbles. How many marbles do I have now?', '["Forty-two","Fifty-two","Sixty-two","Thirty-two"]'::jsonb, '"Fifty-two"'::jsonb, 2, 10, '42 + 10 = 52 (Fifty-two).'
),
(
  'k4-bing-02-14', 'k4-bing-02', 'choose_correct', 'Read: "In the library, there are sixty-seven English books and thirty-three Math books."
How many books are there in total?', '["Ninety","One hundred","Eighty","One hundred and ten"]'::jsonb, '"One hundred"'::jsonb, 2, 10, '67 + 33 = 100 (One hundred).'
),
(
  'k4-bing-02-15', 'k4-bing-02', 'choose_correct', 'Which spelling is INCORRECT (salah)?', '["Twenty","Fourty","Fifty","Eighty"]'::jsonb, '"Fourty"'::jsonb, 2, 10, 'Ejaan yang benar untuk 40 adalah "Forty" (tanpa u).'
),
(
  'k4-bing-02-16', 'k4-bing-02', 'choose_correct', 'Rearrange these letters: I - G - E - H - T - Y', '["IGHTEY","EIGHTY","YTHGIE","TEIGHY"]'::jsonb, '"EIGHTY"'::jsonb, 2, 10, 'Membentuk kata EIGHTY (80).'
),
(
  'k4-bing-02-17', 'k4-bing-02', 'choose_correct', 'Translate: "Berapa banyak meja di sana?"', '["How much desks are there?","How many desks are there?","What many desks are there?","Where are the desks?"]'::jsonb, '"How many desks are there?"'::jsonb, 2, 10, 'Menanyakan jumlah benda yang bisa dihitung pakai "How many".'
),
(
  'k4-bing-02-18', 'k4-bing-02', 'choose_correct', 'Match the math problem: "Eighty divided by two is..." (80 dibagi 2)', '["Thirty","Forty","Fifty","Sixty"]'::jsonb, '"Forty"'::jsonb, 3, 10, '80 : 2 = 40 (Forty).'
),
(
  'k4-bing-02-19', 'k4-bing-02', 'choose_correct', 'Write the number: "Seventy-eight".', '["68","78","87","98"]'::jsonb, '"78"'::jsonb, 3, 10, 'Seventy (70) - eight (8) = 78.'
),
(
  'k4-bing-02-20', 'k4-bing-02', 'choose_correct', 'Find the mistake in this sentence: "There are ninety-nine bird on the tree."', '["There","are","ninety-nine","bird"]'::jsonb, '"bird"'::jsonb, 3, 10, 'Karena 99 (jamak), benda harus ditambahkan "s" menjadi "birds".'
),
(
  'k4-bing-03-01', 'k4-bing-03', 'choose_correct', '"Beside" in Indonesian means...', '["Di atas","Di bawah","Di samping (bersebelahan)","Di depan"]'::jsonb, '"Di samping (bersebelahan)"'::jsonb, 1, 10, 'Beside = di samping.'
),
(
  'k4-bing-03-02', 'k4-bing-03', 'choose_correct', '"Behind" in Indonesian means...', '["Di depan","Di belakang","Di antara","Di dalam"]'::jsonb, '"Di belakang"'::jsonb, 1, 10, 'Behind = di belakang.'
),
(
  'k4-bing-03-03', 'k4-bing-03', 'choose_correct', '"In front of" in Indonesian means...', '["Di depan","Di belakang","Di atas","Di samping"]'::jsonb, '"Di depan"'::jsonb, 1, 10, 'In front of = di depan.'
),
(
  'k4-bing-03-04', 'k4-bing-03', 'choose_correct', '"Between" in Indonesian means...', '["Di atas","Di bawah","Di antara (di tengah-tengah dua benda)","Di belakang"]'::jsonb, '"Di antara (di tengah-tengah dua benda)"'::jsonb, 1, 10, 'Between = di antara.'
),
(
  'k4-bing-03-05', 'k4-bing-03', 'choose_correct', '"Living room" in Indonesian is...', '["Ruang tamu / Ruang keluarga","Dapur","Kamar mandi","Garasi"]'::jsonb, '"Ruang tamu / Ruang keluarga"'::jsonb, 1, 10, 'Living room = ruang tamu.'
),
(
  'k4-bing-03-06', 'k4-bing-03', 'choose_correct', '"Kitchen" in Indonesian is...', '["Kamar tidur","Dapur","Kamar mandi","Ruang makan"]'::jsonb, '"Dapur"'::jsonb, 1, 10, 'Kitchen = dapur.'
),
(
  'k4-bing-03-07', 'k4-bing-03', 'choose_correct', '"Bedroom" in Indonesian is...', '["Kamar mandi","Kamar tidur","Ruang tamu","Garasi"]'::jsonb, '"Kamar tidur"'::jsonb, 1, 10, 'Bedroom = kamar tidur.'
),
(
  'k4-bing-03-08', 'k4-bing-03', 'choose_correct', '"Bathroom" in Indonesian is...', '["Kamar mandi","Kamar tidur","Dapur","Taman"]'::jsonb, '"Kamar mandi"'::jsonb, 1, 10, 'Bathroom = kamar mandi.'
),
(
  'k4-bing-03-09', 'k4-bing-03', 'choose_correct', 'A: "Where is the kitchen?"
B: "It is ___ the living room." (Di belakang)', '["beside","behind","in front of","under"]'::jsonb, '"behind"'::jsonb, 1, 10, 'Di belakang = behind.'
),
(
  'k4-bing-03-10', 'k4-bing-03', 'choose_correct', 'My bedroom is ___ the bathroom and the kitchen. (Di antara)', '["between","beside","in","on"]'::jsonb, '"between"'::jsonb, 1, 10, 'Di antara 2 ruangan = between.'
),
(
  'k4-bing-03-11', 'k4-bing-03', 'choose_correct', 'Translate: "Ruang tamuku ada di samping dapur."', '["My living room is behind the kitchen.","My living room is beside the kitchen.","My living room is in front of the kitchen.","My living room is between the kitchen."]'::jsonb, '"My living room is beside the kitchen."'::jsonb, 2, 10, 'Di samping = beside.'
),
(
  'k4-bing-03-12', 'k4-bing-03', 'choose_correct', 'Read the plan: "The garage is in front of the house. The garden is behind the house."
Where is the garden?', '["In front of the house","Beside the garage","Behind the house","Between the house"]'::jsonb, '"Behind the house"'::jsonb, 2, 10, 'Teks menyatakan the garden is behind the house.'
),
(
  'k4-bing-03-13', 'k4-bing-03', 'choose_correct', 'Rearrange: bedroom - is - Where - your - ?', '["Where your bedroom is?","Is your bedroom where?","Where is your bedroom?","Your bedroom is where?"]'::jsonb, '"Where is your bedroom?"'::jsonb, 2, 10, 'Kalimat tanya: Where + is + S.'
),
(
  'k4-bing-03-14', 'k4-bing-03', 'choose_correct', 'Which sentence describes "Di depan"?', '["The tree is beside the house.","The car is behind the garage.","The gate is in front of the house.","The bed is between the lamps."]'::jsonb, '"The gate is in front of the house."'::jsonb, 2, 10, 'In front of = di depan.'
),
(
  'k4-bing-03-15', 'k4-bing-03', 'choose_correct', 'If Room A is on the left of Room B, and Room C is on the right of Room B. Where is Room B?', '["It is beside Room A.","It is behind Room C.","It is between Room A and Room C.","It is in front of Room A."]'::jsonb, '"It is between Room A and Room C."'::jsonb, 2, 10, 'Jika B diapit A (kiri) dan C (kanan), maka B ada di antara (between).'
),
(
  'k4-bing-03-16', 'k4-bing-03', 'choose_correct', 'Translate: "Dapur ada di belakang kamar tidur."', '["The kitchen is beside the bedroom.","The kitchen is behind the bedroom.","The kitchen is in front of the bedroom.","The bedroom is behind the kitchen."]'::jsonb, '"The kitchen is behind the bedroom."'::jsonb, 2, 10, 'Di belakang = behind.'
),
(
  'k4-bing-03-17', 'k4-bing-03', 'choose_correct', 'A place where you park your car is the...', '["Bedroom","Living room","Garage","Bathroom"]'::jsonb, '"Garage"'::jsonb, 2, 10, 'Garasi (garage) tempat parkir mobil.'
),
(
  'k4-bing-03-18', 'k4-bing-03', 'choose_correct', 'Read carefully:
"The kitchen is beside the dining room. The bathroom is behind the kitchen. The living room is in front of the dining room."
Where is the dining room?', '["Beside the kitchen","Behind the bathroom","In front of the living room","Inside the garage"]'::jsonb, '"Beside the kitchen"'::jsonb, 3, 10, 'Jika dapur di samping ruang makan, maka ruang makan di samping dapur (Beside the kitchen).'
),
(
  'k4-bing-03-19', 'k4-bing-03', 'choose_correct', 'Which of the following is NOT a preposition of place (bukan kata depan penunjuk tempat)?', '["Behind","Beside","Between","Because"]'::jsonb, '"Because"'::jsonb, 3, 10, 'Because (karena) adalah kata hubung sebab.'
),
(
  'k4-bing-03-20', 'k4-bing-03', 'choose_correct', 'Translate into English: "Kamar mandinya ada di antara dapur dan kamar tidurku."', '["The bathroom is beside the kitchen and my bedroom.","The bathroom is between the kitchen and my bedroom.","The bathroom is behind the kitchen and my bedroom.","The bathroom is in front of the kitchen and my bedroom."]'::jsonb, '"The bathroom is between the kitchen and my bedroom."'::jsonb, 3, 10, 'Di antara ... dan ... = between ... and ...'
),
(
  'k4-bing-04-01', 'k4-bing-04', 'choose_correct', 'What do you do in the kitchen?', '["Sleep","Take a bath","Cook","Watch TV"]'::jsonb, '"Cook"'::jsonb, 1, 10, 'Dapur (kitchen) tempat untuk memasak (cook).'
),
(
  'k4-bing-04-02', 'k4-bing-04', 'choose_correct', 'What do you do in the bedroom?', '["Cook","Sleep","Play football","Take a bath"]'::jsonb, '"Sleep"'::jsonb, 1, 10, 'Kamar tidur (bedroom) tempat untuk tidur (sleep).'
),
(
  'k4-bing-04-03', 'k4-bing-04', 'choose_correct', 'What do you do in the bathroom?', '["Cook","Watch TV","Take a bath","Read a book"]'::jsonb, '"Take a bath"'::jsonb, 1, 10, 'Kamar mandi (bathroom) tempat untuk mandi (take a bath).'
),
(
  'k4-bing-04-04', 'k4-bing-04', 'choose_correct', 'What do you do in the living room?', '["Cook","Watch TV / Relax","Sleep at night","Take a bath"]'::jsonb, '"Watch TV / Relax"'::jsonb, 1, 10, 'Ruang tamu/keluarga (living room) tempat bersantai (relax/watch TV).'
),
(
  'k4-bing-04-05', 'k4-bing-04', 'choose_correct', 'Translate: "Cici memasak di dapur."', '["Cici sleeps in the bedroom.","Cici cooks in the kitchen.","Cici takes a bath in the bathroom.","Cici eats in the dining room."]'::jsonb, '"Cici cooks in the kitchen."'::jsonb, 1, 10, 'Memasak = cooks. Di dapur = in the kitchen.'
),
(
  'k4-bing-04-06', 'k4-bing-04', 'choose_correct', 'Translate: "Budi mandi di kamar mandi."', '["Budi cooks in the kitchen.","Budi sleeps in the bedroom.","Budi takes a bath in the bathroom.","Budi watches TV in the living room."]'::jsonb, '"Budi takes a bath in the bathroom."'::jsonb, 1, 10, 'Mandi = takes a bath. Di kamar mandi = in the bathroom.'
),
(
  'k4-bing-04-07', 'k4-bing-04', 'choose_correct', 'Where do you usually eat your breakfast?', '["In the garage","In the bathroom","In the dining room","In the bedroom"]'::jsonb, '"In the dining room"'::jsonb, 1, 10, 'Makan dilakukan di ruang makan (dining room).'
),
(
  'k4-bing-04-08', 'k4-bing-04', 'choose_correct', 'A: "Where is mother?"
B: "She is in the kitchen. She is ___."', '["sleeping","cooking","reading","taking a bath"]'::jsonb, '"cooking"'::jsonb, 1, 10, 'Aktivitas utama di dapur adalah memasak (cooking).'
),
(
  'k4-bing-04-09', 'k4-bing-04', 'choose_correct', 'I am very tired. I want to go to the ___ to sleep.', '["Kitchen","Bedroom","Garage","Garden"]'::jsonb, '"Bedroom"'::jsonb, 1, 10, 'Tidur (sleep) dilakukan di kamar tidur (bedroom).'
),
(
  'k4-bing-04-10', 'k4-bing-04', 'choose_correct', 'My clothes are dirty. I need to wash them in the...', '["Bedroom","Living room","Bathroom / Laundry room","Garage"]'::jsonb, '"Bathroom / Laundry room"'::jsonb, 1, 10, 'Mencuci baju biasa di kamar mandi atau ruang cuci.'
),
(
  'k4-bing-04-11', 'k4-bing-04', 'choose_correct', 'Choose the correct verb form: "My father ___ the car in the garage."', '["wash","washes","washing","washed"]'::jsonb, '"washes"'::jsonb, 2, 10, 'My father (He) + Verb-es (washes) untuk kegiatan rutinitas.'
),
(
  'k4-bing-04-12', 'k4-bing-04', 'choose_correct', 'Read: "Every Sunday, Andi helps his mother. Andi sweeps the floor in the living room and his mother cooks in the kitchen."
Who sweeps the floor?', '["Andi","His mother","His father","No one"]'::jsonb, '"Andi"'::jsonb, 2, 10, 'Teks menyatakan "Andi sweeps the floor" (menyapu lantai).'
),
(
  'k4-bing-04-13', 'k4-bing-04', 'choose_correct', 'What does "sweep the floor" mean?', '["Mengepel lantai","Menyapu lantai","Mencuci baju","Menyiram tanaman"]'::jsonb, '"Menyapu lantai"'::jsonb, 2, 10, 'Sweep = menyapu, floor = lantai.'
),
(
  'k4-bing-04-14', 'k4-bing-04', 'choose_correct', 'Translate: "Saya mencuci tangan di kamar mandi."', '["I wash my hands in the bathroom.","I brush my teeth in the bathroom.","I take a bath in the bathroom.","I wash the car in the garage."]'::jsonb, '"I wash my hands in the bathroom."'::jsonb, 2, 10, 'Mencuci tangan = wash my hands.'
),
(
  'k4-bing-04-15', 'k4-bing-04', 'choose_correct', 'If you want to read a book quietly, which room is the best in a house?', '["Kitchen","Garage","Study room / Bedroom","Bathroom"]'::jsonb, '"Study room / Bedroom"'::jsonb, 2, 10, 'Ruang belajar atau kamar tidur lebih tenang untuk membaca.'
),
(
  'k4-bing-04-16', 'k4-bing-04', 'choose_correct', 'Rearrange these words: the - living room - in - TV - watches - He.', '["He watches TV in the living room.","He in the living room watches TV.","The living room he watches TV in.","In the TV he watches living room."]'::jsonb, '"He watches TV in the living room."'::jsonb, 2, 10, 'S (He) + V (watches TV) + Keterangan (in the living room).'
),
(
  'k4-bing-04-17', 'k4-bing-04', 'choose_correct', 'What is a "Dining room"?', '["Ruang keluarga","Ruang tidur","Ruang makan","Dapur"]'::jsonb, '"Ruang makan"'::jsonb, 2, 10, 'Dining room = ruang makan.'
),
(
  'k4-bing-04-18', 'k4-bing-04', 'choose_correct', 'Match the activity with the room:
1. Cooking
2. Sleeping
3. Parking a car
A. Garage, B. Kitchen, C. Bedroom', '["1-A, 2-B, 3-C","1-B, 2-C, 3-A","1-C, 2-A, 3-B","1-B, 2-A, 3-C"]'::jsonb, '"1-B, 2-C, 3-A"'::jsonb, 3, 10, 'Cooking -> Kitchen. Sleeping -> Bedroom. Parking -> Garage.'
),
(
  'k4-bing-04-19', 'k4-bing-04', 'choose_correct', 'Find the mistake in this sentence: "She cook fried rice in the kitchen."', '["She","cook","fried rice","kitchen"]'::jsonb, '"cook"'::jsonb, 3, 10, 'Karena subjeknya She, seharusnya menggunakan "cooks".'
),
(
  'k4-bing-04-20', 'k4-bing-04', 'choose_correct', 'Translate into English: "Mereka makan malam di ruang makan setiap malam."', '["They eat breakfast in the dining room every morning.","They eat dinner in the living room every night.","They eat dinner in the dining room every night.","They eat lunch in the kitchen every afternoon."]'::jsonb, '"They eat dinner in the dining room every night."'::jsonb, 3, 10, 'Makan malam = eat dinner. Ruang makan = dining room. Setiap malam = every night.'
),
(
  'k4-bing-05-01', 'k4-bing-05', 'choose_correct', 'Translate: "Di mana pensilku?"', '["Where is my book?","Where is my pencil?","What is my pencil?","Who is my pencil?"]'::jsonb, '"Where is my pencil?"'::jsonb, 1, 10, 'Di mana = Where.'
),
(
  'k4-bing-05-02', 'k4-bing-05', 'choose_correct', '"On" in Indonesian means...', '["Di dalam","Di atas (menempel permukaan)","Di bawah","Di samping"]'::jsonb, '"Di atas (menempel permukaan)"'::jsonb, 1, 10, 'On = di atas menempel.'
),
(
  'k4-bing-05-03', 'k4-bing-05', 'choose_correct', '"In" in Indonesian means...', '["Di dalam","Di luar","Di atas","Di bawah"]'::jsonb, '"Di dalam"'::jsonb, 1, 10, 'In = di dalam.'
),
(
  'k4-bing-05-04', 'k4-bing-05', 'choose_correct', '"Under" in Indonesian means...', '["Di atas","Di samping","Di bawah","Di depan"]'::jsonb, '"Di bawah"'::jsonb, 1, 10, 'Under = di bawah.'
),
(
  'k4-bing-05-05', 'k4-bing-05', 'choose_correct', 'A: "Where is the book?"
B: "It is ___ the desk." (Di atas meja)', '["in","on","under","beside"]'::jsonb, '"on"'::jsonb, 1, 10, 'Buku menempel di permukaan meja (on).'
),
(
  'k4-bing-05-06', 'k4-bing-05', 'choose_correct', 'A: "Where is the cat?"
B: "It is ___ the box." (Di dalam kotak)', '["in","on","under","behind"]'::jsonb, '"in"'::jsonb, 1, 10, 'Di dalam wadah = in.'
),
(
  'k4-bing-05-07', 'k4-bing-05', 'choose_correct', 'A: "Where are my shoes?"
B: "They are ___ the chair." (Di bawah kursi)', '["in","on","under","between"]'::jsonb, '"under"'::jsonb, 1, 10, 'Di bawah = under.'
),
(
  'k4-bing-05-08', 'k4-bing-05', 'choose_correct', 'Translate: "Pena ada di dalam tas."', '["The pen is on the bag.","The pen is in the bag.","The pen is under the bag.","The pen is beside the bag."]'::jsonb, '"The pen is in the bag."'::jsonb, 1, 10, 'Di dalam = in.'
),
(
  'k4-bing-05-09', 'k4-bing-05', 'choose_correct', 'Translate: "Bola ada di bawah meja."', '["The ball is under the table.","The ball is on the table.","The ball is in the table.","The ball is behind the table."]'::jsonb, '"The ball is under the table."'::jsonb, 1, 10, 'Di bawah = under.'
),
(
  'k4-bing-05-10', 'k4-bing-05', 'choose_correct', 'A: "___ is my bag?"
B: "It is on the chair."', '["What","Who","When","Where"]'::jsonb, '"Where"'::jsonb, 1, 10, 'Menanyakan posisi benda menggunakan Where (di mana).'
),
(
  'k4-bing-05-11', 'k4-bing-05', 'choose_correct', 'Choose the correct picture description: A bird is flying over the house (tidak menempel di atap). We use the preposition...', '["On","In","Under","Above / Over"]'::jsonb, '"Above / Over"'::jsonb, 2, 10, 'Di atas (tidak menempel) = above/over. (Untuk K4, pengenalan beda on dan above).'
),
(
  'k4-bing-05-12', 'k4-bing-05', 'choose_correct', 'Read: "I put my pencil in the pencil case. Then I put the pencil case on the desk."
Where is the pencil?', '["On the desk","In the pencil case","Under the desk","In the bag"]'::jsonb, '"In the pencil case"'::jsonb, 2, 10, 'Pensil ada "in the pencil case".'
),
(
  'k4-bing-05-13', 'k4-bing-05', 'choose_correct', 'A: "Where are the books?"
B: "___ are on the shelf."', '["It","They","He","She"]'::jsonb, '"They"'::jsonb, 2, 10, 'Books (jamak) kata gantinya adalah They.'
),
(
  'k4-bing-05-14', 'k4-bing-05', 'choose_correct', 'Rearrange these words: the - is - cat - under - bed - the.', '["The bed is under the cat.","The cat is under the bed.","Under the bed is the cat.","The cat under is the bed."]'::jsonb, '"The cat is under the bed."'::jsonb, 2, 10, 'S + to be + prep + O.'
),
(
  'k4-bing-05-15', 'k4-bing-05', 'choose_correct', 'Translate: "Di manakah sepatuku (banyak)?"', '["Where is my shoe?","Where are my shoes?","What are my shoes?","Who are my shoes?"]'::jsonb, '"Where are my shoes?"'::jsonb, 2, 10, 'Sepatu (shoes) jamak, maka to be-nya "are".'
),
(
  'k4-bing-05-16', 'k4-bing-05', 'choose_correct', 'If a pen is inside a drawer (laci), the pen is ___ the drawer.', '["on","under","in","behind"]'::jsonb, '"in"'::jsonb, 2, 10, 'Di dalam laci = in the drawer.'
),
(
  'k4-bing-05-17', 'k4-bing-05', 'choose_correct', '"Put the book ON the table." What is the instruction?', '["Taruh buku di dalam meja.","Taruh buku di bawah meja.","Taruh buku di atas meja.","Ambil buku dari meja."]'::jsonb, '"Taruh buku di atas meja."'::jsonb, 2, 10, 'Put = menaruh, on = di atas.'
),
(
  'k4-bing-05-18', 'k4-bing-05', 'choose_correct', 'Read the short text:
"My room is messy. My shirt is on the bed. My shoes are under the bed. My books are in the bag."
Which item is UNDER the bed?', '["The bag","The shirt","The books","The shoes"]'::jsonb, '"The shoes"'::jsonb, 3, 10, 'Teks menyatakan "My shoes are under the bed".'
),
(
  'k4-bing-05-19', 'k4-bing-05', 'choose_correct', 'Find the mistake in this sentence: "Where is my keys?"', '["Where","is","my","keys"]'::jsonb, '"is"'::jsonb, 3, 10, 'Keys (kunci-kunci) jamak, seharusnya menggunakan "are".'
),
(
  'k4-bing-05-20', 'k4-bing-05', 'choose_correct', 'Translate into English: "Kacamata (glasses) kakek ada di atas meja."', '["Grandfather's glasses is on the table.","Grandfather's glasses are on the table.","Grandfather's glasses are in the table.","Grandfather's glasses are under the table."]'::jsonb, '"Grandfather's glasses are on the table."'::jsonb, 3, 10, 'Glasses selalu dianggap jamak dalam bahasa Inggris, jadi pakai "are". Di atas = on.'
),
(
  'k4-bing-06-01', 'k4-bing-06', 'choose_correct', '"Stove" in Indonesian means...', '["Panci","Kompor","Kulkas","Piring"]'::jsonb, '"Kompor"'::jsonb, 1, 10, 'Stove = kompor.'
),
(
  'k4-bing-06-02', 'k4-bing-06', 'choose_correct', '"Refrigerator / Fridge" in Indonesian means...', '["Oven","Mesin cuci","Kulkas (Lemari es)","Blender"]'::jsonb, '"Kulkas (Lemari es)"'::jsonb, 1, 10, 'Fridge = kulkas.'
),
(
  'k4-bing-06-03', 'k4-bing-06', 'choose_correct', '"Plate" in Indonesian means...', '["Sendok","Garpu","Gelas","Piring"]'::jsonb, '"Piring"'::jsonb, 1, 10, 'Plate = piring.'
),
(
  'k4-bing-06-04', 'k4-bing-06', 'choose_correct', '"Spoon" in Indonesian means...', '["Piring","Garpu","Sendok","Pisau"]'::jsonb, '"Sendok"'::jsonb, 1, 10, 'Spoon = sendok.'
),
(
  'k4-bing-06-05', 'k4-bing-06', 'choose_correct', '"Fork" in Indonesian means...', '["Sendok","Garpu","Pisau","Gelas"]'::jsonb, '"Garpu"'::jsonb, 1, 10, 'Fork = garpu.'
),
(
  'k4-bing-06-06', 'k4-bing-06', 'choose_correct', '"Knife" in Indonesian means...', '["Pisau","Panci","Kompor","Garpu"]'::jsonb, '"Pisau"'::jsonb, 1, 10, 'Knife = pisau.'
),
(
  'k4-bing-06-07', 'k4-bing-06', 'choose_correct', 'Where is the stove usually located in a house?', '["In the bedroom","In the bathroom","In the kitchen","In the garage"]'::jsonb, '"In the kitchen"'::jsonb, 1, 10, 'Kompor ada di dapur (kitchen).'
),
(
  'k4-bing-06-08', 'k4-bing-06', 'choose_correct', 'Translate: "Piring ada di atas meja."', '["The plate is under the table.","The plate is on the table.","The plate is in the table.","The spoon is on the table."]'::jsonb, '"The plate is on the table."'::jsonb, 1, 10, 'Piring = plate, di atas meja = on the table.'
),
(
  'k4-bing-06-09', 'k4-bing-06', 'choose_correct', 'What do you use to keep your food cold?', '["Stove","Oven","Refrigerator (Fridge)","Pan"]'::jsonb, '"Refrigerator (Fridge)"'::jsonb, 1, 10, 'Untuk mendinginkan makanan kita pakai kulkas.'
),
(
  'k4-bing-06-10', 'k4-bing-06', 'choose_correct', 'A: "Is the stove in the bedroom?"
B: "No, it is in the ___."', '["Living room","Kitchen","Bathroom","Garden"]'::jsonb, '"Kitchen"'::jsonb, 1, 10, 'Kompor di dapur.'
),
(
  'k4-bing-06-11', 'k4-bing-06', 'choose_correct', '"Pan" in Indonesian means...', '["Kuali / Wajan / Panci","Piring","Sendok","Gelas"]'::jsonb, '"Kuali / Wajan / Panci"'::jsonb, 2, 10, 'Pan digunakan untuk menggoreng atau menumis.'
),
(
  'k4-bing-06-12', 'k4-bing-06', 'choose_correct', 'What do you use to cut an apple?', '["A spoon","A fork","A knife","A plate"]'::jsonb, '"A knife"'::jsonb, 2, 10, 'Pisau (knife) untuk memotong (cut).'
),
(
  'k4-bing-06-13', 'k4-bing-06', 'choose_correct', 'What do you use to eat soup?', '["A fork","A knife","A plate","A spoon"]'::jsonb, '"A spoon"'::jsonb, 2, 10, 'Makan sup (benda cair) butuh sendok (spoon).'
),
(
  'k4-bing-06-14', 'k4-bing-06', 'choose_correct', 'Translate: "Ibu sedang mencuci piring di dapur."', '["Mother is cooking in the kitchen.","Mother is washing the plates in the kitchen.","Mother is eating the plates in the kitchen.","Mother is sleeping in the kitchen."]'::jsonb, '"Mother is washing the plates in the kitchen."'::jsonb, 2, 10, 'Mencuci piring = washing the plates.'
),
(
  'k4-bing-06-15', 'k4-bing-06', 'choose_correct', 'Rearrange these words: the - in - are - spoons - kitchen - The - .', '["The spoons are in the kitchen.","The kitchen are in the spoons.","In the kitchen are the spoons.","Are the spoons in the kitchen."]'::jsonb, '"The spoons are in the kitchen."'::jsonb, 2, 10, 'Subjek (The spoons) + to be (are) + Ket (in the kitchen).'
),
(
  'k4-bing-06-16', 'k4-bing-06', 'choose_correct', 'Read: "There is a stove, a fridge, and a pan in this room." What room is it?', '["Bathroom","Bedroom","Living room","Kitchen"]'::jsonb, '"Kitchen"'::jsonb, 2, 10, 'Ketiga barang itu adalah perabot dapur.'
),
(
  'k4-bing-06-17', 'k4-bing-06', 'choose_correct', 'If you want to boil water (merebus air), you put the kettle ON the...', '["Fridge","Table","Stove","Chair"]'::jsonb, '"Stove"'::jsonb, 2, 10, 'Merebus butuh api dari kompor (stove).'
),
(
  'k4-bing-06-18', 'k4-bing-06', 'choose_correct', 'Which word is the plural form of "Knife"? (Bentuk jamak dari pisau)', '["Knifes","Knives","Knifess","Knifees"]'::jsonb, '"Knives"'::jsonb, 3, 10, 'Kata berakhiran -fe jamaknya menjadi -ves (knives).'
),
(
  'k4-bing-06-19', 'k4-bing-06', 'choose_correct', 'Translate into English: "Tolong ambilkan saya sebuah garpu dan sebuah pisau."', '["Please bring me a spoon and a fork.","Please bring me a fork and a knife.","Please bring me a plate and a pan.","Please bring me a fork and a spoon."]'::jsonb, '"Please bring me a fork and a knife."'::jsonb, 3, 10, 'Garpu = fork, pisau = knife.'
),
(
  'k4-bing-06-20', 'k4-bing-06', 'choose_correct', 'Read the text:
"In my kitchen, the stove is between the sink and the fridge. The pan is on the stove."
Where is the pan?', '["On the fridge","In the sink","On the stove","Between the sink and the fridge"]'::jsonb, '"On the stove"'::jsonb, 3, 10, 'Teks secara gamblang menyatakan "The pan is on the stove".'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
