const fs = require('fs');

const materials = [
  { id: 'k2-bing-06', judul: 'Head, Shoulders, Knees' },
  { id: 'k2-bing-07', judul: 'My Daily Activities' },
  { id: 'k2-bing-08', judul: 'Do You Like Apples?' },
  { id: 'k2-bing-09', judul: 'Animals Around Me' },
  { id: 'k2-bing-10', judul: 'My House' }
];

const soalData = {
  'k2-bing-06': [
    // 10 Mudah
    { soal: '"Head" in Indonesian is...', pilihan: ['Pundak', 'Kepala', 'Lutut', 'Kaki'], jawaban_benar: 'Kepala', level: 1, explanation: 'Head = kepala.' },
    { soal: '"Shoulders" in Indonesian is...', pilihan: ['Kepala', 'Pundak / Bahu', 'Lutut', 'Telinga'], jawaban_benar: 'Pundak / Bahu', level: 1, explanation: 'Shoulders = pundak atau bahu.' },
    { soal: '"Knees" in Indonesian is...', pilihan: ['Mata', 'Hidung', 'Lutut', 'Kaki'], jawaban_benar: 'Lutut', level: 1, explanation: 'Knees = lutut.' },
    { soal: '"Toes" in Indonesian is...', pilihan: ['Jari tangan', 'Jari kaki', 'Lengan', 'Perut'], jawaban_benar: 'Jari kaki', level: 1, explanation: 'Toes = jari-jari kaki.' },
    { soal: '"Eyes" are used to...', pilihan: ['Hear (mendengar)', 'See (melihat)', 'Smell (mencium bau)', 'Eat (makan)'], jawaban_benar: 'See (melihat)', level: 1, explanation: 'Mata (eyes) digunakan untuk melihat (see).' },
    { soal: '"Ears" are used to...', pilihan: ['See', 'Hear', 'Walk', 'Talk'], jawaban_benar: 'Hear', level: 1, explanation: 'Telinga (ears) digunakan untuk mendengar (hear).' },
    { soal: 'I smell a flower with my...', pilihan: ['Mouth', 'Nose', 'Eyes', 'Hair'], jawaban_benar: 'Nose', level: 1, explanation: 'Kita mencium bau menggunakan hidung (nose).' },
    { soal: 'I eat food with my...', pilihan: ['Mouth', 'Ear', 'Eye', 'Knee'], jawaban_benar: 'Mouth', level: 1, explanation: 'Kita makan menggunakan mulut (mouth).' },
    { soal: '"Hair" in Indonesian is...', pilihan: ['Telinga', 'Rambut', 'Tangan', 'Gigi'], jawaban_benar: 'Rambut', level: 1, explanation: 'Hair = rambut.' },
    { soal: 'How many hands do you have?', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Two', level: 1, explanation: 'Kita memiliki 2 tangan (two hands).' },
    // 7 Sedang
    { soal: 'Translate to English: "Saya punya dua mata."', pilihan: ['I have two ears.', 'I have two eyes.', 'I have one nose.', 'I have two hands.'], jawaban_benar: 'I have two eyes.', level: 2, explanation: 'Mata dalam bahasa Inggris adalah eyes.' },
    { soal: 'Rearrange these letters: N - I - G - E - R - F', pilihan: ['FINGER', 'FRINGE', 'FIGNER', 'FERING'], jawaban_benar: 'FINGER', level: 2, explanation: 'Membentuk kata FINGER (jari tangan).' },
    { soal: 'The part of the body between the head and the shoulders is the...', pilihan: ['Leg', 'Arm', 'Neck', 'Stomach'], jawaban_benar: 'Neck', level: 2, explanation: 'Bagian antara kepala dan bahu adalah leher (neck).' },
    { soal: 'Which word means "Gigi"?', pilihan: ['Tooth / Teeth', 'Tongue', 'Lips', 'Cheek'], jawaban_benar: 'Tooth / Teeth', level: 2, explanation: 'Gigi adalah tooth (satu) atau teeth (banyak).' },
    { soal: 'I walk with my...', pilihan: ['Hands', 'Arms', 'Legs', 'Ears'], jawaban_benar: 'Legs', level: 2, explanation: 'Kita berjalan menggunakan kaki (legs).' },
    { soal: 'What do you use to hold a pencil?', pilihan: ['Foot', 'Nose', 'Hand', 'Ear'], jawaban_benar: 'Hand', level: 2, explanation: 'Kita memegang pensil dengan tangan (hand).' },
    { soal: 'Point to your... (hidung)!', pilihan: ['Nose', 'Eye', 'Hair', 'Mouth'], jawaban_benar: 'Nose', level: 2, explanation: 'Hidung adalah nose.' },
    // 3 Sukar
    { soal: 'Choose the correct plural form! One foot, two ...', pilihan: ['Foots', 'Feet', 'Feets', 'Footes'], jawaban_benar: 'Feet', level: 3, explanation: 'Bentuk jamak (lebih dari satu) dari foot adalah feet.' },
    { soal: 'Read and match: "It is in your mouth. You use it to taste ice cream." What is it?', pilihan: ['Teeth', 'Tongue', 'Lips', 'Nose'], jawaban_benar: 'Tongue', level: 3, explanation: 'Bagian di dalam mulut untuk mengecap rasa adalah lidah (tongue).' },
    { soal: 'A monster has 3 heads and 6 eyes. How many eyes are on each head?', pilihan: ['One', 'Two', 'Three', 'Six'], jawaban_benar: 'Two', level: 3, explanation: '6 mata dibagi 3 kepala sama dengan 2 mata per kepala (Two).' }
  ],
  'k2-bing-07': [
    // 10 Mudah
    { soal: '"Wake up" means...', pilihan: ['Tidur', 'Bangun tidur', 'Mandi', 'Makan siang'], jawaban_benar: 'Bangun tidur', level: 1, explanation: 'Wake up = bangun dari tidur.' },
    { soal: '"Take a bath" means...', pilihan: ['Gosok gigi', 'Mandi', 'Cuci tangan', 'Sarapan'], jawaban_benar: 'Mandi', level: 1, explanation: 'Take a bath = mandi.' },
    { soal: '"Brush my teeth" means...', pilihan: ['Menyisir rambut', 'Menggosok gigi', 'Mencuci muka', 'Mandi'], jawaban_benar: 'Menggosok gigi', level: 1, explanation: 'Brush my teeth = menggosok gigiku.' },
    { soal: '"Have breakfast" means...', pilihan: ['Makan siang', 'Makan malam', 'Sarapan pagi', 'Jajan'], jawaban_benar: 'Sarapan pagi', level: 1, explanation: 'Breakfast = sarapan / makan pagi.' },
    { soal: '"Go to school" means...', pilihan: ['Pergi bermain', 'Pergi ke sekolah', 'Pulang ke rumah', 'Pergi tidur'], jawaban_benar: 'Pergi ke sekolah', level: 1, explanation: 'Go = pergi, school = sekolah.' },
    { soal: '"Go home" means...', pilihan: ['Pergi ke sekolah', 'Pulang ke rumah', 'Pergi ke pasar', 'Tidur'], jawaban_benar: 'Pulang ke rumah', level: 1, explanation: 'Go home = pulang ke rumah.' },
    { soal: 'I sleep in the...', pilihan: ['Morning', 'Afternoon', 'Night', 'Day'], jawaban_benar: 'Night', level: 1, explanation: 'Kita biasanya tidur pada malam hari (night).' },
    { soal: 'I have lunch in the...', pilihan: ['Morning', 'Afternoon', 'Night', 'Evening'], jawaban_benar: 'Afternoon', level: 1, explanation: 'Makan siang (lunch) dilakukan pada siang hari (afternoon).' },
    { soal: 'Translate: "Bermain dengan teman"', pilihan: ['Study hard', 'Play with friends', 'Watch TV', 'Read a book'], jawaban_benar: 'Play with friends', level: 1, explanation: 'Play = bermain, friends = teman-teman.' },
    { soal: 'Before going to bed, I...', pilihan: ['Wake up', 'Go to school', 'Brush my teeth', 'Have breakfast'], jawaban_benar: 'Brush my teeth', level: 1, explanation: 'Sebelum tidur kita harus menggosok gigi (brush teeth).' },
    // 7 Sedang
    { soal: 'Rearrange the sentence: in - the - I - morning - up - wake.', pilihan: ['I wake in the morning up.', 'In the morning wake up I.', 'I wake up in the morning.', 'Wake up I in the morning.'], jawaban_benar: 'I wake up in the morning.', level: 2, explanation: 'Urutan yang benar: Subjek + Kata Kerja + Keterangan Waktu.' },
    { soal: 'What do you do after school?', pilihan: ['I go to sleep immediately.', 'I go home and have lunch.', 'I have breakfast.', 'I wake up.'], jawaban_benar: 'I go home and have lunch.', level: 2, explanation: 'Setelah pulang sekolah biasanya kita pulang (go home) lalu makan siang (have lunch).' },
    { soal: 'Translate: "Saya mengerjakan PR di malam hari."', pilihan: ['I do my homework in the evening.', 'I watch TV in the evening.', 'I go to school in the morning.', 'I play football in the afternoon.'], jawaban_benar: 'I do my homework in the evening.', level: 2, explanation: 'Mengerjakan PR = do my homework. Malam hari = in the evening/night.' },
    { soal: 'What is "Dinner"?', pilihan: ['Makan pagi', 'Makan siang', 'Makan malam', 'Makan ringan'], jawaban_benar: 'Makan malam', level: 2, explanation: 'Dinner adalah makan malam.' },
    { soal: 'A: "What time do you wake up?"\nB: "I wake up ___ 6 o\'clock."', pilihan: ['on', 'in', 'at', 'to'], jawaban_benar: 'at', level: 2, explanation: 'Preposisi untuk waktu yang tepat (jam) adalah "at".' },
    { soal: 'I use water and soap to...', pilihan: ['Read a book', 'Take a bath', 'Watch TV', 'Eat lunch'], jawaban_benar: 'Take a bath', level: 2, explanation: 'Air dan sabun digunakan untuk mandi (take a bath).' },
    { soal: 'Which one is NOT a morning activity?', pilihan: ['Wake up', 'Have breakfast', 'Go to sleep', 'Go to school'], jawaban_benar: 'Go to sleep', level: 2, explanation: 'Pergi tidur (go to sleep) adalah aktivitas malam hari, bukan pagi hari.' },
    // 3 Sukar
    { soal: 'Read the short text:\n"I wake up at 5. Then, I take a bath and pray. After that, I have breakfast. Finally, I go to school."\nWhat does the writer do right BEFORE having breakfast?', pilihan: ['Wake up', 'Take a bath and pray', 'Go to school', 'Sleep'], jawaban_benar: 'Take a bath and pray', level: 3, explanation: 'Dalam teks disebutkan "I take a bath and pray. After that, I have breakfast." Jadi sebelumnya ia mandi dan berdoa.' },
    { soal: 'Choose the correct sequence of daily routines!', pilihan: ['Wake up -> Have lunch -> Go to school -> Sleep', 'Wake up -> Take a bath -> Have breakfast -> Go to school', 'Sleep -> Go to school -> Wake up -> Take a bath', 'Have breakfast -> Sleep -> Wake up -> Go to school'], jawaban_benar: 'Wake up -> Take a bath -> Have breakfast -> Go to school', level: 3, explanation: 'Urutan logis pagi hari: bangun -> mandi -> sarapan -> ke sekolah.' },
    { soal: 'Translate the following phrase: "Menyapu lantai"', pilihan: ['Wash the dishes', 'Sweep the floor', 'Water the plants', 'Make the bed'], jawaban_benar: 'Sweep the floor', level: 3, explanation: 'Sweep = menyapu, floor = lantai.' }
  ],
  'k2-bing-08': [
    // 10 Mudah
    { soal: '🍎 "Apple" in Indonesian is...', pilihan: ['Pisang', 'Apel', 'Jeruk', 'Anggur'], jawaban_benar: 'Apel', level: 1, explanation: 'Apple = apel.' },
    { soal: '🍌 "Banana" in Indonesian is...', pilihan: ['Pisang', 'Mangga', 'Semangka', 'Pepaya'], jawaban_benar: 'Pisang', level: 1, explanation: 'Banana = pisang.' },
    { soal: '🍊 "Orange" in Indonesian is...', pilihan: ['Jambu', 'Mangga', 'Jeruk', 'Salak'], jawaban_benar: 'Jeruk', level: 1, explanation: 'Orange = jeruk.' },
    { soal: '🍉 "Watermelon" in Indonesian is...', pilihan: ['Melon', 'Semangka', 'Anggur', 'Nanas'], jawaban_benar: 'Semangka', level: 1, explanation: 'Watermelon = semangka.' },
    { soal: '🍓 "Strawberry" is ___ in color.', pilihan: ['Blue', 'Green', 'Red', 'Yellow'], jawaban_benar: 'Red', level: 1, explanation: 'Stroberi berwarna merah (red).' },
    { soal: 'A: "Do you like apples?"\nB: "Yes, I ___."', pilihan: ['do', 'does', 'don\'t', 'am'], jawaban_benar: 'do', level: 1, explanation: 'Jawaban positif untuk "Do you..." adalah "Yes, I do."' },
    { soal: 'A: "Do you like durian?"\nB: "No, I ___."', pilihan: ['do', 'does', 'don\'t', 'am not'], jawaban_benar: 'don\'t', level: 1, explanation: 'Jawaban negatif untuk "Do you..." adalah "No, I don\'t."' },
    { soal: '"Milk" in Indonesian is...', pilihan: ['Air putih', 'Teh', 'Susu', 'Kopi'], jawaban_benar: 'Susu', level: 1, explanation: 'Milk = susu.' },
    { soal: '"Bread" in Indonesian is...', pilihan: ['Nasi', 'Roti', 'Kue', 'Mie'], jawaban_benar: 'Roti', level: 1, explanation: 'Bread = roti.' },
    { soal: '"Rice" in Indonesian is...', pilihan: ['Nasi', 'Roti', 'Sayur', 'Daging'], jawaban_benar: 'Nasi', level: 1, explanation: 'Rice = nasi atau beras.' },
    // 7 Sedang
    { soal: 'Monkeys love to eat...', pilihan: ['Apples', 'Bananas', 'Oranges', 'Grapes'], jawaban_benar: 'Bananas', level: 2, explanation: 'Monyet dikenal sangat suka pisang (bananas).' },
    { soal: 'Which fruit is green on the outside and red on the inside?', pilihan: ['Apple', 'Banana', 'Watermelon', 'Pineapple'], jawaban_benar: 'Watermelon', level: 2, explanation: 'Semangka (watermelon) berkulit hijau dan daging buahnya merah.' },
    { soal: 'Translate: "Saya suka makan mangga."', pilihan: ['I like to eat mangoes.', 'I don\'t like mangoes.', 'You like mangoes.', 'She likes mangoes.'], jawaban_benar: 'I like to eat mangoes.', level: 2, explanation: 'I like = saya suka, to eat = makan, mangoes = mangga.' },
    { soal: 'Rearrange these letters: G - A - P - R - E - S', pilihan: ['GASPERS', 'GRAPES', 'PGRAES', 'SGRAPE'], jawaban_benar: 'GRAPES', level: 2, explanation: 'Huruf-huruf tersebut membentuk kata GRAPES (anggur).' },
    { soal: 'What do you drink in the morning? I drink a glass of...', pilihan: ['Rice', 'Bread', 'Milk', 'Chicken'], jawaban_benar: 'Milk', level: 2, explanation: 'Yang bisa diminum di antara pilihan tersebut adalah susu (milk).' },
    { soal: 'Which one is NOT a fruit?', pilihan: ['Apple', 'Banana', 'Carrot', 'Orange'], jawaban_benar: 'Carrot', level: 2, explanation: 'Wortel (carrot) adalah sayuran, bukan buah-buahan.' },
    { soal: '"I am thirsty. I want to drink some ___."', pilihan: ['Bread', 'Water', 'Cake', 'Rice'], jawaban_benar: 'Water', level: 2, explanation: 'Saat haus (thirsty), kita butuh minum air (water).' },
    // 3 Sukar
    { soal: 'Read the dialogue:\nMom: "Do you like spinach?"\nAni: "No, I don\'t. I like carrots."\nWhat vegetable does Ani like?', pilihan: ['Spinach', 'Carrots', 'Both', 'Neither'], jawaban_benar: 'Carrots', level: 3, explanation: 'Ani berkata "I like carrots" (Saya suka wortel).' },
    { soal: 'Find the odd one out! (Cari yang tidak termasuk kelompoknya)', pilihan: ['Apple', 'Mango', 'Fried Rice', 'Papaya'], jawaban_benar: 'Fried Rice', level: 3, explanation: 'Nasi goreng (fried rice) adalah masakan, sedangkan yang lain adalah nama buah.' },
    { soal: 'Translate into English: "Apakah kamu suka telur?"', pilihan: ['Do you like milk?', 'Do you like eggs?', 'Does you like eggs?', 'Are you like eggs?'], jawaban_benar: 'Do you like eggs?', level: 3, explanation: 'Kalimat tanya yang benar adalah "Do you like eggs?".' }
  ],
  'k2-bing-09': [
    // 10 Mudah
    { soal: '🐶 "Dog" in Indonesian is...', pilihan: ['Kucing', 'Anjing', 'Burung', 'Ikan'], jawaban_benar: 'Anjing', level: 1, explanation: 'Dog = anjing.' },
    { soal: '🐱 "Cat" in Indonesian is...', pilihan: ['Kucing', 'Anjing', 'Tikus', 'Kelinci'], jawaban_benar: 'Kucing', level: 1, explanation: 'Cat = kucing.' },
    { soal: '🐟 "Fish" lives in the...', pilihan: ['Sky', 'Tree', 'Water', 'House'], jawaban_benar: 'Water', level: 1, explanation: 'Ikan hidup di air (water).' },
    { soal: '🐦 "Bird" can...', pilihan: ['Swim', 'Fly', 'Read', 'Write'], jawaban_benar: 'Fly', level: 1, explanation: 'Burung bisa terbang (fly).' },
    { soal: '🐰 "Rabbit" likes to eat...', pilihan: ['Meat', 'Carrots', 'Fish', 'Cheese'], jawaban_benar: 'Carrots', level: 1, explanation: 'Kelinci suka makan wortel (carrots).' },
    { soal: '🐘 "Elephant" is a very ___ animal.', pilihan: ['Small', 'Big', 'Fast', 'Tiny'], jawaban_benar: 'Big', level: 1, explanation: 'Gajah adalah hewan yang sangat besar (big).' },
    { soal: '🐮 "Cow" produces...', pilihan: ['Eggs', 'Milk', 'Honey', 'Wool'], jawaban_benar: 'Milk', level: 1, explanation: 'Sapi (cow) menghasilkan susu (milk).' },
    { soal: '🐔 "Chicken" produces...', pilihan: ['Milk', 'Honey', 'Eggs', 'Silk'], jawaban_benar: 'Eggs', level: 1, explanation: 'Ayam (chicken) menghasilkan telur (eggs).' },
    { soal: 'This animal has a long neck. It is a...', pilihan: ['Tiger', 'Giraffe', 'Monkey', 'Snake'], jawaban_benar: 'Giraffe', level: 1, explanation: 'Jerapah (giraffe) memiliki leher yang sangat panjang.' },
    { soal: 'This animal goes "Meow, meow". It is a...', pilihan: ['Dog', 'Cow', 'Cat', 'Bird'], jawaban_benar: 'Cat', level: 1, explanation: 'Hewan yang mengeong adalah kucing (cat).' },
    // 7 Sedang
    { soal: 'What animal goes "Moo, moo"?', pilihan: ['Sheep', 'Horse', 'Cow', 'Duck'], jawaban_benar: 'Cow', level: 2, explanation: 'Suara melenguh "Moo" adalah suara sapi.' },
    { soal: 'A frog can...', pilihan: ['Fly', 'Jump', 'Read', 'Speak'], jawaban_benar: 'Jump', level: 2, explanation: 'Katak (frog) bergerak dengan melompat (jump).' },
    { soal: 'Which animal is the "King of the Jungle"?', pilihan: ['Elephant', 'Monkey', 'Lion', 'Tiger'], jawaban_benar: 'Lion', level: 2, explanation: 'Singa (Lion) sering dijuluki raja hutan.' },
    { soal: 'Translate to English: "Saya melihat seekor monyet."', pilihan: ['I see a monkey.', 'I have a monkey.', 'I like a monkey.', 'This is a monkey.'], jawaban_benar: 'I see a monkey.', level: 2, explanation: 'I see = saya melihat, a monkey = seekor monyet.' },
    { soal: 'Which one is a pet (hewan peliharaan)?', pilihan: ['Lion', 'Tiger', 'Cat', 'Crocodile'], jawaban_benar: 'Cat', level: 2, explanation: 'Kucing biasa dijadikan hewan peliharaan, sedangkan yang lain adalah hewan buas.' },
    { soal: 'Rearrange these letters: M - U - O - S - E', pilihan: ['MUSOE', 'MOUSE', 'SOMUE', 'EMOUS'], jawaban_benar: 'MOUSE', level: 2, explanation: 'Membentuk kata MOUSE (tikus).' },
    { soal: 'A snake does NOT have...', pilihan: ['Eyes', 'Mouth', 'Legs', 'Tail'], jawaban_benar: 'Legs', level: 2, explanation: 'Ular (snake) tidak memiliki kaki (legs).' },
    // 3 Sukar
    { soal: 'Read the riddle:\n"I am small. I love cheese. Cats like to chase me. Who am I?"', pilihan: ['Dog', 'Bird', 'Mouse', 'Rabbit'], jawaban_benar: 'Mouse', level: 3, explanation: 'Hewan kecil, suka keju, dan diburu kucing adalah tikus (mouse).' },
    { soal: 'Which sentence is grammatically correct?', pilihan: ['A elephants is big.', 'An elephant are big.', 'An elephant is big.', 'A elephant is big.'], jawaban_benar: 'An elephant is big.', level: 3, explanation: 'Gunakan "An" sebelum kata benda berawalan huruf hidup (elephant). Karena tunggal, pakai "is".' },
    { soal: 'What is the plural of "Mouse"? (Bentuk jamak dari tikus)', pilihan: ['Mouses', 'Mice', 'Mices', 'Mousees'], jawaban_benar: 'Mice', level: 3, explanation: 'Bentuk jamak (lebih dari satu) dari mouse adalah mice (tidak beraturan).' }
  ],
  'k2-bing-10': [
    // 10 Mudah
    { soal: '"House" in Indonesian is...', pilihan: ['Sekolah', 'Rumah', 'Rumah sakit', 'Pasar'], jawaban_benar: 'Rumah', level: 1, explanation: 'House = rumah.' },
    { soal: '"Bedroom" is a place to...', pilihan: ['Cook', 'Sleep', 'Take a bath', 'Watch TV'], jawaban_benar: 'Sleep', level: 1, explanation: 'Kamar tidur (bedroom) adalah tempat untuk tidur (sleep).' },
    { soal: '"Bathroom" is a place to...', pilihan: ['Cook', 'Take a bath', 'Sleep', 'Eat'], jawaban_benar: 'Take a bath', level: 1, explanation: 'Kamar mandi (bathroom) adalah tempat untuk mandi (take a bath).' },
    { soal: 'My mother cooks food in the...', pilihan: ['Bedroom', 'Living room', 'Kitchen', 'Bathroom'], jawaban_benar: 'Kitchen', level: 1, explanation: 'Dapur (kitchen) adalah tempat untuk memasak.' },
    { soal: 'We watch TV with our family in the...', pilihan: ['Bathroom', 'Kitchen', 'Living room', 'Garden'], jawaban_benar: 'Living room', level: 1, explanation: 'Ruang tamu/keluarga (living room) adalah tempat bersantai menonton TV.' },
    { soal: '"Bed" is usually found in the...', pilihan: ['Kitchen', 'Bedroom', 'Bathroom', 'Garage'], jawaban_benar: 'Bedroom', level: 1, explanation: 'Tempat tidur (bed) berada di dalam kamar tidur (bedroom).' },
    { soal: '"Stove" (kompor) is usually found in the...', pilihan: ['Bedroom', 'Bathroom', 'Living room', 'Kitchen'], jawaban_benar: 'Kitchen', level: 1, explanation: 'Kompor digunakan di dapur.' },
    { soal: '"Soap" (sabun) is usually found in the...', pilihan: ['Bathroom', 'Kitchen', 'Bedroom', 'Garden'], jawaban_benar: 'Bathroom', level: 1, explanation: 'Sabun digunakan di kamar mandi.' },
    { soal: '"Door" in Indonesian is...', pilihan: ['Jendela', 'Pintu', 'Atap', 'Lantai'], jawaban_benar: 'Pintu', level: 1, explanation: 'Door = pintu.' },
    { soal: '"Window" in Indonesian is...', pilihan: ['Pintu', 'Jendela', 'Dinding', 'Atap'], jawaban_benar: 'Jendela', level: 1, explanation: 'Window = jendela.' },
    // 7 Sedang
    { soal: 'Father parks the car in the...', pilihan: ['Living room', 'Kitchen', 'Garage', 'Bathroom'], jawaban_benar: 'Garage', level: 2, explanation: 'Garasi (garage) adalah tempat parkir mobil.' },
    { soal: 'Where do you eat your dinner?', pilihan: ['Dining room', 'Bathroom', 'Bedroom', 'Garage'], jawaban_benar: 'Dining room', level: 2, explanation: 'Makan malam biasanya dilakukan di ruang makan (dining room).' },
    { soal: 'Translate: "Buku itu ada di atas meja."', pilihan: ['The book is under the table.', 'The book is on the table.', 'The book is in the table.', 'The book is behind the table.'], jawaban_benar: 'The book is on the table.', level: 2, explanation: '"Di atas" diterjemahkan menjadi "on".' },
    { soal: 'Translate: "Bola ada di bawah kursi."', pilihan: ['The ball is on the chair.', 'The ball is in the chair.', 'The ball is under the chair.', 'The ball is beside the chair.'], jawaban_benar: 'The ball is under the chair.', level: 2, explanation: '"Di bawah" diterjemahkan menjadi "under".' },
    { soal: 'Rearrange these letters: G - E - R - A - G - A', pilihan: ['GAGARE', 'GARAGE', 'RAGAGE', 'EGARGA'], jawaban_benar: 'GARAGE', level: 2, explanation: 'Membentuk kata GARAGE (garasi).' },
    { soal: 'We plant flowers and trees in the...', pilihan: ['Kitchen', 'Bathroom', 'Garden', 'Bedroom'], jawaban_benar: 'Garden', level: 2, explanation: 'Taman/kebun (garden) adalah tempat menanam bunga.' },
    { soal: 'Which item is NOT in the living room?', pilihan: ['Sofa', 'Television', 'Pillow', 'Frying pan'], jawaban_benar: 'Frying pan', level: 2, explanation: 'Wajan penggorengan (frying pan) adanya di dapur, bukan di ruang tamu.' },
    // 3 Sukar
    { soal: 'Read the short text:\n"My house has two bedrooms, one bathroom, a kitchen, and a living room."\nHow many rooms are there in total?', pilihan: ['Three', 'Four', 'Five', 'Six'], jawaban_benar: 'Five', level: 3, explanation: '2 kamar tidur + 1 kamar mandi + 1 dapur + 1 ruang tamu = 5 ruangan (Five).' },
    { soal: 'What is the opposite of "Inside" (di dalam)?', pilihan: ['Beside', 'Behind', 'Outside', 'Under'], jawaban_benar: 'Outside', level: 3, explanation: 'Lawan kata di dalam adalah di luar (outside).' },
    { soal: 'Complete the sentence:\n"The cat is sleeping ___ the box."', pilihan: ['in', 'on', 'at', 'with'], jawaban_benar: 'in', level: 3, explanation: 'Jika kucing berada di dalam sebuah wadah (kotak), preposisi yang tepat adalah "in" (di dalam).' }
  ]
};

let sql = `
-- Migration: 051_seed_k2_bing_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bing-06 sampai 10 (Total 100 soal)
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

fs.writeFileSync('supabase/migrations/051_seed_k2_bing_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/051_seed_k2_bing_batch_2.sql (100 soal real k2-bing)');
