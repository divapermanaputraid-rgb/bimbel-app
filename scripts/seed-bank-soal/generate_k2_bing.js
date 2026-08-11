const fs = require('fs');

const materials = [
  { id: 'k2-bing-01', judul: 'Hello, How Are You?' },
  { id: 'k2-bing-02', judul: 'Numbers and Colors' },
  { id: 'k2-bing-03', judul: 'My Family' },
  { id: 'k2-bing-04', judul: 'My Classroom' },
  { id: 'k2-bing-05', judul: 'Stand Up, Please!' },
  { id: 'k2-bing-06', judul: 'Head, Shoulders, Knees' },
  { id: 'k2-bing-07', judul: 'My Daily Activities' },
  { id: 'k2-bing-08', judul: 'Do You Like Apples?' },
  { id: 'k2-bing-09', judul: 'Animals Around Me' },
  { id: 'k2-bing-10', judul: 'My House' }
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
  ],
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
-- Migration: 049_seed_k2_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k2-bing-01 sampai 10 (Total 200 soal)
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

fs.writeFileSync('supabase/migrations/049_seed_k2_bing_all.sql', sql);
console.log('Seed file generated: supabase/migrations/049_seed_k2_bing_all.sql (200 soal real k2-bing)');
