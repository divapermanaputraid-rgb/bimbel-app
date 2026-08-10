
-- Migration: 058_seed_k3_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k3-bing-01 sampai 10 (Total 200 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
  'k3-bing-01-01', 'k3-bing-01', 'choose_correct', 'Translate to English: "Saya suka Mi Aceh."', '["I like Mi Aceh.","I don't like Mi Aceh.","You like Mi Aceh.","He likes Mi Aceh."]'::jsonb, '"I like Mi Aceh."'::jsonb, 1, 10, 'I like = saya suka.'
),
(
  'k3-bing-01-02', 'k3-bing-01', 'choose_correct', '"Food" in Indonesian is...', '["Minuman","Makanan","Mainan","Baju"]'::jsonb, '"Makanan"'::jsonb, 1, 10, 'Food = makanan.'
),
(
  'k3-bing-01-03', 'k3-bing-01', 'choose_correct', '"Drink" in Indonesian is...', '["Minuman","Makanan","Gelas","Piring"]'::jsonb, '"Minuman"'::jsonb, 1, 10, 'Drink = minuman (bisa juga berarti minum).'
),
(
  'k3-bing-01-04', 'k3-bing-01', 'choose_correct', 'What is "Water" in Indonesian?', '["Teh","Kopi","Air (putih)","Susu"]'::jsonb, '"Air (putih)"'::jsonb, 1, 10, 'Water = air putih.'
),
(
  'k3-bing-01-05', 'k3-bing-01', 'choose_correct', '"Fried rice" in Indonesian is...', '["Nasi putih","Nasi uduk","Nasi kuning","Nasi goreng"]'::jsonb, '"Nasi goreng"'::jsonb, 1, 10, 'Fried = digoreng, rice = nasi. Fried rice = nasi goreng.'
),
(
  'k3-bing-01-06', 'k3-bing-01', 'choose_correct', 'Translate: "Saya suka ayam goreng."', '["I like fried chicken.","I like fried rice.","I like fried egg.","I like fish."]'::jsonb, '"I like fried chicken."'::jsonb, 1, 10, 'Fried chicken = ayam goreng.'
),
(
  'k3-bing-01-07', 'k3-bing-01', 'choose_correct', 'What is "Milk" in Indonesian?', '["Susu","Teh","Kopi","Air"]'::jsonb, '"Susu"'::jsonb, 1, 10, 'Milk = susu.'
),
(
  'k3-bing-01-08', 'k3-bing-01', 'choose_correct', '"Tea" in Indonesian is...', '["Susu","Kopi","Teh","Jus"]'::jsonb, '"Teh"'::jsonb, 1, 10, 'Tea = teh.'
),
(
  'k3-bing-01-09', 'k3-bing-01', 'choose_correct', 'What is "Noodles" in Indonesian?', '["Nasi","Mie","Roti","Ayam"]'::jsonb, '"Mie"'::jsonb, 1, 10, 'Noodles = mie.'
),
(
  'k3-bing-01-10', 'k3-bing-01', 'choose_correct', '"Ice cream" in Indonesian is...', '["Es krim","Kue","Permen","Cokelat"]'::jsonb, '"Es krim"'::jsonb, 1, 10, 'Ice cream = es krim.'
),
(
  'k3-bing-01-11', 'k3-bing-01', 'choose_correct', 'A: "What do you like to eat?"
B: "I like ___." (kue)', '["Water","Cake","Tea","Milk"]'::jsonb, '"Cake"'::jsonb, 2, 10, 'Cake = kue.'
),
(
  'k3-bing-01-12', 'k3-bing-01', 'choose_correct', 'Translate: "Siti suka sate."', '["Siti like sate.","Siti likes sate.","Siti don't like sate.","Siti is sate."]'::jsonb, '"Siti likes sate."'::jsonb, 2, 10, 'Untuk subjek ketiga tunggal (Siti), gunakan "likes".'
),
(
  'k3-bing-01-13', 'k3-bing-01', 'choose_correct', 'Rearrange these words: like - I - tea - sweet.', '["I tea like sweet.","I like tea sweet.","I like sweet tea.","Sweet tea like I."]'::jsonb, '"I like sweet tea."'::jsonb, 2, 10, 'Susunan sifat sebelum benda: sweet tea (teh manis).'
),
(
  'k3-bing-01-14', 'k3-bing-01', 'choose_correct', 'A: "Do you like orange juice?"
B: "Yes, I ___."', '["do","does","don't","am"]'::jsonb, '"do"'::jsonb, 2, 10, 'Pertanyaan Do you dijawab dengan Yes, I do.'
),
(
  'k3-bing-01-15', 'k3-bing-01', 'choose_correct', '"Fried egg" means...', '["Telur rebus","Telur goreng (ceplok/dadar)","Nasi telur","Ayam telur"]'::jsonb, '"Telur goreng (ceplok/dadar)"'::jsonb, 2, 10, 'Fried = goreng, egg = telur.'
),
(
  'k3-bing-01-16', 'k3-bing-01', 'choose_correct', 'Read: "My favorite drink is milk." What does he like to drink?', '["Water","Tea","Milk","Coffee"]'::jsonb, '"Milk"'::jsonb, 2, 10, 'Favoritnya adalah susu (milk).'
),
(
  'k3-bing-01-17', 'k3-bing-01', 'choose_correct', 'If you are thirsty (haus), you need a...', '["Cake","Fried rice","Drink","Book"]'::jsonb, '"Drink"'::jsonb, 2, 10, 'Jika haus, kita butuh minuman (drink).'
),
(
  'k3-bing-01-18', 'k3-bing-01', 'choose_correct', 'Choose the correct sentence!', '["I likes milk.","He like milk.","She likes milk.","They likes milk."]'::jsonb, '"She likes milk."'::jsonb, 3, 10, 'Subjek He/She/It menggunakan "likes". I/You/We/They menggunakan "like".'
),
(
  'k3-bing-01-19', 'k3-bing-01', 'choose_correct', 'Find the odd one out (cari yang bukan bagian dari kelompoknya)!', '["Water","Tea","Fried rice","Coffee"]'::jsonb, '"Fried rice"'::jsonb, 3, 10, 'Fried rice adalah makanan, yang lain adalah minuman.'
),
(
  'k3-bing-01-20', 'k3-bing-01', 'choose_correct', 'Translate: "Budi dan Andi suka bakso."', '["Budi and Andi likes meatball.","Budi and Andi like meatball.","Budi and Andi liking meatball.","Budi and Andi is like meatball."]'::jsonb, '"Budi and Andi like meatball."'::jsonb, 3, 10, 'Subjek jamak (Budi and Andi = They) menggunakan "like" tanpa s.'
),
(
  'k3-bing-02-01', 'k3-bing-02', 'choose_correct', 'Translate: "Saya tidak suka nasi."', '["I like rice.","I don't like rice.","You don't like rice.","I am not like rice."]'::jsonb, '"I don't like rice."'::jsonb, 1, 10, 'I don''t like = saya tidak suka.'
),
(
  'k3-bing-02-02', 'k3-bing-02', 'choose_correct', 'A: "Do you like coffee?"
B: "No, I ___."', '["do","does","don't","am not"]'::jsonb, '"don't"'::jsonb, 1, 10, 'Jawaban negatif untuk Do you adalah No, I don''t.'
),
(
  'k3-bing-02-03', 'k3-bing-02', 'choose_correct', '"I don''t like spicy food." Spicy means...', '["Manis","Asin","Pedas","Pahit"]'::jsonb, '"Pedas"'::jsonb, 1, 10, 'Spicy = pedas.'
),
(
  'k3-bing-02-04', 'k3-bing-02', 'choose_correct', 'Translate: "Aku tidak suka sayur."', '["I don't like fruits.","I don't like vegetables.","I like vegetables.","I don't like meat."]'::jsonb, '"I don't like vegetables."'::jsonb, 1, 10, 'Sayur = vegetables.'
),
(
  'k3-bing-02-05', 'k3-bing-02', 'choose_correct', '"Fruit" in Indonesian is...', '["Sayur","Daging","Buah-buahan","Susu"]'::jsonb, '"Buah-buahan"'::jsonb, 1, 10, 'Fruit = buah.'
),
(
  'k3-bing-02-06', 'k3-bing-02', 'choose_correct', '"Meat" in Indonesian is...', '["Sayur","Daging","Buah","Ikan"]'::jsonb, '"Daging"'::jsonb, 1, 10, 'Meat = daging.'
),
(
  'k3-bing-02-07', 'k3-bing-02', 'choose_correct', 'I don''t like ___ (ikan).', '["Chicken","Beef","Fish","Egg"]'::jsonb, '"Fish"'::jsonb, 1, 10, 'Ikan = fish.'
),
(
  'k3-bing-02-08', 'k3-bing-02', 'choose_correct', 'Translate: "Budi tidak suka susu."', '["Budi don't like milk.","Budi doesn't like milk.","Budi not like milk.","Budi no like milk."]'::jsonb, '"Budi doesn't like milk."'::jsonb, 1, 10, 'Budi (He) menggunakan "doesn''t like".'
),
(
  'k3-bing-02-09', 'k3-bing-02', 'choose_correct', 'A: "Does she like apple?"
B: "No, she ___."', '["don't","doesn't","isn't","do"]'::jsonb, '"doesn't"'::jsonb, 1, 10, 'Pertanyaan Does she dijawab negatif dengan No, she doesn''t.'
),
(
  'k3-bing-02-10', 'k3-bing-02', 'choose_correct', 'Rearrange: like - I - don''t - candy.', '["I like don't candy.","I candy don't like.","I don't like candy.","Don't I like candy."]'::jsonb, '"I don't like candy."'::jsonb, 1, 10, 'Susunan benar: I don''t like candy.'
),
(
  'k3-bing-02-11', 'k3-bing-02', 'choose_correct', 'What is the opposite of "Like"?', '["Love","Hate / Dislike","Want","Need"]'::jsonb, '"Hate / Dislike"'::jsonb, 2, 10, 'Lawan kata suka (like) adalah tidak suka (dislike) atau benci (hate).'
),
(
  'k3-bing-02-12', 'k3-bing-02', 'choose_correct', 'Choose the correct sentence!', '["They doesn't like bread.","They don't like bread.","They isn't like bread.","They don't likes bread."]'::jsonb, '"They don't like bread."'::jsonb, 2, 10, 'Subjek They menggunakan don''t like.'
),
(
  'k3-bing-02-13', 'k3-bing-02', 'choose_correct', 'Siti: "Do you like ice cream?"
Rina: "Yes, I do. But I ___ like chocolate."', '["do","does","doesn't","don't"]'::jsonb, '"don't"'::jsonb, 2, 10, '"But I..." diikuti oleh "don''t" (tapi saya tidak suka cokelat).'
),
(
  'k3-bing-02-14', 'k3-bing-02', 'choose_correct', '"I don''t like bitter medicine." Bitter means...', '["Manis","Asin","Pedas","Pahit"]'::jsonb, '"Pahit"'::jsonb, 2, 10, 'Bitter = pahit.'
),
(
  'k3-bing-02-15', 'k3-bing-02', 'choose_correct', 'Rearrange: doesn''t - He - like - soup.', '["He like doesn't soup.","He soup doesn't like.","He doesn't like soup.","Doesn't he like soup."]'::jsonb, '"He doesn't like soup."'::jsonb, 2, 10, 'Susunan kalimat negatif: Subjek + doesn''t + like + objek.'
),
(
  'k3-bing-02-16', 'k3-bing-02', 'choose_correct', 'Read: "Riko likes apples, but he doesn''t like bananas."
Does Riko like bananas?', '["Yes, he does.","No, he doesn't.","Yes, he is.","No, he isn't."]'::jsonb, '"No, he doesn't."'::jsonb, 2, 10, 'Teks menyatakan "he doesn''t like bananas".'
),
(
  'k3-bing-02-17', 'k3-bing-02', 'choose_correct', 'A: "What food don''t you like?"
B: "I ___ like broccoli."', '["am not","doesn't","don't","not"]'::jsonb, '"don't"'::jsonb, 2, 10, 'I berpasangan dengan don''t.'
),
(
  'k3-bing-02-18', 'k3-bing-02', 'choose_correct', 'Translate into English: "Ibu saya tidak suka kopi."', '["My mother don't like coffee.","My mother doesn't like coffee.","My mother doesn't likes coffee.","My mother not like coffee."]'::jsonb, '"My mother doesn't like coffee."'::jsonb, 3, 10, 'My mother (She) memakai doesn''t like (kata kerja like tidak pakai -s lagi).'
),
(
  'k3-bing-02-19', 'k3-bing-02', 'choose_correct', 'Complete the dialogue:
Tom: "___ your sister like pizza?"
Jerry: "No, she doesn''t."', '["Do","Does","Is","Are"]'::jsonb, '"Does"'::jsonb, 3, 10, 'Pertanyaan untuk subjek she (your sister) menggunakan Does.'
),
(
  'k3-bing-02-20', 'k3-bing-02', 'choose_correct', 'Which sentence is grammatically INCORRECT (salah)?', '["I don't like tea.","We don't like fish.","She doesn't like milk.","He don't like rice."]'::jsonb, '"He don't like rice."'::jsonb, 3, 10, 'Seharusnya "He doesn''t like".'
),
(
  'k3-bing-03-01', 'k3-bing-03', 'choose_correct', '"Breakfast" in Indonesian is...', '["Makan pagi (sarapan)","Makan siang","Makan malam","Cemilan"]'::jsonb, '"Makan pagi (sarapan)"'::jsonb, 1, 10, 'Breakfast = sarapan.'
),
(
  'k3-bing-03-02', 'k3-bing-03', 'choose_correct', '"Lunch" in Indonesian is...', '["Makan pagi","Makan siang","Makan malam","Makan ringan"]'::jsonb, '"Makan siang"'::jsonb, 1, 10, 'Lunch = makan siang.'
),
(
  'k3-bing-03-03', 'k3-bing-03', 'choose_correct', '"Dinner" in Indonesian is...', '["Sarapan","Makan siang","Makan malam","Makan sahur"]'::jsonb, '"Makan malam"'::jsonb, 1, 10, 'Dinner = makan malam.'
),
(
  'k3-bing-03-04', 'k3-bing-03', 'choose_correct', 'I have breakfast in the...', '["Morning","Afternoon","Evening","Night"]'::jsonb, '"Morning"'::jsonb, 1, 10, 'Sarapan dilakukan di pagi hari (morning).'
),
(
  'k3-bing-03-05', 'k3-bing-03', 'choose_correct', 'I have lunch in the...', '["Morning","Afternoon","Evening","Night"]'::jsonb, '"Afternoon"'::jsonb, 1, 10, 'Makan siang dilakukan di siang hari (afternoon).'
),
(
  'k3-bing-03-06', 'k3-bing-03', 'choose_correct', 'Translate: "Saya sarapan ayam goreng."', '["I have fried chicken for lunch.","I have fried chicken for breakfast.","I have fried chicken for dinner.","I make fried chicken."]'::jsonb, '"I have fried chicken for breakfast."'::jsonb, 1, 10, 'Sarapan = for breakfast.'
),
(
  'k3-bing-03-07', 'k3-bing-03', 'choose_correct', 'A: "What do you have for dinner?"
B: "I have ___." (Nasi goreng)', '["Fried chicken","Fried egg","Fried rice","Noodles"]'::jsonb, '"Fried rice"'::jsonb, 1, 10, 'Nasi goreng = fried rice.'
),
(
  'k3-bing-03-08', 'k3-bing-03', 'choose_correct', '"Meal" in Indonesian means...', '["Minuman","Waktu makan / Hidangan","Daging","Dapur"]'::jsonb, '"Waktu makan / Hidangan"'::jsonb, 1, 10, 'Meal berarti makanan/hidangan pada waktu tertentu.'
),
(
  'k3-bing-03-09', 'k3-bing-03', 'choose_correct', 'Translate: "Aku makan malam jam 7."', '["I have breakfast at 7.","I have lunch at 7.","I have dinner at 7.","I go to sleep at 7."]'::jsonb, '"I have dinner at 7."'::jsonb, 1, 10, 'Makan malam = have dinner.'
),
(
  'k3-bing-03-10', 'k3-bing-03', 'choose_correct', 'Usually, people eat ___ times a day. (Biasanya orang makan ___ kali sehari)', '["One","Two","Three","Four"]'::jsonb, '"Three"'::jsonb, 1, 10, 'Umumnya makan 3 kali sehari (breakfast, lunch, dinner).'
),
(
  'k3-bing-03-11', 'k3-bing-03', 'choose_correct', 'Read: "Every morning, I eat bread and drink milk."
What does he have for breakfast?', '["Bread and tea","Rice and milk","Bread and milk","Cake and water"]'::jsonb, '"Bread and milk"'::jsonb, 2, 10, 'Teks menyebutkan "eat bread and drink milk" pada pagi hari.'
),
(
  'k3-bing-03-12', 'k3-bing-03', 'choose_correct', 'Rearrange these words: for - lunch - have - I - soup.', '["I have lunch for soup.","I have soup for lunch.","For soup I have lunch.","Soup have I for lunch."]'::jsonb, '"I have soup for lunch."'::jsonb, 2, 10, 'Susunan benar: I have soup for lunch (Saya makan siang pakai sup).'
),
(
  'k3-bing-03-13', 'k3-bing-03', 'choose_correct', 'At 1:00 PM (jam 1 siang), I usually have...', '["Breakfast","Lunch","Dinner","Supper"]'::jsonb, '"Lunch"'::jsonb, 2, 10, 'Jam 1 siang adalah waktunya makan siang (lunch).'
),
(
  'k3-bing-03-14', 'k3-bing-03', 'choose_correct', 'At 7:00 AM (jam 7 pagi), I usually have...', '["Breakfast","Lunch","Dinner","Snack"]'::jsonb, '"Breakfast"'::jsonb, 2, 10, 'Jam 7 pagi adalah waktunya sarapan (breakfast).'
),
(
  'k3-bing-03-15', 'k3-bing-03', 'choose_correct', 'Translate to English: "Ibuku memasak ikan goreng untuk makan malam."', '["My mother cooks fried fish for dinner.","My mother cooks fried chicken for lunch.","My mother cooks fried fish for breakfast.","My mother eats fish for dinner."]'::jsonb, '"My mother cooks fried fish for dinner."'::jsonb, 2, 10, 'Memasak = cooks, ikan goreng = fried fish, untuk makan malam = for dinner.'
),
(
  'k3-bing-03-16', 'k3-bing-03', 'choose_correct', 'What is the meaning of "Snack"?', '["Makan pagi","Makan siang","Makan malam","Makanan ringan / Cemilan"]'::jsonb, '"Makanan ringan / Cemilan"'::jsonb, 2, 10, 'Snack adalah kudapan atau makanan ringan.'
),
(
  'k3-bing-03-17', 'k3-bing-03', 'choose_correct', 'A: "___ do you have for breakfast?"
B: "I have an egg."', '["Who","What","Where","When"]'::jsonb, '"What"'::jsonb, 2, 10, '"What" digunakan untuk menanyakan benda (makanan apa).'
),
(
  'k3-bing-03-18', 'k3-bing-03', 'choose_correct', 'Choose the correct preposition!
"I have dinner ___ the evening."', '["on","at","in","for"]'::jsonb, '"in"'::jsonb, 3, 10, 'Waktu bagian hari menggunakan "in" (in the morning, in the afternoon, in the evening).'
),
(
  'k3-bing-03-19', 'k3-bing-03', 'choose_correct', 'Complete the dialogue:
Siti: "Does your father drink coffee for breakfast?"
Ani: "Yes, ___."', '["he do","he does","he is","she does"]'::jsonb, '"he does"'::jsonb, 3, 10, 'Pertanyaan "Does your father..." (He) dijawab dengan "Yes, he does".'
),
(
  'k3-bing-03-20', 'k3-bing-03', 'choose_correct', 'Read the schedule:
06.00 AM : Bread & Milk
01.00 PM : Fried Rice
07.00 PM : Soup
What does he have for LUNCH?', '["Bread","Milk","Fried Rice","Soup"]'::jsonb, '"Fried Rice"'::jsonb, 3, 10, 'Lunch dilakukan siang hari (01.00 PM), yaitu Fried Rice.'
),
(
  'k3-bing-04-01', 'k3-bing-04', 'choose_correct', '"Swimming" in Indonesian is...', '["Berlari","Berenang","Membaca","Menyanyi"]'::jsonb, '"Berenang"'::jsonb, 1, 10, 'Swimming = berenang.'
),
(
  'k3-bing-04-02', 'k3-bing-04', 'choose_correct', '"Reading" in Indonesian is...', '["Membaca","Menulis","Menggambar","Memasak"]'::jsonb, '"Membaca"'::jsonb, 1, 10, 'Reading = membaca.'
),
(
  'k3-bing-04-03', 'k3-bing-04', 'choose_correct', '"Singing" in Indonesian is...', '["Menari","Menyanyi","Melompat","Bersepeda"]'::jsonb, '"Menyanyi"'::jsonb, 1, 10, 'Singing = menyanyi.'
),
(
  'k3-bing-04-04', 'k3-bing-04', 'choose_correct', '"Dancing" in Indonesian is...', '["Menyanyi","Menari","Memasak","Membaca"]'::jsonb, '"Menari"'::jsonb, 1, 10, 'Dancing = menari.'
),
(
  'k3-bing-04-05', 'k3-bing-04', 'choose_correct', '"Playing football" means...', '["Bermain bulu tangkis","Bermain basket","Bermain sepak bola","Bermain catur"]'::jsonb, '"Bermain sepak bola"'::jsonb, 1, 10, 'Football = sepak bola.'
),
(
  'k3-bing-04-06', 'k3-bing-04', 'choose_correct', 'A: "Do you like swimming?"
B: "Yes, I ___."', '["do","does","don't","am"]'::jsonb, '"do"'::jsonb, 1, 10, 'Pertanyaan Do you dijawab Yes, I do.'
),
(
  'k3-bing-04-07', 'k3-bing-04', 'choose_correct', 'My hobby is ___. (Bersepeda)', '["Reading","Singing","Cycling / Riding a bike","Cooking"]'::jsonb, '"Cycling / Riding a bike"'::jsonb, 1, 10, 'Bersepeda adalah cycling atau riding a bike.'
),
(
  'k3-bing-04-08', 'k3-bing-04', 'choose_correct', '"Cooking" means...', '["Memasak","Menulis","Memancing","Berenang"]'::jsonb, '"Memasak"'::jsonb, 1, 10, 'Cooking = memasak.'
),
(
  'k3-bing-04-09', 'k3-bing-04', 'choose_correct', 'A: "What is your hobby?"
B: "My hobby is ___." (Menggambar)', '["Dancing","Drawing","Singing","Running"]'::jsonb, '"Drawing"'::jsonb, 1, 10, 'Menggambar = drawing.'
),
(
  'k3-bing-04-10', 'k3-bing-04', 'choose_correct', 'Translate: "Saya suka bermain bulu tangkis."', '["I like playing football.","I like playing basketball.","I like playing badminton.","I like swimming."]'::jsonb, '"I like playing badminton."'::jsonb, 1, 10, 'Bulu tangkis = badminton.'
),
(
  'k3-bing-04-11', 'k3-bing-04', 'choose_correct', 'Rearrange these words: like - Does - she - cooking - ?', '["Does like she cooking?","Does she like cooking?","She does like cooking?","Cooking does she like?"]'::jsonb, '"Does she like cooking?"'::jsonb, 2, 10, 'Kalimat tanya: Does + S + like + V-ing?'
),
(
  'k3-bing-04-12', 'k3-bing-04', 'choose_correct', 'If you want to read books, you need a...', '["Bicycle","Book","Ball","Pen"]'::jsonb, '"Book"'::jsonb, 2, 10, 'Membaca butuh buku (book).'
),
(
  'k3-bing-04-13', 'k3-bing-04', 'choose_correct', 'If your hobby is playing football, you need a...', '["Book","Bicycle","Ball","Pencil"]'::jsonb, '"Ball"'::jsonb, 2, 10, 'Sepak bola butuh bola (ball).'
),
(
  'k3-bing-04-14', 'k3-bing-04', 'choose_correct', 'Read: "Anton likes running and playing football. He doesn''t like reading."
Does Anton like sports?', '["Yes, he does.","No, he doesn't.","Yes, he is.","No, he isn't."]'::jsonb, '"Yes, he does."'::jsonb, 2, 10, 'Running dan football adalah olahraga (sports).'
),
(
  'k3-bing-04-15', 'k3-bing-04', 'choose_correct', 'Translate: "Hobi mereka adalah berenang."', '["Their hobby is swimming.","My hobby is swimming.","His hobby is swimming.","Our hobby is swimming."]'::jsonb, '"Their hobby is swimming."'::jsonb, 2, 10, 'Mereka (kepunyaan) = Their.'
),
(
  'k3-bing-04-16', 'k3-bing-04', 'choose_correct', 'I like ___, I want to be a singer. (penyanyi)', '["Dancing","Singing","Drawing","Cooking"]'::jsonb, '"Singing"'::jsonb, 2, 10, 'Penyanyi (singer) hobinya menyanyi (singing).'
),
(
  'k3-bing-04-17', 'k3-bing-04', 'choose_correct', 'A: "___ do you like playing football?"
B: "Because it makes me healthy."', '["What","Where","Why","Who"]'::jsonb, '"Why"'::jsonb, 2, 10, 'Because (karena) menjawab pertanyaan Why (mengapa).'
),
(
  'k3-bing-04-18', 'k3-bing-04', 'choose_correct', 'Choose the grammatically correct sentence!', '["I likes reading books.","She like swimming.","We like playing badminton.","He do like cooking."]'::jsonb, '"We like playing badminton."'::jsonb, 3, 10, 'Subjek We menggunakan "like". She/He menggunakan "likes".'
),
(
  'k3-bing-04-19', 'k3-bing-04', 'choose_correct', 'Read the text:
"Siti likes dancing. Dayu likes reading. Beni likes swimming."
Who likes to go to the pool (kolam renang)?', '["Siti","Dayu","Beni","None of them"]'::jsonb, '"Beni"'::jsonb, 3, 10, 'Beni likes swimming, jadi ia yang pergi ke kolam renang.'
),
(
  'k3-bing-04-20', 'k3-bing-04', 'choose_correct', 'What is the English word for "Memancing"?', '["Fishes","Fishing","Fisherman","Fished"]'::jsonb, '"Fishing"'::jsonb, 3, 10, 'Hobi memancing disebut fishing.'
),
(
  'k3-bing-05-01', 'k3-bing-05', 'choose_correct', '"Sunday" in Indonesian is...', '["Senin","Rabu","Jumat","Minggu"]'::jsonb, '"Minggu"'::jsonb, 1, 10, 'Sunday = Minggu.'
),
(
  'k3-bing-05-02', 'k3-bing-05', 'choose_correct', '"Monday" in Indonesian is...', '["Senin","Selasa","Kamis","Sabtu"]'::jsonb, '"Senin"'::jsonb, 1, 10, 'Monday = Senin.'
),
(
  'k3-bing-05-03', 'k3-bing-05', 'choose_correct', '"Friday" in Indonesian is...', '["Kamis","Jumat","Sabtu","Minggu"]'::jsonb, '"Jumat"'::jsonb, 1, 10, 'Friday = Jumat.'
),
(
  'k3-bing-05-04', 'k3-bing-05', 'choose_correct', '"Saturday" in Indonesian is...', '["Selasa","Rabu","Kamis","Sabtu"]'::jsonb, '"Sabtu"'::jsonb, 1, 10, 'Saturday = Sabtu.'
),
(
  'k3-bing-05-05', 'k3-bing-05', 'choose_correct', 'What day comes after Monday?', '["Sunday","Tuesday","Wednesday","Friday"]'::jsonb, '"Tuesday"'::jsonb, 1, 10, 'Setelah Senin (Monday) adalah Selasa (Tuesday).'
),
(
  'k3-bing-05-06', 'k3-bing-05', 'choose_correct', 'We do not go to school on...', '["Monday","Wednesday","Friday","Sunday"]'::jsonb, '"Sunday"'::jsonb, 1, 10, 'Kita libur sekolah pada hari Minggu (Sunday).'
),
(
  'k3-bing-05-07', 'k3-bing-05', 'choose_correct', 'Translate: "Saya bermain sepeda pada hari Minggu."', '["I ride a bike on Monday.","I ride a bike on Sunday.","I play football on Sunday.","I ride a bike on Friday."]'::jsonb, '"I ride a bike on Sunday."'::jsonb, 1, 10, 'Bermain sepeda = ride a bike, hari Minggu = on Sunday.'
),
(
  'k3-bing-05-08', 'k3-bing-05', 'choose_correct', 'Today is Tuesday. Tomorrow is... (Besok adalah...)', '["Monday","Wednesday","Thursday","Friday"]'::jsonb, '"Wednesday"'::jsonb, 1, 10, 'Setelah Selasa (Tuesday) adalah Rabu (Wednesday).'
),
(
  'k3-bing-05-09', 'k3-bing-05', 'choose_correct', 'Today is Friday. Yesterday was... (Kemarin adalah...)', '["Thursday","Wednesday","Saturday","Sunday"]'::jsonb, '"Thursday"'::jsonb, 1, 10, 'Sebelum Jumat (Friday) adalah Kamis (Thursday).'
),
(
  'k3-bing-05-10', 'k3-bing-05', 'choose_correct', '"Riding a bike" means...', '["Bermain bola","Membaca buku","Bersepeda","Berenang"]'::jsonb, '"Bersepeda"'::jsonb, 1, 10, 'Riding a bike = mengendarai sepeda.'
),
(
  'k3-bing-05-11', 'k3-bing-05', 'choose_correct', 'How many days are there in a week?', '["Five","Six","Seven","Eight"]'::jsonb, '"Seven"'::jsonb, 2, 10, 'Dalam seminggu ada 7 hari.'
),
(
  'k3-bing-05-12', 'k3-bing-05', 'choose_correct', 'The days of the weekend (akhir pekan) are...', '["Monday and Tuesday","Friday and Saturday","Saturday and Sunday","Sunday and Monday"]'::jsonb, '"Saturday and Sunday"'::jsonb, 2, 10, 'Akhir pekan adalah Sabtu dan Minggu.'
),
(
  'k3-bing-05-13', 'k3-bing-05', 'choose_correct', 'What preposition do we use before days? "___ Monday"', '["in","on","at","to"]'::jsonb, '"on"'::jsonb, 2, 10, 'Nama hari selalu didahului preposisi "on" (on Monday).'
),
(
  'k3-bing-05-14', 'k3-bing-05', 'choose_correct', 'Rearrange these letters: S - T - U - Y - D - E - A', '["SUNDAY","TUESDAY","SATURDAY","THURSDAY"]'::jsonb, '"TUESDAY"'::jsonb, 2, 10, 'Membentuk kata TUESDAY (Selasa).'
),
(
  'k3-bing-05-15', 'k3-bing-05', 'choose_correct', 'Read: "I play football on Monday and Wednesday. I go swimming on Friday."
How many days does he play football?', '["One day","Two days","Three days","Four days"]'::jsonb, '"Two days"'::jsonb, 2, 10, 'Dia bermain bola pada Senin dan Rabu (2 hari).'
),
(
  'k3-bing-05-16', 'k3-bing-05', 'choose_correct', 'If yesterday was Wednesday, what day is tomorrow?', '["Thursday","Friday","Saturday","Sunday"]'::jsonb, '"Friday"'::jsonb, 2, 10, 'Kemarin Rabu, berarti hari ini Kamis. Besok adalah Jumat (Friday).'
),
(
  'k3-bing-05-17', 'k3-bing-05', 'choose_correct', 'Translate: "Budi pergi berenang pada hari Sabtu."', '["Budi goes swimming on Sunday.","Budi goes swimming on Saturday.","Budi goes to school on Saturday.","Budi plays football on Saturday."]'::jsonb, '"Budi goes swimming on Saturday."'::jsonb, 2, 10, 'Pergi berenang = goes swimming. Hari Sabtu = on Saturday.'
),
(
  'k3-bing-05-18', 'k3-bing-05', 'choose_correct', 'Which list of days is in the correct order?', '["Monday, Wednesday, Tuesday, Thursday","Friday, Saturday, Sunday, Monday","Sunday, Monday, Friday, Tuesday","Thursday, Tuesday, Wednesday, Friday"]'::jsonb, '"Friday, Saturday, Sunday, Monday"'::jsonb, 3, 10, 'Urutan yang benar (meski dimulai dari Jumat) adalah Jumat, Sabtu, Minggu, Senin.'
),
(
  'k3-bing-05-19', 'k3-bing-05', 'choose_correct', 'Read the text:
"On Monday and Tuesday I study Math. On Wednesday I study English. On Thursday and Friday I study Science."
What does he study exactly after he studies English?', '["Math","Science","English","History"]'::jsonb, '"Science"'::jsonb, 3, 10, 'Setelah hari Rabu (English) adalah Kamis (Science).'
),
(
  'k3-bing-05-20', 'k3-bing-05', 'choose_correct', 'Translate the question: "Hari apa ini?"', '["What day is it today?","What time is it?","When is your birthday?","How are you today?"]'::jsonb, '"What day is it today?"'::jsonb, 3, 10, '"What day is it today?" digunakan menanyakan hari ini hari apa.'
),
(
  'k3-bing-06-01', 'k3-bing-06', 'choose_correct', '"Library" in Indonesian is...', '["Kantin","Perpustakaan","Kelas","Toilet"]'::jsonb, '"Perpustakaan"'::jsonb, 1, 10, 'Library = perpustakaan.'
),
(
  'k3-bing-06-02', 'k3-bing-06', 'choose_correct', '"Canteen" in Indonesian is...', '["Kantin","Kantor guru","Lapangan","Taman"]'::jsonb, '"Kantin"'::jsonb, 1, 10, 'Canteen = kantin (tempat makan).'
),
(
  'k3-bing-06-03', 'k3-bing-06', 'choose_correct', '"Classroom" in Indonesian is...', '["Ruang guru","Ruang kelas","UKS","Gudang"]'::jsonb, '"Ruang kelas"'::jsonb, 1, 10, 'Classroom = ruang kelas.'
),
(
  'k3-bing-06-04', 'k3-bing-06', 'choose_correct', '"School yard" in Indonesian is...', '["Lapangan sekolah","Toilet","Kantin","Perpustakaan"]'::jsonb, '"Lapangan sekolah"'::jsonb, 1, 10, 'School yard / playground = lapangan atau halaman sekolah.'
),
(
  'k3-bing-06-05', 'k3-bing-06', 'choose_correct', '"Teachers'' room" in Indonesian is...', '["Ruang kepala sekolah","Ruang kelas","Ruang guru","Perpustakaan"]'::jsonb, '"Ruang guru"'::jsonb, 1, 10, 'Teachers'' room = ruang guru.'
),
(
  'k3-bing-06-06', 'k3-bing-06', 'choose_correct', 'Where do you read books at school?', '["In the canteen","In the library","In the toilet","In the school yard"]'::jsonb, '"In the library"'::jsonb, 1, 10, 'Kita membaca buku di perpustakaan (library).'
),
(
  'k3-bing-06-07', 'k3-bing-06', 'choose_correct', 'Where do you eat lunch at school?', '["In the classroom","In the library","In the canteen","In the teachers' room"]'::jsonb, '"In the canteen"'::jsonb, 1, 10, 'Kita makan di kantin (canteen).'
),
(
  'k3-bing-06-08', 'k3-bing-06', 'choose_correct', 'A: "Is it the library?"
B: "Yes, ___."', '["it is","it isn't","I am","it does"]'::jsonb, '"it is"'::jsonb, 1, 10, 'Pertanyaan "Is it..." dijawab dengan "Yes, it is".'
),
(
  'k3-bing-06-09', 'k3-bing-06', 'choose_correct', 'A: "Is it the canteen?"
B: "No, ___."', '["it is","it isn't","it does","it don't"]'::jsonb, '"it isn't"'::jsonb, 1, 10, 'Jawaban negatif adalah "No, it isn''t".'
),
(
  'k3-bing-06-10', 'k3-bing-06', 'choose_correct', 'Where do you play football at school?', '["In the library","In the classroom","In the school yard","In the toilet"]'::jsonb, '"In the school yard"'::jsonb, 1, 10, 'Kita bermain di lapangan sekolah (school yard).'
),
(
  'k3-bing-06-11', 'k3-bing-06', 'choose_correct', 'Translate: "Itu adalah perpustakaan."', '["That is a canteen.","This is a library.","That is the library.","Where is the library?"]'::jsonb, '"That is the library."'::jsonb, 2, 10, 'Itu = That, perpustakaan = the library.'
),
(
  'k3-bing-06-12', 'k3-bing-06', 'choose_correct', 'Rearrange these words: the - is - Where - canteen - ?', '["Where the canteen is?","Is the canteen where?","Where is the canteen?","The canteen is where?"]'::jsonb, '"Where is the canteen?"'::jsonb, 2, 10, 'Susunan kalimat tanya tempat: Where + is + subjek.'
),
(
  'k3-bing-06-13', 'k3-bing-06', 'choose_correct', 'Students study and listen to the teacher in the...', '["Canteen","Library","Classroom","School yard"]'::jsonb, '"Classroom"'::jsonb, 2, 10, 'Belajar dan mendengarkan guru dilakukan di ruang kelas (classroom).'
),
(
  'k3-bing-06-14', 'k3-bing-06', 'choose_correct', 'Look at the sign "TOILET". What place is it?', '["Kantin","Ruang kelas","Kamar mandi / WC","Perpustakaan"]'::jsonb, '"Kamar mandi / WC"'::jsonb, 2, 10, 'Toilet = kamar kecil / WC.'
),
(
  'k3-bing-06-15', 'k3-bing-06', 'choose_correct', 'The place where sick students can rest is the...', '["Library","School yard","UKS (School clinic)","Canteen"]'::jsonb, '"UKS (School clinic)"'::jsonb, 2, 10, 'Siswa yang sakit istirahat di UKS (klinik sekolah).'
),
(
  'k3-bing-06-16', 'k3-bing-06', 'choose_correct', 'A: "___ is the library?"
B: "It is beside the classroom."', '["What","Who","When","Where"]'::jsonb, '"Where"'::jsonb, 2, 10, '"Where" digunakan untuk menanyakan tempat (di mana).'
),
(
  'k3-bing-06-17', 'k3-bing-06', 'choose_correct', 'What do you say if you want to go to the toilet?', '["May I go to the library, please?","May I go to the toilet, please?","Where is the canteen?","Is it the toilet?"]'::jsonb, '"May I go to the toilet, please?"'::jsonb, 2, 10, 'Meminta izin ke toilet: May I go to the toilet, please?'
),
(
  'k3-bing-06-18', 'k3-bing-06', 'choose_correct', 'Read the text:
"My school is big. The library is beside the teachers'' room. The canteen is behind the classroom."
Where is the library?', '["Behind the classroom","Beside the teachers' room","In the school yard","Beside the canteen"]'::jsonb, '"Beside the teachers' room"'::jsonb, 3, 10, 'Teks menyatakan: "The library is beside the teachers'' room".'
),
(
  'k3-bing-06-19', 'k3-bing-06', 'choose_correct', 'What does "beside" mean?', '["Di depan","Di belakang","Di dalam","Di samping / bersebelahan"]'::jsonb, '"Di samping / bersebelahan"'::jsonb, 3, 10, 'Beside = di samping.'
),
(
  'k3-bing-06-20', 'k3-bing-06', 'choose_correct', 'Which sentence is grammatically INCORRECT?', '["The students are in the classroom.","The teacher is in the library.","She are in the canteen.","Where is the school yard?"]'::jsonb, '"She are in the canteen."'::jsonb, 3, 10, 'Subjek "She" seharusnya berpasangan dengan "is" (She is in the canteen).'
),
(
  'k3-bing-07-01', 'k3-bing-07', 'choose_correct', '"She is in the library." What does "She" mean?', '["Saya","Dia (laki-laki)","Dia (perempuan)","Mereka"]'::jsonb, '"Dia (perempuan)"'::jsonb, 1, 10, 'She adalah kata ganti untuk dia perempuan.'
),
(
  'k3-bing-07-02', 'k3-bing-07', 'choose_correct', '"He is in the canteen." What does "He" mean?', '["Dia (perempuan)","Dia (laki-laki)","Kami","Kamu"]'::jsonb, '"Dia (laki-laki)"'::jsonb, 1, 10, 'He adalah kata ganti untuk dia laki-laki.'
),
(
  'k3-bing-07-03', 'k3-bing-07', 'choose_correct', '"They are in the school yard." What does "They" mean?', '["Saya","Kita","Mereka","Dia"]'::jsonb, '"Mereka"'::jsonb, 1, 10, 'They = mereka.'
),
(
  'k3-bing-07-04', 'k3-bing-07', 'choose_correct', 'A: "Where is Budi?"
B: "___ is in the classroom."', '["He","She","They","We"]'::jsonb, '"He"'::jsonb, 1, 10, 'Budi adalah laki-laki, jadi pakai He.'
),
(
  'k3-bing-07-05', 'k3-bing-07', 'choose_correct', 'A: "Where is Siti?"
B: "___ is in the library."', '["He","She","It","I"]'::jsonb, '"She"'::jsonb, 1, 10, 'Siti adalah perempuan, jadi pakai She.'
),
(
  'k3-bing-07-06', 'k3-bing-07', 'choose_correct', 'Where are Budi and Andi? "___ are in the canteen."', '["He","She","They","We"]'::jsonb, '"They"'::jsonb, 1, 10, 'Budi dan Andi lebih dari satu orang (mereka), jadi pakai They.'
),
(
  'k3-bing-07-07', 'k3-bing-07', 'choose_correct', '"We are in the library." What does "We" mean?', '["Mereka","Kami / Kita","Kamu","Dia"]'::jsonb, '"Kami / Kita"'::jsonb, 1, 10, 'We = kami atau kita.'
),
(
  'k3-bing-07-08', 'k3-bing-07', 'choose_correct', 'Pasangan to be untuk subjek "He" adalah...', '["am","is","are","do"]'::jsonb, '"is"'::jsonb, 1, 10, 'He is.'
),
(
  'k3-bing-07-09', 'k3-bing-07', 'choose_correct', 'Pasangan to be untuk subjek "They" adalah...', '["am","is","are","does"]'::jsonb, '"are"'::jsonb, 1, 10, 'They are.'
),
(
  'k3-bing-07-10', 'k3-bing-07', 'choose_correct', 'Translate: "Dia (perempuan) ada di kantin."', '["He is in the canteen.","She is in the canteen.","They are in the canteen.","I am in the canteen."]'::jsonb, '"She is in the canteen."'::jsonb, 1, 10, 'Dia perempuan = She is.'
),
(
  'k3-bing-07-11', 'k3-bing-07', 'choose_correct', 'Rearrange these words: library - He - in - is - the.', '["He in the library is.","The library is in he.","He is in the library.","In the library he is."]'::jsonb, '"He is in the library."'::jsonb, 2, 10, 'Susunan: Subjek + to be + Keterangan tempat.'
),
(
  'k3-bing-07-12', 'k3-bing-07', 'choose_correct', 'A: "Are they in the classroom?"
B: "Yes, ___."', '["they are","they aren't","we are","he is"]'::jsonb, '"they are"'::jsonb, 2, 10, 'Pertanyaan "Are they..." dijawab positif "Yes, they are".'
),
(
  'k3-bing-07-13', 'k3-bing-07', 'choose_correct', 'A: "Is she in the canteen?"
B: "No, ___."', '["she is","she isn't","he isn't","they aren't"]'::jsonb, '"she isn't"'::jsonb, 2, 10, 'Pertanyaan "Is she..." dijawab negatif "No, she isn''t".'
),
(
  'k3-bing-07-14', 'k3-bing-07', 'choose_correct', 'My friends and I ___ in the school yard.', '["am","is","are","was"]'::jsonb, '"are"'::jsonb, 2, 10, '"My friends and I" sama dengan "We", maka to be-nya adalah "are".'
),
(
  'k3-bing-07-15', 'k3-bing-07', 'choose_correct', 'Tono ___ in the library. He is reading a book.', '["am","is","are","be"]'::jsonb, '"is"'::jsonb, 2, 10, 'Tono (He) menggunakan "is".'
),
(
  'k3-bing-07-16', 'k3-bing-07', 'choose_correct', 'Translate: "Di manakah mereka?"', '["Where is he?","Where are you?","Where are they?","Who are they?"]'::jsonb, '"Where are they?"'::jsonb, 2, 10, 'Di mana = Where, mereka = they. Where are they?'
),
(
  'k3-bing-07-17', 'k3-bing-07', 'choose_correct', 'Read: "Siti is not in the classroom. She is in the library."
Where is Siti?', '["In the classroom","In the canteen","In the library","At home"]'::jsonb, '"In the library"'::jsonb, 2, 10, 'Teks menyatakan "She is in the library".'
),
(
  'k3-bing-07-18', 'k3-bing-07', 'choose_correct', 'Choose the grammatically INCORRECT sentence!', '["We are in the canteen.","She is in the library.","They is in the classroom.","He is in the school yard."]'::jsonb, '"They is in the classroom."'::jsonb, 3, 10, 'Subjek "They" seharusnya menggunakan "are", bukan "is".'
),
(
  'k3-bing-07-19', 'k3-bing-07', 'choose_correct', 'Read the dialogue:
Mom: "Where are Budi and Tono?"
Ayu: "They are in the school yard. They are playing football."
What are Budi and Tono doing?', '["Reading books","Eating in the canteen","Sleeping","Playing football"]'::jsonb, '"Playing football"'::jsonb, 3, 10, 'Ayu berkata "They are playing football".'
),
(
  'k3-bing-07-20', 'k3-bing-07', 'choose_correct', 'Replace the underlined words with a pronoun (kata ganti)!
"__Mr. Anton__ is in the teachers'' room."', '["She","He","They","We"]'::jsonb, '"He"'::jsonb, 3, 10, 'Mr. Anton (Bapak Anton) adalah laki-laki tunggal, jadi diganti "He".'
),
(
  'k3-bing-08-01', 'k3-bing-08', 'choose_correct', '"Let''s" in Indonesian means...', '["Jangan","Ayo / Mari","Berhenti","Tunggu"]'::jsonb, '"Ayo / Mari"'::jsonb, 1, 10, '"Let''s" (Let us) adalah kata ajakan.'
),
(
  'k3-bing-08-02', 'k3-bing-08', 'choose_correct', 'Translate: "Ayo bermain bola!"', '["Let's play football!","Let's go home!","Do you like football?","I play football."]'::jsonb, '"Let's play football!"'::jsonb, 1, 10, 'Ayo = Let''s, bermain bola = play football.'
),
(
  'k3-bing-08-03', 'k3-bing-08', 'choose_correct', 'Translate: "Ayo membaca buku!"', '["Let's write a book!","Let's read a book!","Let's buy a book!","Let's open the door!"]'::jsonb, '"Let's read a book!"'::jsonb, 1, 10, 'Membaca buku = read a book.'
),
(
  'k3-bing-08-04', 'k3-bing-08', 'choose_correct', 'A: "Let''s go to the canteen!"
What does A want to do?', '["Membaca buku","Pergi ke kantin","Bermain bola","Pulang ke rumah"]'::jsonb, '"Pergi ke kantin"'::jsonb, 1, 10, 'Go to the canteen = pergi ke kantin.'
),
(
  'k3-bing-08-05', 'k3-bing-08', 'choose_correct', '"Let''s play ping pong!" What sport is it?', '["Bulu tangkis","Sepak bola","Tenis meja (ping pong)","Berenang"]'::jsonb, '"Tenis meja (ping pong)"'::jsonb, 1, 10, 'Ping pong = tenis meja.'
),
(
  'k3-bing-08-06', 'k3-bing-08', 'choose_correct', 'If your friend says "Let''s play football!", and you agree (setuju), you say...', '["No, I don't.","I am sorry.","OK, let's go!","Goodbye."]'::jsonb, '"OK, let's go!"'::jsonb, 1, 10, '"OK, let''s go!" adalah respon persetujuan.'
),
(
  'k3-bing-08-07', 'k3-bing-08', 'choose_correct', 'Translate: "Ayo pulang!"', '["Let's go to school!","Let's go home!","Let's play!","Let's eat!"]'::jsonb, '"Let's go home!"'::jsonb, 1, 10, 'Pulang = go home.'
),
(
  'k3-bing-08-08', 'k3-bing-08', 'choose_correct', '"Let''s wash our hands." What do we wash?', '["Muka","Kaki","Tangan","Rambut"]'::jsonb, '"Tangan"'::jsonb, 1, 10, 'Hands = tangan.'
),
(
  'k3-bing-08-09', 'k3-bing-08', 'choose_correct', 'Translate: "Ayo berenang!"', '["Let's run!","Let's go swimming!","Let's play basketball!","Let's read!"]'::jsonb, '"Let's go swimming!"'::jsonb, 1, 10, 'Berenang = go swimming.'
),
(
  'k3-bing-08-10', 'k3-bing-08', 'choose_correct', 'A: "Let''s eat in the canteen."
B: "Sorry, I am full." (Kenyang)
Does B want to eat?', '["Yes","No","Maybe","I don't know"]'::jsonb, '"No"'::jsonb, 1, 10, 'B menolak (Sorry) karena sudah kenyang.'
),
(
  'k3-bing-08-11', 'k3-bing-08', 'choose_correct', 'Rearrange these words: library - go - the - to - Let''s.', '["Go let's to the library.","Let's go to the library.","The library let's go to.","Let's to the library go."]'::jsonb, '"Let's go to the library."'::jsonb, 2, 10, 'Susunan kalimat ajakan: Let''s + verb + keterangan tempat.'
),
(
  'k3-bing-08-12', 'k3-bing-08', 'choose_correct', 'Which one is an expression of invitation (kalimat ajakan)?', '["I am eating an apple.","Do you like apples?","Let's eat the apples!","He doesn't like apples."]'::jsonb, '"Let's eat the apples!"'::jsonb, 2, 10, 'Ajakan ditandai dengan awalan "Let''s".'
),
(
  'k3-bing-08-13', 'k3-bing-08', 'choose_correct', 'A: "I am thirsty." (Haus)
B: "Let''s ___"', '["eat some cake.","drink some water.","read a book.","play football."]'::jsonb, '"drink some water."'::jsonb, 2, 10, 'Jika haus, ajakannya adalah minum air.'
),
(
  'k3-bing-08-14', 'k3-bing-08', 'choose_correct', 'A: "I am hungry." (Lapar)
B: "Let''s go to the ___."', '["Library","Toilet","Canteen","School yard"]'::jsonb, '"Canteen"'::jsonb, 2, 10, 'Jika lapar, tempat yang dituju adalah kantin.'
),
(
  'k3-bing-08-15', 'k3-bing-08', 'choose_correct', '"Let''s clean the classroom!" means...', '["Ayo bermain di kelas!","Ayo lari dari kelas!","Ayo bersihkan ruang kelas!","Ayo tidur di kelas!"]'::jsonb, '"Ayo bersihkan ruang kelas!"'::jsonb, 2, 10, 'Clean = membersihkan.'
),
(
  'k3-bing-08-16', 'k3-bing-08', 'choose_correct', 'If you disagree (menolak dengan sopan), you can say...', '["Yes, let's go!","OK!","I am sorry, I can't.","Good morning."]'::jsonb, '"I am sorry, I can't."'::jsonb, 2, 10, 'Menolak dengan sopan: "Maaf, aku tidak bisa".'
),
(
  'k3-bing-08-17', 'k3-bing-08', 'choose_correct', 'Translate: "Ayo bermain bulu tangkis!"', '["Let's play tennis!","Let's play badminton!","Let's play ping pong!","Let's play football!"]'::jsonb, '"Let's play badminton!"'::jsonb, 2, 10, 'Bulu tangkis = badminton.'
),
(
  'k3-bing-08-18', 'k3-bing-08', 'choose_correct', 'Read the dialogue:
Tom: "Let''s play football in the yard!"
Jerry: "I am sorry, my leg hurts."
Why does Jerry refuse (menolak)?', '["Because he likes football","Because he is sleepy","Because his leg hurts (kakinya sakit)","Because he wants to read"]'::jsonb, '"Because his leg hurts (kakinya sakit)"'::jsonb, 3, 10, 'Jerry berkata "my leg hurts" (kakiku sakit).'
),
(
  'k3-bing-08-19', 'k3-bing-08', 'choose_correct', 'What does "Let''s" stand for (kepanjangan dari apa)?', '["Let is","Let us","Let are","Let am"]'::jsonb, '"Let us"'::jsonb, 3, 10, '"Let''s" adalah kependekan dari "Let us" (Biarkan kami / Ayo kita).'
),
(
  'k3-bing-08-20', 'k3-bing-08', 'choose_correct', 'Choose the correct response to complete the dialogue:
Teacher: "The class is dirty."
Student: "___"', '["Let's make it dirty!","Let's clean it up!","Let's go home!","Let's play!"]'::jsonb, '"Let's clean it up!"'::jsonb, 3, 10, 'Jika kelas kotor (dirty), maka tindakan yang tepat adalah mengajaknya membersihkan (clean it up).'
),
(
  'k3-bing-09-01', 'k3-bing-09', 'choose_correct', '"After" in Indonesian is...', '["Sebelum","Sesudah","Pagi","Malam"]'::jsonb, '"Sesudah"'::jsonb, 1, 10, 'After = sesudah / setelah.'
),
(
  'k3-bing-09-02', 'k3-bing-09', 'choose_correct', '"Before" in Indonesian is...', '["Sesudah","Kemarin","Sebelum","Besok"]'::jsonb, '"Sebelum"'::jsonb, 1, 10, 'Before = sebelum.'
),
(
  'k3-bing-09-03', 'k3-bing-09', 'choose_correct', 'Translate: "I go to school after breakfast."', '["Saya pergi sekolah setelah sarapan.","Saya pergi sekolah sebelum sarapan.","Saya sarapan setelah sekolah.","Saya tidak pergi sekolah."]'::jsonb, '"Saya pergi sekolah setelah sarapan."'::jsonb, 1, 10, 'After = setelah. Jadi pergi ke sekolah dilakukan sesudah sarapan.'
),
(
  'k3-bing-09-04', 'k3-bing-09', 'choose_correct', 'Translate: "I wash my hands before eating."', '["Saya cuci tangan setelah makan.","Saya cuci tangan sebelum makan.","Saya makan sebelum cuci tangan.","Saya makan dan cuci tangan."]'::jsonb, '"Saya cuci tangan sebelum makan."'::jsonb, 1, 10, 'Before eating = sebelum makan.'
),
(
  'k3-bing-09-05', 'k3-bing-09', 'choose_correct', 'What do you do BEFORE sleeping?', '["Wake up","Go to school","Brush my teeth","Have lunch"]'::jsonb, '"Brush my teeth"'::jsonb, 1, 10, 'Sebelum tidur kita harus menggosok gigi.'
),
(
  'k3-bing-09-06', 'k3-bing-09', 'choose_correct', 'What do you do AFTER waking up?', '["Sleep","Take a bath","Go home","Have dinner"]'::jsonb, '"Take a bath"'::jsonb, 1, 10, 'Setelah bangun tidur pagi, biasanya kita mandi.'
),
(
  'k3-bing-09-07', 'k3-bing-09', 'choose_correct', 'A: "Do you play after school?"
B: "Yes, I ___."', '["do","does","am","play"]'::jsonb, '"do"'::jsonb, 1, 10, 'Pertanyaan Do dijawab Yes, I do.'
),
(
  'k3-bing-09-08', 'k3-bing-09', 'choose_correct', '"I do my homework after dinner." What does he do after dinner?', '["Goes to sleep","Watches TV","Does his homework","Plays football"]'::jsonb, '"Does his homework"'::jsonb, 1, 10, 'Dia mengerjakan PR (homework).'
),
(
  'k3-bing-09-09', 'k3-bing-09', 'choose_correct', 'Monday comes ___ Sunday.', '["Before","After","On","In"]'::jsonb, '"After"'::jsonb, 1, 10, 'Senin datang setelah Minggu.'
),
(
  'k3-bing-09-10', 'k3-bing-09', 'choose_correct', 'Friday comes ___ Saturday.', '["Before","After","On","At"]'::jsonb, '"Before"'::jsonb, 1, 10, 'Jumat datang sebelum Sabtu.'
),
(
  'k3-bing-09-11', 'k3-bing-09', 'choose_correct', 'Read: "I take a bath before having breakfast."
Which activity is done FIRST (lebih dulu)?', '["Taking a bath","Having breakfast","Going to school","Sleeping"]'::jsonb, '"Taking a bath"'::jsonb, 2, 10, 'Mandi "sebelum" sarapan. Berarti mandi duluan.'
),
(
  'k3-bing-09-12', 'k3-bing-09', 'choose_correct', 'Read: "I play football after school."
Which activity is done LAST (belakangan)?', '["School","Playing football","Breakfast","Waking up"]'::jsonb, '"Playing football"'::jsonb, 2, 10, 'Bermain bola "setelah" sekolah. Berarti sekolah duluan, main bola belakangan.'
),
(
  'k3-bing-09-13', 'k3-bing-09', 'choose_correct', 'Rearrange: hands - your - eating - wash - before.', '["Eating before wash your hands.","Wash your hands before eating.","Before wash your hands eating.","Your hands wash before eating."]'::jsonb, '"Wash your hands before eating."'::jsonb, 2, 10, 'Perintah: Cucilah tanganmu sebelum makan.'
),
(
  'k3-bing-09-14', 'k3-bing-09', 'choose_correct', 'I always pray ___ going to bed.', '["after","before","in","on"]'::jsonb, '"before"'::jsonb, 2, 10, 'Berdoa dilakukan "sebelum" (before) pergi tidur.'
),
(
  'k3-bing-09-15', 'k3-bing-09', 'choose_correct', 'Translate: "Budi menonton TV setelah mengerjakan PR."', '["Budi watches TV before doing his homework.","Budi does his homework after watching TV.","Budi watches TV after doing his homework.","Budi watches TV and does homework."]'::jsonb, '"Budi watches TV after doing his homework."'::jsonb, 2, 10, 'Menonton TV = watches TV. Setelah = after. Mengerjakan PR = doing homework.'
),
(
  'k3-bing-09-16', 'k3-bing-09', 'choose_correct', 'What number comes after 15?', '["14","16","17","18"]'::jsonb, '"16"'::jsonb, 2, 10, 'Setelah 15 adalah 16.'
),
(
  'k3-bing-09-17', 'k3-bing-09', 'choose_correct', 'What number comes before 20?', '["18","19","21","22"]'::jsonb, '"19"'::jsonb, 2, 10, 'Sebelum 20 adalah 19.'
),
(
  'k3-bing-09-18', 'k3-bing-09', 'choose_correct', 'Read the short story:
"After school, Tono goes home. He has lunch, then he takes a nap. After waking up, he plays football."
What does Tono do right AFTER having lunch?', '["Goes home","Plays football","Takes a nap","Goes to school"]'::jsonb, '"Takes a nap"'::jsonb, 3, 10, 'Setelah lunch, dikatakan "then he takes a nap" (tidur siang).'
),
(
  'k3-bing-09-19', 'k3-bing-09', 'choose_correct', 'Choose the sentence that means the same as "I have breakfast, then I go to school".', '["I have breakfast after going to school.","I go to school before having breakfast.","I go to school after having breakfast.","I don't have breakfast."]'::jsonb, '"I go to school after having breakfast."'::jsonb, 3, 10, 'Makan dulu baru berangkat, artinya berangkat "setelah" makan.'
),
(
  'k3-bing-09-20', 'k3-bing-09', 'choose_correct', 'Fill in the blanks: "March comes ___ February, and April comes ___ March."', '["after / after","before / before","after / before","before / after"]'::jsonb, '"after / after"'::jsonb, 3, 10, 'Maret datang setelah Februari. April datang setelah Maret.'
),
(
  'k3-bing-10-01', 'k3-bing-10', 'choose_correct', '"There is" in Indonesian means...', '["Di sana ada (untuk 1 benda)","Di sana ada (untuk banyak benda)","Itu adalah","Ini adalah"]'::jsonb, '"Di sana ada (untuk 1 benda)"'::jsonb, 1, 10, '"There is" digunakan untuk menunjukkan keberadaan benda tunggal (1).'
),
(
  'k3-bing-10-02', 'k3-bing-10', 'choose_correct', '"There are" in Indonesian means...', '["Di sana ada (untuk 1 benda)","Di sana ada (untuk banyak benda / lebih dari 1)","Itu adalah","Ini adalah"]'::jsonb, '"Di sana ada (untuk banyak benda / lebih dari 1)"'::jsonb, 1, 10, '"There are" digunakan untuk benda jamak (lebih dari 1).'
),
(
  'k3-bing-10-03', 'k3-bing-10', 'choose_correct', '___ an apple on the table. (Ada 1 apel)', '["There is","There are","This is","That are"]'::jsonb, '"There is"'::jsonb, 1, 10, '"an apple" berarti 1 apel, gunakan There is.'
),
(
  'k3-bing-10-04', 'k3-bing-10', 'choose_correct', '___ three books in my bag. (Ada 3 buku)', '["There is","There are","They are","We are"]'::jsonb, '"There are"'::jsonb, 1, 10, '"three books" lebih dari 1, gunakan There are.'
),
(
  'k3-bing-10-05', 'k3-bing-10', 'choose_correct', 'Translate: "Ada sepuluh murid di kelas."', '["There is ten students in the class.","There are ten students in the class.","Ten students is there.","They are ten students."]'::jsonb, '"There are ten students in the class."'::jsonb, 1, 10, 'Sepuluh murid jamak, pakai There are.'
),
(
  'k3-bing-10-06', 'k3-bing-10', 'choose_correct', 'A: "How many pencils are there?"
B: "___ two pencils."', '["There is","There are","They are","These is"]'::jsonb, '"There are"'::jsonb, 1, 10, 'Dua pensil jamak, pakai There are.'
),
(
  'k3-bing-10-07', 'k3-bing-10', 'choose_correct', '___ a teacher in the classroom. (Satu guru)', '["There are","There is","It is","She are"]'::jsonb, '"There is"'::jsonb, 1, 10, '"a teacher" tunggal, pakai There is.'
),
(
  'k3-bing-10-08', 'k3-bing-10', 'choose_correct', 'Translate: "Ada sebuah kucing di taman."', '["There are a cat in the park.","There is a cat in the park.","The cat is a park.","Where is the cat?"]'::jsonb, '"There is a cat in the park."'::jsonb, 1, 10, '"sebuah kucing" tunggal, pakai There is.'
),
(
  'k3-bing-10-09', 'k3-bing-10', 'choose_correct', 'How many fingers are there on one hand?', '["There is one.","There are five.","There are ten.","There are two."]'::jsonb, '"There are five."'::jsonb, 1, 10, 'Satu tangan punya 5 jari.'
),
(
  'k3-bing-10-10', 'k3-bing-10', 'choose_correct', '"Ten" means...', '["7","8","9","10"]'::jsonb, '"10"'::jsonb, 1, 10, 'Ten = 10.'
),
(
  'k3-bing-10-11', 'k3-bing-10', 'choose_correct', 'Choose the correct sentence!', '["There is five apples.","There are one apple.","There is an apple.","There are an apples."]'::jsonb, '"There is an apple."'::jsonb, 2, 10, '"an apple" pasangannya "There is".'
),
(
  'k3-bing-10-12', 'k3-bing-10', 'choose_correct', '___ many students in the school yard.', '["There is","There are","Is there","Are there"]'::jsonb, '"There are"'::jsonb, 2, 10, '"many students" (banyak murid) berarti jamak.'
),
(
  'k3-bing-10-13', 'k3-bing-10', 'choose_correct', 'Rearrange: are - There - cats - four - .', '["Four cats are there.","There cats are four.","There are four cats.","Are there four cats."]'::jsonb, '"There are four cats."'::jsonb, 2, 10, 'Susunan: There + are + jumlah + benda jamak.'
),
(
  'k3-bing-10-14', 'k3-bing-10', 'choose_correct', 'A: "Is there a ruler on the desk?"
B: "Yes, ___."', '["there are","it is","there is","is there"]'::jsonb, '"there is"'::jsonb, 2, 10, 'Pertanyaan "Is there" dijawab "Yes, there is".'
),
(
  'k3-bing-10-15', 'k3-bing-10', 'choose_correct', 'A: "Are there two bags?"
B: "No, ___."', '["there isn't","there aren't","they aren't","there are"]'::jsonb, '"there aren't"'::jsonb, 2, 10, 'Pertanyaan "Are there" dijawab negatif "No, there aren''t".'
),
(
  'k3-bing-10-16', 'k3-bing-10', 'choose_correct', 'Read: "In my pencil case, there is one pen and two pencils."
How many things (benda) are there?', '["One","Two","Three","Four"]'::jsonb, '"Three"'::jsonb, 2, 10, '1 pulpen + 2 pensil = 3 benda.'
),
(
  'k3-bing-10-17', 'k3-bing-10', 'choose_correct', 'Translate: "Tidak ada air di gelas."', '["There are no water in the glass.","There is no water in the glass.","Water is not there.","No water there are."]'::jsonb, '"There is no water in the glass."'::jsonb, 2, 10, 'Air (water) tidak bisa dihitung per biji (uncountable), selalu dianggap tunggal (There is).'
),
(
  'k3-bing-10-18', 'k3-bing-10', 'choose_correct', 'Which question is correct?', '["How many book are there?","How many books is there?","How many books are there?","How many book is there?"]'::jsonb, '"How many books are there?"'::jsonb, 3, 10, 'Rumus tanya jumlah: How many + benda jamak (books) + are there?'
),
(
  'k3-bing-10-19', 'k3-bing-10', 'choose_correct', 'Read the text:
"There are three cars in the garage. One car is red and the others are blue."
How many BLUE cars are there?', '["One","Two","Three","Four"]'::jsonb, '"Two"'::jsonb, 3, 10, 'Total 3 mobil. 1 merah. Sisanya (3-1 = 2) berwarna biru.'
),
(
  'k3-bing-10-20', 'k3-bing-10', 'choose_correct', 'Find the mistake in this sentence: "There is five monkeys in the zoo."', '["The word \"There\"","The word \"is\"","The word \"monkeys\"","The word \"zoo\""]'::jsonb, '"The word \"is\""'::jsonb, 3, 10, 'Karena "five monkeys" jamak, seharusnya menggunakan "are", bukan "is".'
)
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
