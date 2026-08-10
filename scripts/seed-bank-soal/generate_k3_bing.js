const fs = require('fs');

const materials = [
  { id: 'k3-bing-01', judul: 'I Like Mi Aceh' },
  { id: 'k3-bing-02', judul: 'I Don\'t Like Rice' },
  { id: 'k3-bing-03', judul: 'I Have Fried Chicken for Breakfast' },
  { id: 'k3-bing-04', judul: 'Do You Like Swimming?' },
  { id: 'k3-bing-05', judul: 'I Like Riding a Bike on Sunday' },
  { id: 'k3-bing-06', judul: 'Is It the Canteen?' },
  { id: 'k3-bing-07', judul: 'She Is in the Library' },
  { id: 'k3-bing-08', judul: 'Let\'s Play Ping Pong' },
  { id: 'k3-bing-09', judul: 'I Go to School after Breakfast' },
  { id: 'k3-bing-10', judul: 'There Are Ten Students' }
];

const soalData = {
  'k3-bing-01': [
    // 10 Mudah
    { soal: 'Translate to English: "Saya suka Mi Aceh."', pilihan: ['I like Mi Aceh.', 'I don\'t like Mi Aceh.', 'You like Mi Aceh.', 'He likes Mi Aceh.'], jawaban_benar: 'I like Mi Aceh.', level: 1, explanation: 'I like = saya suka.' },
    { soal: '"Food" in Indonesian is...', pilihan: ['Minuman', 'Makanan', 'Mainan', 'Baju'], jawaban_benar: 'Makanan', level: 1, explanation: 'Food = makanan.' },
    { soal: '"Drink" in Indonesian is...', pilihan: ['Minuman', 'Makanan', 'Gelas', 'Piring'], jawaban_benar: 'Minuman', level: 1, explanation: 'Drink = minuman (bisa juga berarti minum).' },
    { soal: 'What is "Water" in Indonesian?', pilihan: ['Teh', 'Kopi', 'Air (putih)', 'Susu'], jawaban_benar: 'Air (putih)', level: 1, explanation: 'Water = air putih.' },
    { soal: '"Fried rice" in Indonesian is...', pilihan: ['Nasi putih', 'Nasi uduk', 'Nasi kuning', 'Nasi goreng'], jawaban_benar: 'Nasi goreng', level: 1, explanation: 'Fried = digoreng, rice = nasi. Fried rice = nasi goreng.' },
    { soal: 'Translate: "Saya suka ayam goreng."', pilihan: ['I like fried chicken.', 'I like fried rice.', 'I like fried egg.', 'I like fish.'], jawaban_benar: 'I like fried chicken.', level: 1, explanation: 'Fried chicken = ayam goreng.' },
    { soal: 'What is "Milk" in Indonesian?', pilihan: ['Susu', 'Teh', 'Kopi', 'Air'], jawaban_benar: 'Susu', level: 1, explanation: 'Milk = susu.' },
    { soal: '"Tea" in Indonesian is...', pilihan: ['Susu', 'Kopi', 'Teh', 'Jus'], jawaban_benar: 'Teh', level: 1, explanation: 'Tea = teh.' },
    { soal: 'What is "Noodles" in Indonesian?', pilihan: ['Nasi', 'Mie', 'Roti', 'Ayam'], jawaban_benar: 'Mie', level: 1, explanation: 'Noodles = mie.' },
    { soal: '"Ice cream" in Indonesian is...', pilihan: ['Es krim', 'Kue', 'Permen', 'Cokelat'], jawaban_benar: 'Es krim', level: 1, explanation: 'Ice cream = es krim.' },
    // 7 Sedang
    { soal: 'A: "What do you like to eat?"\nB: "I like ___." (kue)', pilihan: ['Water', 'Cake', 'Tea', 'Milk'], jawaban_benar: 'Cake', level: 2, explanation: 'Cake = kue.' },
    { soal: 'Translate: "Siti suka sate."', pilihan: ['Siti like sate.', 'Siti likes sate.', 'Siti don\'t like sate.', 'Siti is sate.'], jawaban_benar: 'Siti likes sate.', level: 2, explanation: 'Untuk subjek ketiga tunggal (Siti), gunakan "likes".' },
    { soal: 'Rearrange these words: like - I - tea - sweet.', pilihan: ['I tea like sweet.', 'I like tea sweet.', 'I like sweet tea.', 'Sweet tea like I.'], jawaban_benar: 'I like sweet tea.', level: 2, explanation: 'Susunan sifat sebelum benda: sweet tea (teh manis).' },
    { soal: 'A: "Do you like orange juice?"\nB: "Yes, I ___."', pilihan: ['do', 'does', 'don\'t', 'am'], jawaban_benar: 'do', level: 2, explanation: 'Pertanyaan Do you dijawab dengan Yes, I do.' },
    { soal: '"Fried egg" means...', pilihan: ['Telur rebus', 'Telur goreng (ceplok/dadar)', 'Nasi telur', 'Ayam telur'], jawaban_benar: 'Telur goreng (ceplok/dadar)', level: 2, explanation: 'Fried = goreng, egg = telur.' },
    { soal: 'Read: "My favorite drink is milk." What does he like to drink?', pilihan: ['Water', 'Tea', 'Milk', 'Coffee'], jawaban_benar: 'Milk', level: 2, explanation: 'Favoritnya adalah susu (milk).' },
    { soal: 'If you are thirsty (haus), you need a...', pilihan: ['Cake', 'Fried rice', 'Drink', 'Book'], jawaban_benar: 'Drink', level: 2, explanation: 'Jika haus, kita butuh minuman (drink).' },
    // 3 Sukar
    { soal: 'Choose the correct sentence!', pilihan: ['I likes milk.', 'He like milk.', 'She likes milk.', 'They likes milk.'], jawaban_benar: 'She likes milk.', level: 3, explanation: 'Subjek He/She/It menggunakan "likes". I/You/We/They menggunakan "like".' },
    { soal: 'Find the odd one out (cari yang bukan bagian dari kelompoknya)!', pilihan: ['Water', 'Tea', 'Fried rice', 'Coffee'], jawaban_benar: 'Fried rice', level: 3, explanation: 'Fried rice adalah makanan, yang lain adalah minuman.' },
    { soal: 'Translate: "Budi dan Andi suka bakso."', pilihan: ['Budi and Andi likes meatball.', 'Budi and Andi like meatball.', 'Budi and Andi liking meatball.', 'Budi and Andi is like meatball.'], jawaban_benar: 'Budi and Andi like meatball.', level: 3, explanation: 'Subjek jamak (Budi and Andi = They) menggunakan "like" tanpa s.' }
  ],
  'k3-bing-02': [
    // 10 Mudah
    { soal: 'Translate: "Saya tidak suka nasi."', pilihan: ['I like rice.', 'I don\'t like rice.', 'You don\'t like rice.', 'I am not like rice.'], jawaban_benar: 'I don\'t like rice.', level: 1, explanation: 'I don\'t like = saya tidak suka.' },
    { soal: 'A: "Do you like coffee?"\nB: "No, I ___."', pilihan: ['do', 'does', 'don\'t', 'am not'], jawaban_benar: 'don\'t', level: 1, explanation: 'Jawaban negatif untuk Do you adalah No, I don\'t.' },
    { soal: '"I don\'t like spicy food." Spicy means...', pilihan: ['Manis', 'Asin', 'Pedas', 'Pahit'], jawaban_benar: 'Pedas', level: 1, explanation: 'Spicy = pedas.' },
    { soal: 'Translate: "Aku tidak suka sayur."', pilihan: ['I don\'t like fruits.', 'I don\'t like vegetables.', 'I like vegetables.', 'I don\'t like meat.'], jawaban_benar: 'I don\'t like vegetables.', level: 1, explanation: 'Sayur = vegetables.' },
    { soal: '"Fruit" in Indonesian is...', pilihan: ['Sayur', 'Daging', 'Buah-buahan', 'Susu'], jawaban_benar: 'Buah-buahan', level: 1, explanation: 'Fruit = buah.' },
    { soal: '"Meat" in Indonesian is...', pilihan: ['Sayur', 'Daging', 'Buah', 'Ikan'], jawaban_benar: 'Daging', level: 1, explanation: 'Meat = daging.' },
    { soal: 'I don\'t like ___ (ikan).', pilihan: ['Chicken', 'Beef', 'Fish', 'Egg'], jawaban_benar: 'Fish', level: 1, explanation: 'Ikan = fish.' },
    { soal: 'Translate: "Budi tidak suka susu."', pilihan: ['Budi don\'t like milk.', 'Budi doesn\'t like milk.', 'Budi not like milk.', 'Budi no like milk.'], jawaban_benar: 'Budi doesn\'t like milk.', level: 1, explanation: 'Budi (He) menggunakan "doesn\'t like".' },
    { soal: 'A: "Does she like apple?"\nB: "No, she ___."', pilihan: ['don\'t', 'doesn\'t', 'isn\'t', 'do'], jawaban_benar: 'doesn\'t', level: 1, explanation: 'Pertanyaan Does she dijawab negatif dengan No, she doesn\'t.' },
    { soal: 'Rearrange: like - I - don\'t - candy.', pilihan: ['I like don\'t candy.', 'I candy don\'t like.', 'I don\'t like candy.', 'Don\'t I like candy.'], jawaban_benar: 'I don\'t like candy.', level: 1, explanation: 'Susunan benar: I don\'t like candy.' },
    // 7 Sedang
    { soal: 'What is the opposite of "Like"?', pilihan: ['Love', 'Hate / Dislike', 'Want', 'Need'], jawaban_benar: 'Hate / Dislike', level: 2, explanation: 'Lawan kata suka (like) adalah tidak suka (dislike) atau benci (hate).' },
    { soal: 'Choose the correct sentence!', pilihan: ['They doesn\'t like bread.', 'They don\'t like bread.', 'They isn\'t like bread.', 'They don\'t likes bread.'], jawaban_benar: 'They don\'t like bread.', level: 2, explanation: 'Subjek They menggunakan don\'t like.' },
    { soal: 'Siti: "Do you like ice cream?"\nRina: "Yes, I do. But I ___ like chocolate."', pilihan: ['do', 'does', 'doesn\'t', 'don\'t'], jawaban_benar: 'don\'t', level: 2, explanation: '"But I..." diikuti oleh "don\'t" (tapi saya tidak suka cokelat).' },
    { soal: '"I don\'t like bitter medicine." Bitter means...', pilihan: ['Manis', 'Asin', 'Pedas', 'Pahit'], jawaban_benar: 'Pahit', level: 2, explanation: 'Bitter = pahit.' },
    { soal: 'Rearrange: doesn\'t - He - like - soup.', pilihan: ['He like doesn\'t soup.', 'He soup doesn\'t like.', 'He doesn\'t like soup.', 'Doesn\'t he like soup.'], jawaban_benar: 'He doesn\'t like soup.', level: 2, explanation: 'Susunan kalimat negatif: Subjek + doesn\'t + like + objek.' },
    { soal: 'Read: "Riko likes apples, but he doesn\'t like bananas."\nDoes Riko like bananas?', pilihan: ['Yes, he does.', 'No, he doesn\'t.', 'Yes, he is.', 'No, he isn\'t.'], jawaban_benar: 'No, he doesn\'t.', level: 2, explanation: 'Teks menyatakan "he doesn\'t like bananas".' },
    { soal: 'A: "What food don\'t you like?"\nB: "I ___ like broccoli."', pilihan: ['am not', 'doesn\'t', 'don\'t', 'not'], jawaban_benar: 'don\'t', level: 2, explanation: 'I berpasangan dengan don\'t.' },
    // 3 Sukar
    { soal: 'Translate into English: "Ibu saya tidak suka kopi."', pilihan: ['My mother don\'t like coffee.', 'My mother doesn\'t like coffee.', 'My mother doesn\'t likes coffee.', 'My mother not like coffee.'], jawaban_benar: 'My mother doesn\'t like coffee.', level: 3, explanation: 'My mother (She) memakai doesn\'t like (kata kerja like tidak pakai -s lagi).' },
    { soal: 'Complete the dialogue:\nTom: "___ your sister like pizza?"\nJerry: "No, she doesn\'t."', pilihan: ['Do', 'Does', 'Is', 'Are'], jawaban_benar: 'Does', level: 3, explanation: 'Pertanyaan untuk subjek she (your sister) menggunakan Does.' },
    { soal: 'Which sentence is grammatically INCORRECT (salah)?', pilihan: ['I don\'t like tea.', 'We don\'t like fish.', 'She doesn\'t like milk.', 'He don\'t like rice.'], jawaban_benar: 'He don\'t like rice.', level: 3, explanation: 'Seharusnya "He doesn\'t like".' }
  ],
  'k3-bing-03': [
    // 10 Mudah
    { soal: '"Breakfast" in Indonesian is...', pilihan: ['Makan pagi (sarapan)', 'Makan siang', 'Makan malam', 'Cemilan'], jawaban_benar: 'Makan pagi (sarapan)', level: 1, explanation: 'Breakfast = sarapan.' },
    { soal: '"Lunch" in Indonesian is...', pilihan: ['Makan pagi', 'Makan siang', 'Makan malam', 'Makan ringan'], jawaban_benar: 'Makan siang', level: 1, explanation: 'Lunch = makan siang.' },
    { soal: '"Dinner" in Indonesian is...', pilihan: ['Sarapan', 'Makan siang', 'Makan malam', 'Makan sahur'], jawaban_benar: 'Makan malam', level: 1, explanation: 'Dinner = makan malam.' },
    { soal: 'I have breakfast in the...', pilihan: ['Morning', 'Afternoon', 'Evening', 'Night'], jawaban_benar: 'Morning', level: 1, explanation: 'Sarapan dilakukan di pagi hari (morning).' },
    { soal: 'I have lunch in the...', pilihan: ['Morning', 'Afternoon', 'Evening', 'Night'], jawaban_benar: 'Afternoon', level: 1, explanation: 'Makan siang dilakukan di siang hari (afternoon).' },
    { soal: 'Translate: "Saya sarapan ayam goreng."', pilihan: ['I have fried chicken for lunch.', 'I have fried chicken for breakfast.', 'I have fried chicken for dinner.', 'I make fried chicken.'], jawaban_benar: 'I have fried chicken for breakfast.', level: 1, explanation: 'Sarapan = for breakfast.' },
    { soal: 'A: "What do you have for dinner?"\nB: "I have ___." (Nasi goreng)', pilihan: ['Fried chicken', 'Fried egg', 'Fried rice', 'Noodles'], jawaban_benar: 'Fried rice', level: 1, explanation: 'Nasi goreng = fried rice.' },
    { soal: '"Meal" in Indonesian means...', pilihan: ['Minuman', 'Waktu makan / Hidangan', 'Daging', 'Dapur'], jawaban_benar: 'Waktu makan / Hidangan', level: 1, explanation: 'Meal berarti makanan/hidangan pada waktu tertentu.' },
    { soal: 'Translate: "Aku makan malam jam 7."', pilihan: ['I have breakfast at 7.', 'I have lunch at 7.', 'I have dinner at 7.', 'I go to sleep at 7.'], jawaban_benar: 'I have dinner at 7.', level: 1, explanation: 'Makan malam = have dinner.' },
    { soal: 'Usually, people eat ___ times a day. (Biasanya orang makan ___ kali sehari)', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Three', level: 1, explanation: 'Umumnya makan 3 kali sehari (breakfast, lunch, dinner).' },
    // 7 Sedang
    { soal: 'Read: "Every morning, I eat bread and drink milk."\nWhat does he have for breakfast?', pilihan: ['Bread and tea', 'Rice and milk', 'Bread and milk', 'Cake and water'], jawaban_benar: 'Bread and milk', level: 2, explanation: 'Teks menyebutkan "eat bread and drink milk" pada pagi hari.' },
    { soal: 'Rearrange these words: for - lunch - have - I - soup.', pilihan: ['I have lunch for soup.', 'I have soup for lunch.', 'For soup I have lunch.', 'Soup have I for lunch.'], jawaban_benar: 'I have soup for lunch.', level: 2, explanation: 'Susunan benar: I have soup for lunch (Saya makan siang pakai sup).' },
    { soal: 'At 1:00 PM (jam 1 siang), I usually have...', pilihan: ['Breakfast', 'Lunch', 'Dinner', 'Supper'], jawaban_benar: 'Lunch', level: 2, explanation: 'Jam 1 siang adalah waktunya makan siang (lunch).' },
    { soal: 'At 7:00 AM (jam 7 pagi), I usually have...', pilihan: ['Breakfast', 'Lunch', 'Dinner', 'Snack'], jawaban_benar: 'Breakfast', level: 2, explanation: 'Jam 7 pagi adalah waktunya sarapan (breakfast).' },
    { soal: 'Translate to English: "Ibuku memasak ikan goreng untuk makan malam."', pilihan: ['My mother cooks fried fish for dinner.', 'My mother cooks fried chicken for lunch.', 'My mother cooks fried fish for breakfast.', 'My mother eats fish for dinner.'], jawaban_benar: 'My mother cooks fried fish for dinner.', level: 2, explanation: 'Memasak = cooks, ikan goreng = fried fish, untuk makan malam = for dinner.' },
    { soal: 'What is the meaning of "Snack"?', pilihan: ['Makan pagi', 'Makan siang', 'Makan malam', 'Makanan ringan / Cemilan'], jawaban_benar: 'Makanan ringan / Cemilan', level: 2, explanation: 'Snack adalah kudapan atau makanan ringan.' },
    { soal: 'A: "___ do you have for breakfast?"\nB: "I have an egg."', pilihan: ['Who', 'What', 'Where', 'When'], jawaban_benar: 'What', level: 2, explanation: '"What" digunakan untuk menanyakan benda (makanan apa).' },
    // 3 Sukar
    { soal: 'Choose the correct preposition!\n"I have dinner ___ the evening."', pilihan: ['on', 'at', 'in', 'for'], jawaban_benar: 'in', level: 3, explanation: 'Waktu bagian hari menggunakan "in" (in the morning, in the afternoon, in the evening).' },
    { soal: 'Complete the dialogue:\nSiti: "Does your father drink coffee for breakfast?"\nAni: "Yes, ___."', pilihan: ['he do', 'he does', 'he is', 'she does'], jawaban_benar: 'he does', level: 3, explanation: 'Pertanyaan "Does your father..." (He) dijawab dengan "Yes, he does".' },
    { soal: 'Read the schedule:\n06.00 AM : Bread & Milk\n01.00 PM : Fried Rice\n07.00 PM : Soup\nWhat does he have for LUNCH?', pilihan: ['Bread', 'Milk', 'Fried Rice', 'Soup'], jawaban_benar: 'Fried Rice', level: 3, explanation: 'Lunch dilakukan siang hari (01.00 PM), yaitu Fried Rice.' }
  ],
  'k3-bing-04': [
    // 10 Mudah
    { soal: '"Swimming" in Indonesian is...', pilihan: ['Berlari', 'Berenang', 'Membaca', 'Menyanyi'], jawaban_benar: 'Berenang', level: 1, explanation: 'Swimming = berenang.' },
    { soal: '"Reading" in Indonesian is...', pilihan: ['Membaca', 'Menulis', 'Menggambar', 'Memasak'], jawaban_benar: 'Membaca', level: 1, explanation: 'Reading = membaca.' },
    { soal: '"Singing" in Indonesian is...', pilihan: ['Menari', 'Menyanyi', 'Melompat', 'Bersepeda'], jawaban_benar: 'Menyanyi', level: 1, explanation: 'Singing = menyanyi.' },
    { soal: '"Dancing" in Indonesian is...', pilihan: ['Menyanyi', 'Menari', 'Memasak', 'Membaca'], jawaban_benar: 'Menari', level: 1, explanation: 'Dancing = menari.' },
    { soal: '"Playing football" means...', pilihan: ['Bermain bulu tangkis', 'Bermain basket', 'Bermain sepak bola', 'Bermain catur'], jawaban_benar: 'Bermain sepak bola', level: 1, explanation: 'Football = sepak bola.' },
    { soal: 'A: "Do you like swimming?"\nB: "Yes, I ___."', pilihan: ['do', 'does', 'don\'t', 'am'], jawaban_benar: 'do', level: 1, explanation: 'Pertanyaan Do you dijawab Yes, I do.' },
    { soal: 'My hobby is ___. (Bersepeda)', pilihan: ['Reading', 'Singing', 'Cycling / Riding a bike', 'Cooking'], jawaban_benar: 'Cycling / Riding a bike', level: 1, explanation: 'Bersepeda adalah cycling atau riding a bike.' },
    { soal: '"Cooking" means...', pilihan: ['Memasak', 'Menulis', 'Memancing', 'Berenang'], jawaban_benar: 'Memasak', level: 1, explanation: 'Cooking = memasak.' },
    { soal: 'A: "What is your hobby?"\nB: "My hobby is ___." (Menggambar)', pilihan: ['Dancing', 'Drawing', 'Singing', 'Running'], jawaban_benar: 'Drawing', level: 1, explanation: 'Menggambar = drawing.' },
    { soal: 'Translate: "Saya suka bermain bulu tangkis."', pilihan: ['I like playing football.', 'I like playing basketball.', 'I like playing badminton.', 'I like swimming.'], jawaban_benar: 'I like playing badminton.', level: 1, explanation: 'Bulu tangkis = badminton.' },
    // 7 Sedang
    { soal: 'Rearrange these words: like - Does - she - cooking - ?', pilihan: ['Does like she cooking?', 'Does she like cooking?', 'She does like cooking?', 'Cooking does she like?'], jawaban_benar: 'Does she like cooking?', level: 2, explanation: 'Kalimat tanya: Does + S + like + V-ing?' },
    { soal: 'If you want to read books, you need a...', pilihan: ['Bicycle', 'Book', 'Ball', 'Pen'], jawaban_benar: 'Book', level: 2, explanation: 'Membaca butuh buku (book).' },
    { soal: 'If your hobby is playing football, you need a...', pilihan: ['Book', 'Bicycle', 'Ball', 'Pencil'], jawaban_benar: 'Ball', level: 2, explanation: 'Sepak bola butuh bola (ball).' },
    { soal: 'Read: "Anton likes running and playing football. He doesn\'t like reading."\nDoes Anton like sports?', pilihan: ['Yes, he does.', 'No, he doesn\'t.', 'Yes, he is.', 'No, he isn\'t.'], jawaban_benar: 'Yes, he does.', level: 2, explanation: 'Running dan football adalah olahraga (sports).' },
    { soal: 'Translate: "Hobi mereka adalah berenang."', pilihan: ['Their hobby is swimming.', 'My hobby is swimming.', 'His hobby is swimming.', 'Our hobby is swimming.'], jawaban_benar: 'Their hobby is swimming.', level: 2, explanation: 'Mereka (kepunyaan) = Their.' },
    { soal: 'I like ___, I want to be a singer. (penyanyi)', pilihan: ['Dancing', 'Singing', 'Drawing', 'Cooking'], jawaban_benar: 'Singing', level: 2, explanation: 'Penyanyi (singer) hobinya menyanyi (singing).' },
    { soal: 'A: "___ do you like playing football?"\nB: "Because it makes me healthy."', pilihan: ['What', 'Where', 'Why', 'Who'], jawaban_benar: 'Why', level: 2, explanation: 'Because (karena) menjawab pertanyaan Why (mengapa).' },
    // 3 Sukar
    { soal: 'Choose the grammatically correct sentence!', pilihan: ['I likes reading books.', 'She like swimming.', 'We like playing badminton.', 'He do like cooking.'], jawaban_benar: 'We like playing badminton.', level: 3, explanation: 'Subjek We menggunakan "like". She/He menggunakan "likes".' },
    { soal: 'Read the text:\n"Siti likes dancing. Dayu likes reading. Beni likes swimming."\nWho likes to go to the pool (kolam renang)?', pilihan: ['Siti', 'Dayu', 'Beni', 'None of them'], jawaban_benar: 'Beni', level: 3, explanation: 'Beni likes swimming, jadi ia yang pergi ke kolam renang.' },
    { soal: 'What is the English word for "Memancing"?', pilihan: ['Fishes', 'Fishing', 'Fisherman', 'Fished'], jawaban_benar: 'Fishing', level: 3, explanation: 'Hobi memancing disebut fishing.' }
  ],
  'k3-bing-05': [
    // 10 Mudah
    { soal: '"Sunday" in Indonesian is...', pilihan: ['Senin', 'Rabu', 'Jumat', 'Minggu'], jawaban_benar: 'Minggu', level: 1, explanation: 'Sunday = Minggu.' },
    { soal: '"Monday" in Indonesian is...', pilihan: ['Senin', 'Selasa', 'Kamis', 'Sabtu'], jawaban_benar: 'Senin', level: 1, explanation: 'Monday = Senin.' },
    { soal: '"Friday" in Indonesian is...', pilihan: ['Kamis', 'Jumat', 'Sabtu', 'Minggu'], jawaban_benar: 'Jumat', level: 1, explanation: 'Friday = Jumat.' },
    { soal: '"Saturday" in Indonesian is...', pilihan: ['Selasa', 'Rabu', 'Kamis', 'Sabtu'], jawaban_benar: 'Sabtu', level: 1, explanation: 'Saturday = Sabtu.' },
    { soal: 'What day comes after Monday?', pilihan: ['Sunday', 'Tuesday', 'Wednesday', 'Friday'], jawaban_benar: 'Tuesday', level: 1, explanation: 'Setelah Senin (Monday) adalah Selasa (Tuesday).' },
    { soal: 'We do not go to school on...', pilihan: ['Monday', 'Wednesday', 'Friday', 'Sunday'], jawaban_benar: 'Sunday', level: 1, explanation: 'Kita libur sekolah pada hari Minggu (Sunday).' },
    { soal: 'Translate: "Saya bermain sepeda pada hari Minggu."', pilihan: ['I ride a bike on Monday.', 'I ride a bike on Sunday.', 'I play football on Sunday.', 'I ride a bike on Friday.'], jawaban_benar: 'I ride a bike on Sunday.', level: 1, explanation: 'Bermain sepeda = ride a bike, hari Minggu = on Sunday.' },
    { soal: 'Today is Tuesday. Tomorrow is... (Besok adalah...)', pilihan: ['Monday', 'Wednesday', 'Thursday', 'Friday'], jawaban_benar: 'Wednesday', level: 1, explanation: 'Setelah Selasa (Tuesday) adalah Rabu (Wednesday).' },
    { soal: 'Today is Friday. Yesterday was... (Kemarin adalah...)', pilihan: ['Thursday', 'Wednesday', 'Saturday', 'Sunday'], jawaban_benar: 'Thursday', level: 1, explanation: 'Sebelum Jumat (Friday) adalah Kamis (Thursday).' },
    { soal: '"Riding a bike" means...', pilihan: ['Bermain bola', 'Membaca buku', 'Bersepeda', 'Berenang'], jawaban_benar: 'Bersepeda', level: 1, explanation: 'Riding a bike = mengendarai sepeda.' },
    // 7 Sedang
    { soal: 'How many days are there in a week?', pilihan: ['Five', 'Six', 'Seven', 'Eight'], jawaban_benar: 'Seven', level: 2, explanation: 'Dalam seminggu ada 7 hari.' },
    { soal: 'The days of the weekend (akhir pekan) are...', pilihan: ['Monday and Tuesday', 'Friday and Saturday', 'Saturday and Sunday', 'Sunday and Monday'], jawaban_benar: 'Saturday and Sunday', level: 2, explanation: 'Akhir pekan adalah Sabtu dan Minggu.' },
    { soal: 'What preposition do we use before days? "___ Monday"', pilihan: ['in', 'on', 'at', 'to'], jawaban_benar: 'on', level: 2, explanation: 'Nama hari selalu didahului preposisi "on" (on Monday).' },
    { soal: 'Rearrange these letters: S - T - U - Y - D - E - A', pilihan: ['SUNDAY', 'TUESDAY', 'SATURDAY', 'THURSDAY'], jawaban_benar: 'TUESDAY', level: 2, explanation: 'Membentuk kata TUESDAY (Selasa).' },
    { soal: 'Read: "I play football on Monday and Wednesday. I go swimming on Friday."\nHow many days does he play football?', pilihan: ['One day', 'Two days', 'Three days', 'Four days'], jawaban_benar: 'Two days', level: 2, explanation: 'Dia bermain bola pada Senin dan Rabu (2 hari).' },
    { soal: 'If yesterday was Wednesday, what day is tomorrow?', pilihan: ['Thursday', 'Friday', 'Saturday', 'Sunday'], jawaban_benar: 'Friday', level: 2, explanation: 'Kemarin Rabu, berarti hari ini Kamis. Besok adalah Jumat (Friday).' },
    { soal: 'Translate: "Budi pergi berenang pada hari Sabtu."', pilihan: ['Budi goes swimming on Sunday.', 'Budi goes swimming on Saturday.', 'Budi goes to school on Saturday.', 'Budi plays football on Saturday.'], jawaban_benar: 'Budi goes swimming on Saturday.', level: 2, explanation: 'Pergi berenang = goes swimming. Hari Sabtu = on Saturday.' },
    // 3 Sukar
    { soal: 'Which list of days is in the correct order?', pilihan: ['Monday, Wednesday, Tuesday, Thursday', 'Friday, Saturday, Sunday, Monday', 'Sunday, Monday, Friday, Tuesday', 'Thursday, Tuesday, Wednesday, Friday'], jawaban_benar: 'Friday, Saturday, Sunday, Monday', level: 3, explanation: 'Urutan yang benar (meski dimulai dari Jumat) adalah Jumat, Sabtu, Minggu, Senin.' },
    { soal: 'Read the text:\n"On Monday and Tuesday I study Math. On Wednesday I study English. On Thursday and Friday I study Science."\nWhat does he study exactly after he studies English?', pilihan: ['Math', 'Science', 'English', 'History'], jawaban_benar: 'Science', level: 3, explanation: 'Setelah hari Rabu (English) adalah Kamis (Science).' },
    { soal: 'Translate the question: "Hari apa ini?"', pilihan: ['What day is it today?', 'What time is it?', 'When is your birthday?', 'How are you today?'], jawaban_benar: 'What day is it today?', level: 3, explanation: '"What day is it today?" digunakan menanyakan hari ini hari apa.' }
  ],
  'k3-bing-06': [
    // 10 Mudah
    { soal: '"Library" in Indonesian is...', pilihan: ['Kantin', 'Perpustakaan', 'Kelas', 'Toilet'], jawaban_benar: 'Perpustakaan', level: 1, explanation: 'Library = perpustakaan.' },
    { soal: '"Canteen" in Indonesian is...', pilihan: ['Kantin', 'Kantor guru', 'Lapangan', 'Taman'], jawaban_benar: 'Kantin', level: 1, explanation: 'Canteen = kantin (tempat makan).' },
    { soal: '"Classroom" in Indonesian is...', pilihan: ['Ruang guru', 'Ruang kelas', 'UKS', 'Gudang'], jawaban_benar: 'Ruang kelas', level: 1, explanation: 'Classroom = ruang kelas.' },
    { soal: '"School yard" in Indonesian is...', pilihan: ['Lapangan sekolah', 'Toilet', 'Kantin', 'Perpustakaan'], jawaban_benar: 'Lapangan sekolah', level: 1, explanation: 'School yard / playground = lapangan atau halaman sekolah.' },
    { soal: '"Teachers\' room" in Indonesian is...', pilihan: ['Ruang kepala sekolah', 'Ruang kelas', 'Ruang guru', 'Perpustakaan'], jawaban_benar: 'Ruang guru', level: 1, explanation: 'Teachers\' room = ruang guru.' },
    { soal: 'Where do you read books at school?', pilihan: ['In the canteen', 'In the library', 'In the toilet', 'In the school yard'], jawaban_benar: 'In the library', level: 1, explanation: 'Kita membaca buku di perpustakaan (library).' },
    { soal: 'Where do you eat lunch at school?', pilihan: ['In the classroom', 'In the library', 'In the canteen', 'In the teachers\' room'], jawaban_benar: 'In the canteen', level: 1, explanation: 'Kita makan di kantin (canteen).' },
    { soal: 'A: "Is it the library?"\nB: "Yes, ___."', pilihan: ['it is', 'it isn\'t', 'I am', 'it does'], jawaban_benar: 'it is', level: 1, explanation: 'Pertanyaan "Is it..." dijawab dengan "Yes, it is".' },
    { soal: 'A: "Is it the canteen?"\nB: "No, ___."', pilihan: ['it is', 'it isn\'t', 'it does', 'it don\'t'], jawaban_benar: 'it isn\'t', level: 1, explanation: 'Jawaban negatif adalah "No, it isn\'t".' },
    { soal: 'Where do you play football at school?', pilihan: ['In the library', 'In the classroom', 'In the school yard', 'In the toilet'], jawaban_benar: 'In the school yard', level: 1, explanation: 'Kita bermain di lapangan sekolah (school yard).' },
    // 7 Sedang
    { soal: 'Translate: "Itu adalah perpustakaan."', pilihan: ['That is a canteen.', 'This is a library.', 'That is the library.', 'Where is the library?'], jawaban_benar: 'That is the library.', level: 2, explanation: 'Itu = That, perpustakaan = the library.' },
    { soal: 'Rearrange these words: the - is - Where - canteen - ?', pilihan: ['Where the canteen is?', 'Is the canteen where?', 'Where is the canteen?', 'The canteen is where?'], jawaban_benar: 'Where is the canteen?', level: 2, explanation: 'Susunan kalimat tanya tempat: Where + is + subjek.' },
    { soal: 'Students study and listen to the teacher in the...', pilihan: ['Canteen', 'Library', 'Classroom', 'School yard'], jawaban_benar: 'Classroom', level: 2, explanation: 'Belajar dan mendengarkan guru dilakukan di ruang kelas (classroom).' },
    { soal: 'Look at the sign "TOILET". What place is it?', pilihan: ['Kantin', 'Ruang kelas', 'Kamar mandi / WC', 'Perpustakaan'], jawaban_benar: 'Kamar mandi / WC', level: 2, explanation: 'Toilet = kamar kecil / WC.' },
    { soal: 'The place where sick students can rest is the...', pilihan: ['Library', 'School yard', 'UKS (School clinic)', 'Canteen'], jawaban_benar: 'UKS (School clinic)', level: 2, explanation: 'Siswa yang sakit istirahat di UKS (klinik sekolah).' },
    { soal: 'A: "___ is the library?"\nB: "It is beside the classroom."', pilihan: ['What', 'Who', 'When', 'Where'], jawaban_benar: 'Where', level: 2, explanation: '"Where" digunakan untuk menanyakan tempat (di mana).' },
    { soal: 'What do you say if you want to go to the toilet?', pilihan: ['May I go to the library, please?', 'May I go to the toilet, please?', 'Where is the canteen?', 'Is it the toilet?'], jawaban_benar: 'May I go to the toilet, please?', level: 2, explanation: 'Meminta izin ke toilet: May I go to the toilet, please?' },
    // 3 Sukar
    { soal: 'Read the text:\n"My school is big. The library is beside the teachers\' room. The canteen is behind the classroom."\nWhere is the library?', pilihan: ['Behind the classroom', 'Beside the teachers\' room', 'In the school yard', 'Beside the canteen'], jawaban_benar: 'Beside the teachers\' room', level: 3, explanation: 'Teks menyatakan: "The library is beside the teachers\' room".' },
    { soal: 'What does "beside" mean?', pilihan: ['Di depan', 'Di belakang', 'Di dalam', 'Di samping / bersebelahan'], jawaban_benar: 'Di samping / bersebelahan', level: 3, explanation: 'Beside = di samping.' },
    { soal: 'Which sentence is grammatically INCORRECT?', pilihan: ['The students are in the classroom.', 'The teacher is in the library.', 'She are in the canteen.', 'Where is the school yard?'], jawaban_benar: 'She are in the canteen.', level: 3, explanation: 'Subjek "She" seharusnya berpasangan dengan "is" (She is in the canteen).' }
  ],
  'k3-bing-07': [
    // 10 Mudah
    { soal: '"She is in the library." What does "She" mean?', pilihan: ['Saya', 'Dia (laki-laki)', 'Dia (perempuan)', 'Mereka'], jawaban_benar: 'Dia (perempuan)', level: 1, explanation: 'She adalah kata ganti untuk dia perempuan.' },
    { soal: '"He is in the canteen." What does "He" mean?', pilihan: ['Dia (perempuan)', 'Dia (laki-laki)', 'Kami', 'Kamu'], jawaban_benar: 'Dia (laki-laki)', level: 1, explanation: 'He adalah kata ganti untuk dia laki-laki.' },
    { soal: '"They are in the school yard." What does "They" mean?', pilihan: ['Saya', 'Kita', 'Mereka', 'Dia'], jawaban_benar: 'Mereka', level: 1, explanation: 'They = mereka.' },
    { soal: 'A: "Where is Budi?"\nB: "___ is in the classroom."', pilihan: ['He', 'She', 'They', 'We'], jawaban_benar: 'He', level: 1, explanation: 'Budi adalah laki-laki, jadi pakai He.' },
    { soal: 'A: "Where is Siti?"\nB: "___ is in the library."', pilihan: ['He', 'She', 'It', 'I'], jawaban_benar: 'She', level: 1, explanation: 'Siti adalah perempuan, jadi pakai She.' },
    { soal: 'Where are Budi and Andi? "___ are in the canteen."', pilihan: ['He', 'She', 'They', 'We'], jawaban_benar: 'They', level: 1, explanation: 'Budi dan Andi lebih dari satu orang (mereka), jadi pakai They.' },
    { soal: '"We are in the library." What does "We" mean?', pilihan: ['Mereka', 'Kami / Kita', 'Kamu', 'Dia'], jawaban_benar: 'Kami / Kita', level: 1, explanation: 'We = kami atau kita.' },
    { soal: 'Pasangan to be untuk subjek "He" adalah...', pilihan: ['am', 'is', 'are', 'do'], jawaban_benar: 'is', level: 1, explanation: 'He is.' },
    { soal: 'Pasangan to be untuk subjek "They" adalah...', pilihan: ['am', 'is', 'are', 'does'], jawaban_benar: 'are', level: 1, explanation: 'They are.' },
    { soal: 'Translate: "Dia (perempuan) ada di kantin."', pilihan: ['He is in the canteen.', 'She is in the canteen.', 'They are in the canteen.', 'I am in the canteen.'], jawaban_benar: 'She is in the canteen.', level: 1, explanation: 'Dia perempuan = She is.' },
    // 7 Sedang
    { soal: 'Rearrange these words: library - He - in - is - the.', pilihan: ['He in the library is.', 'The library is in he.', 'He is in the library.', 'In the library he is.'], jawaban_benar: 'He is in the library.', level: 2, explanation: 'Susunan: Subjek + to be + Keterangan tempat.' },
    { soal: 'A: "Are they in the classroom?"\nB: "Yes, ___."', pilihan: ['they are', 'they aren\'t', 'we are', 'he is'], jawaban_benar: 'they are', level: 2, explanation: 'Pertanyaan "Are they..." dijawab positif "Yes, they are".' },
    { soal: 'A: "Is she in the canteen?"\nB: "No, ___."', pilihan: ['she is', 'she isn\'t', 'he isn\'t', 'they aren\'t'], jawaban_benar: 'she isn\'t', level: 2, explanation: 'Pertanyaan "Is she..." dijawab negatif "No, she isn\'t".' },
    { soal: 'My friends and I ___ in the school yard.', pilihan: ['am', 'is', 'are', 'was'], jawaban_benar: 'are', level: 2, explanation: '"My friends and I" sama dengan "We", maka to be-nya adalah "are".' },
    { soal: 'Tono ___ in the library. He is reading a book.', pilihan: ['am', 'is', 'are', 'be'], jawaban_benar: 'is', level: 2, explanation: 'Tono (He) menggunakan "is".' },
    { soal: 'Translate: "Di manakah mereka?"', pilihan: ['Where is he?', 'Where are you?', 'Where are they?', 'Who are they?'], jawaban_benar: 'Where are they?', level: 2, explanation: 'Di mana = Where, mereka = they. Where are they?' },
    { soal: 'Read: "Siti is not in the classroom. She is in the library."\nWhere is Siti?', pilihan: ['In the classroom', 'In the canteen', 'In the library', 'At home'], jawaban_benar: 'In the library', level: 2, explanation: 'Teks menyatakan "She is in the library".' },
    // 3 Sukar
    { soal: 'Choose the grammatically INCORRECT sentence!', pilihan: ['We are in the canteen.', 'She is in the library.', 'They is in the classroom.', 'He is in the school yard.'], jawaban_benar: 'They is in the classroom.', level: 3, explanation: 'Subjek "They" seharusnya menggunakan "are", bukan "is".' },
    { soal: 'Read the dialogue:\nMom: "Where are Budi and Tono?"\nAyu: "They are in the school yard. They are playing football."\nWhat are Budi and Tono doing?', pilihan: ['Reading books', 'Eating in the canteen', 'Sleeping', 'Playing football'], jawaban_benar: 'Playing football', level: 3, explanation: 'Ayu berkata "They are playing football".' },
    { soal: 'Replace the underlined words with a pronoun (kata ganti)!\n"__Mr. Anton__ is in the teachers\' room."', pilihan: ['She', 'He', 'They', 'We'], jawaban_benar: 'He', level: 3, explanation: 'Mr. Anton (Bapak Anton) adalah laki-laki tunggal, jadi diganti "He".' }
  ],
  'k3-bing-08': [
    // 10 Mudah
    { soal: '"Let\'s" in Indonesian means...', pilihan: ['Jangan', 'Ayo / Mari', 'Berhenti', 'Tunggu'], jawaban_benar: 'Ayo / Mari', level: 1, explanation: '"Let\'s" (Let us) adalah kata ajakan.' },
    { soal: 'Translate: "Ayo bermain bola!"', pilihan: ['Let\'s play football!', 'Let\'s go home!', 'Do you like football?', 'I play football.'], jawaban_benar: 'Let\'s play football!', level: 1, explanation: 'Ayo = Let\'s, bermain bola = play football.' },
    { soal: 'Translate: "Ayo membaca buku!"', pilihan: ['Let\'s write a book!', 'Let\'s read a book!', 'Let\'s buy a book!', 'Let\'s open the door!'], jawaban_benar: 'Let\'s read a book!', level: 1, explanation: 'Membaca buku = read a book.' },
    { soal: 'A: "Let\'s go to the canteen!"\nWhat does A want to do?', pilihan: ['Membaca buku', 'Pergi ke kantin', 'Bermain bola', 'Pulang ke rumah'], jawaban_benar: 'Pergi ke kantin', level: 1, explanation: 'Go to the canteen = pergi ke kantin.' },
    { soal: '"Let\'s play ping pong!" What sport is it?', pilihan: ['Bulu tangkis', 'Sepak bola', 'Tenis meja (ping pong)', 'Berenang'], jawaban_benar: 'Tenis meja (ping pong)', level: 1, explanation: 'Ping pong = tenis meja.' },
    { soal: 'If your friend says "Let\'s play football!", and you agree (setuju), you say...', pilihan: ['No, I don\'t.', 'I am sorry.', 'OK, let\'s go!', 'Goodbye.'], jawaban_benar: 'OK, let\'s go!', level: 1, explanation: '"OK, let\'s go!" adalah respon persetujuan.' },
    { soal: 'Translate: "Ayo pulang!"', pilihan: ['Let\'s go to school!', 'Let\'s go home!', 'Let\'s play!', 'Let\'s eat!'], jawaban_benar: 'Let\'s go home!', level: 1, explanation: 'Pulang = go home.' },
    { soal: '"Let\'s wash our hands." What do we wash?', pilihan: ['Muka', 'Kaki', 'Tangan', 'Rambut'], jawaban_benar: 'Tangan', level: 1, explanation: 'Hands = tangan.' },
    { soal: 'Translate: "Ayo berenang!"', pilihan: ['Let\'s run!', 'Let\'s go swimming!', 'Let\'s play basketball!', 'Let\'s read!'], jawaban_benar: 'Let\'s go swimming!', level: 1, explanation: 'Berenang = go swimming.' },
    { soal: 'A: "Let\'s eat in the canteen."\nB: "Sorry, I am full." (Kenyang)\nDoes B want to eat?', pilihan: ['Yes', 'No', 'Maybe', 'I don\'t know'], jawaban_benar: 'No', level: 1, explanation: 'B menolak (Sorry) karena sudah kenyang.' },
    // 7 Sedang
    { soal: 'Rearrange these words: library - go - the - to - Let\'s.', pilihan: ['Go let\'s to the library.', 'Let\'s go to the library.', 'The library let\'s go to.', 'Let\'s to the library go.'], jawaban_benar: 'Let\'s go to the library.', level: 2, explanation: 'Susunan kalimat ajakan: Let\'s + verb + keterangan tempat.' },
    { soal: 'Which one is an expression of invitation (kalimat ajakan)?', pilihan: ['I am eating an apple.', 'Do you like apples?', 'Let\'s eat the apples!', 'He doesn\'t like apples.'], jawaban_benar: 'Let\'s eat the apples!', level: 2, explanation: 'Ajakan ditandai dengan awalan "Let\'s".' },
    { soal: 'A: "I am thirsty." (Haus)\nB: "Let\'s ___"', pilihan: ['eat some cake.', 'drink some water.', 'read a book.', 'play football.'], jawaban_benar: 'drink some water.', level: 2, explanation: 'Jika haus, ajakannya adalah minum air.' },
    { soal: 'A: "I am hungry." (Lapar)\nB: "Let\'s go to the ___."', pilihan: ['Library', 'Toilet', 'Canteen', 'School yard'], jawaban_benar: 'Canteen', level: 2, explanation: 'Jika lapar, tempat yang dituju adalah kantin.' },
    { soal: '"Let\'s clean the classroom!" means...', pilihan: ['Ayo bermain di kelas!', 'Ayo lari dari kelas!', 'Ayo bersihkan ruang kelas!', 'Ayo tidur di kelas!'], jawaban_benar: 'Ayo bersihkan ruang kelas!', level: 2, explanation: 'Clean = membersihkan.' },
    { soal: 'If you disagree (menolak dengan sopan), you can say...', pilihan: ['Yes, let\'s go!', 'OK!', 'I am sorry, I can\'t.', 'Good morning.'], jawaban_benar: 'I am sorry, I can\'t.', level: 2, explanation: 'Menolak dengan sopan: "Maaf, aku tidak bisa".' },
    { soal: 'Translate: "Ayo bermain bulu tangkis!"', pilihan: ['Let\'s play tennis!', 'Let\'s play badminton!', 'Let\'s play ping pong!', 'Let\'s play football!'], jawaban_benar: 'Let\'s play badminton!', level: 2, explanation: 'Bulu tangkis = badminton.' },
    // 3 Sukar
    { soal: 'Read the dialogue:\nTom: "Let\'s play football in the yard!"\nJerry: "I am sorry, my leg hurts."\nWhy does Jerry refuse (menolak)?', pilihan: ['Because he likes football', 'Because he is sleepy', 'Because his leg hurts (kakinya sakit)', 'Because he wants to read'], jawaban_benar: 'Because his leg hurts (kakinya sakit)', level: 3, explanation: 'Jerry berkata "my leg hurts" (kakiku sakit).' },
    { soal: 'What does "Let\'s" stand for (kepanjangan dari apa)?', pilihan: ['Let is', 'Let us', 'Let are', 'Let am'], jawaban_benar: 'Let us', level: 3, explanation: '"Let\'s" adalah kependekan dari "Let us" (Biarkan kami / Ayo kita).' },
    { soal: 'Choose the correct response to complete the dialogue:\nTeacher: "The class is dirty."\nStudent: "___"', pilihan: ['Let\'s make it dirty!', 'Let\'s clean it up!', 'Let\'s go home!', 'Let\'s play!'], jawaban_benar: 'Let\'s clean it up!', level: 3, explanation: 'Jika kelas kotor (dirty), maka tindakan yang tepat adalah mengajaknya membersihkan (clean it up).' }
  ],
  'k3-bing-09': [
    // 10 Mudah
    { soal: '"After" in Indonesian is...', pilihan: ['Sebelum', 'Sesudah', 'Pagi', 'Malam'], jawaban_benar: 'Sesudah', level: 1, explanation: 'After = sesudah / setelah.' },
    { soal: '"Before" in Indonesian is...', pilihan: ['Sesudah', 'Kemarin', 'Sebelum', 'Besok'], jawaban_benar: 'Sebelum', level: 1, explanation: 'Before = sebelum.' },
    { soal: 'Translate: "I go to school after breakfast."', pilihan: ['Saya pergi sekolah setelah sarapan.', 'Saya pergi sekolah sebelum sarapan.', 'Saya sarapan setelah sekolah.', 'Saya tidak pergi sekolah.'], jawaban_benar: 'Saya pergi sekolah setelah sarapan.', level: 1, explanation: 'After = setelah. Jadi pergi ke sekolah dilakukan sesudah sarapan.' },
    { soal: 'Translate: "I wash my hands before eating."', pilihan: ['Saya cuci tangan setelah makan.', 'Saya cuci tangan sebelum makan.', 'Saya makan sebelum cuci tangan.', 'Saya makan dan cuci tangan.'], jawaban_benar: 'Saya cuci tangan sebelum makan.', level: 1, explanation: 'Before eating = sebelum makan.' },
    { soal: 'What do you do BEFORE sleeping?', pilihan: ['Wake up', 'Go to school', 'Brush my teeth', 'Have lunch'], jawaban_benar: 'Brush my teeth', level: 1, explanation: 'Sebelum tidur kita harus menggosok gigi.' },
    { soal: 'What do you do AFTER waking up?', pilihan: ['Sleep', 'Take a bath', 'Go home', 'Have dinner'], jawaban_benar: 'Take a bath', level: 1, explanation: 'Setelah bangun tidur pagi, biasanya kita mandi.' },
    { soal: 'A: "Do you play after school?"\nB: "Yes, I ___."', pilihan: ['do', 'does', 'am', 'play'], jawaban_benar: 'do', level: 1, explanation: 'Pertanyaan Do dijawab Yes, I do.' },
    { soal: '"I do my homework after dinner." What does he do after dinner?', pilihan: ['Goes to sleep', 'Watches TV', 'Does his homework', 'Plays football'], jawaban_benar: 'Does his homework', level: 1, explanation: 'Dia mengerjakan PR (homework).' },
    { soal: 'Monday comes ___ Sunday.', pilihan: ['Before', 'After', 'On', 'In'], jawaban_benar: 'After', level: 1, explanation: 'Senin datang setelah Minggu.' },
    { soal: 'Friday comes ___ Saturday.', pilihan: ['Before', 'After', 'On', 'At'], jawaban_benar: 'Before', level: 1, explanation: 'Jumat datang sebelum Sabtu.' },
    // 7 Sedang
    { soal: 'Read: "I take a bath before having breakfast."\nWhich activity is done FIRST (lebih dulu)?', pilihan: ['Taking a bath', 'Having breakfast', 'Going to school', 'Sleeping'], jawaban_benar: 'Taking a bath', level: 2, explanation: 'Mandi "sebelum" sarapan. Berarti mandi duluan.' },
    { soal: 'Read: "I play football after school."\nWhich activity is done LAST (belakangan)?', pilihan: ['School', 'Playing football', 'Breakfast', 'Waking up'], jawaban_benar: 'Playing football', level: 2, explanation: 'Bermain bola "setelah" sekolah. Berarti sekolah duluan, main bola belakangan.' },
    { soal: 'Rearrange: hands - your - eating - wash - before.', pilihan: ['Eating before wash your hands.', 'Wash your hands before eating.', 'Before wash your hands eating.', 'Your hands wash before eating.'], jawaban_benar: 'Wash your hands before eating.', level: 2, explanation: 'Perintah: Cucilah tanganmu sebelum makan.' },
    { soal: 'I always pray ___ going to bed.', pilihan: ['after', 'before', 'in', 'on'], jawaban_benar: 'before', level: 2, explanation: 'Berdoa dilakukan "sebelum" (before) pergi tidur.' },
    { soal: 'Translate: "Budi menonton TV setelah mengerjakan PR."', pilihan: ['Budi watches TV before doing his homework.', 'Budi does his homework after watching TV.', 'Budi watches TV after doing his homework.', 'Budi watches TV and does homework.'], jawaban_benar: 'Budi watches TV after doing his homework.', level: 2, explanation: 'Menonton TV = watches TV. Setelah = after. Mengerjakan PR = doing homework.' },
    { soal: 'What number comes after 15?', pilihan: ['14', '16', '17', '18'], jawaban_benar: '16', level: 2, explanation: 'Setelah 15 adalah 16.' },
    { soal: 'What number comes before 20?', pilihan: ['18', '19', '21', '22'], jawaban_benar: '19', level: 2, explanation: 'Sebelum 20 adalah 19.' },
    // 3 Sukar
    { soal: 'Read the short story:\n"After school, Tono goes home. He has lunch, then he takes a nap. After waking up, he plays football."\nWhat does Tono do right AFTER having lunch?', pilihan: ['Goes home', 'Plays football', 'Takes a nap', 'Goes to school'], jawaban_benar: 'Takes a nap', level: 3, explanation: 'Setelah lunch, dikatakan "then he takes a nap" (tidur siang).' },
    { soal: 'Choose the sentence that means the same as "I have breakfast, then I go to school".', pilihan: ['I have breakfast after going to school.', 'I go to school before having breakfast.', 'I go to school after having breakfast.', 'I don\'t have breakfast.'], jawaban_benar: 'I go to school after having breakfast.', level: 3, explanation: 'Makan dulu baru berangkat, artinya berangkat "setelah" makan.' },
    { soal: 'Fill in the blanks: "March comes ___ February, and April comes ___ March."', pilihan: ['after / after', 'before / before', 'after / before', 'before / after'], jawaban_benar: 'after / after', level: 3, explanation: 'Maret datang setelah Februari. April datang setelah Maret.' }
  ],
  'k3-bing-10': [
    // 10 Mudah
    { soal: '"There is" in Indonesian means...', pilihan: ['Di sana ada (untuk 1 benda)', 'Di sana ada (untuk banyak benda)', 'Itu adalah', 'Ini adalah'], jawaban_benar: 'Di sana ada (untuk 1 benda)', level: 1, explanation: '"There is" digunakan untuk menunjukkan keberadaan benda tunggal (1).' },
    { soal: '"There are" in Indonesian means...', pilihan: ['Di sana ada (untuk 1 benda)', 'Di sana ada (untuk banyak benda / lebih dari 1)', 'Itu adalah', 'Ini adalah'], jawaban_benar: 'Di sana ada (untuk banyak benda / lebih dari 1)', level: 1, explanation: '"There are" digunakan untuk benda jamak (lebih dari 1).' },
    { soal: '___ an apple on the table. (Ada 1 apel)', pilihan: ['There is', 'There are', 'This is', 'That are'], jawaban_benar: 'There is', level: 1, explanation: '"an apple" berarti 1 apel, gunakan There is.' },
    { soal: '___ three books in my bag. (Ada 3 buku)', pilihan: ['There is', 'There are', 'They are', 'We are'], jawaban_benar: 'There are', level: 1, explanation: '"three books" lebih dari 1, gunakan There are.' },
    { soal: 'Translate: "Ada sepuluh murid di kelas."', pilihan: ['There is ten students in the class.', 'There are ten students in the class.', 'Ten students is there.', 'They are ten students.'], jawaban_benar: 'There are ten students in the class.', level: 1, explanation: 'Sepuluh murid jamak, pakai There are.' },
    { soal: 'A: "How many pencils are there?"\nB: "___ two pencils."', pilihan: ['There is', 'There are', 'They are', 'These is'], jawaban_benar: 'There are', level: 1, explanation: 'Dua pensil jamak, pakai There are.' },
    { soal: '___ a teacher in the classroom. (Satu guru)', pilihan: ['There are', 'There is', 'It is', 'She are'], jawaban_benar: 'There is', level: 1, explanation: '"a teacher" tunggal, pakai There is.' },
    { soal: 'Translate: "Ada sebuah kucing di taman."', pilihan: ['There are a cat in the park.', 'There is a cat in the park.', 'The cat is a park.', 'Where is the cat?'], jawaban_benar: 'There is a cat in the park.', level: 1, explanation: '"sebuah kucing" tunggal, pakai There is.' },
    { soal: 'How many fingers are there on one hand?', pilihan: ['There is one.', 'There are five.', 'There are ten.', 'There are two.'], jawaban_benar: 'There are five.', level: 1, explanation: 'Satu tangan punya 5 jari.' },
    { soal: '"Ten" means...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '10', level: 1, explanation: 'Ten = 10.' },
    // 7 Sedang
    { soal: 'Choose the correct sentence!', pilihan: ['There is five apples.', 'There are one apple.', 'There is an apple.', 'There are an apples.'], jawaban_benar: 'There is an apple.', level: 2, explanation: '"an apple" pasangannya "There is".' },
    { soal: '___ many students in the school yard.', pilihan: ['There is', 'There are', 'Is there', 'Are there'], jawaban_benar: 'There are', level: 2, explanation: '"many students" (banyak murid) berarti jamak.' },
    { soal: 'Rearrange: are - There - cats - four - .', pilihan: ['Four cats are there.', 'There cats are four.', 'There are four cats.', 'Are there four cats.'], jawaban_benar: 'There are four cats.', level: 2, explanation: 'Susunan: There + are + jumlah + benda jamak.' },
    { soal: 'A: "Is there a ruler on the desk?"\nB: "Yes, ___."', pilihan: ['there are', 'it is', 'there is', 'is there'], jawaban_benar: 'there is', level: 2, explanation: 'Pertanyaan "Is there" dijawab "Yes, there is".' },
    { soal: 'A: "Are there two bags?"\nB: "No, ___."', pilihan: ['there isn\'t', 'there aren\'t', 'they aren\'t', 'there are'], jawaban_benar: 'there aren\'t', level: 2, explanation: 'Pertanyaan "Are there" dijawab negatif "No, there aren\'t".' },
    { soal: 'Read: "In my pencil case, there is one pen and two pencils."\nHow many things (benda) are there?', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Three', level: 2, explanation: '1 pulpen + 2 pensil = 3 benda.' },
    { soal: 'Translate: "Tidak ada air di gelas."', pilihan: ['There are no water in the glass.', 'There is no water in the glass.', 'Water is not there.', 'No water there are.'], jawaban_benar: 'There is no water in the glass.', level: 2, explanation: 'Air (water) tidak bisa dihitung per biji (uncountable), selalu dianggap tunggal (There is).' },
    // 3 Sukar
    { soal: 'Which question is correct?', pilihan: ['How many book are there?', 'How many books is there?', 'How many books are there?', 'How many book is there?'], jawaban_benar: 'How many books are there?', level: 3, explanation: 'Rumus tanya jumlah: How many + benda jamak (books) + are there?' },
    { soal: 'Read the text:\n"There are three cars in the garage. One car is red and the others are blue."\nHow many BLUE cars are there?', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Two', level: 3, explanation: 'Total 3 mobil. 1 merah. Sisanya (3-1 = 2) berwarna biru.' },
    { soal: 'Find the mistake in this sentence: "There is five monkeys in the zoo."', pilihan: ['The word "There"', 'The word "is"', 'The word "monkeys"', 'The word "zoo"'], jawaban_benar: 'The word "is"', level: 3, explanation: 'Karena "five monkeys" jamak, seharusnya menggunakan "are", bukan "is".' }
  ]
};

let sql = `
-- Migration: 058_seed_k3_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k3-bing-01 sampai 10 (Total 200 soal)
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

fs.writeFileSync('supabase/migrations/058_seed_k3_bing_all.sql', sql);
console.log('Seed file generated: supabase/migrations/058_seed_k3_bing_all.sql (200 soal real k3-bing)');
