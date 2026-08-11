
-- Migration: 050_seed_k2_bing_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bing-01 sampai 05 (Total 100 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k2-bing-01-01', 'k2-bing-01', 'choose_correct', 'When you meet your teacher in the morning, you say...', '["Good night","Good morning","Goodbye","Good evening"]'::jsonb, '"Good morning"'::jsonb, 1, 10, 'Good morning diucapkan pada pagi hari.'
),
(
  'k2-bing-01-02', 'k2-bing-01', 'choose_correct', 'When you go to sleep, you say...', '["Good morning","Good afternoon","Good night","Hello"]'::jsonb, '"Good night"'::jsonb, 1, 10, 'Good night diucapkan saat hendak tidur (selamat malam/tidur).'
),
(
  'k2-bing-01-03', 'k2-bing-01', 'choose_correct', '"Hello" in Indonesian is...', '["Halo / Hai","Selamat tinggal","Terima kasih","Maaf"]'::jsonb, '"Halo / Hai"'::jsonb, 1, 10, 'Hello berarti sapaan Halo atau Hai.'
),
(
  'k2-bing-01-04', 'k2-bing-01', 'choose_correct', 'How do you say "Terima kasih" in English?', '["Sorry","Please","Thank you","Goodbye"]'::jsonb, '"Thank you"'::jsonb, 1, 10, 'Thank you artinya terima kasih.'
),
(
  'k2-bing-01-05', 'k2-bing-01', 'choose_correct', 'A: "How are you?"
B: "I am ___"', '["Fine","Five","Book","Pencil"]'::jsonb, '"Fine"'::jsonb, 1, 10, '"I am fine" berarti "Aku baik-baik saja".'
),
(
  'k2-bing-01-06', 'k2-bing-01', 'choose_correct', 'When you leave your friend, you say...', '["Hello","Good morning","Goodbye","Thank you"]'::jsonb, '"Goodbye"'::jsonb, 1, 10, 'Goodbye diucapkan saat berpisah (selamat tinggal).'
),
(
  'k2-bing-01-07', 'k2-bing-01', 'choose_correct', '"Good afternoon" is used in the...', '["Morning (Pagi)","Afternoon (Siang/Sore)","Night (Malam)","Midnight (Tengah malam)"]'::jsonb, '"Afternoon (Siang/Sore)"'::jsonb, 1, 10, 'Good afternoon artinya selamat siang atau sore.'
),
(
  'k2-bing-01-08', 'k2-bing-01', 'choose_correct', 'How do you say "Maaf" in English?', '["Thank you","Sorry","Hello","Please"]'::jsonb, '"Sorry"'::jsonb, 1, 10, 'Sorry artinya maaf.'
),
(
  'k2-bing-01-09', 'k2-bing-01', 'choose_correct', 'A: "What is your name?"
B: "___ name is Andi."', '["My","Your","His","Her"]'::jsonb, '"My"'::jsonb, 1, 10, '"My name is..." digunakan untuk menyebutkan nama sendiri.'
),
(
  'k2-bing-01-10', 'k2-bing-01', 'choose_correct', 'A: "Nice to meet you."
B: "Nice to meet you ___."', '["Two","To","Too","Ten"]'::jsonb, '"Too"'::jsonb, 1, 10, '"Too" di sini berarti "juga" (Senang bertemu denganmu juga).'
),
(
  'k2-bing-01-11', 'k2-bing-01', 'choose_correct', 'Rearrange these words: you - are - How - ?', '["Are How you?","How you are?","How are you?","You are How?"]'::jsonb, '"How are you?"'::jsonb, 2, 10, 'Susunan kalimat tanya yang benar adalah "How are you?".'
),
(
  'k2-bing-01-12', 'k2-bing-01', 'choose_correct', 'If someone says "Thank you", you should answer...', '["You are welcome","I am fine","Goodbye","Sorry"]'::jsonb, '"You are welcome"'::jsonb, 2, 10, '"You are welcome" adalah balasan untuk ucapan terima kasih (Sama-sama).'
),
(
  'k2-bing-01-13', 'k2-bing-01', 'choose_correct', 'Complete the dialogue!
Teacher: "Good morning, students."
Students: "____, Sir."', '["Good night","Good morning","Goodbye","Hello"]'::jsonb, '"Good morning"'::jsonb, 2, 10, 'Sapaan Good morning dibalas dengan Good morning.'
),
(
  'k2-bing-01-14', 'k2-bing-01', 'choose_correct', 'Rearrange these letters: R - R - O - S - Y', '["SROYY","SORRY","RYROS","ROYRS"]'::jsonb, '"SORRY"'::jsonb, 2, 10, 'Huruf-huruf itu membentuk kata SORRY (maaf).'
),
(
  'k2-bing-01-15', 'k2-bing-01', 'choose_correct', 'Translate to English: "Siapa namamu?"', '["How are you?","What is your name?","Where do you live?","How old are you?"]'::jsonb, '"What is your name?"'::jsonb, 2, 10, '"What is your name?" digunakan untuk menanyakan nama seseorang.'
),
(
  'k2-bing-01-16', 'k2-bing-01', 'choose_correct', 'Which one is a greeting?', '["Pencil","Run","Hello","Cat"]'::jsonb, '"Hello"'::jsonb, 2, 10, 'Greeting berarti sapaan. Hello adalah kata sapaan.'
),
(
  'k2-bing-01-17', 'k2-bing-01', 'choose_correct', 'A: "___ are you?"
B: "I am seven years old."', '["How old","How","What","Where"]'::jsonb, '"How old"'::jsonb, 2, 10, '"How old" digunakan untuk menanyakan umur.'
),
(
  'k2-bing-01-18', 'k2-bing-01', 'choose_correct', 'Read the text carefully:
"Hello, my name is Budi. I am fine today."
What is the boy''s name?', '["Hello","Fine","Budi","Today"]'::jsonb, '"Budi"'::jsonb, 3, 10, 'Teks menyatakan "my name is Budi".'
),
(
  'k2-bing-01-19', 'k2-bing-01', 'choose_correct', 'Choose the correct spelling!', '["Gud morning","Good mornin","Good morning","God morning"]'::jsonb, '"Good morning"'::jsonb, 3, 10, 'Ejaan bahasa Inggris yang tepat adalah "Good morning".'
),
(
  'k2-bing-01-20', 'k2-bing-01', 'choose_correct', 'You accidentally drop your friend''s book. What is the best thing to say?', '["Thank you","I am sorry","Good morning","You are welcome"]'::jsonb, '"I am sorry"'::jsonb, 3, 10, 'Saat melakukan kesalahan (menjatuhkan buku teman), kita harus meminta maaf (I am sorry).'
),
(
  'k2-bing-02-01', 'k2-bing-02', 'choose_correct', '"Red" in Indonesian is...', '["Biru","Merah","Kuning","Hijau"]'::jsonb, '"Merah"'::jsonb, 1, 10, 'Red = merah.'
),
(
  'k2-bing-02-02', 'k2-bing-02', 'choose_correct', 'The color of the sky on a sunny day is...', '["Green","Blue","Red","Yellow"]'::jsonb, '"Blue"'::jsonb, 1, 10, 'Langit cerah berwarna biru (Blue).'
),
(
  'k2-bing-02-03', 'k2-bing-02', 'choose_correct', '"Three" means...', '["1","2","3","4"]'::jsonb, '"3"'::jsonb, 1, 10, 'One, Two, Three (1, 2, 3).'
),
(
  'k2-bing-02-04', 'k2-bing-02', 'choose_correct', 'What comes after "Seven"?', '["Six","Eight","Nine","Ten"]'::jsonb, '"Eight"'::jsonb, 1, 10, 'Setelah angka tujuh (7) adalah delapan (8 / Eight).'
),
(
  'k2-bing-02-05', 'k2-bing-02', 'choose_correct', 'The color of a banana is usually...', '["Red","Purple","Yellow","Black"]'::jsonb, '"Yellow"'::jsonb, 1, 10, 'Pisang matang berwarna kuning (Yellow).'
),
(
  'k2-bing-02-06', 'k2-bing-02', 'choose_correct', '"Ten" in Indonesian is...', '["Sepuluh","Sembilan","Delapan","Sebelas"]'::jsonb, '"Sepuluh"'::jsonb, 1, 10, 'Ten = sepuluh.'
),
(
  'k2-bing-02-07', 'k2-bing-02', 'choose_correct', 'What is the color of grass?', '["Pink","Green","Orange","White"]'::jsonb, '"Green"'::jsonb, 1, 10, 'Rumput berwarna hijau (Green).'
),
(
  'k2-bing-02-08', 'k2-bing-02', 'choose_correct', 'Count these apples: 🍎 🍎 🍎 🍎 🍎. How many apples?', '["Three","Four","Five","Six"]'::jsonb, '"Five"'::jsonb, 1, 10, 'Ada 5 apel (Five).'
),
(
  'k2-bing-02-09', 'k2-bing-02', 'choose_correct', '"Black" in Indonesian is...', '["Putih","Hitam","Abu-abu","Cokelat"]'::jsonb, '"Hitam"'::jsonb, 1, 10, 'Black = hitam.'
),
(
  'k2-bing-02-10', 'k2-bing-02', 'choose_correct', '"White" is the color of...', '["Coal (Batu bara)","Milk (Susu)","Blood (Darah)","Leaf (Daun)"]'::jsonb, '"Milk (Susu)"'::jsonb, 1, 10, 'Susu berwarna putih (White).'
),
(
  'k2-bing-02-11', 'k2-bing-02', 'choose_correct', 'What is 4 + 5 in English?', '["Eight","Nine","Ten","Seven"]'::jsonb, '"Nine"'::jsonb, 2, 10, '4 + 5 = 9. Sembilan dalam bahasa Inggris adalah Nine.'
),
(
  'k2-bing-02-12', 'k2-bing-02', 'choose_correct', 'If you mix Red and Yellow, you get...', '["Orange","Green","Purple","Black"]'::jsonb, '"Orange"'::jsonb, 2, 10, 'Campuran warna merah dan kuning menghasilkan oranye (Orange).'
),
(
  'k2-bing-02-13', 'k2-bing-02', 'choose_correct', 'Which number is spelled correctly?', '["Tree","Fiv","Eight","Nain"]'::jsonb, '"Eight"'::jsonb, 2, 10, 'Ejaan yang benar: Three, Five, Eight, Nine.'
),
(
  'k2-bing-02-14', 'k2-bing-02', 'choose_correct', 'I have ___ fingers on both hands.', '["Five","Ten","Two","Eight"]'::jsonb, '"Ten"'::jsonb, 2, 10, 'Kita memiliki 10 jari di kedua tangan (Ten).'
),
(
  'k2-bing-02-15', 'k2-bing-02', 'choose_correct', 'The color of a strawberry is...', '["Blue","Green","Red","Yellow"]'::jsonb, '"Red"'::jsonb, 2, 10, 'Stroberi matang berwarna merah (Red).'
),
(
  'k2-bing-02-16', 'k2-bing-02', 'choose_correct', 'What is 10 - 3 in English?', '["Six","Seven","Eight","Nine"]'::jsonb, '"Seven"'::jsonb, 2, 10, '10 - 3 = 7. Tujuh adalah Seven.'
),
(
  'k2-bing-02-17', 'k2-bing-02', 'choose_correct', 'Rearrange these letters to make a color: W - E - L - L - Y - O', '["WELLOY","YELLOW","LLOWEY","YELLWO"]'::jsonb, '"YELLOW"'::jsonb, 2, 10, 'Huruf-huruf tersebut membentuk kata YELLOW (kuning).'
),
(
  'k2-bing-02-18', 'k2-bing-02', 'choose_correct', 'Read and solve: "I have two red apples and three green apples. How many apples do I have in total?"', '["Four","Five","Six","Seven"]'::jsonb, '"Five"'::jsonb, 3, 10, 'Dua ditambah tiga sama dengan lima (Five).'
),
(
  'k2-bing-02-19', 'k2-bing-02', 'choose_correct', 'Which sequence of numbers is correct?', '["One, Two, Tree, Four","Five, Six, Seven, Eight","Seven, Nine, Eight, Ten","Two, For, Six, Eight"]'::jsonb, '"Five, Six, Seven, Eight"'::jsonb, 3, 10, 'Urutan yang benar dan ejaannya tepat adalah Five, Six, Seven, Eight.'
),
(
  'k2-bing-02-20', 'k2-bing-02', 'choose_correct', 'What are the colors of the Indonesian flag?', '["Red and White","Red and Blue","Blue and White","Red and Yellow"]'::jsonb, '"Red and White"'::jsonb, 3, 10, 'Bendera Indonesia berwarna merah dan putih (Red and White).'
),
(
  'k2-bing-03-01', 'k2-bing-03', 'choose_correct', '"Father" in Indonesian is...', '["Ibu","Ayah","Kakek","Paman"]'::jsonb, '"Ayah"'::jsonb, 1, 10, 'Father = ayah.'
),
(
  'k2-bing-03-02', 'k2-bing-03', 'choose_correct', '"Mother" in Indonesian is...', '["Ayah","Bibi","Ibu","Nenek"]'::jsonb, '"Ibu"'::jsonb, 1, 10, 'Mother = ibu.'
),
(
  'k2-bing-03-03', 'k2-bing-03', 'choose_correct', '"Brother" in Indonesian is...', '["Saudara laki-laki","Saudara perempuan","Ayah","Kakek"]'::jsonb, '"Saudara laki-laki"'::jsonb, 1, 10, 'Brother = saudara laki-laki (kakak/adik).'
),
(
  'k2-bing-03-04', 'k2-bing-03', 'choose_correct', '"Sister" in Indonesian is...', '["Saudara laki-laki","Saudara perempuan","Ibu","Bibi"]'::jsonb, '"Saudara perempuan"'::jsonb, 1, 10, 'Sister = saudara perempuan (kakak/adik).'
),
(
  'k2-bing-03-05', 'k2-bing-03', 'choose_correct', '"Grandfather" means...', '["Nenek","Ayah","Paman","Kakek"]'::jsonb, '"Kakek"'::jsonb, 1, 10, 'Grandfather = kakek.'
),
(
  'k2-bing-03-06', 'k2-bing-03', 'choose_correct', '"Grandmother" means...', '["Ibu","Bibi","Nenek","Saudara perempuan"]'::jsonb, '"Nenek"'::jsonb, 1, 10, 'Grandmother = nenek.'
),
(
  'k2-bing-03-07', 'k2-bing-03', 'choose_correct', 'He is my father''s brother. He is my...', '["Uncle","Aunt","Grandfather","Cousin"]'::jsonb, '"Uncle"'::jsonb, 1, 10, 'Saudara laki-laki dari ayah adalah paman (Uncle).'
),
(
  'k2-bing-03-08', 'k2-bing-03', 'choose_correct', 'She is my mother''s sister. She is my...', '["Uncle","Aunt","Grandmother","Sister"]'::jsonb, '"Aunt"'::jsonb, 1, 10, 'Saudara perempuan dari ibu adalah bibi (Aunt).'
),
(
  'k2-bing-03-09', 'k2-bing-03', 'choose_correct', 'This is a picture of my ___. (keluarga)', '["Friend","Family","School","Teacher"]'::jsonb, '"Family"'::jsonb, 1, 10, 'Keluarga dalam bahasa Inggris adalah Family.'
),
(
  'k2-bing-03-10', 'k2-bing-03', 'choose_correct', 'I love my ___. (ibu)', '["Father","Mother","Brother","Sister"]'::jsonb, '"Mother"'::jsonb, 1, 10, 'Ibu = Mother.'
),
(
  'k2-bing-03-11', 'k2-bing-03', 'choose_correct', 'My father and my mother are my...', '["Parents","Children","Grandparents","Cousins"]'::jsonb, '"Parents"'::jsonb, 2, 10, 'Ayah dan ibu disebut orang tua (Parents).'
),
(
  'k2-bing-03-12', 'k2-bing-03', 'choose_correct', 'The son of my uncle is my...', '["Brother","Uncle","Cousin","Grandfather"]'::jsonb, '"Cousin"'::jsonb, 2, 10, 'Anak dari paman adalah saudara sepupu (Cousin).'
),
(
  'k2-bing-03-13', 'k2-bing-03', 'choose_correct', 'Translate to English: "Ini adalah adik perempuanku."', '["This is my brother.","This is my sister.","This is my mother.","This is my aunt."]'::jsonb, '"This is my sister."'::jsonb, 2, 10, 'Adik perempuan diterjemahkan menjadi "sister".'
),
(
  'k2-bing-03-14', 'k2-bing-03', 'choose_correct', 'A: "Who is he?"
B: "___ is my brother."', '["She","He","It","They"]'::jsonb, '"He"'::jsonb, 2, 10, '"He" digunakan untuk kata ganti laki-laki.'
),
(
  'k2-bing-03-15', 'k2-bing-03', 'choose_correct', 'A: "Who is she?"
B: "___ is my mother."', '["He","She","We","I"]'::jsonb, '"She"'::jsonb, 2, 10, '"She" digunakan untuk kata ganti perempuan.'
),
(
  'k2-bing-03-16', 'k2-bing-03', 'choose_correct', 'Rearrange: is - This - father - my.', '["My is father this.","This father is my.","This is my father.","Is this father my."]'::jsonb, '"This is my father."'::jsonb, 2, 10, 'Susunan kalimat positif yang benar adalah "This is my father".'
),
(
  'k2-bing-03-17', 'k2-bing-03', 'choose_correct', 'Mr. Budi is Andi''s father. Andi is Mr. Budi''s...', '["Daughter","Son","Brother","Uncle"]'::jsonb, '"Son"'::jsonb, 2, 10, 'Andi (anak laki-laki) adalah "son" bagi Pak Budi.'
),
(
  'k2-bing-03-18', 'k2-bing-03', 'choose_correct', 'Read the text:
"My name is Rina. I have a brother. His name is Doni."
Who is Doni?', '["Rina's father","Rina's sister","Rina's brother","Rina's uncle"]'::jsonb, '"Rina's brother"'::jsonb, 3, 10, 'Teks menyebutkan Doni adalah saudara laki-laki Rina (brother).'
),
(
  'k2-bing-03-19', 'k2-bing-03', 'choose_correct', 'Choose the correct sentence!', '["She is my father.","He is my mother.","He is my grandfather.","She are my sister."]'::jsonb, '"He is my grandfather."'::jsonb, 3, 10, 'He (laki-laki) cocok dengan grandfather. She (perempuan) tidak cocok dengan father/mother, dan "She are" salah secara tata bahasa.'
),
(
  'k2-bing-03-20', 'k2-bing-03', 'choose_correct', '"Kakek dan Nenek" in English is called...', '["Parents","Grandparents","Children","Siblings"]'::jsonb, '"Grandparents"'::jsonb, 3, 10, 'Gabungan kakek dan nenek disebut kakek-nenek (Grandparents).'
),
(
  'k2-bing-04-01', 'k2-bing-04', 'choose_correct', '"Book" in Indonesian is...', '["Tas","Buku","Pensil","Penghapus"]'::jsonb, '"Buku"'::jsonb, 1, 10, 'Book = buku.'
),
(
  'k2-bing-04-02', 'k2-bing-04', 'choose_correct', '"Pencil" in Indonesian is...', '["Pulpen","Pensil","Buku","Meja"]'::jsonb, '"Pensil"'::jsonb, 1, 10, 'Pencil = pensil.'
),
(
  'k2-bing-04-03', 'k2-bing-04', 'choose_correct', '"Eraser" in Indonesian is...', '["Penghapus","Penggaris","Papan tulis","Kursi"]'::jsonb, '"Penghapus"'::jsonb, 1, 10, 'Eraser = penghapus.'
),
(
  'k2-bing-04-04', 'k2-bing-04', 'choose_correct', '"Ruler" in Indonesian is...', '["Penghapus","Buku","Penggaris","Tas"]'::jsonb, '"Penggaris"'::jsonb, 1, 10, 'Ruler = penggaris.'
),
(
  'k2-bing-04-05', 'k2-bing-04', 'choose_correct', 'The teacher writes on the...', '["Desk","Chair","Whiteboard","Bag"]'::jsonb, '"Whiteboard"'::jsonb, 1, 10, 'Guru menulis di papan tulis (whiteboard).'
),
(
  'k2-bing-04-06', 'k2-bing-04', 'choose_correct', 'I sit on a...', '["Table","Chair","Bag","Pencil"]'::jsonb, '"Chair"'::jsonb, 1, 10, 'Kita duduk di atas kursi (chair).'
),
(
  'k2-bing-04-07', 'k2-bing-04', 'choose_correct', 'I put my books in my...', '["Bag","Shoe","Hat","Eraser"]'::jsonb, '"Bag"'::jsonb, 1, 10, 'Buku-buku dimasukkan ke dalam tas (bag).'
),
(
  'k2-bing-04-08', 'k2-bing-04', 'choose_correct', 'Translate to English: "Meja"', '["Chair","Table / Desk","Book","Window"]'::jsonb, '"Table / Desk"'::jsonb, 1, 10, 'Meja adalah table atau desk.'
),
(
  'k2-bing-04-09', 'k2-bing-04', 'choose_correct', 'What is this? 🖊️', '["A pencil","A pen","An eraser","A ruler"]'::jsonb, '"A pen"'::jsonb, 1, 10, 'Gambar tersebut adalah pulpen (pen).'
),
(
  'k2-bing-04-10', 'k2-bing-04', 'choose_correct', 'Where do you read and study at school?', '["In the kitchen","In the bathroom","In the classroom","In the bedroom"]'::jsonb, '"In the classroom"'::jsonb, 1, 10, 'Kita belajar di ruang kelas (classroom).'
),
(
  'k2-bing-04-11', 'k2-bing-04', 'choose_correct', 'A: "What is this?"
B: "It is a ___." (Peta)', '["Map","Book","Bag","Door"]'::jsonb, '"Map"'::jsonb, 2, 10, 'Peta dalam bahasa Inggris adalah map.'
),
(
  'k2-bing-04-12', 'k2-bing-04', 'choose_correct', 'Which one is NOT a classroom object?', '["Whiteboard","Bed","Desk","Chair"]'::jsonb, '"Bed"'::jsonb, 2, 10, 'Bed (tempat tidur) tidak ada di ruang kelas.'
),
(
  'k2-bing-04-13', 'k2-bing-04', 'choose_correct', 'I use a ___ to sharpen my pencil.', '["Ruler","Eraser","Sharpener","Pen"]'::jsonb, '"Sharpener"'::jsonb, 2, 10, 'Rautan pensil dalam bahasa Inggris adalah sharpener.'
),
(
  'k2-bing-04-14', 'k2-bing-04', 'choose_correct', 'Look at the picture in your mind: A long yellow thing to measure length. It is a...', '["Book","Bag","Ruler","Chair"]'::jsonb, '"Ruler"'::jsonb, 2, 10, 'Alat pengukur panjang adalah penggaris (ruler).'
),
(
  'k2-bing-04-15', 'k2-bing-04', 'choose_correct', 'A: "How many books do you have?"
B: "I have ___." (Tiga)', '["Two","Three","Four","Five"]'::jsonb, '"Three"'::jsonb, 2, 10, 'Tiga adalah three.'
),
(
  'k2-bing-04-16', 'k2-bing-04', 'choose_correct', 'Rearrange these letters: W - O - N - D - I - W', '["WODNIW","WINDOW","WINDWO","DOWWIN"]'::jsonb, '"WINDOW"'::jsonb, 2, 10, 'Menjadi WINDOW (jendela).'
),
(
  'k2-bing-04-17', 'k2-bing-04', 'choose_correct', '___ is my bag.', '["This","These","Those","Am"]'::jsonb, '"This"'::jsonb, 2, 10, 'This digunakan untuk menunjuk benda tunggal di dekat kita.'
),
(
  'k2-bing-04-18', 'k2-bing-04', 'choose_correct', 'Read carefully:
"I have a blue bag. In my bag, there are two pencils, one eraser, and three books."
How many pencils are in the bag?', '["One","Two","Three","Four"]'::jsonb, '"Two"'::jsonb, 3, 10, 'Teks menyebutkan "two pencils" (dua pensil).'
),
(
  'k2-bing-04-19', 'k2-bing-04', 'choose_correct', 'Choose the correct sentence!', '["This are a book.","These is a pen.","This is a chair.","That are a desk."]'::jsonb, '"This is a chair."'::jsonb, 3, 10, '"This is" digunakan untuk subjek tunggal. "Are" tidak cocok untuk tunggal.'
),
(
  'k2-bing-04-20', 'k2-bing-04', 'choose_correct', 'What do you use to color a picture?', '["An eraser","A crayon","A ruler","A desk"]'::jsonb, '"A crayon"'::jsonb, 3, 10, 'Untuk mewarnai gambar kita menggunakan krayon atau pensil warna.'
),
(
  'k2-bing-05-01', 'k2-bing-05', 'choose_correct', '"Stand up" means...', '["Duduk","Berdiri","Lari","Diam"]'::jsonb, '"Berdiri"'::jsonb, 1, 10, 'Stand up adalah perintah untuk berdiri.'
),
(
  'k2-bing-05-02', 'k2-bing-05', 'choose_correct', '"Sit down" means...', '["Berdiri","Duduk","Tidur","Makan"]'::jsonb, '"Duduk"'::jsonb, 1, 10, 'Sit down adalah perintah untuk duduk.'
),
(
  'k2-bing-05-03', 'k2-bing-05', 'choose_correct', '"Open the door" means...', '["Tutup pintu","Buka pintu","Buka jendela","Tutup buku"]'::jsonb, '"Buka pintu"'::jsonb, 1, 10, 'Open = buka, the door = pintu.'
),
(
  'k2-bing-05-04', 'k2-bing-05', 'choose_correct', '"Close the window" means...', '["Buka pintu","Tutup pintu","Buka jendela","Tutup jendela"]'::jsonb, '"Tutup jendela"'::jsonb, 1, 10, 'Close = tutup, the window = jendela.'
),
(
  'k2-bing-05-05', 'k2-bing-05', 'choose_correct', '"Listen" means...', '["Bicara","Dengarkan","Tulis","Baca"]'::jsonb, '"Dengarkan"'::jsonb, 1, 10, 'Listen berarti mendengarkan.'
),
(
  'k2-bing-05-06', 'k2-bing-05', 'choose_correct', '"Look at the board" means...', '["Tulis di papan","Lihat ke papan tulis","Hapus papan","Bawa papan"]'::jsonb, '"Lihat ke papan tulis"'::jsonb, 1, 10, 'Look at = lihat ke, the board = papan tulis.'
),
(
  'k2-bing-05-07', 'k2-bing-05', 'choose_correct', 'The teacher says: "___ your book!" (Buka bukumu)', '["Close","Open","Read","Write"]'::jsonb, '"Open"'::jsonb, 1, 10, 'Buka = Open.'
),
(
  'k2-bing-05-08', 'k2-bing-05', 'choose_correct', '"Be quiet, please." This means...', '["Ayo bernyanyi","Harap tenang/diam","Silakan berdiri","Cepat lari"]'::jsonb, '"Harap tenang/diam"'::jsonb, 1, 10, 'Be quiet = tenang/diam.'
),
(
  'k2-bing-05-09', 'k2-bing-05', 'choose_correct', '"Come here" means...', '["Pergi sana","Datang ke sini","Duduk di situ","Berdiri di sini"]'::jsonb, '"Datang ke sini"'::jsonb, 1, 10, 'Come here = datang ke sini.'
),
(
  'k2-bing-05-10', 'k2-bing-05', 'choose_correct', 'To make an instruction polite, we use the word...', '["Sorry","No","Please","Bad"]'::jsonb, '"Please"'::jsonb, 1, 10, 'Menambahkan kata "Please" (tolong/silakan) membuat kalimat lebih sopan.'
),
(
  'k2-bing-05-11', 'k2-bing-05', 'choose_correct', 'What is the opposite of "Stand up"?', '["Run away","Sit down","Jump up","Walk around"]'::jsonb, '"Sit down"'::jsonb, 2, 10, 'Lawan dari berdiri (stand up) adalah duduk (sit down).'
),
(
  'k2-bing-05-12', 'k2-bing-05', 'choose_correct', 'Translate: "Tolong bersihkan papan tulis."', '["Clean the board, please.","Look at the board, please.","Write on the board, please.","Close the board, please."]'::jsonb, '"Clean the board, please."'::jsonb, 2, 10, 'Membersihkan = clean.'
),
(
  'k2-bing-05-13', 'k2-bing-05', 'choose_correct', 'The teacher says, "___ your hands!" (Angkat tanganmu)', '["Put down","Raise","Shake","Wash"]'::jsonb, '"Raise"'::jsonb, 2, 10, 'Mengangkat tangan dalam bahasa Inggris adalah "Raise your hands".'
),
(
  'k2-bing-05-14', 'k2-bing-05', 'choose_correct', 'If it is dark in the classroom, the teacher will say...', '["Turn off the light, please.","Turn on the light, please.","Close the book, please.","Open the bag, please."]'::jsonb, '"Turn on the light, please."'::jsonb, 2, 10, 'Nyalakan lampu = Turn on the light.'
),
(
  'k2-bing-05-15', 'k2-bing-05', 'choose_correct', 'Rearrange these words: down - Sit - please - ,', '["Please, down sit.","Sit please, down.","Sit down, please.","Down sit, please."]'::jsonb, '"Sit down, please."'::jsonb, 2, 10, 'Urutan kalimat perintah yang baik adalah "Sit down, please."'
),
(
  'k2-bing-05-16', 'k2-bing-05', 'choose_correct', '"Don''t talk!" means...', '["Jangan lari","Jangan tidur","Jangan bicara","Jangan makan"]'::jsonb, '"Jangan bicara"'::jsonb, 2, 10, 'Don''t = jangan, talk = bicara.'
),
(
  'k2-bing-05-17', 'k2-bing-05', 'choose_correct', 'The opposite of "Open your book" is...', '["Read your book","Write in your book","Close your book","Give your book"]'::jsonb, '"Close your book"'::jsonb, 2, 10, 'Lawan buka (open) adalah tutup (close).'
),
(
  'k2-bing-05-18', 'k2-bing-05', 'choose_correct', 'Read the situation:
The classroom is very noisy. The students are shouting. What should the teacher say?', '["Stand up, please.","Open your books, please.","Be quiet, please.","Come here, please."]'::jsonb, '"Be quiet, please."'::jsonb, 3, 10, 'Jika kelas ribut, guru akan meminta siswa untuk tenang (Be quiet).'
),
(
  'k2-bing-05-19', 'k2-bing-05', 'choose_correct', 'Which of the following is a negative command (larangan)?', '["Stand up.","Don't run in the classroom.","Open the window.","Listen to me."]'::jsonb, '"Don't run in the classroom."'::jsonb, 3, 10, 'Larangan diawali dengan kata "Don''t" (jangan).'
),
(
  'k2-bing-05-20', 'k2-bing-05', 'choose_correct', 'Match the action:
You want to ask a question in class. The teacher tells you to...', '["Close your eyes.","Raise your hand.","Go to sleep.","Clean the board."]'::jsonb, '"Raise your hand."'::jsonb, 3, 10, 'Untuk bertanya, biasanya siswa diminta angkat tangan (raise hand).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
