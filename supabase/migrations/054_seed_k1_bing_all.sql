
-- Migration: 054_seed_k1_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-bing-01 sampai 07 (Total 140 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k1-bing-01-01', 'k1-bing-01', 'choose_correct', 'When you meet someone in the morning, you say...', '["Good night","Good morning","Good afternoon","Goodbye"]'::jsonb, '"Good morning"'::jsonb, 1, 10, 'Good morning = Selamat pagi.'
),
(
  'k1-bing-01-02', 'k1-bing-01', 'choose_correct', 'How do you say "Halo" in English?', '["Goodbye","Thank you","Hello","Sorry"]'::jsonb, '"Hello"'::jsonb, 1, 10, 'Hello = Halo.'
),
(
  'k1-bing-01-03', 'k1-bing-01', 'choose_correct', '"Good night" in Indonesian is...', '["Selamat pagi","Selamat siang","Selamat malam (untuk tidur)","Selamat tinggal"]'::jsonb, '"Selamat malam (untuk tidur)"'::jsonb, 1, 10, 'Good night diucapkan saat berpisah di malam hari / mau tidur.'
),
(
  'k1-bing-01-04', 'k1-bing-01', 'choose_correct', 'A: "How are you?"
B: "I am ___"', '["Fine","Five","Fish","Food"]'::jsonb, '"Fine"'::jsonb, 1, 10, 'I am fine = Saya baik-baik saja.'
),
(
  'k1-bing-01-05', 'k1-bing-01', 'choose_correct', 'When you leave your friend, you say...', '["Hello","Hi","Goodbye","Good morning"]'::jsonb, '"Goodbye"'::jsonb, 1, 10, 'Goodbye = Selamat tinggal.'
),
(
  'k1-bing-01-06', 'k1-bing-01', 'choose_correct', '"Good afternoon" in Indonesian is...', '["Selamat pagi","Selamat siang / sore","Selamat malam","Halo"]'::jsonb, '"Selamat siang / sore"'::jsonb, 1, 10, 'Good afternoon diucapkan pada siang/sore hari.'
),
(
  'k1-bing-01-07', 'k1-bing-01', 'choose_correct', '"Thank you" in Indonesian is...', '["Terima kasih","Sama-sama","Maaf","Tolong"]'::jsonb, '"Terima kasih"'::jsonb, 1, 10, 'Thank you = Terima kasih.'
),
(
  'k1-bing-01-08', 'k1-bing-01', 'choose_correct', 'How do you say "Maaf" in English?', '["Please","Sorry","Hello","Fine"]'::jsonb, '"Sorry"'::jsonb, 1, 10, 'Sorry = Maaf.'
),
(
  'k1-bing-01-09', 'k1-bing-01', 'choose_correct', 'A: "Thank you."
B: "You are ___"', '["Welcome","Fine","Hello","Goodbye"]'::jsonb, '"Welcome"'::jsonb, 1, 10, 'You are welcome = Sama-sama.'
),
(
  'k1-bing-01-10', 'k1-bing-01', 'choose_correct', 'If you want to ask for help, you say...', '["Sorry","Goodbye","Please","Hello"]'::jsonb, '"Please"'::jsonb, 1, 10, 'Please = Tolong / silakan.'
),
(
  'k1-bing-01-11', 'k1-bing-01', 'choose_correct', 'Rearrange these words: are - How - you - ?', '["Are How you?","How you are?","How are you?","You are How?"]'::jsonb, '"How are you?"'::jsonb, 2, 10, 'How are you = Apa kabarmu?'
),
(
  'k1-bing-01-12', 'k1-bing-01', 'choose_correct', 'Choose the correct greeting for 8:00 PM (malam hari, belum tidur).', '["Good morning","Good afternoon","Good evening","Good night"]'::jsonb, '"Good evening"'::jsonb, 2, 10, 'Good evening diucapkan sebagai sapaan saat malam hari. Good night untuk pamitan/tidur.'
),
(
  'k1-bing-01-13', 'k1-bing-01', 'choose_correct', 'Translate to English: "Selamat tinggal, Budi."', '["Hello, Budi.","Goodbye, Budi.","Good morning, Budi.","Thank you, Budi."]'::jsonb, '"Goodbye, Budi."'::jsonb, 2, 10, 'Selamat tinggal = Goodbye.'
),
(
  'k1-bing-01-14', 'k1-bing-01', 'choose_correct', 'A: "Good morning, Mrs. Rita."
B: "____, Ani."', '["Good night","Goodbye","Good morning","Hello"]'::jsonb, '"Good morning"'::jsonb, 2, 10, 'Sapaan Good morning dibalas dengan Good morning.'
),
(
  'k1-bing-01-15', 'k1-bing-01', 'choose_correct', 'Rearrange these letters: O - R - Y - S - R', '["SROYY","SORRY","RYROS","ROYRS"]'::jsonb, '"SORRY"'::jsonb, 2, 10, 'S-O-R-R-Y (Maaf).'
),
(
  'k1-bing-01-16', 'k1-bing-01', 'choose_correct', 'What do you say when you make a mistake?', '["I am fine","Thank you","I am sorry","Good morning"]'::jsonb, '"I am sorry"'::jsonb, 2, 10, 'Saat melakukan kesalahan, kita mengucapkan I am sorry.'
),
(
  'k1-bing-01-17', 'k1-bing-01', 'choose_correct', 'Which one is NOT a greeting?', '["Hello","Good morning","Good evening","Apple"]'::jsonb, '"Apple"'::jsonb, 2, 10, 'Apple adalah buah (apel), bukan sapaan.'
),
(
  'k1-bing-01-18', 'k1-bing-01', 'choose_correct', 'Read the dialogue:
Tom: "Hello, Jerry. How are you?"
Jerry: "Hi, Tom. I am fine, thank you."
How is Jerry?', '["He is sad","He is fine","He is angry","He is sleepy"]'::jsonb, '"He is fine"'::jsonb, 3, 10, 'Jerry berkata "I am fine".'
),
(
  'k1-bing-01-19', 'k1-bing-01', 'choose_correct', 'Choose the correct spelling!', '["Gud morning","Good mornin","Good morning","God morning"]'::jsonb, '"Good morning"'::jsonb, 3, 10, 'Ejaan yang tepat adalah "Good morning".'
),
(
  'k1-bing-01-20', 'k1-bing-01', 'choose_correct', 'You meet your teacher at 2:00 PM. What do you say?', '["Good morning","Good afternoon","Good evening","Good night"]'::jsonb, '"Good afternoon"'::jsonb, 3, 10, 'Jam 2 siang (2:00 PM) menggunakan Good afternoon.'
),
(
  'k1-bing-02-01', 'k1-bing-02', 'choose_correct', 'A: "Hello, ___ am Kimi."', '["I","You","He","She"]'::jsonb, '"I"'::jsonb, 1, 10, 'I am = Saya adalah.'
),
(
  'k1-bing-02-02', 'k1-bing-02', 'choose_correct', '"I am a boy." Boy means...', '["Anak perempuan","Anak laki-laki","Guru","Orang tua"]'::jsonb, '"Anak laki-laki"'::jsonb, 1, 10, 'Boy = anak laki-laki.'
),
(
  'k1-bing-02-03', 'k1-bing-02', 'choose_correct', '"I am a girl." Girl means...', '["Anak perempuan","Anak laki-laki","Guru","Paman"]'::jsonb, '"Anak perempuan"'::jsonb, 1, 10, 'Girl = anak perempuan.'
),
(
  'k1-bing-02-04', 'k1-bing-02', 'choose_correct', '"Student" in Indonesian is...', '["Guru","Murid / Siswa","Polisi","Dokter"]'::jsonb, '"Murid / Siswa"'::jsonb, 1, 10, 'Student = murid.'
),
(
  'k1-bing-02-05', 'k1-bing-02', 'choose_correct', '"Teacher" in Indonesian is...', '["Murid","Guru","Petani","Pilot"]'::jsonb, '"Guru"'::jsonb, 1, 10, 'Teacher = guru.'
),
(
  'k1-bing-02-06', 'k1-bing-02', 'choose_correct', 'A: "Are you a boy?"
B: "Yes, I ___."', '["am","is","are","do"]'::jsonb, '"am"'::jsonb, 1, 10, 'Pasangan untuk I adalah am (I am).'
),
(
  'k1-bing-02-07', 'k1-bing-02', 'choose_correct', 'A: "Are you a teacher?"
B: "No, I am a ___." (murid)', '["Doctor","Police","Student","Pilot"]'::jsonb, '"Student"'::jsonb, 1, 10, 'Murid = student.'
),
(
  'k1-bing-02-08', 'k1-bing-02', 'choose_correct', 'I am 7 years old. "Seven" is...', '["5","6","7","8"]'::jsonb, '"7"'::jsonb, 1, 10, 'Seven = 7.'
),
(
  'k1-bing-02-09', 'k1-bing-02', 'choose_correct', '"I" in Indonesian is...', '["Kamu","Saya / Aku","Dia","Mereka"]'::jsonb, '"Saya / Aku"'::jsonb, 1, 10, 'I = saya.'
),
(
  'k1-bing-02-10', 'k1-bing-02', 'choose_correct', '"You" in Indonesian is...', '["Saya","Kamu","Kita","Kami"]'::jsonb, '"Kamu"'::jsonb, 1, 10, 'You = kamu.'
),
(
  'k1-bing-02-11', 'k1-bing-02', 'choose_correct', 'A: "How old are you?"
B: "___ am seven years old."', '["I","You","He","She"]'::jsonb, '"I"'::jsonb, 2, 10, '"I am" digunakan untuk menyebutkan umur diri sendiri.'
),
(
  'k1-bing-02-12', 'k1-bing-02', 'choose_correct', 'Translate: "Saya adalah seorang anak perempuan."', '["I am a boy.","I am a girl.","I am a teacher.","I am a book."]'::jsonb, '"I am a girl."'::jsonb, 2, 10, 'Anak perempuan = a girl.'
),
(
  'k1-bing-02-13', 'k1-bing-02', 'choose_correct', 'Rearrange these words: am - I - student - a.', '["I student am a.","Am I a student.","I am a student.","A student am I."]'::jsonb, '"I am a student."'::jsonb, 2, 10, 'Subjek + To Be + Keterangan: I am a student.'
),
(
  'k1-bing-02-14', 'k1-bing-02', 'choose_correct', 'Which one is correct?', '["I is a boy.","I are a boy.","I am a boy.","I does a boy."]'::jsonb, '"I am a boy."'::jsonb, 2, 10, 'To be untuk I adalah am.'
),
(
  'k1-bing-02-15', 'k1-bing-02', 'choose_correct', 'Rina is a ...', '["Boy","Girl","Car","Apple"]'::jsonb, '"Girl"'::jsonb, 2, 10, 'Rina adalah nama anak perempuan (girl).'
),
(
  'k1-bing-02-16', 'k1-bing-02', 'choose_correct', 'Budi is a ...', '["Boy","Girl","Table","Flower"]'::jsonb, '"Boy"'::jsonb, 2, 10, 'Budi adalah nama anak laki-laki (boy).'
),
(
  'k1-bing-02-17', 'k1-bing-02', 'choose_correct', 'A: "Nice to meet you."
B: "___"', '["Thank you.","I am fine.","Nice to meet you too.","Goodbye."]'::jsonb, '"Nice to meet you too."'::jsonb, 2, 10, 'Balasan salam kenal adalah "Nice to meet you too" (senang bertemu denganmu juga).'
),
(
  'k1-bing-02-18', 'k1-bing-02', 'choose_correct', 'Read the text:
"Hello. I am Siti. I am a girl. I am a student."
Who is Siti?', '["A teacher","A boy","A girl and a student","A doctor"]'::jsonb, '"A girl and a student"'::jsonb, 3, 10, 'Teks menyebutkan "I am a girl. I am a student."'
),
(
  'k1-bing-02-19', 'k1-bing-02', 'choose_correct', 'Choose the correct question for this answer:
"I am six years old."', '["What is your name?","How are you?","Where are you?","How old are you?"]'::jsonb, '"How old are you?"'::jsonb, 3, 10, '"How old are you?" digunakan untuk menanyakan umur.'
),
(
  'k1-bing-02-20', 'k1-bing-02', 'choose_correct', 'If you are introducing yourself, you say...', '["Goodbye.","I am...","How are you?","Thank you."]'::jsonb, '"I am..."'::jsonb, 3, 10, 'Untuk memperkenalkan diri, kita menggunakan "I am..." (Saya adalah...).'
),
(
  'k1-bing-03-01', 'k1-bing-03', 'choose_correct', 'A: "What is your name?"
B: "___ name is Joshua."', '["My","Your","His","Her"]'::jsonb, '"My"'::jsonb, 1, 10, '"My name" artinya namaku.'
),
(
  'k1-bing-03-02', 'k1-bing-03', 'choose_correct', '"Name" in Indonesian is...', '["Umur","Nama","Alamat","Sekolah"]'::jsonb, '"Nama"'::jsonb, 1, 10, 'Name = nama.'
),
(
  'k1-bing-03-03', 'k1-bing-03', 'choose_correct', 'To ask someone''s name, we say...', '["How are you?","What is your name?","How old are you?","Where are you?"]'::jsonb, '"What is your name?"'::jsonb, 1, 10, '"What is your name?" = Siapa namamu?'
),
(
  'k1-bing-03-04', 'k1-bing-03', 'choose_correct', 'A: "___ is your name?"
B: "My name is Aisyah."', '["What","Who","Where","How"]'::jsonb, '"What"'::jsonb, 1, 10, 'Gunakan "What" untuk menanyakan benda/hal (nama).'
),
(
  'k1-bing-03-05', 'k1-bing-03', 'choose_correct', '"My" in Indonesian is...', '["Punyaku (milikku)","Punyamu (milikmu)","Punya dia","Punya kita"]'::jsonb, '"Punyaku (milikku)"'::jsonb, 1, 10, 'My = kepunyaanku.'
),
(
  'k1-bing-03-06', 'k1-bing-03', 'choose_correct', '"Your" in Indonesian is...', '["Punyaku","Punyamu (milikmu)","Punya dia","Punya mereka"]'::jsonb, '"Punyamu (milikmu)"'::jsonb, 1, 10, 'Your = kepunyaanmu.'
),
(
  'k1-bing-03-07', 'k1-bing-03', 'choose_correct', 'A: "Is your name Cici?"
B: "Yes, it ___."', '["am","is","are","do"]'::jsonb, '"is"'::jsonb, 1, 10, 'Kata ganti "name" adalah "it", maka to be-nya adalah "is".'
),
(
  'k1-bing-03-08', 'k1-bing-03', 'choose_correct', 'Translate: "Namaku Budi."', '["Your name is Budi.","My name is Budi.","His name is Budi.","Her name is Budi."]'::jsonb, '"My name is Budi."'::jsonb, 1, 10, 'Namaku = My name is.'
),
(
  'k1-bing-03-09', 'k1-bing-03', 'choose_correct', 'A: "What is your name?"
B: "___ am Rio."', '["I","My","You","He"]'::jsonb, '"I"'::jsonb, 1, 10, 'Bisa dijawab dengan "I am Rio" (Saya Rio).'
),
(
  'k1-bing-03-10', 'k1-bing-03', 'choose_correct', 'If you want to know a new friend''s name, you ask...', '["What is my name?","What is your name?","What is his name?","What is her name?"]'::jsonb, '"What is your name?"'::jsonb, 1, 10, 'Siapa namamu = What is your name?'
),
(
  'k1-bing-03-11', 'k1-bing-03', 'choose_correct', 'Rearrange: is - name - What - your - ?', '["What is your name?","Your name is What?","What your name is?","Is your name What?"]'::jsonb, '"What is your name?"'::jsonb, 2, 10, 'Susunan yang benar: What is your name?'
),
(
  'k1-bing-03-12', 'k1-bing-03', 'choose_correct', 'Translate: "Siapa namamu?"', '["How are you?","How old are you?","What is your name?","Where do you live?"]'::jsonb, '"What is your name?"'::jsonb, 2, 10, 'Siapa namamu = What is your name?'
),
(
  'k1-bing-03-13', 'k1-bing-03', 'choose_correct', 'A: "Are you Made?"
B: "No, I am ___ Made. I am Joshua."', '["not","no","is","am"]'::jsonb, '"not"'::jsonb, 2, 10, 'Kalimat negatif untuk "I am" adalah "I am not".'
),
(
  'k1-bing-03-14', 'k1-bing-03', 'choose_correct', 'Rearrange these letters to make a word asking for identity: N - A - E - M', '["NEMA","MEAN","NAME","AMEN"]'::jsonb, '"NAME"'::jsonb, 2, 10, 'Membentuk kata NAME (nama).'
),
(
  'k1-bing-03-15', 'k1-bing-03', 'choose_correct', 'Which sentence is correct?', '["My name am Rina.","My name are Rina.","My name is Rina.","My name be Rina."]'::jsonb, '"My name is Rina."'::jsonb, 2, 10, '"My name" tunggal, to be-nya adalah "is".'
),
(
  'k1-bing-03-16', 'k1-bing-03', 'choose_correct', 'Read: "Hello, my name is Tono. I am a boy."
What is the boy''s name?', '["Hello","Boy","Tono","I"]'::jsonb, '"Tono"'::jsonb, 2, 10, 'Dia mengatakan "my name is Tono".'
),
(
  'k1-bing-03-17', 'k1-bing-03', 'choose_correct', 'A: "What is your name?"
B: "___"', '["I am fine.","I am six.","My name is Dini.","Thank you."]'::jsonb, '"My name is Dini."'::jsonb, 2, 10, 'Jawaban yang sesuai dengan pertanyaan nama adalah My name is Dini.'
),
(
  'k1-bing-03-18', 'k1-bing-03', 'choose_correct', 'Read the dialogue:
Teacher: "What is your name?"
Student: "My name is Kevin."
Teacher: "Nice to meet you, Kevin."
Student: "___"
What should the student say?', '["Nice to meet you too.","I am fine.","Goodbye.","I am six."]'::jsonb, '"Nice to meet you too."'::jsonb, 3, 10, 'Balasan salam kenal adalah "Nice to meet you too".'
),
(
  'k1-bing-03-19', 'k1-bing-03', 'choose_correct', 'Translate into English: "Halo, namaku Siti. Siapa namamu?"', '["Hello, my name is Siti. How are you?","Hello, my name is Siti. What is your name?","Hello, I am Siti. How old are you?","Goodbye, my name is Siti. What is your name?"]'::jsonb, '"Hello, my name is Siti. What is your name?"'::jsonb, 3, 10, 'Halo = Hello, Namaku = My name is, Siapa namamu = What is your name?'
),
(
  'k1-bing-03-20', 'k1-bing-03', 'choose_correct', 'Choose the INCORRECT (salah) sentence.', '["I am Budi.","My name is Budi.","My name am Budi.","I am a boy."]'::jsonb, '"My name am Budi."'::jsonb, 3, 10, '"My name am" salah secara tata bahasa. Seharusnya "My name is".'
),
(
  'k1-bing-04-01', 'k1-bing-04', 'choose_correct', '"One" in Indonesian is...', '["Satu","Dua","Tiga","Empat"]'::jsonb, '"Satu"'::jsonb, 1, 10, 'One = 1.'
),
(
  'k1-bing-04-02', 'k1-bing-04', 'choose_correct', '"Two" in Indonesian is...', '["Satu","Dua","Tiga","Empat"]'::jsonb, '"Dua"'::jsonb, 1, 10, 'Two = 2.'
),
(
  'k1-bing-04-03', 'k1-bing-04', 'choose_correct', '"Three" in Indonesian is...', '["Dua","Tiga","Empat","Lima"]'::jsonb, '"Tiga"'::jsonb, 1, 10, 'Three = 3.'
),
(
  'k1-bing-04-04', 'k1-bing-04', 'choose_correct', '"Four" in Indonesian is...', '["Tiga","Empat","Lima","Enam"]'::jsonb, '"Empat"'::jsonb, 1, 10, 'Four = 4.'
),
(
  'k1-bing-04-05', 'k1-bing-04', 'choose_correct', '"Five" in Indonesian is...', '["Empat","Lima","Enam","Tujuh"]'::jsonb, '"Lima"'::jsonb, 1, 10, 'Five = 5.'
),
(
  'k1-bing-04-06', 'k1-bing-04', 'choose_correct', 'What comes after Five?', '["Four","Six","Seven","Eight"]'::jsonb, '"Six"'::jsonb, 1, 10, 'Setelah 5 adalah 6 (Six).'
),
(
  'k1-bing-04-07', 'k1-bing-04', 'choose_correct', '"Seven" means...', '["6","7","8","9"]'::jsonb, '"7"'::jsonb, 1, 10, 'Seven = 7.'
),
(
  'k1-bing-04-08', 'k1-bing-04', 'choose_correct', '"Eight" means...', '["7","8","9","10"]'::jsonb, '"8"'::jsonb, 1, 10, 'Eight = 8.'
),
(
  'k1-bing-04-09', 'k1-bing-04', 'choose_correct', '"Nine" means...', '["8","9","10","11"]'::jsonb, '"9"'::jsonb, 1, 10, 'Nine = 9.'
),
(
  'k1-bing-04-10', 'k1-bing-04', 'choose_correct', '"Ten" means...', '["8","9","10","11"]'::jsonb, '"10"'::jsonb, 1, 10, 'Ten = 10.'
),
(
  'k1-bing-04-11', 'k1-bing-04', 'choose_correct', 'Count the stars: ⭐ ⭐ ⭐. How many stars?', '["Two","Three","Four","Five"]'::jsonb, '"Three"'::jsonb, 2, 10, 'Ada 3 bintang (Three).'
),
(
  'k1-bing-04-12', 'k1-bing-04', 'choose_correct', 'Count the apples: 🍎 🍎 🍎 🍎. How many apples?', '["Three","Four","Five","Six"]'::jsonb, '"Four"'::jsonb, 2, 10, 'Ada 4 apel (Four).'
),
(
  'k1-bing-04-13', 'k1-bing-04', 'choose_correct', 'I have ___ fingers on one hand.', '["Four","Five","Six","Ten"]'::jsonb, '"Five"'::jsonb, 2, 10, 'Satu tangan memiliki 5 jari (Five).'
),
(
  'k1-bing-04-14', 'k1-bing-04', 'choose_correct', 'What is 2 + 3 in English?', '["Four","Five","Six","Seven"]'::jsonb, '"Five"'::jsonb, 2, 10, '2 + 3 = 5 (Five).'
),
(
  'k1-bing-04-15', 'k1-bing-04', 'choose_correct', 'What is 10 - 2 in English?', '["Seven","Eight","Nine","Ten"]'::jsonb, '"Eight"'::jsonb, 2, 10, '10 - 2 = 8 (Eight).'
),
(
  'k1-bing-04-16', 'k1-bing-04', 'choose_correct', 'Rearrange these letters: E - V - E - S - N', '["SEVEN","SNEVE","VENSE","NEVES"]'::jsonb, '"SEVEN"'::jsonb, 2, 10, 'Membentuk kata SEVEN (7).'
),
(
  'k1-bing-04-17', 'k1-bing-04', 'choose_correct', 'Which number is spelled INCORRECTLY (salah)?', '["One","Two","Tree","Four"]'::jsonb, '"Tree"'::jsonb, 2, 10, 'Seharusnya Three. Tree artinya pohon.'
),
(
  'k1-bing-04-18', 'k1-bing-04', 'choose_correct', 'Read and solve: "I have six pencils. My mother gives me four more pencils. How many pencils do I have now?"', '["Eight","Nine","Ten","Eleven"]'::jsonb, '"Ten"'::jsonb, 3, 10, '6 + 4 = 10 (Ten).'
),
(
  'k1-bing-04-19', 'k1-bing-04', 'choose_correct', 'Which sequence is correct?', '["One, Two, Three, Four","One, Tree, Two, Four","Four, Five, Seven, Six","Eight, Nine, Seven, Ten"]'::jsonb, '"One, Two, Three, Four"'::jsonb, 3, 10, 'Urutan dan ejaan yang benar adalah 1, 2, 3, 4.'
),
(
  'k1-bing-04-20', 'k1-bing-04', 'choose_correct', 'What number comes before Nine?', '["Seven","Eight","Ten","Eleven"]'::jsonb, '"Eight"'::jsonb, 3, 10, 'Sebelum 9 adalah 8 (Eight).'
),
(
  'k1-bing-05-01', 'k1-bing-05', 'choose_correct', '"Book" in Indonesian is...', '["Buku","Tas","Pensil","Meja"]'::jsonb, '"Buku"'::jsonb, 1, 10, 'Book = buku.'
),
(
  'k1-bing-05-02', 'k1-bing-05', 'choose_correct', '"Pencil" in Indonesian is...', '["Pulpen","Pensil","Penghapus","Buku"]'::jsonb, '"Pensil"'::jsonb, 1, 10, 'Pencil = pensil.'
),
(
  'k1-bing-05-03', 'k1-bing-05', 'choose_correct', '"Bag" in Indonesian is...', '["Topi","Sepatu","Tas","Baju"]'::jsonb, '"Tas"'::jsonb, 1, 10, 'Bag = tas.'
),
(
  'k1-bing-05-04', 'k1-bing-05', 'choose_correct', '"Eraser" in Indonesian is...', '["Penggaris","Penghapus","Papan tulis","Kursi"]'::jsonb, '"Penghapus"'::jsonb, 1, 10, 'Eraser = penghapus.'
),
(
  'k1-bing-05-05', 'k1-bing-05', 'choose_correct', '"Ruler" in Indonesian is...', '["Pensil","Buku","Penggaris","Meja"]'::jsonb, '"Penggaris"'::jsonb, 1, 10, 'Ruler = penggaris.'
),
(
  'k1-bing-05-06', 'k1-bing-05', 'choose_correct', '"Desk" in Indonesian is...', '["Kursi","Meja","Lantai","Jendela"]'::jsonb, '"Meja"'::jsonb, 1, 10, 'Desk = meja (meja belajar).'
),
(
  'k1-bing-05-07', 'k1-bing-05', 'choose_correct', '"Chair" in Indonesian is...', '["Meja","Kursi","Papan tulis","Pintu"]'::jsonb, '"Kursi"'::jsonb, 1, 10, 'Chair = kursi.'
),
(
  'k1-bing-05-08', 'k1-bing-05', 'choose_correct', '"Pen" in Indonesian is...', '["Pensil","Pulpen","Penghapus","Buku"]'::jsonb, '"Pulpen"'::jsonb, 1, 10, 'Pen = pulpen.'
),
(
  'k1-bing-05-09', 'k1-bing-05', 'choose_correct', 'I write in my...', '["Bag","Chair","Book","Eraser"]'::jsonb, '"Book"'::jsonb, 1, 10, 'Kita menulis di dalam buku (book).'
),
(
  'k1-bing-05-10', 'k1-bing-05', 'choose_correct', 'I sit on a...', '["Desk","Chair","Bag","Ruler"]'::jsonb, '"Chair"'::jsonb, 1, 10, 'Kita duduk di kursi (chair).'
),
(
  'k1-bing-05-11', 'k1-bing-05', 'choose_correct', 'I have four ___. (buku)', '["book","books","bag","bags"]'::jsonb, '"books"'::jsonb, 2, 10, 'Karena lebih dari 1 (empat), gunakan akhiran "s" (books).'
),
(
  'k1-bing-05-12', 'k1-bing-05', 'choose_correct', 'A: "How many pencils do you have?"
B: "I have ___ pencils." (Dua)', '["One","Two","Three","Four"]'::jsonb, '"Two"'::jsonb, 2, 10, 'Dua = Two.'
),
(
  'k1-bing-05-13', 'k1-bing-05', 'choose_correct', 'I use a ___ to draw a straight line. (garis lurus)', '["Bag","Eraser","Ruler","Chair"]'::jsonb, '"Ruler"'::jsonb, 2, 10, 'Untuk membuat garis lurus kita butuh penggaris (ruler).'
),
(
  'k1-bing-05-14', 'k1-bing-05', 'choose_correct', 'If I make a mistake in writing with a pencil, I use an...', '["Pen","Eraser","Book","Desk"]'::jsonb, '"Eraser"'::jsonb, 2, 10, 'Untuk menghapus tulisan pensil kita gunakan penghapus (eraser).'
),
(
  'k1-bing-05-15', 'k1-bing-05', 'choose_correct', 'Rearrange these letters: G - A - B', '["GBA","BGA","BAG","AGB"]'::jsonb, '"BAG"'::jsonb, 2, 10, 'Membentuk kata BAG (tas).'
),
(
  'k1-bing-05-16', 'k1-bing-05', 'choose_correct', 'Translate: "Saya punya tiga pensil."', '["I have three pencils.","I have two pencils.","I have three books.","I have four pens."]'::jsonb, '"I have three pencils."'::jsonb, 2, 10, 'Saya punya = I have, tiga = three, pensil = pencils.'
),
(
  'k1-bing-05-17', 'k1-bing-05', 'choose_correct', 'Which one is NOT in your bag?', '["Book","Pencil","Desk","Eraser"]'::jsonb, '"Desk"'::jsonb, 2, 10, 'Meja (desk) tidak dimasukkan ke dalam tas.'
),
(
  'k1-bing-05-18', 'k1-bing-05', 'choose_correct', 'Read the text:
"I have one bag. In my bag, there are two books, three pencils, and one eraser."
How many things (benda) are IN the bag?', '["Three","Four","Five","Six"]'::jsonb, '"Six"'::jsonb, 3, 10, '2 buku + 3 pensil + 1 penghapus = 6 benda (Six).'
),
(
  'k1-bing-05-19', 'k1-bing-05', 'choose_correct', 'Choose the correct sentence!', '["I has two book.","I have two book.","I have two books.","I has two books."]'::jsonb, '"I have two books."'::jsonb, 3, 10, 'I berpasangan dengan have. Dua buku harus jamak (books).'
),
(
  'k1-bing-05-20', 'k1-bing-05', 'choose_correct', 'What do you say when you want to borrow your friend''s pencil?', '["May I borrow your pencil, please?","Give me your pencil!","I have a pencil.","Where is my pencil?"]'::jsonb, '"May I borrow your pencil, please?"'::jsonb, 3, 10, 'Bolehkah saya pinjam pensilmu = May I borrow your pencil, please?'
),
(
  'k1-bing-06-01', 'k1-bing-06', 'choose_correct', '"Red" means...', '["Biru","Merah","Kuning","Hijau"]'::jsonb, '"Merah"'::jsonb, 1, 10, 'Red = merah.'
),
(
  'k1-bing-06-02', 'k1-bing-06', 'choose_correct', '"Blue" means...', '["Merah","Kuning","Biru","Hitam"]'::jsonb, '"Biru"'::jsonb, 1, 10, 'Blue = biru.'
),
(
  'k1-bing-06-03', 'k1-bing-06', 'choose_correct', '"Yellow" means...', '["Hijau","Kuning","Merah","Putih"]'::jsonb, '"Kuning"'::jsonb, 1, 10, 'Yellow = kuning.'
),
(
  'k1-bing-06-04', 'k1-bing-06', 'choose_correct', '"Green" means...', '["Kuning","Biru","Hijau","Cokelat"]'::jsonb, '"Hijau"'::jsonb, 1, 10, 'Green = hijau.'
),
(
  'k1-bing-06-05', 'k1-bing-06', 'choose_correct', '"Black" means...', '["Putih","Abu-abu","Hitam","Ungu"]'::jsonb, '"Hitam"'::jsonb, 1, 10, 'Black = hitam.'
),
(
  'k1-bing-06-06', 'k1-bing-06', 'choose_correct', '"White" means...', '["Hitam","Merah","Putih","Biru"]'::jsonb, '"Putih"'::jsonb, 1, 10, 'White = putih.'
),
(
  'k1-bing-06-07', 'k1-bing-06', 'choose_correct', 'An apple is usually...', '["Blue","Green or Red","Black","White"]'::jsonb, '"Green or Red"'::jsonb, 1, 10, 'Apel biasanya berwarna merah atau hijau.'
),
(
  'k1-bing-06-08', 'k1-bing-06', 'choose_correct', 'The sky is...', '["Yellow","Green","Blue","Black"]'::jsonb, '"Blue"'::jsonb, 1, 10, 'Langit cerah berwarna biru (blue).'
),
(
  'k1-bing-06-09', 'k1-bing-06', 'choose_correct', 'A banana is...', '["Yellow","Red","Blue","Purple"]'::jsonb, '"Yellow"'::jsonb, 1, 10, 'Pisang matang berwarna kuning (yellow).'
),
(
  'k1-bing-06-10', 'k1-bing-06', 'choose_correct', 'The grass is...', '["Red","Blue","Green","White"]'::jsonb, '"Green"'::jsonb, 1, 10, 'Rumput berwarna hijau (green).'
),
(
  'k1-bing-06-11', 'k1-bing-06', 'choose_correct', '"Purple" in Indonesian is...', '["Merah muda","Cokelat","Ungu","Abu-abu"]'::jsonb, '"Ungu"'::jsonb, 2, 10, 'Purple = ungu.'
),
(
  'k1-bing-06-12', 'k1-bing-06', 'choose_correct', '"Brown" in Indonesian is...', '["Hitam","Cokelat","Kuning","Putih"]'::jsonb, '"Cokelat"'::jsonb, 2, 10, 'Brown = cokelat.'
),
(
  'k1-bing-06-13', 'k1-bing-06', 'choose_correct', 'Which color is missing in this rainbow: Red, Orange, Yellow, ___, Blue, Indigo, Violet.', '["Black","White","Green","Brown"]'::jsonb, '"Green"'::jsonb, 2, 10, 'Me-Ji-Ku-Hi-Bi-Ni-U (Merah, Jingga, Kuning, Hijau/Green, Biru, Nila, Ungu).'
),
(
  'k1-bing-06-14', 'k1-bing-06', 'choose_correct', 'Translate: "Bunga itu berwarna merah."', '["The flower is blue.","The flower is yellow.","The flower is red.","The flower is green."]'::jsonb, '"The flower is red."'::jsonb, 2, 10, 'Bunga = flower, merah = red.'
),
(
  'k1-bing-06-15', 'k1-bing-06', 'choose_correct', 'What is the color of milk?', '["Black","White","Red","Blue"]'::jsonb, '"White"'::jsonb, 2, 10, 'Susu berwarna putih (white).'
),
(
  'k1-bing-06-16', 'k1-bing-06', 'choose_correct', 'Rearrange these letters: R - E - G - E - N', '["ENGER","GREEN","RGENE","NEGER"]'::jsonb, '"GREEN"'::jsonb, 2, 10, 'Membentuk kata GREEN (hijau).'
),
(
  'k1-bing-06-17', 'k1-bing-06', 'choose_correct', 'If you mix Red and Yellow, what color do you get?', '["Purple","Green","Orange","Black"]'::jsonb, '"Orange"'::jsonb, 2, 10, 'Merah + Kuning = Oranye (Orange).'
),
(
  'k1-bing-06-18', 'k1-bing-06', 'choose_correct', 'Read the text:
"My garden is very colorful. There are red roses, yellow sunflowers, and green leaves."
What color are the leaves?', '["Red","Yellow","Green","Blue"]'::jsonb, '"Green"'::jsonb, 3, 10, 'Teks menyebutkan "green leaves" (daun hijau).'
),
(
  'k1-bing-06-19', 'k1-bing-06', 'choose_correct', 'Translate: "Saya punya sebuah tas biru."', '["I have a red bag.","I have a blue bag.","I have a bag blue.","I have a green bag."]'::jsonb, '"I have a blue bag."'::jsonb, 3, 10, 'Dalam bahasa Inggris kata sifat (warna) mendahului benda: blue bag.'
),
(
  'k1-bing-06-20', 'k1-bing-06', 'choose_correct', 'What are the colors of a zebra?', '["Red and White","Black and White","Yellow and Black","Green and Blue"]'::jsonb, '"Black and White"'::jsonb, 3, 10, 'Zebra memiliki belang hitam dan putih.'
),
(
  'k1-bing-07-01', 'k1-bing-07', 'choose_correct', '"Circle" in Indonesian is...', '["Persegi","Lingkaran","Segitiga","Bintang"]'::jsonb, '"Lingkaran"'::jsonb, 1, 10, 'Circle = lingkaran.'
),
(
  'k1-bing-07-02', 'k1-bing-07', 'choose_correct', '"Square" in Indonesian is...', '["Lingkaran","Persegi (Kotak)","Segitiga","Garis"]'::jsonb, '"Persegi (Kotak)"'::jsonb, 1, 10, 'Square = persegi.'
),
(
  'k1-bing-07-03', 'k1-bing-07', 'choose_correct', '"Triangle" in Indonesian is...', '["Persegi","Lingkaran","Segitiga","Persegi panjang"]'::jsonb, '"Segitiga"'::jsonb, 1, 10, 'Triangle = segitiga.'
),
(
  'k1-bing-07-04', 'k1-bing-07', 'choose_correct', '"Star" in Indonesian is...', '["Bulan","Matahari","Bintang","Awan"]'::jsonb, '"Bintang"'::jsonb, 1, 10, 'Star = bintang.'
),
(
  'k1-bing-07-05', 'k1-bing-07', 'choose_correct', '"Big" means...', '["Kecil","Besar","Panjang","Pendek"]'::jsonb, '"Besar"'::jsonb, 1, 10, 'Big = besar.'
),
(
  'k1-bing-07-06', 'k1-bing-07', 'choose_correct', '"Small" means...', '["Besar","Kecil","Tinggi","Rendah"]'::jsonb, '"Kecil"'::jsonb, 1, 10, 'Small = kecil.'
),
(
  'k1-bing-07-07', 'k1-bing-07', 'choose_correct', 'A wheel (roda) is a...', '["Square","Triangle","Circle","Star"]'::jsonb, '"Circle"'::jsonb, 1, 10, 'Roda berbentuk lingkaran (circle).'
),
(
  'k1-bing-07-08', 'k1-bing-07', 'choose_correct', 'A slice of pizza usually looks like a...', '["Circle","Square","Triangle","Rectangle"]'::jsonb, '"Triangle"'::jsonb, 1, 10, 'Sepotong pizza mirip bentuk segitiga.'
),
(
  'k1-bing-07-09', 'k1-bing-07', 'choose_correct', 'An elephant is a ___ animal.', '["Small","Big","Tiny","Short"]'::jsonb, '"Big"'::jsonb, 1, 10, 'Gajah adalah hewan yang besar (big).'
),
(
  'k1-bing-07-10', 'k1-bing-07', 'choose_correct', 'An ant (semut) is a ___ animal.', '["Big","Small","Huge","Giant"]'::jsonb, '"Small"'::jsonb, 1, 10, 'Semut adalah hewan yang sangat kecil (small).'
),
(
  'k1-bing-07-11', 'k1-bing-07', 'choose_correct', '"Rectangle" in Indonesian is...', '["Persegi panjang","Segitiga","Lingkaran","Bintang"]'::jsonb, '"Persegi panjang"'::jsonb, 2, 10, 'Rectangle = persegi panjang.'
),
(
  'k1-bing-07-12', 'k1-bing-07', 'choose_correct', 'A door (pintu) is usually a...', '["Circle","Triangle","Rectangle","Star"]'::jsonb, '"Rectangle"'::jsonb, 2, 10, 'Pintu memiliki 4 sisi dengan sepasang yang lebih panjang (rectangle).'
),
(
  'k1-bing-07-13', 'k1-bing-07', 'choose_correct', 'Translate: "Ini adalah sebuah lingkaran besar."', '["This is a small circle.","This is a big square.","This is a big circle.","This is a circle big."]'::jsonb, '"This is a big circle."'::jsonb, 2, 10, 'Big (sifat) ditaruh sebelum benda (circle): big circle.'
),
(
  'k1-bing-07-14', 'k1-bing-07', 'choose_correct', 'Translate: "Itu adalah sebuah kotak kecil."', '["That is a big square.","That is a small square.","That is a small circle.","This is a small square."]'::jsonb, '"That is a small square."'::jsonb, 2, 10, 'Itu = That, kecil = small, kotak = square.'
),
(
  'k1-bing-07-15', 'k1-bing-07', 'choose_correct', 'Rearrange these letters: A - Q - U - S - R - E', '["SQUERA","SQUARE","QUASRE","EQUARS"]'::jsonb, '"SQUARE"'::jsonb, 2, 10, 'Membentuk kata SQUARE (persegi).'
),
(
  'k1-bing-07-16', 'k1-bing-07', 'choose_correct', 'How many sides does a triangle have? (Berapa sisi segitiga?)', '["One","Two","Three","Four"]'::jsonb, '"Three"'::jsonb, 2, 10, 'Segitiga memiliki 3 sisi (three).'
),
(
  'k1-bing-07-17', 'k1-bing-07', 'choose_correct', 'How many sides does a square have?', '["Two","Three","Four","Five"]'::jsonb, '"Four"'::jsonb, 2, 10, 'Persegi memiliki 4 sisi yang sama panjang (four).'
),
(
  'k1-bing-07-18', 'k1-bing-07', 'choose_correct', 'Read the text:
"Look at my kite. It is flying high. It has four sides."
What shape might the kite (layang-layang) be?', '["Circle","Diamond / Kite shape","Triangle","Star"]'::jsonb, '"Diamond / Kite shape"'::jsonb, 3, 10, 'Layang-layang memiliki bentuk belah ketupat/layang-layang (diamond/kite) yang memiliki 4 sisi.'
),
(
  'k1-bing-07-19', 'k1-bing-07', 'choose_correct', 'Choose the correct sentence!', '["The ball is a circle big.","The ball is a big circle.","The ball a big circle is.","Is the ball a circle big."]'::jsonb, '"The ball is a big circle."'::jsonb, 3, 10, 'Urutan yang benar: Subjek + To Be + a + Kata Sifat (Big) + Kata Benda (Circle).'
),
(
  'k1-bing-07-20', 'k1-bing-07', 'choose_correct', 'What is the opposite of "Big"?', '["Tall","Short","Small","Long"]'::jsonb, '"Small"'::jsonb, 3, 10, 'Lawan kata besar (big) adalah kecil (small).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
