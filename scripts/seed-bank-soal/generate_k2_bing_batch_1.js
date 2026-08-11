const fs = require('fs');

const materials = [
  { id: 'k2-bing-01', judul: 'Hello, How Are You?' },
  { id: 'k2-bing-02', judul: 'Numbers and Colors' },
  { id: 'k2-bing-03', judul: 'My Family' },
  { id: 'k2-bing-04', judul: 'My Classroom' },
  { id: 'k2-bing-05', judul: 'Stand Up, Please!' }
];

const soalData = {
  'k2-bing-01': [
    // 10 Mudah
    { soal: 'When you meet your teacher in the morning, you say...', pilihan: ['Good night', 'Good morning', 'Goodbye', 'Good evening'], jawaban_benar: 'Good morning', level: 1, explanation: 'Good morning diucapkan pada pagi hari.' },
    { soal: 'When you go to sleep, you say...', pilihan: ['Good morning', 'Good afternoon', 'Good night', 'Hello'], jawaban_benar: 'Good night', level: 1, explanation: 'Good night diucapkan saat hendak tidur (selamat malam/tidur).' },
    { soal: '"Hello" in Indonesian is...', pilihan: ['Halo / Hai', 'Selamat tinggal', 'Terima kasih', 'Maaf'], jawaban_benar: 'Halo / Hai', level: 1, explanation: 'Hello berarti sapaan Halo atau Hai.' },
    { soal: 'How do you say "Terima kasih" in English?', pilihan: ['Sorry', 'Please', 'Thank you', 'Goodbye'], jawaban_benar: 'Thank you', level: 1, explanation: 'Thank you artinya terima kasih.' },
    { soal: 'A: "How are you?"\nB: "I am ___"', pilihan: ['Fine', 'Five', 'Book', 'Pencil'], jawaban_benar: 'Fine', level: 1, explanation: '"I am fine" berarti "Aku baik-baik saja".' },
    { soal: 'When you leave your friend, you say...', pilihan: ['Hello', 'Good morning', 'Goodbye', 'Thank you'], jawaban_benar: 'Goodbye', level: 1, explanation: 'Goodbye diucapkan saat berpisah (selamat tinggal).' },
    { soal: '"Good afternoon" is used in the...', pilihan: ['Morning (Pagi)', 'Afternoon (Siang/Sore)', 'Night (Malam)', 'Midnight (Tengah malam)'], jawaban_benar: 'Afternoon (Siang/Sore)', level: 1, explanation: 'Good afternoon artinya selamat siang atau sore.' },
    { soal: 'How do you say "Maaf" in English?', pilihan: ['Thank you', 'Sorry', 'Hello', 'Please'], jawaban_benar: 'Sorry', level: 1, explanation: 'Sorry artinya maaf.' },
    { soal: 'A: "What is your name?"\nB: "___ name is Andi."', pilihan: ['My', 'Your', 'His', 'Her'], jawaban_benar: 'My', level: 1, explanation: '"My name is..." digunakan untuk menyebutkan nama sendiri.' },
    { soal: 'A: "Nice to meet you."\nB: "Nice to meet you ___."', pilihan: ['Two', 'To', 'Too', 'Ten'], jawaban_benar: 'Too', level: 1, explanation: '"Too" di sini berarti "juga" (Senang bertemu denganmu juga).' },
    // 7 Sedang
    { soal: 'Rearrange these words: you - are - How - ?', pilihan: ['Are How you?', 'How you are?', 'How are you?', 'You are How?'], jawaban_benar: 'How are you?', level: 2, explanation: 'Susunan kalimat tanya yang benar adalah "How are you?".' },
    { soal: 'If someone says "Thank you", you should answer...', pilihan: ['You are welcome', 'I am fine', 'Goodbye', 'Sorry'], jawaban_benar: 'You are welcome', level: 2, explanation: '"You are welcome" adalah balasan untuk ucapan terima kasih (Sama-sama).' },
    { soal: 'Complete the dialogue!\nTeacher: "Good morning, students."\nStudents: "____, Sir."', pilihan: ['Good night', 'Good morning', 'Goodbye', 'Hello'], jawaban_benar: 'Good morning', level: 2, explanation: 'Sapaan Good morning dibalas dengan Good morning.' },
    { soal: 'Rearrange these letters: R - R - O - S - Y', pilihan: ['SROYY', 'SORRY', 'RYROS', 'ROYRS'], jawaban_benar: 'SORRY', level: 2, explanation: 'Huruf-huruf itu membentuk kata SORRY (maaf).' },
    { soal: 'Translate to English: "Siapa namamu?"', pilihan: ['How are you?', 'What is your name?', 'Where do you live?', 'How old are you?'], jawaban_benar: 'What is your name?', level: 2, explanation: '"What is your name?" digunakan untuk menanyakan nama seseorang.' },
    { soal: 'Which one is a greeting?', pilihan: ['Pencil', 'Run', 'Hello', 'Cat'], jawaban_benar: 'Hello', level: 2, explanation: 'Greeting berarti sapaan. Hello adalah kata sapaan.' },
    { soal: 'A: "___ are you?"\nB: "I am seven years old."', pilihan: ['How old', 'How', 'What', 'Where'], jawaban_benar: 'How old', level: 2, explanation: '"How old" digunakan untuk menanyakan umur.' },
    // 3 Sukar
    { soal: 'Read the text carefully:\n"Hello, my name is Budi. I am fine today."\nWhat is the boy\'s name?', pilihan: ['Hello', 'Fine', 'Budi', 'Today'], jawaban_benar: 'Budi', level: 3, explanation: 'Teks menyatakan "my name is Budi".' },
    { soal: 'Choose the correct spelling!', pilihan: ['Gud morning', 'Good mornin', 'Good morning', 'God morning'], jawaban_benar: 'Good morning', level: 3, explanation: 'Ejaan bahasa Inggris yang tepat adalah "Good morning".' },
    { soal: 'You accidentally drop your friend\'s book. What is the best thing to say?', pilihan: ['Thank you', 'I am sorry', 'Good morning', 'You are welcome'], jawaban_benar: 'I am sorry', level: 3, explanation: 'Saat melakukan kesalahan (menjatuhkan buku teman), kita harus meminta maaf (I am sorry).' }
  ],
  'k2-bing-02': [
    // 10 Mudah
    { soal: '"Red" in Indonesian is...', pilihan: ['Biru', 'Merah', 'Kuning', 'Hijau'], jawaban_benar: 'Merah', level: 1, explanation: 'Red = merah.' },
    { soal: 'The color of the sky on a sunny day is...', pilihan: ['Green', 'Blue', 'Red', 'Yellow'], jawaban_benar: 'Blue', level: 1, explanation: 'Langit cerah berwarna biru (Blue).' },
    { soal: '"Three" means...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 1, explanation: 'One, Two, Three (1, 2, 3).' },
    { soal: 'What comes after "Seven"?', pilihan: ['Six', 'Eight', 'Nine', 'Ten'], jawaban_benar: 'Eight', level: 1, explanation: 'Setelah angka tujuh (7) adalah delapan (8 / Eight).' },
    { soal: 'The color of a banana is usually...', pilihan: ['Red', 'Purple', 'Yellow', 'Black'], jawaban_benar: 'Yellow', level: 1, explanation: 'Pisang matang berwarna kuning (Yellow).' },
    { soal: '"Ten" in Indonesian is...', pilihan: ['Sepuluh', 'Sembilan', 'Delapan', 'Sebelas'], jawaban_benar: 'Sepuluh', level: 1, explanation: 'Ten = sepuluh.' },
    { soal: 'What is the color of grass?', pilihan: ['Pink', 'Green', 'Orange', 'White'], jawaban_benar: 'Green', level: 1, explanation: 'Rumput berwarna hijau (Green).' },
    { soal: 'Count these apples: 🍎 🍎 🍎 🍎 🍎. How many apples?', pilihan: ['Three', 'Four', 'Five', 'Six'], jawaban_benar: 'Five', level: 1, explanation: 'Ada 5 apel (Five).' },
    { soal: '"Black" in Indonesian is...', pilihan: ['Putih', 'Hitam', 'Abu-abu', 'Cokelat'], jawaban_benar: 'Hitam', level: 1, explanation: 'Black = hitam.' },
    { soal: '"White" is the color of...', pilihan: ['Coal (Batu bara)', 'Milk (Susu)', 'Blood (Darah)', 'Leaf (Daun)'], jawaban_benar: 'Milk (Susu)', level: 1, explanation: 'Susu berwarna putih (White).' },
    // 7 Sedang
    { soal: 'What is 4 + 5 in English?', pilihan: ['Eight', 'Nine', 'Ten', 'Seven'], jawaban_benar: 'Nine', level: 2, explanation: '4 + 5 = 9. Sembilan dalam bahasa Inggris adalah Nine.' },
    { soal: 'If you mix Red and Yellow, you get...', pilihan: ['Orange', 'Green', 'Purple', 'Black'], jawaban_benar: 'Orange', level: 2, explanation: 'Campuran warna merah dan kuning menghasilkan oranye (Orange).' },
    { soal: 'Which number is spelled correctly?', pilihan: ['Tree', 'Fiv', 'Eight', 'Nain'], jawaban_benar: 'Eight', level: 2, explanation: 'Ejaan yang benar: Three, Five, Eight, Nine.' },
    { soal: 'I have ___ fingers on both hands.', pilihan: ['Five', 'Ten', 'Two', 'Eight'], jawaban_benar: 'Ten', level: 2, explanation: 'Kita memiliki 10 jari di kedua tangan (Ten).' },
    { soal: 'The color of a strawberry is...', pilihan: ['Blue', 'Green', 'Red', 'Yellow'], jawaban_benar: 'Red', level: 2, explanation: 'Stroberi matang berwarna merah (Red).' },
    { soal: 'What is 10 - 3 in English?', pilihan: ['Six', 'Seven', 'Eight', 'Nine'], jawaban_benar: 'Seven', level: 2, explanation: '10 - 3 = 7. Tujuh adalah Seven.' },
    { soal: 'Rearrange these letters to make a color: W - E - L - L - Y - O', pilihan: ['WELLOY', 'YELLOW', 'LLOWEY', 'YELLWO'], jawaban_benar: 'YELLOW', level: 2, explanation: 'Huruf-huruf tersebut membentuk kata YELLOW (kuning).' },
    // 3 Sukar
    { soal: 'Read and solve: "I have two red apples and three green apples. How many apples do I have in total?"', pilihan: ['Four', 'Five', 'Six', 'Seven'], jawaban_benar: 'Five', level: 3, explanation: 'Dua ditambah tiga sama dengan lima (Five).' },
    { soal: 'Which sequence of numbers is correct?', pilihan: ['One, Two, Tree, Four', 'Five, Six, Seven, Eight', 'Seven, Nine, Eight, Ten', 'Two, For, Six, Eight'], jawaban_benar: 'Five, Six, Seven, Eight', level: 3, explanation: 'Urutan yang benar dan ejaannya tepat adalah Five, Six, Seven, Eight.' },
    { soal: 'What are the colors of the Indonesian flag?', pilihan: ['Red and White', 'Red and Blue', 'Blue and White', 'Red and Yellow'], jawaban_benar: 'Red and White', level: 3, explanation: 'Bendera Indonesia berwarna merah dan putih (Red and White).' }
  ],
  'k2-bing-03': [
    // 10 Mudah
    { soal: '"Father" in Indonesian is...', pilihan: ['Ibu', 'Ayah', 'Kakek', 'Paman'], jawaban_benar: 'Ayah', level: 1, explanation: 'Father = ayah.' },
    { soal: '"Mother" in Indonesian is...', pilihan: ['Ayah', 'Bibi', 'Ibu', 'Nenek'], jawaban_benar: 'Ibu', level: 1, explanation: 'Mother = ibu.' },
    { soal: '"Brother" in Indonesian is...', pilihan: ['Saudara laki-laki', 'Saudara perempuan', 'Ayah', 'Kakek'], jawaban_benar: 'Saudara laki-laki', level: 1, explanation: 'Brother = saudara laki-laki (kakak/adik).' },
    { soal: '"Sister" in Indonesian is...', pilihan: ['Saudara laki-laki', 'Saudara perempuan', 'Ibu', 'Bibi'], jawaban_benar: 'Saudara perempuan', level: 1, explanation: 'Sister = saudara perempuan (kakak/adik).' },
    { soal: '"Grandfather" means...', pilihan: ['Nenek', 'Ayah', 'Paman', 'Kakek'], jawaban_benar: 'Kakek', level: 1, explanation: 'Grandfather = kakek.' },
    { soal: '"Grandmother" means...', pilihan: ['Ibu', 'Bibi', 'Nenek', 'Saudara perempuan'], jawaban_benar: 'Nenek', level: 1, explanation: 'Grandmother = nenek.' },
    { soal: 'He is my father\'s brother. He is my...', pilihan: ['Uncle', 'Aunt', 'Grandfather', 'Cousin'], jawaban_benar: 'Uncle', level: 1, explanation: 'Saudara laki-laki dari ayah adalah paman (Uncle).' },
    { soal: 'She is my mother\'s sister. She is my...', pilihan: ['Uncle', 'Aunt', 'Grandmother', 'Sister'], jawaban_benar: 'Aunt', level: 1, explanation: 'Saudara perempuan dari ibu adalah bibi (Aunt).' },
    { soal: 'This is a picture of my ___. (keluarga)', pilihan: ['Friend', 'Family', 'School', 'Teacher'], jawaban_benar: 'Family', level: 1, explanation: 'Keluarga dalam bahasa Inggris adalah Family.' },
    { soal: 'I love my ___. (ibu)', pilihan: ['Father', 'Mother', 'Brother', 'Sister'], jawaban_benar: 'Mother', level: 1, explanation: 'Ibu = Mother.' },
    // 7 Sedang
    { soal: 'My father and my mother are my...', pilihan: ['Parents', 'Children', 'Grandparents', 'Cousins'], jawaban_benar: 'Parents', level: 2, explanation: 'Ayah dan ibu disebut orang tua (Parents).' },
    { soal: 'The son of my uncle is my...', pilihan: ['Brother', 'Uncle', 'Cousin', 'Grandfather'], jawaban_benar: 'Cousin', level: 2, explanation: 'Anak dari paman adalah saudara sepupu (Cousin).' },
    { soal: 'Translate to English: "Ini adalah adik perempuanku."', pilihan: ['This is my brother.', 'This is my sister.', 'This is my mother.', 'This is my aunt.'], jawaban_benar: 'This is my sister.', level: 2, explanation: 'Adik perempuan diterjemahkan menjadi "sister".' },
    { soal: 'A: "Who is he?"\nB: "___ is my brother."', pilihan: ['She', 'He', 'It', 'They'], jawaban_benar: 'He', level: 2, explanation: '"He" digunakan untuk kata ganti laki-laki.' },
    { soal: 'A: "Who is she?"\nB: "___ is my mother."', pilihan: ['He', 'She', 'We', 'I'], jawaban_benar: 'She', level: 2, explanation: '"She" digunakan untuk kata ganti perempuan.' },
    { soal: 'Rearrange: is - This - father - my.', pilihan: ['My is father this.', 'This father is my.', 'This is my father.', 'Is this father my.'], jawaban_benar: 'This is my father.', level: 2, explanation: 'Susunan kalimat positif yang benar adalah "This is my father".' },
    { soal: 'Mr. Budi is Andi\'s father. Andi is Mr. Budi\'s...', pilihan: ['Daughter', 'Son', 'Brother', 'Uncle'], jawaban_benar: 'Son', level: 2, explanation: 'Andi (anak laki-laki) adalah "son" bagi Pak Budi.' },
    // 3 Sukar
    { soal: 'Read the text:\n"My name is Rina. I have a brother. His name is Doni."\nWho is Doni?', pilihan: ['Rina\'s father', 'Rina\'s sister', 'Rina\'s brother', 'Rina\'s uncle'], jawaban_benar: 'Rina\'s brother', level: 3, explanation: 'Teks menyebutkan Doni adalah saudara laki-laki Rina (brother).' },
    { soal: 'Choose the correct sentence!', pilihan: ['She is my father.', 'He is my mother.', 'He is my grandfather.', 'She are my sister.'], jawaban_benar: 'He is my grandfather.', level: 3, explanation: 'He (laki-laki) cocok dengan grandfather. She (perempuan) tidak cocok dengan father/mother, dan "She are" salah secara tata bahasa.' },
    { soal: '"Kakek dan Nenek" in English is called...', pilihan: ['Parents', 'Grandparents', 'Children', 'Siblings'], jawaban_benar: 'Grandparents', level: 3, explanation: 'Gabungan kakek dan nenek disebut kakek-nenek (Grandparents).' }
  ],
  'k2-bing-04': [
    // 10 Mudah
    { soal: '"Book" in Indonesian is...', pilihan: ['Tas', 'Buku', 'Pensil', 'Penghapus'], jawaban_benar: 'Buku', level: 1, explanation: 'Book = buku.' },
    { soal: '"Pencil" in Indonesian is...', pilihan: ['Pulpen', 'Pensil', 'Buku', 'Meja'], jawaban_benar: 'Pensil', level: 1, explanation: 'Pencil = pensil.' },
    { soal: '"Eraser" in Indonesian is...', pilihan: ['Penghapus', 'Penggaris', 'Papan tulis', 'Kursi'], jawaban_benar: 'Penghapus', level: 1, explanation: 'Eraser = penghapus.' },
    { soal: '"Ruler" in Indonesian is...', pilihan: ['Penghapus', 'Buku', 'Penggaris', 'Tas'], jawaban_benar: 'Penggaris', level: 1, explanation: 'Ruler = penggaris.' },
    { soal: 'The teacher writes on the...', pilihan: ['Desk', 'Chair', 'Whiteboard', 'Bag'], jawaban_benar: 'Whiteboard', level: 1, explanation: 'Guru menulis di papan tulis (whiteboard).' },
    { soal: 'I sit on a...', pilihan: ['Table', 'Chair', 'Bag', 'Pencil'], jawaban_benar: 'Chair', level: 1, explanation: 'Kita duduk di atas kursi (chair).' },
    { soal: 'I put my books in my...', pilihan: ['Bag', 'Shoe', 'Hat', 'Eraser'], jawaban_benar: 'Bag', level: 1, explanation: 'Buku-buku dimasukkan ke dalam tas (bag).' },
    { soal: 'Translate to English: "Meja"', pilihan: ['Chair', 'Table / Desk', 'Book', 'Window'], jawaban_benar: 'Table / Desk', level: 1, explanation: 'Meja adalah table atau desk.' },
    { soal: 'What is this? 🖊️', pilihan: ['A pencil', 'A pen', 'An eraser', 'A ruler'], jawaban_benar: 'A pen', level: 1, explanation: 'Gambar tersebut adalah pulpen (pen).' },
    { soal: 'Where do you read and study at school?', pilihan: ['In the kitchen', 'In the bathroom', 'In the classroom', 'In the bedroom'], jawaban_benar: 'In the classroom', level: 1, explanation: 'Kita belajar di ruang kelas (classroom).' },
    // 7 Sedang
    { soal: 'A: "What is this?"\nB: "It is a ___." (Peta)', pilihan: ['Map', 'Book', 'Bag', 'Door'], jawaban_benar: 'Map', level: 2, explanation: 'Peta dalam bahasa Inggris adalah map.' },
    { soal: 'Which one is NOT a classroom object?', pilihan: ['Whiteboard', 'Bed', 'Desk', 'Chair'], jawaban_benar: 'Bed', level: 2, explanation: 'Bed (tempat tidur) tidak ada di ruang kelas.' },
    { soal: 'I use a ___ to sharpen my pencil.', pilihan: ['Ruler', 'Eraser', 'Sharpener', 'Pen'], jawaban_benar: 'Sharpener', level: 2, explanation: 'Rautan pensil dalam bahasa Inggris adalah sharpener.' },
    { soal: 'Look at the picture in your mind: A long yellow thing to measure length. It is a...', pilihan: ['Book', 'Bag', 'Ruler', 'Chair'], jawaban_benar: 'Ruler', level: 2, explanation: 'Alat pengukur panjang adalah penggaris (ruler).' },
    { soal: 'A: "How many books do you have?"\nB: "I have ___." (Tiga)', pilihan: ['Two', 'Three', 'Four', 'Five'], jawaban_benar: 'Three', level: 2, explanation: 'Tiga adalah three.' },
    { soal: 'Rearrange these letters: W - O - N - D - I - W', pilihan: ['WODNIW', 'WINDOW', 'WINDWO', 'DOWWIN'], jawaban_benar: 'WINDOW', level: 2, explanation: 'Menjadi WINDOW (jendela).' },
    { soal: '___ is my bag.', pilihan: ['This', 'These', 'Those', 'Am'], jawaban_benar: 'This', level: 2, explanation: 'This digunakan untuk menunjuk benda tunggal di dekat kita.' },
    // 3 Sukar
    { soal: 'Read carefully:\n"I have a blue bag. In my bag, there are two pencils, one eraser, and three books."\nHow many pencils are in the bag?', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Two', level: 3, explanation: 'Teks menyebutkan "two pencils" (dua pensil).' },
    { soal: 'Choose the correct sentence!', pilihan: ['This are a book.', 'These is a pen.', 'This is a chair.', 'That are a desk.'], jawaban_benar: 'This is a chair.', level: 3, explanation: '"This is" digunakan untuk subjek tunggal. "Are" tidak cocok untuk tunggal.' },
    { soal: 'What do you use to color a picture?', pilihan: ['An eraser', 'A crayon', 'A ruler', 'A desk'], jawaban_benar: 'A crayon', level: 3, explanation: 'Untuk mewarnai gambar kita menggunakan krayon atau pensil warna.' }
  ],
  'k2-bing-05': [
    // 10 Mudah
    { soal: '"Stand up" means...', pilihan: ['Duduk', 'Berdiri', 'Lari', 'Diam'], jawaban_benar: 'Berdiri', level: 1, explanation: 'Stand up adalah perintah untuk berdiri.' },
    { soal: '"Sit down" means...', pilihan: ['Berdiri', 'Duduk', 'Tidur', 'Makan'], jawaban_benar: 'Duduk', level: 1, explanation: 'Sit down adalah perintah untuk duduk.' },
    { soal: '"Open the door" means...', pilihan: ['Tutup pintu', 'Buka pintu', 'Buka jendela', 'Tutup buku'], jawaban_benar: 'Buka pintu', level: 1, explanation: 'Open = buka, the door = pintu.' },
    { soal: '"Close the window" means...', pilihan: ['Buka pintu', 'Tutup pintu', 'Buka jendela', 'Tutup jendela'], jawaban_benar: 'Tutup jendela', level: 1, explanation: 'Close = tutup, the window = jendela.' },
    { soal: '"Listen" means...', pilihan: ['Bicara', 'Dengarkan', 'Tulis', 'Baca'], jawaban_benar: 'Dengarkan', level: 1, explanation: 'Listen berarti mendengarkan.' },
    { soal: '"Look at the board" means...', pilihan: ['Tulis di papan', 'Lihat ke papan tulis', 'Hapus papan', 'Bawa papan'], jawaban_benar: 'Lihat ke papan tulis', level: 1, explanation: 'Look at = lihat ke, the board = papan tulis.' },
    { soal: 'The teacher says: "___ your book!" (Buka bukumu)', pilihan: ['Close', 'Open', 'Read', 'Write'], jawaban_benar: 'Open', level: 1, explanation: 'Buka = Open.' },
    { soal: '"Be quiet, please." This means...', pilihan: ['Ayo bernyanyi', 'Harap tenang/diam', 'Silakan berdiri', 'Cepat lari'], jawaban_benar: 'Harap tenang/diam', level: 1, explanation: 'Be quiet = tenang/diam.' },
    { soal: '"Come here" means...', pilihan: ['Pergi sana', 'Datang ke sini', 'Duduk di situ', 'Berdiri di sini'], jawaban_benar: 'Datang ke sini', level: 1, explanation: 'Come here = datang ke sini.' },
    { soal: 'To make an instruction polite, we use the word...', pilihan: ['Sorry', 'No', 'Please', 'Bad'], jawaban_benar: 'Please', level: 1, explanation: 'Menambahkan kata "Please" (tolong/silakan) membuat kalimat lebih sopan.' },
    // 7 Sedang
    { soal: 'What is the opposite of "Stand up"?', pilihan: ['Run away', 'Sit down', 'Jump up', 'Walk around'], jawaban_benar: 'Sit down', level: 2, explanation: 'Lawan dari berdiri (stand up) adalah duduk (sit down).' },
    { soal: 'Translate: "Tolong bersihkan papan tulis."', pilihan: ['Clean the board, please.', 'Look at the board, please.', 'Write on the board, please.', 'Close the board, please.'], jawaban_benar: 'Clean the board, please.', level: 2, explanation: 'Membersihkan = clean.' },
    { soal: 'The teacher says, "___ your hands!" (Angkat tanganmu)', pilihan: ['Put down', 'Raise', 'Shake', 'Wash'], jawaban_benar: 'Raise', level: 2, explanation: 'Mengangkat tangan dalam bahasa Inggris adalah "Raise your hands".' },
    { soal: 'If it is dark in the classroom, the teacher will say...', pilihan: ['Turn off the light, please.', 'Turn on the light, please.', 'Close the book, please.', 'Open the bag, please.'], jawaban_benar: 'Turn on the light, please.', level: 2, explanation: 'Nyalakan lampu = Turn on the light.' },
    { soal: 'Rearrange these words: down - Sit - please - ,', pilihan: ['Please, down sit.', 'Sit please, down.', 'Sit down, please.', 'Down sit, please.'], jawaban_benar: 'Sit down, please.', level: 2, explanation: 'Urutan kalimat perintah yang baik adalah "Sit down, please."' },
    { soal: '"Don\'t talk!" means...', pilihan: ['Jangan lari', 'Jangan tidur', 'Jangan bicara', 'Jangan makan'], jawaban_benar: 'Jangan bicara', level: 2, explanation: 'Don\'t = jangan, talk = bicara.' },
    { soal: 'The opposite of "Open your book" is...', pilihan: ['Read your book', 'Write in your book', 'Close your book', 'Give your book'], jawaban_benar: 'Close your book', level: 2, explanation: 'Lawan buka (open) adalah tutup (close).' },
    // 3 Sukar
    { soal: 'Read the situation:\nThe classroom is very noisy. The students are shouting. What should the teacher say?', pilihan: ['Stand up, please.', 'Open your books, please.', 'Be quiet, please.', 'Come here, please.'], jawaban_benar: 'Be quiet, please.', level: 3, explanation: 'Jika kelas ribut, guru akan meminta siswa untuk tenang (Be quiet).' },
    { soal: 'Which of the following is a negative command (larangan)?', pilihan: ['Stand up.', 'Don\'t run in the classroom.', 'Open the window.', 'Listen to me.'], jawaban_benar: 'Don\'t run in the classroom.', level: 3, explanation: 'Larangan diawali dengan kata "Don\'t" (jangan).' },
    { soal: 'Match the action:\nYou want to ask a question in class. The teacher tells you to...', pilihan: ['Close your eyes.', 'Raise your hand.', 'Go to sleep.', 'Clean the board.'], jawaban_benar: 'Raise your hand.', level: 3, explanation: 'Untuk bertanya, biasanya siswa diminta angkat tangan (raise hand).' }
  ]
};

let sql = `
-- Migration: 050_seed_k2_bing_batch_1.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bing-01 sampai 05 (Total 100 soal)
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

fs.writeFileSync('supabase/migrations/050_seed_k2_bing_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/050_seed_k2_bing_batch_1.sql (100 soal real k2-bing)');
