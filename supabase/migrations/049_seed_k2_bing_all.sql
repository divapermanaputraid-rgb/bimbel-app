
-- Migration: 049_seed_k2_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bing-01 sampai 10 (Total 200 soal)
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
),
(
  'k2-bing-06-01', 'k2-bing-06', 'choose_correct', '"Head" in Indonesian is...', '["Pundak","Kepala","Lutut","Kaki"]'::jsonb, '"Kepala"'::jsonb, 1, 10, 'Head = kepala.'
),
(
  'k2-bing-06-02', 'k2-bing-06', 'choose_correct', '"Shoulders" in Indonesian is...', '["Kepala","Pundak / Bahu","Lutut","Telinga"]'::jsonb, '"Pundak / Bahu"'::jsonb, 1, 10, 'Shoulders = pundak atau bahu.'
),
(
  'k2-bing-06-03', 'k2-bing-06', 'choose_correct', '"Knees" in Indonesian is...', '["Mata","Hidung","Lutut","Kaki"]'::jsonb, '"Lutut"'::jsonb, 1, 10, 'Knees = lutut.'
),
(
  'k2-bing-06-04', 'k2-bing-06', 'choose_correct', '"Toes" in Indonesian is...', '["Jari tangan","Jari kaki","Lengan","Perut"]'::jsonb, '"Jari kaki"'::jsonb, 1, 10, 'Toes = jari-jari kaki.'
),
(
  'k2-bing-06-05', 'k2-bing-06', 'choose_correct', '"Eyes" are used to...', '["Hear (mendengar)","See (melihat)","Smell (mencium bau)","Eat (makan)"]'::jsonb, '"See (melihat)"'::jsonb, 1, 10, 'Mata (eyes) digunakan untuk melihat (see).'
),
(
  'k2-bing-06-06', 'k2-bing-06', 'choose_correct', '"Ears" are used to...', '["See","Hear","Walk","Talk"]'::jsonb, '"Hear"'::jsonb, 1, 10, 'Telinga (ears) digunakan untuk mendengar (hear).'
),
(
  'k2-bing-06-07', 'k2-bing-06', 'choose_correct', 'I smell a flower with my...', '["Mouth","Nose","Eyes","Hair"]'::jsonb, '"Nose"'::jsonb, 1, 10, 'Kita mencium bau menggunakan hidung (nose).'
),
(
  'k2-bing-06-08', 'k2-bing-06', 'choose_correct', 'I eat food with my...', '["Mouth","Ear","Eye","Knee"]'::jsonb, '"Mouth"'::jsonb, 1, 10, 'Kita makan menggunakan mulut (mouth).'
),
(
  'k2-bing-06-09', 'k2-bing-06', 'choose_correct', '"Hair" in Indonesian is...', '["Telinga","Rambut","Tangan","Gigi"]'::jsonb, '"Rambut"'::jsonb, 1, 10, 'Hair = rambut.'
),
(
  'k2-bing-06-10', 'k2-bing-06', 'choose_correct', 'How many hands do you have?', '["One","Two","Three","Four"]'::jsonb, '"Two"'::jsonb, 1, 10, 'Kita memiliki 2 tangan (two hands).'
),
(
  'k2-bing-06-11', 'k2-bing-06', 'choose_correct', 'Translate to English: "Saya punya dua mata."', '["I have two ears.","I have two eyes.","I have one nose.","I have two hands."]'::jsonb, '"I have two eyes."'::jsonb, 2, 10, 'Mata dalam bahasa Inggris adalah eyes.'
),
(
  'k2-bing-06-12', 'k2-bing-06', 'choose_correct', 'Rearrange these letters: N - I - G - E - R - F', '["FINGER","FRINGE","FIGNER","FERING"]'::jsonb, '"FINGER"'::jsonb, 2, 10, 'Membentuk kata FINGER (jari tangan).'
),
(
  'k2-bing-06-13', 'k2-bing-06', 'choose_correct', 'The part of the body between the head and the shoulders is the...', '["Leg","Arm","Neck","Stomach"]'::jsonb, '"Neck"'::jsonb, 2, 10, 'Bagian antara kepala dan bahu adalah leher (neck).'
),
(
  'k2-bing-06-14', 'k2-bing-06', 'choose_correct', 'Which word means "Gigi"?', '["Tooth / Teeth","Tongue","Lips","Cheek"]'::jsonb, '"Tooth / Teeth"'::jsonb, 2, 10, 'Gigi adalah tooth (satu) atau teeth (banyak).'
),
(
  'k2-bing-06-15', 'k2-bing-06', 'choose_correct', 'I walk with my...', '["Hands","Arms","Legs","Ears"]'::jsonb, '"Legs"'::jsonb, 2, 10, 'Kita berjalan menggunakan kaki (legs).'
),
(
  'k2-bing-06-16', 'k2-bing-06', 'choose_correct', 'What do you use to hold a pencil?', '["Foot","Nose","Hand","Ear"]'::jsonb, '"Hand"'::jsonb, 2, 10, 'Kita memegang pensil dengan tangan (hand).'
),
(
  'k2-bing-06-17', 'k2-bing-06', 'choose_correct', 'Point to your... (hidung)!', '["Nose","Eye","Hair","Mouth"]'::jsonb, '"Nose"'::jsonb, 2, 10, 'Hidung adalah nose.'
),
(
  'k2-bing-06-18', 'k2-bing-06', 'choose_correct', 'Choose the correct plural form! One foot, two ...', '["Foots","Feet","Feets","Footes"]'::jsonb, '"Feet"'::jsonb, 3, 10, 'Bentuk jamak (lebih dari satu) dari foot adalah feet.'
),
(
  'k2-bing-06-19', 'k2-bing-06', 'choose_correct', 'Read and match: "It is in your mouth. You use it to taste ice cream." What is it?', '["Teeth","Tongue","Lips","Nose"]'::jsonb, '"Tongue"'::jsonb, 3, 10, 'Bagian di dalam mulut untuk mengecap rasa adalah lidah (tongue).'
),
(
  'k2-bing-06-20', 'k2-bing-06', 'choose_correct', 'A monster has 3 heads and 6 eyes. How many eyes are on each head?', '["One","Two","Three","Six"]'::jsonb, '"Two"'::jsonb, 3, 10, '6 mata dibagi 3 kepala sama dengan 2 mata per kepala (Two).'
),
(
  'k2-bing-07-01', 'k2-bing-07', 'choose_correct', '"Wake up" means...', '["Tidur","Bangun tidur","Mandi","Makan siang"]'::jsonb, '"Bangun tidur"'::jsonb, 1, 10, 'Wake up = bangun dari tidur.'
),
(
  'k2-bing-07-02', 'k2-bing-07', 'choose_correct', '"Take a bath" means...', '["Gosok gigi","Mandi","Cuci tangan","Sarapan"]'::jsonb, '"Mandi"'::jsonb, 1, 10, 'Take a bath = mandi.'
),
(
  'k2-bing-07-03', 'k2-bing-07', 'choose_correct', '"Brush my teeth" means...', '["Menyisir rambut","Menggosok gigi","Mencuci muka","Mandi"]'::jsonb, '"Menggosok gigi"'::jsonb, 1, 10, 'Brush my teeth = menggosok gigiku.'
),
(
  'k2-bing-07-04', 'k2-bing-07', 'choose_correct', '"Have breakfast" means...', '["Makan siang","Makan malam","Sarapan pagi","Jajan"]'::jsonb, '"Sarapan pagi"'::jsonb, 1, 10, 'Breakfast = sarapan / makan pagi.'
),
(
  'k2-bing-07-05', 'k2-bing-07', 'choose_correct', '"Go to school" means...', '["Pergi bermain","Pergi ke sekolah","Pulang ke rumah","Pergi tidur"]'::jsonb, '"Pergi ke sekolah"'::jsonb, 1, 10, 'Go = pergi, school = sekolah.'
),
(
  'k2-bing-07-06', 'k2-bing-07', 'choose_correct', '"Go home" means...', '["Pergi ke sekolah","Pulang ke rumah","Pergi ke pasar","Tidur"]'::jsonb, '"Pulang ke rumah"'::jsonb, 1, 10, 'Go home = pulang ke rumah.'
),
(
  'k2-bing-07-07', 'k2-bing-07', 'choose_correct', 'I sleep in the...', '["Morning","Afternoon","Night","Day"]'::jsonb, '"Night"'::jsonb, 1, 10, 'Kita biasanya tidur pada malam hari (night).'
),
(
  'k2-bing-07-08', 'k2-bing-07', 'choose_correct', 'I have lunch in the...', '["Morning","Afternoon","Night","Evening"]'::jsonb, '"Afternoon"'::jsonb, 1, 10, 'Makan siang (lunch) dilakukan pada siang hari (afternoon).'
),
(
  'k2-bing-07-09', 'k2-bing-07', 'choose_correct', 'Translate: "Bermain dengan teman"', '["Study hard","Play with friends","Watch TV","Read a book"]'::jsonb, '"Play with friends"'::jsonb, 1, 10, 'Play = bermain, friends = teman-teman.'
),
(
  'k2-bing-07-10', 'k2-bing-07', 'choose_correct', 'Before going to bed, I...', '["Wake up","Go to school","Brush my teeth","Have breakfast"]'::jsonb, '"Brush my teeth"'::jsonb, 1, 10, 'Sebelum tidur kita harus menggosok gigi (brush teeth).'
),
(
  'k2-bing-07-11', 'k2-bing-07', 'choose_correct', 'Rearrange the sentence: in - the - I - morning - up - wake.', '["I wake in the morning up.","In the morning wake up I.","I wake up in the morning.","Wake up I in the morning."]'::jsonb, '"I wake up in the morning."'::jsonb, 2, 10, 'Urutan yang benar: Subjek + Kata Kerja + Keterangan Waktu.'
),
(
  'k2-bing-07-12', 'k2-bing-07', 'choose_correct', 'What do you do after school?', '["I go to sleep immediately.","I go home and have lunch.","I have breakfast.","I wake up."]'::jsonb, '"I go home and have lunch."'::jsonb, 2, 10, 'Setelah pulang sekolah biasanya kita pulang (go home) lalu makan siang (have lunch).'
),
(
  'k2-bing-07-13', 'k2-bing-07', 'choose_correct', 'Translate: "Saya mengerjakan PR di malam hari."', '["I do my homework in the evening.","I watch TV in the evening.","I go to school in the morning.","I play football in the afternoon."]'::jsonb, '"I do my homework in the evening."'::jsonb, 2, 10, 'Mengerjakan PR = do my homework. Malam hari = in the evening/night.'
),
(
  'k2-bing-07-14', 'k2-bing-07', 'choose_correct', 'What is "Dinner"?', '["Makan pagi","Makan siang","Makan malam","Makan ringan"]'::jsonb, '"Makan malam"'::jsonb, 2, 10, 'Dinner adalah makan malam.'
),
(
  'k2-bing-07-15', 'k2-bing-07', 'choose_correct', 'A: "What time do you wake up?"
B: "I wake up ___ 6 o''clock."', '["on","in","at","to"]'::jsonb, '"at"'::jsonb, 2, 10, 'Preposisi untuk waktu yang tepat (jam) adalah "at".'
),
(
  'k2-bing-07-16', 'k2-bing-07', 'choose_correct', 'I use water and soap to...', '["Read a book","Take a bath","Watch TV","Eat lunch"]'::jsonb, '"Take a bath"'::jsonb, 2, 10, 'Air dan sabun digunakan untuk mandi (take a bath).'
),
(
  'k2-bing-07-17', 'k2-bing-07', 'choose_correct', 'Which one is NOT a morning activity?', '["Wake up","Have breakfast","Go to sleep","Go to school"]'::jsonb, '"Go to sleep"'::jsonb, 2, 10, 'Pergi tidur (go to sleep) adalah aktivitas malam hari, bukan pagi hari.'
),
(
  'k2-bing-07-18', 'k2-bing-07', 'choose_correct', 'Read the short text:
"I wake up at 5. Then, I take a bath and pray. After that, I have breakfast. Finally, I go to school."
What does the writer do right BEFORE having breakfast?', '["Wake up","Take a bath and pray","Go to school","Sleep"]'::jsonb, '"Take a bath and pray"'::jsonb, 3, 10, 'Dalam teks disebutkan "I take a bath and pray. After that, I have breakfast." Jadi sebelumnya ia mandi dan berdoa.'
),
(
  'k2-bing-07-19', 'k2-bing-07', 'choose_correct', 'Choose the correct sequence of daily routines!', '["Wake up -> Have lunch -> Go to school -> Sleep","Wake up -> Take a bath -> Have breakfast -> Go to school","Sleep -> Go to school -> Wake up -> Take a bath","Have breakfast -> Sleep -> Wake up -> Go to school"]'::jsonb, '"Wake up -> Take a bath -> Have breakfast -> Go to school"'::jsonb, 3, 10, 'Urutan logis pagi hari: bangun -> mandi -> sarapan -> ke sekolah.'
),
(
  'k2-bing-07-20', 'k2-bing-07', 'choose_correct', 'Translate the following phrase: "Menyapu lantai"', '["Wash the dishes","Sweep the floor","Water the plants","Make the bed"]'::jsonb, '"Sweep the floor"'::jsonb, 3, 10, 'Sweep = menyapu, floor = lantai.'
),
(
  'k2-bing-08-01', 'k2-bing-08', 'choose_correct', '🍎 "Apple" in Indonesian is...', '["Pisang","Apel","Jeruk","Anggur"]'::jsonb, '"Apel"'::jsonb, 1, 10, 'Apple = apel.'
),
(
  'k2-bing-08-02', 'k2-bing-08', 'choose_correct', '🍌 "Banana" in Indonesian is...', '["Pisang","Mangga","Semangka","Pepaya"]'::jsonb, '"Pisang"'::jsonb, 1, 10, 'Banana = pisang.'
),
(
  'k2-bing-08-03', 'k2-bing-08', 'choose_correct', '🍊 "Orange" in Indonesian is...', '["Jambu","Mangga","Jeruk","Salak"]'::jsonb, '"Jeruk"'::jsonb, 1, 10, 'Orange = jeruk.'
),
(
  'k2-bing-08-04', 'k2-bing-08', 'choose_correct', '🍉 "Watermelon" in Indonesian is...', '["Melon","Semangka","Anggur","Nanas"]'::jsonb, '"Semangka"'::jsonb, 1, 10, 'Watermelon = semangka.'
),
(
  'k2-bing-08-05', 'k2-bing-08', 'choose_correct', '🍓 "Strawberry" is ___ in color.', '["Blue","Green","Red","Yellow"]'::jsonb, '"Red"'::jsonb, 1, 10, 'Stroberi berwarna merah (red).'
),
(
  'k2-bing-08-06', 'k2-bing-08', 'choose_correct', 'A: "Do you like apples?"
B: "Yes, I ___."', '["do","does","don't","am"]'::jsonb, '"do"'::jsonb, 1, 10, 'Jawaban positif untuk "Do you..." adalah "Yes, I do."'
),
(
  'k2-bing-08-07', 'k2-bing-08', 'choose_correct', 'A: "Do you like durian?"
B: "No, I ___."', '["do","does","don't","am not"]'::jsonb, '"don't"'::jsonb, 1, 10, 'Jawaban negatif untuk "Do you..." adalah "No, I don''t."'
),
(
  'k2-bing-08-08', 'k2-bing-08', 'choose_correct', '"Milk" in Indonesian is...', '["Air putih","Teh","Susu","Kopi"]'::jsonb, '"Susu"'::jsonb, 1, 10, 'Milk = susu.'
),
(
  'k2-bing-08-09', 'k2-bing-08', 'choose_correct', '"Bread" in Indonesian is...', '["Nasi","Roti","Kue","Mie"]'::jsonb, '"Roti"'::jsonb, 1, 10, 'Bread = roti.'
),
(
  'k2-bing-08-10', 'k2-bing-08', 'choose_correct', '"Rice" in Indonesian is...', '["Nasi","Roti","Sayur","Daging"]'::jsonb, '"Nasi"'::jsonb, 1, 10, 'Rice = nasi atau beras.'
),
(
  'k2-bing-08-11', 'k2-bing-08', 'choose_correct', 'Monkeys love to eat...', '["Apples","Bananas","Oranges","Grapes"]'::jsonb, '"Bananas"'::jsonb, 2, 10, 'Monyet dikenal sangat suka pisang (bananas).'
),
(
  'k2-bing-08-12', 'k2-bing-08', 'choose_correct', 'Which fruit is green on the outside and red on the inside?', '["Apple","Banana","Watermelon","Pineapple"]'::jsonb, '"Watermelon"'::jsonb, 2, 10, 'Semangka (watermelon) berkulit hijau dan daging buahnya merah.'
),
(
  'k2-bing-08-13', 'k2-bing-08', 'choose_correct', 'Translate: "Saya suka makan mangga."', '["I like to eat mangoes.","I don't like mangoes.","You like mangoes.","She likes mangoes."]'::jsonb, '"I like to eat mangoes."'::jsonb, 2, 10, 'I like = saya suka, to eat = makan, mangoes = mangga.'
),
(
  'k2-bing-08-14', 'k2-bing-08', 'choose_correct', 'Rearrange these letters: G - A - P - R - E - S', '["GASPERS","GRAPES","PGRAES","SGRAPE"]'::jsonb, '"GRAPES"'::jsonb, 2, 10, 'Huruf-huruf tersebut membentuk kata GRAPES (anggur).'
),
(
  'k2-bing-08-15', 'k2-bing-08', 'choose_correct', 'What do you drink in the morning? I drink a glass of...', '["Rice","Bread","Milk","Chicken"]'::jsonb, '"Milk"'::jsonb, 2, 10, 'Yang bisa diminum di antara pilihan tersebut adalah susu (milk).'
),
(
  'k2-bing-08-16', 'k2-bing-08', 'choose_correct', 'Which one is NOT a fruit?', '["Apple","Banana","Carrot","Orange"]'::jsonb, '"Carrot"'::jsonb, 2, 10, 'Wortel (carrot) adalah sayuran, bukan buah-buahan.'
),
(
  'k2-bing-08-17', 'k2-bing-08', 'choose_correct', '"I am thirsty. I want to drink some ___."', '["Bread","Water","Cake","Rice"]'::jsonb, '"Water"'::jsonb, 2, 10, 'Saat haus (thirsty), kita butuh minum air (water).'
),
(
  'k2-bing-08-18', 'k2-bing-08', 'choose_correct', 'Read the dialogue:
Mom: "Do you like spinach?"
Ani: "No, I don''t. I like carrots."
What vegetable does Ani like?', '["Spinach","Carrots","Both","Neither"]'::jsonb, '"Carrots"'::jsonb, 3, 10, 'Ani berkata "I like carrots" (Saya suka wortel).'
),
(
  'k2-bing-08-19', 'k2-bing-08', 'choose_correct', 'Find the odd one out! (Cari yang tidak termasuk kelompoknya)', '["Apple","Mango","Fried Rice","Papaya"]'::jsonb, '"Fried Rice"'::jsonb, 3, 10, 'Nasi goreng (fried rice) adalah masakan, sedangkan yang lain adalah nama buah.'
),
(
  'k2-bing-08-20', 'k2-bing-08', 'choose_correct', 'Translate into English: "Apakah kamu suka telur?"', '["Do you like milk?","Do you like eggs?","Does you like eggs?","Are you like eggs?"]'::jsonb, '"Do you like eggs?"'::jsonb, 3, 10, 'Kalimat tanya yang benar adalah "Do you like eggs?".'
),
(
  'k2-bing-09-01', 'k2-bing-09', 'choose_correct', '🐶 "Dog" in Indonesian is...', '["Kucing","Anjing","Burung","Ikan"]'::jsonb, '"Anjing"'::jsonb, 1, 10, 'Dog = anjing.'
),
(
  'k2-bing-09-02', 'k2-bing-09', 'choose_correct', '🐱 "Cat" in Indonesian is...', '["Kucing","Anjing","Tikus","Kelinci"]'::jsonb, '"Kucing"'::jsonb, 1, 10, 'Cat = kucing.'
),
(
  'k2-bing-09-03', 'k2-bing-09', 'choose_correct', '🐟 "Fish" lives in the...', '["Sky","Tree","Water","House"]'::jsonb, '"Water"'::jsonb, 1, 10, 'Ikan hidup di air (water).'
),
(
  'k2-bing-09-04', 'k2-bing-09', 'choose_correct', '🐦 "Bird" can...', '["Swim","Fly","Read","Write"]'::jsonb, '"Fly"'::jsonb, 1, 10, 'Burung bisa terbang (fly).'
),
(
  'k2-bing-09-05', 'k2-bing-09', 'choose_correct', '🐰 "Rabbit" likes to eat...', '["Meat","Carrots","Fish","Cheese"]'::jsonb, '"Carrots"'::jsonb, 1, 10, 'Kelinci suka makan wortel (carrots).'
),
(
  'k2-bing-09-06', 'k2-bing-09', 'choose_correct', '🐘 "Elephant" is a very ___ animal.', '["Small","Big","Fast","Tiny"]'::jsonb, '"Big"'::jsonb, 1, 10, 'Gajah adalah hewan yang sangat besar (big).'
),
(
  'k2-bing-09-07', 'k2-bing-09', 'choose_correct', '🐮 "Cow" produces...', '["Eggs","Milk","Honey","Wool"]'::jsonb, '"Milk"'::jsonb, 1, 10, 'Sapi (cow) menghasilkan susu (milk).'
),
(
  'k2-bing-09-08', 'k2-bing-09', 'choose_correct', '🐔 "Chicken" produces...', '["Milk","Honey","Eggs","Silk"]'::jsonb, '"Eggs"'::jsonb, 1, 10, 'Ayam (chicken) menghasilkan telur (eggs).'
),
(
  'k2-bing-09-09', 'k2-bing-09', 'choose_correct', 'This animal has a long neck. It is a...', '["Tiger","Giraffe","Monkey","Snake"]'::jsonb, '"Giraffe"'::jsonb, 1, 10, 'Jerapah (giraffe) memiliki leher yang sangat panjang.'
),
(
  'k2-bing-09-10', 'k2-bing-09', 'choose_correct', 'This animal goes "Meow, meow". It is a...', '["Dog","Cow","Cat","Bird"]'::jsonb, '"Cat"'::jsonb, 1, 10, 'Hewan yang mengeong adalah kucing (cat).'
),
(
  'k2-bing-09-11', 'k2-bing-09', 'choose_correct', 'What animal goes "Moo, moo"?', '["Sheep","Horse","Cow","Duck"]'::jsonb, '"Cow"'::jsonb, 2, 10, 'Suara melenguh "Moo" adalah suara sapi.'
),
(
  'k2-bing-09-12', 'k2-bing-09', 'choose_correct', 'A frog can...', '["Fly","Jump","Read","Speak"]'::jsonb, '"Jump"'::jsonb, 2, 10, 'Katak (frog) bergerak dengan melompat (jump).'
),
(
  'k2-bing-09-13', 'k2-bing-09', 'choose_correct', 'Which animal is the "King of the Jungle"?', '["Elephant","Monkey","Lion","Tiger"]'::jsonb, '"Lion"'::jsonb, 2, 10, 'Singa (Lion) sering dijuluki raja hutan.'
),
(
  'k2-bing-09-14', 'k2-bing-09', 'choose_correct', 'Translate to English: "Saya melihat seekor monyet."', '["I see a monkey.","I have a monkey.","I like a monkey.","This is a monkey."]'::jsonb, '"I see a monkey."'::jsonb, 2, 10, 'I see = saya melihat, a monkey = seekor monyet.'
),
(
  'k2-bing-09-15', 'k2-bing-09', 'choose_correct', 'Which one is a pet (hewan peliharaan)?', '["Lion","Tiger","Cat","Crocodile"]'::jsonb, '"Cat"'::jsonb, 2, 10, 'Kucing biasa dijadikan hewan peliharaan, sedangkan yang lain adalah hewan buas.'
),
(
  'k2-bing-09-16', 'k2-bing-09', 'choose_correct', 'Rearrange these letters: M - U - O - S - E', '["MUSOE","MOUSE","SOMUE","EMOUS"]'::jsonb, '"MOUSE"'::jsonb, 2, 10, 'Membentuk kata MOUSE (tikus).'
),
(
  'k2-bing-09-17', 'k2-bing-09', 'choose_correct', 'A snake does NOT have...', '["Eyes","Mouth","Legs","Tail"]'::jsonb, '"Legs"'::jsonb, 2, 10, 'Ular (snake) tidak memiliki kaki (legs).'
),
(
  'k2-bing-09-18', 'k2-bing-09', 'choose_correct', 'Read the riddle:
"I am small. I love cheese. Cats like to chase me. Who am I?"', '["Dog","Bird","Mouse","Rabbit"]'::jsonb, '"Mouse"'::jsonb, 3, 10, 'Hewan kecil, suka keju, dan diburu kucing adalah tikus (mouse).'
),
(
  'k2-bing-09-19', 'k2-bing-09', 'choose_correct', 'Which sentence is grammatically correct?', '["A elephants is big.","An elephant are big.","An elephant is big.","A elephant is big."]'::jsonb, '"An elephant is big."'::jsonb, 3, 10, 'Gunakan "An" sebelum kata benda berawalan huruf hidup (elephant). Karena tunggal, pakai "is".'
),
(
  'k2-bing-09-20', 'k2-bing-09', 'choose_correct', 'What is the plural of "Mouse"? (Bentuk jamak dari tikus)', '["Mouses","Mice","Mices","Mousees"]'::jsonb, '"Mice"'::jsonb, 3, 10, 'Bentuk jamak (lebih dari satu) dari mouse adalah mice (tidak beraturan).'
),
(
  'k2-bing-10-01', 'k2-bing-10', 'choose_correct', '"House" in Indonesian is...', '["Sekolah","Rumah","Rumah sakit","Pasar"]'::jsonb, '"Rumah"'::jsonb, 1, 10, 'House = rumah.'
),
(
  'k2-bing-10-02', 'k2-bing-10', 'choose_correct', '"Bedroom" is a place to...', '["Cook","Sleep","Take a bath","Watch TV"]'::jsonb, '"Sleep"'::jsonb, 1, 10, 'Kamar tidur (bedroom) adalah tempat untuk tidur (sleep).'
),
(
  'k2-bing-10-03', 'k2-bing-10', 'choose_correct', '"Bathroom" is a place to...', '["Cook","Take a bath","Sleep","Eat"]'::jsonb, '"Take a bath"'::jsonb, 1, 10, 'Kamar mandi (bathroom) adalah tempat untuk mandi (take a bath).'
),
(
  'k2-bing-10-04', 'k2-bing-10', 'choose_correct', 'My mother cooks food in the...', '["Bedroom","Living room","Kitchen","Bathroom"]'::jsonb, '"Kitchen"'::jsonb, 1, 10, 'Dapur (kitchen) adalah tempat untuk memasak.'
),
(
  'k2-bing-10-05', 'k2-bing-10', 'choose_correct', 'We watch TV with our family in the...', '["Bathroom","Kitchen","Living room","Garden"]'::jsonb, '"Living room"'::jsonb, 1, 10, 'Ruang tamu/keluarga (living room) adalah tempat bersantai menonton TV.'
),
(
  'k2-bing-10-06', 'k2-bing-10', 'choose_correct', '"Bed" is usually found in the...', '["Kitchen","Bedroom","Bathroom","Garage"]'::jsonb, '"Bedroom"'::jsonb, 1, 10, 'Tempat tidur (bed) berada di dalam kamar tidur (bedroom).'
),
(
  'k2-bing-10-07', 'k2-bing-10', 'choose_correct', '"Stove" (kompor) is usually found in the...', '["Bedroom","Bathroom","Living room","Kitchen"]'::jsonb, '"Kitchen"'::jsonb, 1, 10, 'Kompor digunakan di dapur.'
),
(
  'k2-bing-10-08', 'k2-bing-10', 'choose_correct', '"Soap" (sabun) is usually found in the...', '["Bathroom","Kitchen","Bedroom","Garden"]'::jsonb, '"Bathroom"'::jsonb, 1, 10, 'Sabun digunakan di kamar mandi.'
),
(
  'k2-bing-10-09', 'k2-bing-10', 'choose_correct', '"Door" in Indonesian is...', '["Jendela","Pintu","Atap","Lantai"]'::jsonb, '"Pintu"'::jsonb, 1, 10, 'Door = pintu.'
),
(
  'k2-bing-10-10', 'k2-bing-10', 'choose_correct', '"Window" in Indonesian is...', '["Pintu","Jendela","Dinding","Atap"]'::jsonb, '"Jendela"'::jsonb, 1, 10, 'Window = jendela.'
),
(
  'k2-bing-10-11', 'k2-bing-10', 'choose_correct', 'Father parks the car in the...', '["Living room","Kitchen","Garage","Bathroom"]'::jsonb, '"Garage"'::jsonb, 2, 10, 'Garasi (garage) adalah tempat parkir mobil.'
),
(
  'k2-bing-10-12', 'k2-bing-10', 'choose_correct', 'Where do you eat your dinner?', '["Dining room","Bathroom","Bedroom","Garage"]'::jsonb, '"Dining room"'::jsonb, 2, 10, 'Makan malam biasanya dilakukan di ruang makan (dining room).'
),
(
  'k2-bing-10-13', 'k2-bing-10', 'choose_correct', 'Translate: "Buku itu ada di atas meja."', '["The book is under the table.","The book is on the table.","The book is in the table.","The book is behind the table."]'::jsonb, '"The book is on the table."'::jsonb, 2, 10, '"Di atas" diterjemahkan menjadi "on".'
),
(
  'k2-bing-10-14', 'k2-bing-10', 'choose_correct', 'Translate: "Bola ada di bawah kursi."', '["The ball is on the chair.","The ball is in the chair.","The ball is under the chair.","The ball is beside the chair."]'::jsonb, '"The ball is under the chair."'::jsonb, 2, 10, '"Di bawah" diterjemahkan menjadi "under".'
),
(
  'k2-bing-10-15', 'k2-bing-10', 'choose_correct', 'Rearrange these letters: G - E - R - A - G - A', '["GAGARE","GARAGE","RAGAGE","EGARGA"]'::jsonb, '"GARAGE"'::jsonb, 2, 10, 'Membentuk kata GARAGE (garasi).'
),
(
  'k2-bing-10-16', 'k2-bing-10', 'choose_correct', 'We plant flowers and trees in the...', '["Kitchen","Bathroom","Garden","Bedroom"]'::jsonb, '"Garden"'::jsonb, 2, 10, 'Taman/kebun (garden) adalah tempat menanam bunga.'
),
(
  'k2-bing-10-17', 'k2-bing-10', 'choose_correct', 'Which item is NOT in the living room?', '["Sofa","Television","Pillow","Frying pan"]'::jsonb, '"Frying pan"'::jsonb, 2, 10, 'Wajan penggorengan (frying pan) adanya di dapur, bukan di ruang tamu.'
),
(
  'k2-bing-10-18', 'k2-bing-10', 'choose_correct', 'Read the short text:
"My house has two bedrooms, one bathroom, a kitchen, and a living room."
How many rooms are there in total?', '["Three","Four","Five","Six"]'::jsonb, '"Five"'::jsonb, 3, 10, '2 kamar tidur + 1 kamar mandi + 1 dapur + 1 ruang tamu = 5 ruangan (Five).'
),
(
  'k2-bing-10-19', 'k2-bing-10', 'choose_correct', 'What is the opposite of "Inside" (di dalam)?', '["Beside","Behind","Outside","Under"]'::jsonb, '"Outside"'::jsonb, 3, 10, 'Lawan kata di dalam adalah di luar (outside).'
),
(
  'k2-bing-10-20', 'k2-bing-10', 'choose_correct', 'Complete the sentence:
"The cat is sleeping ___ the box."', '["in","on","at","with"]'::jsonb, '"in"'::jsonb, 3, 10, 'Jika kucing berada di dalam sebuah wadah (kotak), preposisi yang tepat adalah "in" (di dalam).'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
