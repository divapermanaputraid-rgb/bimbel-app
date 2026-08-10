const fs = require('fs');

const materials = [
  { id: 'k4-bing-01', judul: 'What Are You Doing?' },
  { id: 'k4-bing-02', judul: 'There Are 67 English Books' },
  { id: 'k4-bing-03', judul: 'My Living Room is Beside Kitchen' },
  { id: 'k4-bing-04', judul: 'Cici Cooks in The Kitchen' },
  { id: 'k4-bing-05', judul: 'Where is My Pencil?' },
  { id: 'k4-bing-06', judul: 'The Stove is in The Kitchen' }
];

const soalData = {
  'k4-bing-01': [
    // 10 Mudah
    { soal: 'Translate: "Apa yang sedang kamu lakukan?"', pilihan: ['What do you do?', 'What are you doing?', 'How are you?', 'Where are you?'], jawaban_benar: 'What are you doing?', level: 1, explanation: '"What are you doing?" menanyakan aktivitas yang SEDANG dilakukan.' },
    { soal: 'A: "What are you doing?"\nB: "I am ___ a book." (Membaca)', pilihan: ['reading', 'writing', 'playing', 'sleeping'], jawaban_benar: 'reading', level: 1, explanation: 'Membaca = reading.' },
    { soal: 'A: "What is he doing?"\nB: "He is ___." (Tidur)', pilihan: ['sleeping', 'eating', 'running', 'swimming'], jawaban_benar: 'sleeping', level: 1, explanation: 'Tidur = sleeping.' },
    { soal: 'Translate: "Saya sedang makan."', pilihan: ['I am eating.', 'I eat.', 'I ate.', 'I will eat.'], jawaban_benar: 'I am eating.', level: 1, explanation: 'Sedang makan = am eating.' },
    { soal: 'What is she doing? She is ___ a song. (Menyanyi)', pilihan: ['singing', 'dancing', 'reading', 'drawing'], jawaban_benar: 'singing', level: 1, explanation: 'Menyanyi = singing.' },
    { soal: '"Writing" in Indonesian is...', pilihan: ['Membaca', 'Menulis', 'Berlari', 'Melompat'], jawaban_benar: 'Menulis', level: 1, explanation: 'Write = menulis, writing = sedang menulis.' },
    { soal: '"Playing football" in Indonesian is...', pilihan: ['Bermain basket', 'Bermain tenis', 'Bermain sepak bola', 'Bermain voli'], jawaban_benar: 'Bermain sepak bola', level: 1, explanation: 'Playing football = sedang bermain sepak bola.' },
    { soal: 'A: "Are you reading?"\nB: "Yes, I ___."', pilihan: ['do', 'am', 'are', 'is'], jawaban_benar: 'am', level: 1, explanation: 'Pertanyaan "Are you" untuk diri sendiri dijawab "Yes, I am".' },
    { soal: 'Translate: "Mereka sedang bermain."', pilihan: ['They are playing.', 'We are playing.', 'He is playing.', 'She is playing.'], jawaban_benar: 'They are playing.', level: 1, explanation: 'Mereka = They. Sedang bermain = are playing.' },
    { soal: '"Watching TV" in Indonesian is...', pilihan: ['Mendengarkan musik', 'Membaca buku', 'Menonton TV', 'Tidur siang'], jawaban_benar: 'Menonton TV', level: 1, explanation: 'Watching = sedang menonton.' },
    // 7 Sedang
    { soal: 'Choose the correct sentence!', pilihan: ['She are reading.', 'He am sleeping.', 'They is playing.', 'I am writing.'], jawaban_benar: 'I am writing.', level: 2, explanation: 'To be yang tepat: I am, She is, He is, They are.' },
    { soal: 'Rearrange these words: doing - What - they - are - ?', pilihan: ['Are they doing What?', 'What are they doing?', 'What they are doing?', 'Doing what are they?'], jawaban_benar: 'What are they doing?', level: 2, explanation: 'Kalimat tanya: What + to be (are) + S (they) + V-ing (doing).' },
    { soal: 'A: "Is Budi swimming?"\nB: "No, he ___."', pilihan: ['isn\'t', 'aren\'t', 'don\'t', 'doesn\'t'], jawaban_benar: 'isn\'t', level: 2, explanation: 'Jawaban negatif untuk "Is he" adalah "No, he isn\'t".' },
    { soal: 'Read: "Mother is in the kitchen. She is cooking fried rice."\nWhat is Mother doing?', pilihan: ['She is sleeping.', 'She is watching TV.', 'She is cooking.', 'She is reading.'], jawaban_benar: 'She is cooking.', level: 2, explanation: 'Teks menyatakan "She is cooking".' },
    { soal: 'We use verb + "-ing" (like reading, playing) to show that an action is...', pilihan: ['Finished (sudah selesai)', 'Happening now (sedang terjadi sekarang)', 'Never happened (tidak pernah terjadi)', 'Will happen (akan terjadi)'], jawaban_benar: 'Happening now (sedang terjadi sekarang)', level: 2, explanation: 'V-ing (Present Continuous) = sedang berlangsung saat ini.' },
    { soal: 'My sister ___ drawing a picture.', pilihan: ['am', 'is', 'are', 'do'], jawaban_benar: 'is', level: 2, explanation: 'My sister (She) menggunakan "is".' },
    { soal: 'A: "What are ___ doing?"\nB: "We are studying English."', pilihan: ['they', 'you', 'she', 'he'], jawaban_benar: 'you', level: 2, explanation: 'Jawaban "We" (kami), berarti pertanyaannya adalah "you" (kalian).' },
    // 3 Sukar
    { soal: 'Translate to English: "Burung-burung itu sedang terbang di langit."', pilihan: ['The birds are fly in the sky.', 'The birds is flying in the sky.', 'The birds are flying in the sky.', 'The birds fly in the sky.'], jawaban_benar: 'The birds are flying in the sky.', level: 3, explanation: 'Burung jamak (birds) -> are + flying.' },
    { soal: 'Look at the picture in your mind: A boy is sitting with a book in his hands, looking at the pages. What is he doing?', pilihan: ['He is writing a letter.', 'He is reading a book.', 'He is singing a song.', 'He is sleeping on the bed.'], jawaban_benar: 'He is reading a book.', level: 3, explanation: 'Duduk melihat halaman buku berarti sedang membaca (reading).' },
    { soal: 'Which sentence is a negative Present Continuous Tense?', pilihan: ['I don\'t play football.', 'She isn\'t sleeping right now.', 'He didn\'t read the book.', 'They will not come.'], jawaban_benar: 'She isn\'t sleeping right now.', level: 3, explanation: 'S + to be + not + V-ing.' }
  ],
  'k4-bing-02': [
    // 10 Mudah
    { soal: 'What number is "Twenty"?', pilihan: ['10', '12', '20', '22'], jawaban_benar: '20', level: 1, explanation: 'Twenty = 20.' },
    { soal: 'What number is "Thirty"?', pilihan: ['3', '13', '30', '33'], jawaban_benar: '30', level: 1, explanation: 'Thirty = 30.' },
    { soal: 'What number is "Fifty"?', pilihan: ['5', '15', '50', '55'], jawaban_benar: '50', level: 1, explanation: 'Fifty = 50.' },
    { soal: 'How do you say "45" in English?', pilihan: ['Four five', 'Forty-five', 'Fourteen-five', 'Fifty-four'], jawaban_benar: 'Forty-five', level: 1, explanation: '40 = forty, 5 = five. 45 = forty-five.' },
    { soal: 'How do you say "67" in English?', pilihan: ['Sixty-seven', 'Six seven', 'Seventy-six', 'Sixteen-seven'], jawaban_benar: 'Sixty-seven', level: 1, explanation: '60 = sixty, 7 = seven. 67 = sixty-seven.' },
    { soal: 'How do you say "100" in English?', pilihan: ['One zero zero', 'One ten', 'One hundred', 'Ten ten'], jawaban_benar: 'One hundred', level: 1, explanation: '100 = one hundred.' },
    { soal: 'A: "How many books are there?"\nB: "There are ___ (35) books."', pilihan: ['thirty-five', 'twenty-five', 'fifty-three', 'thirteen-five'], jawaban_benar: 'thirty-five', level: 1, explanation: '35 = thirty-five.' },
    { soal: 'Translate: "Ada 40 kursi di kelas."', pilihan: ['There are forty chairs in the classroom.', 'There is forty chairs in the classroom.', 'There are fourteen chairs in the classroom.', 'There are four chairs in the classroom.'], jawaban_benar: 'There are forty chairs in the classroom.', level: 1, explanation: '40 = forty. Karena jamak pakai There are.' },
    { soal: 'What number comes after 59?', pilihan: ['Fifty-eight', 'Sixty', 'Sixty-one', 'Seventy'], jawaban_benar: 'Sixty', level: 1, explanation: 'Setelah 59 adalah 60 (Sixty).' },
    { soal: 'What number comes before 90?', pilihan: ['Eighty-eight', 'Eighty-nine', 'Ninety-one', 'Eighty'], jawaban_benar: 'Eighty-nine', level: 1, explanation: 'Sebelum 90 adalah 89 (Eighty-nine).' },
    // 7 Sedang
    { soal: 'What is 30 + 20 in English?', pilihan: ['Forty', 'Fifty', 'Sixty', 'Seventy'], jawaban_benar: 'Fifty', level: 2, explanation: '30 + 20 = 50 (Fifty).' },
    { soal: 'What is 100 - 25 in English?', pilihan: ['Sixty-five', 'Seventy-five', 'Eighty-five', 'Ninety-five'], jawaban_benar: 'Seventy-five', level: 2, explanation: '100 - 25 = 75 (Seventy-five).' },
    { soal: 'I have 42 marbles. My brother gives me 10 marbles. How many marbles do I have now?', pilihan: ['Forty-two', 'Fifty-two', 'Sixty-two', 'Thirty-two'], jawaban_benar: 'Fifty-two', level: 2, explanation: '42 + 10 = 52 (Fifty-two).' },
    { soal: 'Read: "In the library, there are sixty-seven English books and thirty-three Math books."\nHow many books are there in total?', pilihan: ['Ninety', 'One hundred', 'Eighty', 'One hundred and ten'], jawaban_benar: 'One hundred', level: 2, explanation: '67 + 33 = 100 (One hundred).' },
    { soal: 'Which spelling is INCORRECT (salah)?', pilihan: ['Twenty', 'Fourty', 'Fifty', 'Eighty'], jawaban_benar: 'Fourty', level: 2, explanation: 'Ejaan yang benar untuk 40 adalah "Forty" (tanpa u).' },
    { soal: 'Rearrange these letters: I - G - E - H - T - Y', pilihan: ['IGHTEY', 'EIGHTY', 'YTHGIE', 'TEIGHY'], jawaban_benar: 'EIGHTY', level: 2, explanation: 'Membentuk kata EIGHTY (80).' },
    { soal: 'Translate: "Berapa banyak meja di sana?"', pilihan: ['How much desks are there?', 'How many desks are there?', 'What many desks are there?', 'Where are the desks?'], jawaban_benar: 'How many desks are there?', level: 2, explanation: 'Menanyakan jumlah benda yang bisa dihitung pakai "How many".' },
    // 3 Sukar
    { soal: 'Match the math problem: "Eighty divided by two is..." (80 dibagi 2)', pilihan: ['Thirty', 'Forty', 'Fifty', 'Sixty'], jawaban_benar: 'Forty', level: 3, explanation: '80 : 2 = 40 (Forty).' },
    { soal: 'Write the number: "Seventy-eight".', pilihan: ['68', '78', '87', '98'], jawaban_benar: '78', level: 3, explanation: 'Seventy (70) - eight (8) = 78.' },
    { soal: 'Find the mistake in this sentence: "There are ninety-nine bird on the tree."', pilihan: ['There', 'are', 'ninety-nine', 'bird'], jawaban_benar: 'bird', level: 3, explanation: 'Karena 99 (jamak), benda harus ditambahkan "s" menjadi "birds".' }
  ],
  'k4-bing-03': [
    // 10 Mudah
    { soal: '"Beside" in Indonesian means...', pilihan: ['Di atas', 'Di bawah', 'Di samping (bersebelahan)', 'Di depan'], jawaban_benar: 'Di samping (bersebelahan)', level: 1, explanation: 'Beside = di samping.' },
    { soal: '"Behind" in Indonesian means...', pilihan: ['Di depan', 'Di belakang', 'Di antara', 'Di dalam'], jawaban_benar: 'Di belakang', level: 1, explanation: 'Behind = di belakang.' },
    { soal: '"In front of" in Indonesian means...', pilihan: ['Di depan', 'Di belakang', 'Di atas', 'Di samping'], jawaban_benar: 'Di depan', level: 1, explanation: 'In front of = di depan.' },
    { soal: '"Between" in Indonesian means...', pilihan: ['Di atas', 'Di bawah', 'Di antara (di tengah-tengah dua benda)', 'Di belakang'], jawaban_benar: 'Di antara (di tengah-tengah dua benda)', level: 1, explanation: 'Between = di antara.' },
    { soal: '"Living room" in Indonesian is...', pilihan: ['Ruang tamu / Ruang keluarga', 'Dapur', 'Kamar mandi', 'Garasi'], jawaban_benar: 'Ruang tamu / Ruang keluarga', level: 1, explanation: 'Living room = ruang tamu.' },
    { soal: '"Kitchen" in Indonesian is...', pilihan: ['Kamar tidur', 'Dapur', 'Kamar mandi', 'Ruang makan'], jawaban_benar: 'Dapur', level: 1, explanation: 'Kitchen = dapur.' },
    { soal: '"Bedroom" in Indonesian is...', pilihan: ['Kamar mandi', 'Kamar tidur', 'Ruang tamu', 'Garasi'], jawaban_benar: 'Kamar tidur', level: 1, explanation: 'Bedroom = kamar tidur.' },
    { soal: '"Bathroom" in Indonesian is...', pilihan: ['Kamar mandi', 'Kamar tidur', 'Dapur', 'Taman'], jawaban_benar: 'Kamar mandi', level: 1, explanation: 'Bathroom = kamar mandi.' },
    { soal: 'A: "Where is the kitchen?"\nB: "It is ___ the living room." (Di belakang)', pilihan: ['beside', 'behind', 'in front of', 'under'], jawaban_benar: 'behind', level: 1, explanation: 'Di belakang = behind.' },
    { soal: 'My bedroom is ___ the bathroom and the kitchen. (Di antara)', pilihan: ['between', 'beside', 'in', 'on'], jawaban_benar: 'between', level: 1, explanation: 'Di antara 2 ruangan = between.' },
    // 7 Sedang
    { soal: 'Translate: "Ruang tamuku ada di samping dapur."', pilihan: ['My living room is behind the kitchen.', 'My living room is beside the kitchen.', 'My living room is in front of the kitchen.', 'My living room is between the kitchen.'], jawaban_benar: 'My living room is beside the kitchen.', level: 2, explanation: 'Di samping = beside.' },
    { soal: 'Read the plan: "The garage is in front of the house. The garden is behind the house."\nWhere is the garden?', pilihan: ['In front of the house', 'Beside the garage', 'Behind the house', 'Between the house'], jawaban_benar: 'Behind the house', level: 2, explanation: 'Teks menyatakan the garden is behind the house.' },
    { soal: 'Rearrange: bedroom - is - Where - your - ?', pilihan: ['Where your bedroom is?', 'Is your bedroom where?', 'Where is your bedroom?', 'Your bedroom is where?'], jawaban_benar: 'Where is your bedroom?', level: 2, explanation: 'Kalimat tanya: Where + is + S.' },
    { soal: 'Which sentence describes "Di depan"?', pilihan: ['The tree is beside the house.', 'The car is behind the garage.', 'The gate is in front of the house.', 'The bed is between the lamps.'], jawaban_benar: 'The gate is in front of the house.', level: 2, explanation: 'In front of = di depan.' },
    { soal: 'If Room A is on the left of Room B, and Room C is on the right of Room B. Where is Room B?', pilihan: ['It is beside Room A.', 'It is behind Room C.', 'It is between Room A and Room C.', 'It is in front of Room A.'], jawaban_benar: 'It is between Room A and Room C.', level: 2, explanation: 'Jika B diapit A (kiri) dan C (kanan), maka B ada di antara (between).' },
    { soal: 'Translate: "Dapur ada di belakang kamar tidur."', pilihan: ['The kitchen is beside the bedroom.', 'The kitchen is behind the bedroom.', 'The kitchen is in front of the bedroom.', 'The bedroom is behind the kitchen.'], jawaban_benar: 'The kitchen is behind the bedroom.', level: 2, explanation: 'Di belakang = behind.' },
    { soal: 'A place where you park your car is the...', pilihan: ['Bedroom', 'Living room', 'Garage', 'Bathroom'], jawaban_benar: 'Garage', level: 2, explanation: 'Garasi (garage) tempat parkir mobil.' },
    // 3 Sukar
    { soal: 'Read carefully:\n"The kitchen is beside the dining room. The bathroom is behind the kitchen. The living room is in front of the dining room."\nWhere is the dining room?', pilihan: ['Beside the kitchen', 'Behind the bathroom', 'In front of the living room', 'Inside the garage'], jawaban_benar: 'Beside the kitchen', level: 3, explanation: 'Jika dapur di samping ruang makan, maka ruang makan di samping dapur (Beside the kitchen).' },
    { soal: 'Which of the following is NOT a preposition of place (bukan kata depan penunjuk tempat)?', pilihan: ['Behind', 'Beside', 'Between', 'Because'], jawaban_benar: 'Because', level: 3, explanation: 'Because (karena) adalah kata hubung sebab.' },
    { soal: 'Translate into English: "Kamar mandinya ada di antara dapur dan kamar tidurku."', pilihan: ['The bathroom is beside the kitchen and my bedroom.', 'The bathroom is between the kitchen and my bedroom.', 'The bathroom is behind the kitchen and my bedroom.', 'The bathroom is in front of the kitchen and my bedroom.'], jawaban_benar: 'The bathroom is between the kitchen and my bedroom.', level: 3, explanation: 'Di antara ... dan ... = between ... and ...' }
  ],
  'k4-bing-04': [
    // 10 Mudah
    { soal: 'What do you do in the kitchen?', pilihan: ['Sleep', 'Take a bath', 'Cook', 'Watch TV'], jawaban_benar: 'Cook', level: 1, explanation: 'Dapur (kitchen) tempat untuk memasak (cook).' },
    { soal: 'What do you do in the bedroom?', pilihan: ['Cook', 'Sleep', 'Play football', 'Take a bath'], jawaban_benar: 'Sleep', level: 1, explanation: 'Kamar tidur (bedroom) tempat untuk tidur (sleep).' },
    { soal: 'What do you do in the bathroom?', pilihan: ['Cook', 'Watch TV', 'Take a bath', 'Read a book'], jawaban_benar: 'Take a bath', level: 1, explanation: 'Kamar mandi (bathroom) tempat untuk mandi (take a bath).' },
    { soal: 'What do you do in the living room?', pilihan: ['Cook', 'Watch TV / Relax', 'Sleep at night', 'Take a bath'], jawaban_benar: 'Watch TV / Relax', level: 1, explanation: 'Ruang tamu/keluarga (living room) tempat bersantai (relax/watch TV).' },
    { soal: 'Translate: "Cici memasak di dapur."', pilihan: ['Cici sleeps in the bedroom.', 'Cici cooks in the kitchen.', 'Cici takes a bath in the bathroom.', 'Cici eats in the dining room.'], jawaban_benar: 'Cici cooks in the kitchen.', level: 1, explanation: 'Memasak = cooks. Di dapur = in the kitchen.' },
    { soal: 'Translate: "Budi mandi di kamar mandi."', pilihan: ['Budi cooks in the kitchen.', 'Budi sleeps in the bedroom.', 'Budi takes a bath in the bathroom.', 'Budi watches TV in the living room.'], jawaban_benar: 'Budi takes a bath in the bathroom.', level: 1, explanation: 'Mandi = takes a bath. Di kamar mandi = in the bathroom.' },
    { soal: 'Where do you usually eat your breakfast?', pilihan: ['In the garage', 'In the bathroom', 'In the dining room', 'In the bedroom'], jawaban_benar: 'In the dining room', level: 1, explanation: 'Makan dilakukan di ruang makan (dining room).' },
    { soal: 'A: "Where is mother?"\nB: "She is in the kitchen. She is ___."', pilihan: ['sleeping', 'cooking', 'reading', 'taking a bath'], jawaban_benar: 'cooking', level: 1, explanation: 'Aktivitas utama di dapur adalah memasak (cooking).' },
    { soal: 'I am very tired. I want to go to the ___ to sleep.', pilihan: ['Kitchen', 'Bedroom', 'Garage', 'Garden'], jawaban_benar: 'Bedroom', level: 1, explanation: 'Tidur (sleep) dilakukan di kamar tidur (bedroom).' },
    { soal: 'My clothes are dirty. I need to wash them in the...', pilihan: ['Bedroom', 'Living room', 'Bathroom / Laundry room', 'Garage'], jawaban_benar: 'Bathroom / Laundry room', level: 1, explanation: 'Mencuci baju biasa di kamar mandi atau ruang cuci.' },
    // 7 Sedang
    { soal: 'Choose the correct verb form: "My father ___ the car in the garage."', pilihan: ['wash', 'washes', 'washing', 'washed'], jawaban_benar: 'washes', level: 2, explanation: 'My father (He) + Verb-es (washes) untuk kegiatan rutinitas.' },
    { soal: 'Read: "Every Sunday, Andi helps his mother. Andi sweeps the floor in the living room and his mother cooks in the kitchen."\nWho sweeps the floor?', pilihan: ['Andi', 'His mother', 'His father', 'No one'], jawaban_benar: 'Andi', level: 2, explanation: 'Teks menyatakan "Andi sweeps the floor" (menyapu lantai).' },
    { soal: 'What does "sweep the floor" mean?', pilihan: ['Mengepel lantai', 'Menyapu lantai', 'Mencuci baju', 'Menyiram tanaman'], jawaban_benar: 'Menyapu lantai', level: 2, explanation: 'Sweep = menyapu, floor = lantai.' },
    { soal: 'Translate: "Saya mencuci tangan di kamar mandi."', pilihan: ['I wash my hands in the bathroom.', 'I brush my teeth in the bathroom.', 'I take a bath in the bathroom.', 'I wash the car in the garage.'], jawaban_benar: 'I wash my hands in the bathroom.', level: 2, explanation: 'Mencuci tangan = wash my hands.' },
    { soal: 'If you want to read a book quietly, which room is the best in a house?', pilihan: ['Kitchen', 'Garage', 'Study room / Bedroom', 'Bathroom'], jawaban_benar: 'Study room / Bedroom', level: 2, explanation: 'Ruang belajar atau kamar tidur lebih tenang untuk membaca.' },
    { soal: 'Rearrange these words: the - living room - in - TV - watches - He.', pilihan: ['He watches TV in the living room.', 'He in the living room watches TV.', 'The living room he watches TV in.', 'In the TV he watches living room.'], jawaban_benar: 'He watches TV in the living room.', level: 2, explanation: 'S (He) + V (watches TV) + Keterangan (in the living room).' },
    { soal: 'What is a "Dining room"?', pilihan: ['Ruang keluarga', 'Ruang tidur', 'Ruang makan', 'Dapur'], jawaban_benar: 'Ruang makan', level: 2, explanation: 'Dining room = ruang makan.' },
    // 3 Sukar
    { soal: 'Match the activity with the room:\n1. Cooking\n2. Sleeping\n3. Parking a car\nA. Garage, B. Kitchen, C. Bedroom', pilihan: ['1-A, 2-B, 3-C', '1-B, 2-C, 3-A', '1-C, 2-A, 3-B', '1-B, 2-A, 3-C'], jawaban_benar: '1-B, 2-C, 3-A', level: 3, explanation: 'Cooking -> Kitchen. Sleeping -> Bedroom. Parking -> Garage.' },
    { soal: 'Find the mistake in this sentence: "She cook fried rice in the kitchen."', pilihan: ['She', 'cook', 'fried rice', 'kitchen'], jawaban_benar: 'cook', level: 3, explanation: 'Karena subjeknya She, seharusnya menggunakan "cooks".' },
    { soal: 'Translate into English: "Mereka makan malam di ruang makan setiap malam."', pilihan: ['They eat breakfast in the dining room every morning.', 'They eat dinner in the living room every night.', 'They eat dinner in the dining room every night.', 'They eat lunch in the kitchen every afternoon.'], jawaban_benar: 'They eat dinner in the dining room every night.', level: 3, explanation: 'Makan malam = eat dinner. Ruang makan = dining room. Setiap malam = every night.' }
  ],
  'k4-bing-05': [
    // 10 Mudah
    { soal: 'Translate: "Di mana pensilku?"', pilihan: ['Where is my book?', 'Where is my pencil?', 'What is my pencil?', 'Who is my pencil?'], jawaban_benar: 'Where is my pencil?', level: 1, explanation: 'Di mana = Where.' },
    { soal: '"On" in Indonesian means...', pilihan: ['Di dalam', 'Di atas (menempel permukaan)', 'Di bawah', 'Di samping'], jawaban_benar: 'Di atas (menempel permukaan)', level: 1, explanation: 'On = di atas menempel.' },
    { soal: '"In" in Indonesian means...', pilihan: ['Di dalam', 'Di luar', 'Di atas', 'Di bawah'], jawaban_benar: 'Di dalam', level: 1, explanation: 'In = di dalam.' },
    { soal: '"Under" in Indonesian means...', pilihan: ['Di atas', 'Di samping', 'Di bawah', 'Di depan'], jawaban_benar: 'Di bawah', level: 1, explanation: 'Under = di bawah.' },
    { soal: 'A: "Where is the book?"\nB: "It is ___ the desk." (Di atas meja)', pilihan: ['in', 'on', 'under', 'beside'], jawaban_benar: 'on', level: 1, explanation: 'Buku menempel di permukaan meja (on).' },
    { soal: 'A: "Where is the cat?"\nB: "It is ___ the box." (Di dalam kotak)', pilihan: ['in', 'on', 'under', 'behind'], jawaban_benar: 'in', level: 1, explanation: 'Di dalam wadah = in.' },
    { soal: 'A: "Where are my shoes?"\nB: "They are ___ the chair." (Di bawah kursi)', pilihan: ['in', 'on', 'under', 'between'], jawaban_benar: 'under', level: 1, explanation: 'Di bawah = under.' },
    { soal: 'Translate: "Pena ada di dalam tas."', pilihan: ['The pen is on the bag.', 'The pen is in the bag.', 'The pen is under the bag.', 'The pen is beside the bag.'], jawaban_benar: 'The pen is in the bag.', level: 1, explanation: 'Di dalam = in.' },
    { soal: 'Translate: "Bola ada di bawah meja."', pilihan: ['The ball is under the table.', 'The ball is on the table.', 'The ball is in the table.', 'The ball is behind the table.'], jawaban_benar: 'The ball is under the table.', level: 1, explanation: 'Di bawah = under.' },
    { soal: 'A: "___ is my bag?"\nB: "It is on the chair."', pilihan: ['What', 'Who', 'When', 'Where'], jawaban_benar: 'Where', level: 1, explanation: 'Menanyakan posisi benda menggunakan Where (di mana).' },
    // 7 Sedang
    { soal: 'Choose the correct picture description: A bird is flying over the house (tidak menempel di atap). We use the preposition...', pilihan: ['On', 'In', 'Under', 'Above / Over'], jawaban_benar: 'Above / Over', level: 2, explanation: 'Di atas (tidak menempel) = above/over. (Untuk K4, pengenalan beda on dan above).' },
    { soal: 'Read: "I put my pencil in the pencil case. Then I put the pencil case on the desk."\nWhere is the pencil?', pilihan: ['On the desk', 'In the pencil case', 'Under the desk', 'In the bag'], jawaban_benar: 'In the pencil case', level: 2, explanation: 'Pensil ada "in the pencil case".' },
    { soal: 'A: "Where are the books?"\nB: "___ are on the shelf."', pilihan: ['It', 'They', 'He', 'She'], jawaban_benar: 'They', level: 2, explanation: 'Books (jamak) kata gantinya adalah They.' },
    { soal: 'Rearrange these words: the - is - cat - under - bed - the.', pilihan: ['The bed is under the cat.', 'The cat is under the bed.', 'Under the bed is the cat.', 'The cat under is the bed.'], jawaban_benar: 'The cat is under the bed.', level: 2, explanation: 'S + to be + prep + O.' },
    { soal: 'Translate: "Di manakah sepatuku (banyak)?"', pilihan: ['Where is my shoe?', 'Where are my shoes?', 'What are my shoes?', 'Who are my shoes?'], jawaban_benar: 'Where are my shoes?', level: 2, explanation: 'Sepatu (shoes) jamak, maka to be-nya "are".' },
    { soal: 'If a pen is inside a drawer (laci), the pen is ___ the drawer.', pilihan: ['on', 'under', 'in', 'behind'], jawaban_benar: 'in', level: 2, explanation: 'Di dalam laci = in the drawer.' },
    { soal: '"Put the book ON the table." What is the instruction?', pilihan: ['Taruh buku di dalam meja.', 'Taruh buku di bawah meja.', 'Taruh buku di atas meja.', 'Ambil buku dari meja.'], jawaban_benar: 'Taruh buku di atas meja.', level: 2, explanation: 'Put = menaruh, on = di atas.' },
    // 3 Sukar
    { soal: 'Read the short text:\n"My room is messy. My shirt is on the bed. My shoes are under the bed. My books are in the bag."\nWhich item is UNDER the bed?', pilihan: ['The bag', 'The shirt', 'The books', 'The shoes'], jawaban_benar: 'The shoes', level: 3, explanation: 'Teks menyatakan "My shoes are under the bed".' },
    { soal: 'Find the mistake in this sentence: "Where is my keys?"', pilihan: ['Where', 'is', 'my', 'keys'], jawaban_benar: 'is', level: 3, explanation: 'Keys (kunci-kunci) jamak, seharusnya menggunakan "are".' },
    { soal: 'Translate into English: "Kacamata (glasses) kakek ada di atas meja."', pilihan: ['Grandfather\'s glasses is on the table.', 'Grandfather\'s glasses are on the table.', 'Grandfather\'s glasses are in the table.', 'Grandfather\'s glasses are under the table.'], jawaban_benar: 'Grandfather\'s glasses are on the table.', level: 3, explanation: 'Glasses selalu dianggap jamak dalam bahasa Inggris, jadi pakai "are". Di atas = on.' }
  ],
  'k4-bing-06': [
    // 10 Mudah
    { soal: '"Stove" in Indonesian means...', pilihan: ['Panci', 'Kompor', 'Kulkas', 'Piring'], jawaban_benar: 'Kompor', level: 1, explanation: 'Stove = kompor.' },
    { soal: '"Refrigerator / Fridge" in Indonesian means...', pilihan: ['Oven', 'Mesin cuci', 'Kulkas (Lemari es)', 'Blender'], jawaban_benar: 'Kulkas (Lemari es)', level: 1, explanation: 'Fridge = kulkas.' },
    { soal: '"Plate" in Indonesian means...', pilihan: ['Sendok', 'Garpu', 'Gelas', 'Piring'], jawaban_benar: 'Piring', level: 1, explanation: 'Plate = piring.' },
    { soal: '"Spoon" in Indonesian means...', pilihan: ['Piring', 'Garpu', 'Sendok', 'Pisau'], jawaban_benar: 'Sendok', level: 1, explanation: 'Spoon = sendok.' },
    { soal: '"Fork" in Indonesian means...', pilihan: ['Sendok', 'Garpu', 'Pisau', 'Gelas'], jawaban_benar: 'Garpu', level: 1, explanation: 'Fork = garpu.' },
    { soal: '"Knife" in Indonesian means...', pilihan: ['Pisau', 'Panci', 'Kompor', 'Garpu'], jawaban_benar: 'Pisau', level: 1, explanation: 'Knife = pisau.' },
    { soal: 'Where is the stove usually located in a house?', pilihan: ['In the bedroom', 'In the bathroom', 'In the kitchen', 'In the garage'], jawaban_benar: 'In the kitchen', level: 1, explanation: 'Kompor ada di dapur (kitchen).' },
    { soal: 'Translate: "Piring ada di atas meja."', pilihan: ['The plate is under the table.', 'The plate is on the table.', 'The plate is in the table.', 'The spoon is on the table.'], jawaban_benar: 'The plate is on the table.', level: 1, explanation: 'Piring = plate, di atas meja = on the table.' },
    { soal: 'What do you use to keep your food cold?', pilihan: ['Stove', 'Oven', 'Refrigerator (Fridge)', 'Pan'], jawaban_benar: 'Refrigerator (Fridge)', level: 1, explanation: 'Untuk mendinginkan makanan kita pakai kulkas.' },
    { soal: 'A: "Is the stove in the bedroom?"\nB: "No, it is in the ___."', pilihan: ['Living room', 'Kitchen', 'Bathroom', 'Garden'], jawaban_benar: 'Kitchen', level: 1, explanation: 'Kompor di dapur.' },
    // 7 Sedang
    { soal: '"Pan" in Indonesian means...', pilihan: ['Kuali / Wajan / Panci', 'Piring', 'Sendok', 'Gelas'], jawaban_benar: 'Kuali / Wajan / Panci', level: 2, explanation: 'Pan digunakan untuk menggoreng atau menumis.' },
    { soal: 'What do you use to cut an apple?', pilihan: ['A spoon', 'A fork', 'A knife', 'A plate'], jawaban_benar: 'A knife', level: 2, explanation: 'Pisau (knife) untuk memotong (cut).' },
    { soal: 'What do you use to eat soup?', pilihan: ['A fork', 'A knife', 'A plate', 'A spoon'], jawaban_benar: 'A spoon', level: 2, explanation: 'Makan sup (benda cair) butuh sendok (spoon).' },
    { soal: 'Translate: "Ibu sedang mencuci piring di dapur."', pilihan: ['Mother is cooking in the kitchen.', 'Mother is washing the plates in the kitchen.', 'Mother is eating the plates in the kitchen.', 'Mother is sleeping in the kitchen.'], jawaban_benar: 'Mother is washing the plates in the kitchen.', level: 2, explanation: 'Mencuci piring = washing the plates.' },
    { soal: 'Rearrange these words: the - in - are - spoons - kitchen - The - .', pilihan: ['The spoons are in the kitchen.', 'The kitchen are in the spoons.', 'In the kitchen are the spoons.', 'Are the spoons in the kitchen.'], jawaban_benar: 'The spoons are in the kitchen.', level: 2, explanation: 'Subjek (The spoons) + to be (are) + Ket (in the kitchen).' },
    { soal: 'Read: "There is a stove, a fridge, and a pan in this room." What room is it?', pilihan: ['Bathroom', 'Bedroom', 'Living room', 'Kitchen'], jawaban_benar: 'Kitchen', level: 2, explanation: 'Ketiga barang itu adalah perabot dapur.' },
    { soal: 'If you want to boil water (merebus air), you put the kettle ON the...', pilihan: ['Fridge', 'Table', 'Stove', 'Chair'], jawaban_benar: 'Stove', level: 2, explanation: 'Merebus butuh api dari kompor (stove).' },
    // 3 Sukar
    { soal: 'Which word is the plural form of "Knife"? (Bentuk jamak dari pisau)', pilihan: ['Knifes', 'Knives', 'Knifess', 'Knifees'], jawaban_benar: 'Knives', level: 3, explanation: 'Kata berakhiran -fe jamaknya menjadi -ves (knives).' },
    { soal: 'Translate into English: "Tolong ambilkan saya sebuah garpu dan sebuah pisau."', pilihan: ['Please bring me a spoon and a fork.', 'Please bring me a fork and a knife.', 'Please bring me a plate and a pan.', 'Please bring me a fork and a spoon.'], jawaban_benar: 'Please bring me a fork and a knife.', level: 3, explanation: 'Garpu = fork, pisau = knife.' },
    { soal: 'Read the text:\n"In my kitchen, the stove is between the sink and the fridge. The pan is on the stove."\nWhere is the pan?', pilihan: ['On the fridge', 'In the sink', 'On the stove', 'Between the sink and the fridge'], jawaban_benar: 'On the stove', level: 3, explanation: 'Teks secara gamblang menyatakan "The pan is on the stove".' }
  ]
};

let sql = `
-- Migration: 065_seed_k4_bing_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k4-bing-01 sampai 06 (Total 120 soal)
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

fs.writeFileSync('supabase/migrations/065_seed_k4_bing_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/065_seed_k4_bing_batch_1.sql (120 soal real k4-bing batch 1)');
