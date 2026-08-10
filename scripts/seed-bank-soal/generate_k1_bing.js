const fs = require('fs');

const materials = [
  { id: 'k1-bing-01', judul: 'How Are You?' },
  { id: 'k1-bing-02', judul: 'I am Kimi' },
  { id: 'k1-bing-03', judul: 'My Name is Joshua' },
  { id: 'k1-bing-04', judul: 'My Number Is Ten' },
  { id: 'k1-bing-05', judul: 'I Have Four Books' },
  { id: 'k1-bing-06', judul: 'My Garden Is Colorful' },
  { id: 'k1-bing-07', judul: 'It Is a Big Circle' }
];

const soalData = {
  'k1-bing-01': [
    // 10 Mudah
    { soal: 'When you meet someone in the morning, you say...', pilihan: ['Good night', 'Good morning', 'Good afternoon', 'Goodbye'], jawaban_benar: 'Good morning', level: 1, explanation: 'Good morning = Selamat pagi.' },
    { soal: 'How do you say "Halo" in English?', pilihan: ['Goodbye', 'Thank you', 'Hello', 'Sorry'], jawaban_benar: 'Hello', level: 1, explanation: 'Hello = Halo.' },
    { soal: '"Good night" in Indonesian is...', pilihan: ['Selamat pagi', 'Selamat siang', 'Selamat malam (untuk tidur)', 'Selamat tinggal'], jawaban_benar: 'Selamat malam (untuk tidur)', level: 1, explanation: 'Good night diucapkan saat berpisah di malam hari / mau tidur.' },
    { soal: 'A: "How are you?"\nB: "I am ___"', pilihan: ['Fine', 'Five', 'Fish', 'Food'], jawaban_benar: 'Fine', level: 1, explanation: 'I am fine = Saya baik-baik saja.' },
    { soal: 'When you leave your friend, you say...', pilihan: ['Hello', 'Hi', 'Goodbye', 'Good morning'], jawaban_benar: 'Goodbye', level: 1, explanation: 'Goodbye = Selamat tinggal.' },
    { soal: '"Good afternoon" in Indonesian is...', pilihan: ['Selamat pagi', 'Selamat siang / sore', 'Selamat malam', 'Halo'], jawaban_benar: 'Selamat siang / sore', level: 1, explanation: 'Good afternoon diucapkan pada siang/sore hari.' },
    { soal: '"Thank you" in Indonesian is...', pilihan: ['Terima kasih', 'Sama-sama', 'Maaf', 'Tolong'], jawaban_benar: 'Terima kasih', level: 1, explanation: 'Thank you = Terima kasih.' },
    { soal: 'How do you say "Maaf" in English?', pilihan: ['Please', 'Sorry', 'Hello', 'Fine'], jawaban_benar: 'Sorry', level: 1, explanation: 'Sorry = Maaf.' },
    { soal: 'A: "Thank you."\nB: "You are ___"', pilihan: ['Welcome', 'Fine', 'Hello', 'Goodbye'], jawaban_benar: 'Welcome', level: 1, explanation: 'You are welcome = Sama-sama.' },
    { soal: 'If you want to ask for help, you say...', pilihan: ['Sorry', 'Goodbye', 'Please', 'Hello'], jawaban_benar: 'Please', level: 1, explanation: 'Please = Tolong / silakan.' },
    // 7 Sedang
    { soal: 'Rearrange these words: are - How - you - ?', pilihan: ['Are How you?', 'How you are?', 'How are you?', 'You are How?'], jawaban_benar: 'How are you?', level: 2, explanation: 'How are you = Apa kabarmu?' },
    { soal: 'Choose the correct greeting for 8:00 PM (malam hari, belum tidur).', pilihan: ['Good morning', 'Good afternoon', 'Good evening', 'Good night'], jawaban_benar: 'Good evening', level: 2, explanation: 'Good evening diucapkan sebagai sapaan saat malam hari. Good night untuk pamitan/tidur.' },
    { soal: 'Translate to English: "Selamat tinggal, Budi."', pilihan: ['Hello, Budi.', 'Goodbye, Budi.', 'Good morning, Budi.', 'Thank you, Budi.'], jawaban_benar: 'Goodbye, Budi.', level: 2, explanation: 'Selamat tinggal = Goodbye.' },
    { soal: 'A: "Good morning, Mrs. Rita."\nB: "____, Ani."', pilihan: ['Good night', 'Goodbye', 'Good morning', 'Hello'], jawaban_benar: 'Good morning', level: 2, explanation: 'Sapaan Good morning dibalas dengan Good morning.' },
    { soal: 'Rearrange these letters: O - R - Y - S - R', pilihan: ['SROYY', 'SORRY', 'RYROS', 'ROYRS'], jawaban_benar: 'SORRY', level: 2, explanation: 'S-O-R-R-Y (Maaf).' },
    { soal: 'What do you say when you make a mistake?', pilihan: ['I am fine', 'Thank you', 'I am sorry', 'Good morning'], jawaban_benar: 'I am sorry', level: 2, explanation: 'Saat melakukan kesalahan, kita mengucapkan I am sorry.' },
    { soal: 'Which one is NOT a greeting?', pilihan: ['Hello', 'Good morning', 'Good evening', 'Apple'], jawaban_benar: 'Apple', level: 2, explanation: 'Apple adalah buah (apel), bukan sapaan.' },
    // 3 Sukar
    { soal: 'Read the dialogue:\nTom: "Hello, Jerry. How are you?"\nJerry: "Hi, Tom. I am fine, thank you."\nHow is Jerry?', pilihan: ['He is sad', 'He is fine', 'He is angry', 'He is sleepy'], jawaban_benar: 'He is fine', level: 3, explanation: 'Jerry berkata "I am fine".' },
    { soal: 'Choose the correct spelling!', pilihan: ['Gud morning', 'Good mornin', 'Good morning', 'God morning'], jawaban_benar: 'Good morning', level: 3, explanation: 'Ejaan yang tepat adalah "Good morning".' },
    { soal: 'You meet your teacher at 2:00 PM. What do you say?', pilihan: ['Good morning', 'Good afternoon', 'Good evening', 'Good night'], jawaban_benar: 'Good afternoon', level: 3, explanation: 'Jam 2 siang (2:00 PM) menggunakan Good afternoon.' }
  ],
  'k1-bing-02': [
    // 10 Mudah
    { soal: 'A: "Hello, ___ am Kimi."', pilihan: ['I', 'You', 'He', 'She'], jawaban_benar: 'I', level: 1, explanation: 'I am = Saya adalah.' },
    { soal: '"I am a boy." Boy means...', pilihan: ['Anak perempuan', 'Anak laki-laki', 'Guru', 'Orang tua'], jawaban_benar: 'Anak laki-laki', level: 1, explanation: 'Boy = anak laki-laki.' },
    { soal: '"I am a girl." Girl means...', pilihan: ['Anak perempuan', 'Anak laki-laki', 'Guru', 'Paman'], jawaban_benar: 'Anak perempuan', level: 1, explanation: 'Girl = anak perempuan.' },
    { soal: '"Student" in Indonesian is...', pilihan: ['Guru', 'Murid / Siswa', 'Polisi', 'Dokter'], jawaban_benar: 'Murid / Siswa', level: 1, explanation: 'Student = murid.' },
    { soal: '"Teacher" in Indonesian is...', pilihan: ['Murid', 'Guru', 'Petani', 'Pilot'], jawaban_benar: 'Guru', level: 1, explanation: 'Teacher = guru.' },
    { soal: 'A: "Are you a boy?"\nB: "Yes, I ___."', pilihan: ['am', 'is', 'are', 'do'], jawaban_benar: 'am', level: 1, explanation: 'Pasangan untuk I adalah am (I am).' },
    { soal: 'A: "Are you a teacher?"\nB: "No, I am a ___." (murid)', pilihan: ['Doctor', 'Police', 'Student', 'Pilot'], jawaban_benar: 'Student', level: 1, explanation: 'Murid = student.' },
    { soal: 'I am 7 years old. "Seven" is...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '7', level: 1, explanation: 'Seven = 7.' },
    { soal: '"I" in Indonesian is...', pilihan: ['Kamu', 'Saya / Aku', 'Dia', 'Mereka'], jawaban_benar: 'Saya / Aku', level: 1, explanation: 'I = saya.' },
    { soal: '"You" in Indonesian is...', pilihan: ['Saya', 'Kamu', 'Kita', 'Kami'], jawaban_benar: 'Kamu', level: 1, explanation: 'You = kamu.' },
    // 7 Sedang
    { soal: 'A: "How old are you?"\nB: "___ am seven years old."', pilihan: ['I', 'You', 'He', 'She'], jawaban_benar: 'I', level: 2, explanation: '"I am" digunakan untuk menyebutkan umur diri sendiri.' },
    { soal: 'Translate: "Saya adalah seorang anak perempuan."', pilihan: ['I am a boy.', 'I am a girl.', 'I am a teacher.', 'I am a book.'], jawaban_benar: 'I am a girl.', level: 2, explanation: 'Anak perempuan = a girl.' },
    { soal: 'Rearrange these words: am - I - student - a.', pilihan: ['I student am a.', 'Am I a student.', 'I am a student.', 'A student am I.'], jawaban_benar: 'I am a student.', level: 2, explanation: 'Subjek + To Be + Keterangan: I am a student.' },
    { soal: 'Which one is correct?', pilihan: ['I is a boy.', 'I are a boy.', 'I am a boy.', 'I does a boy.'], jawaban_benar: 'I am a boy.', level: 2, explanation: 'To be untuk I adalah am.' },
    { soal: 'Rina is a ...', pilihan: ['Boy', 'Girl', 'Car', 'Apple'], jawaban_benar: 'Girl', level: 2, explanation: 'Rina adalah nama anak perempuan (girl).' },
    { soal: 'Budi is a ...', pilihan: ['Boy', 'Girl', 'Table', 'Flower'], jawaban_benar: 'Boy', level: 2, explanation: 'Budi adalah nama anak laki-laki (boy).' },
    { soal: 'A: "Nice to meet you."\nB: "___"', pilihan: ['Thank you.', 'I am fine.', 'Nice to meet you too.', 'Goodbye.'], jawaban_benar: 'Nice to meet you too.', level: 2, explanation: 'Balasan salam kenal adalah "Nice to meet you too" (senang bertemu denganmu juga).' },
    // 3 Sukar
    { soal: 'Read the text:\n"Hello. I am Siti. I am a girl. I am a student."\nWho is Siti?', pilihan: ['A teacher', 'A boy', 'A girl and a student', 'A doctor'], jawaban_benar: 'A girl and a student', level: 3, explanation: 'Teks menyebutkan "I am a girl. I am a student."' },
    { soal: 'Choose the correct question for this answer:\n"I am six years old."', pilihan: ['What is your name?', 'How are you?', 'Where are you?', 'How old are you?'], jawaban_benar: 'How old are you?', level: 3, explanation: '"How old are you?" digunakan untuk menanyakan umur.' },
    { soal: 'If you are introducing yourself, you say...', pilihan: ['Goodbye.', 'I am...', 'How are you?', 'Thank you.'], jawaban_benar: 'I am...', level: 3, explanation: 'Untuk memperkenalkan diri, kita menggunakan "I am..." (Saya adalah...).' }
  ],
  'k1-bing-03': [
    // 10 Mudah
    { soal: 'A: "What is your name?"\nB: "___ name is Joshua."', pilihan: ['My', 'Your', 'His', 'Her'], jawaban_benar: 'My', level: 1, explanation: '"My name" artinya namaku.' },
    { soal: '"Name" in Indonesian is...', pilihan: ['Umur', 'Nama', 'Alamat', 'Sekolah'], jawaban_benar: 'Nama', level: 1, explanation: 'Name = nama.' },
    { soal: 'To ask someone\'s name, we say...', pilihan: ['How are you?', 'What is your name?', 'How old are you?', 'Where are you?'], jawaban_benar: 'What is your name?', level: 1, explanation: '"What is your name?" = Siapa namamu?' },
    { soal: 'A: "___ is your name?"\nB: "My name is Aisyah."', pilihan: ['What', 'Who', 'Where', 'How'], jawaban_benar: 'What', level: 1, explanation: 'Gunakan "What" untuk menanyakan benda/hal (nama).' },
    { soal: '"My" in Indonesian is...', pilihan: ['Punyaku (milikku)', 'Punyamu (milikmu)', 'Punya dia', 'Punya kita'], jawaban_benar: 'Punyaku (milikku)', level: 1, explanation: 'My = kepunyaanku.' },
    { soal: '"Your" in Indonesian is...', pilihan: ['Punyaku', 'Punyamu (milikmu)', 'Punya dia', 'Punya mereka'], jawaban_benar: 'Punyamu (milikmu)', level: 1, explanation: 'Your = kepunyaanmu.' },
    { soal: 'A: "Is your name Cici?"\nB: "Yes, it ___."', pilihan: ['am', 'is', 'are', 'do'], jawaban_benar: 'is', level: 1, explanation: 'Kata ganti "name" adalah "it", maka to be-nya adalah "is".' },
    { soal: 'Translate: "Namaku Budi."', pilihan: ['Your name is Budi.', 'My name is Budi.', 'His name is Budi.', 'Her name is Budi.'], jawaban_benar: 'My name is Budi.', level: 1, explanation: 'Namaku = My name is.' },
    { soal: 'A: "What is your name?"\nB: "___ am Rio."', pilihan: ['I', 'My', 'You', 'He'], jawaban_benar: 'I', level: 1, explanation: 'Bisa dijawab dengan "I am Rio" (Saya Rio).' },
    { soal: 'If you want to know a new friend\'s name, you ask...', pilihan: ['What is my name?', 'What is your name?', 'What is his name?', 'What is her name?'], jawaban_benar: 'What is your name?', level: 1, explanation: 'Siapa namamu = What is your name?' },
    // 7 Sedang
    { soal: 'Rearrange: is - name - What - your - ?', pilihan: ['What is your name?', 'Your name is What?', 'What your name is?', 'Is your name What?'], jawaban_benar: 'What is your name?', level: 2, explanation: 'Susunan yang benar: What is your name?' },
    { soal: 'Translate: "Siapa namamu?"', pilihan: ['How are you?', 'How old are you?', 'What is your name?', 'Where do you live?'], jawaban_benar: 'What is your name?', level: 2, explanation: 'Siapa namamu = What is your name?' },
    { soal: 'A: "Are you Made?"\nB: "No, I am ___ Made. I am Joshua."', pilihan: ['not', 'no', 'is', 'am'], jawaban_benar: 'not', level: 2, explanation: 'Kalimat negatif untuk "I am" adalah "I am not".' },
    { soal: 'Rearrange these letters to make a word asking for identity: N - A - E - M', pilihan: ['NEMA', 'MEAN', 'NAME', 'AMEN'], jawaban_benar: 'NAME', level: 2, explanation: 'Membentuk kata NAME (nama).' },
    { soal: 'Which sentence is correct?', pilihan: ['My name am Rina.', 'My name are Rina.', 'My name is Rina.', 'My name be Rina.'], jawaban_benar: 'My name is Rina.', level: 2, explanation: '"My name" tunggal, to be-nya adalah "is".' },
    { soal: 'Read: "Hello, my name is Tono. I am a boy."\nWhat is the boy\'s name?', pilihan: ['Hello', 'Boy', 'Tono', 'I'], jawaban_benar: 'Tono', level: 2, explanation: 'Dia mengatakan "my name is Tono".' },
    { soal: 'A: "What is your name?"\nB: "___"', pilihan: ['I am fine.', 'I am six.', 'My name is Dini.', 'Thank you.'], jawaban_benar: 'My name is Dini.', level: 2, explanation: 'Jawaban yang sesuai dengan pertanyaan nama adalah My name is Dini.' },
    // 3 Sukar
    { soal: 'Read the dialogue:\nTeacher: "What is your name?"\nStudent: "My name is Kevin."\nTeacher: "Nice to meet you, Kevin."\nStudent: "___"\nWhat should the student say?', pilihan: ['Nice to meet you too.', 'I am fine.', 'Goodbye.', 'I am six.'], jawaban_benar: 'Nice to meet you too.', level: 3, explanation: 'Balasan salam kenal adalah "Nice to meet you too".' },
    { soal: 'Translate into English: "Halo, namaku Siti. Siapa namamu?"', pilihan: ['Hello, my name is Siti. How are you?', 'Hello, my name is Siti. What is your name?', 'Hello, I am Siti. How old are you?', 'Goodbye, my name is Siti. What is your name?'], jawaban_benar: 'Hello, my name is Siti. What is your name?', level: 3, explanation: 'Halo = Hello, Namaku = My name is, Siapa namamu = What is your name?' },
    { soal: 'Choose the INCORRECT (salah) sentence.', pilihan: ['I am Budi.', 'My name is Budi.', 'My name am Budi.', 'I am a boy.'], jawaban_benar: 'My name am Budi.', level: 3, explanation: '"My name am" salah secara tata bahasa. Seharusnya "My name is".' }
  ],
  'k1-bing-04': [
    // 10 Mudah
    { soal: '"One" in Indonesian is...', pilihan: ['Satu', 'Dua', 'Tiga', 'Empat'], jawaban_benar: 'Satu', level: 1, explanation: 'One = 1.' },
    { soal: '"Two" in Indonesian is...', pilihan: ['Satu', 'Dua', 'Tiga', 'Empat'], jawaban_benar: 'Dua', level: 1, explanation: 'Two = 2.' },
    { soal: '"Three" in Indonesian is...', pilihan: ['Dua', 'Tiga', 'Empat', 'Lima'], jawaban_benar: 'Tiga', level: 1, explanation: 'Three = 3.' },
    { soal: '"Four" in Indonesian is...', pilihan: ['Tiga', 'Empat', 'Lima', 'Enam'], jawaban_benar: 'Empat', level: 1, explanation: 'Four = 4.' },
    { soal: '"Five" in Indonesian is...', pilihan: ['Empat', 'Lima', 'Enam', 'Tujuh'], jawaban_benar: 'Lima', level: 1, explanation: 'Five = 5.' },
    { soal: 'What comes after Five?', pilihan: ['Four', 'Six', 'Seven', 'Eight'], jawaban_benar: 'Six', level: 1, explanation: 'Setelah 5 adalah 6 (Six).' },
    { soal: '"Seven" means...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 1, explanation: 'Seven = 7.' },
    { soal: '"Eight" means...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '8', level: 1, explanation: 'Eight = 8.' },
    { soal: '"Nine" means...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 1, explanation: 'Nine = 9.' },
    { soal: '"Ten" means...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: 'Ten = 10.' },
    // 7 Sedang
    { soal: 'Count the stars: ⭐ ⭐ ⭐. How many stars?', pilihan: ['Two', 'Three', 'Four', 'Five'], jawaban_benar: 'Three', level: 2, explanation: 'Ada 3 bintang (Three).' },
    { soal: 'Count the apples: 🍎 🍎 🍎 🍎. How many apples?', pilihan: ['Three', 'Four', 'Five', 'Six'], jawaban_benar: 'Four', level: 2, explanation: 'Ada 4 apel (Four).' },
    { soal: 'I have ___ fingers on one hand.', pilihan: ['Four', 'Five', 'Six', 'Ten'], jawaban_benar: 'Five', level: 2, explanation: 'Satu tangan memiliki 5 jari (Five).' },
    { soal: 'What is 2 + 3 in English?', pilihan: ['Four', 'Five', 'Six', 'Seven'], jawaban_benar: 'Five', level: 2, explanation: '2 + 3 = 5 (Five).' },
    { soal: 'What is 10 - 2 in English?', pilihan: ['Seven', 'Eight', 'Nine', 'Ten'], jawaban_benar: 'Eight', level: 2, explanation: '10 - 2 = 8 (Eight).' },
    { soal: 'Rearrange these letters: E - V - E - S - N', pilihan: ['SEVEN', 'SNEVE', 'VENSE', 'NEVES'], jawaban_benar: 'SEVEN', level: 2, explanation: 'Membentuk kata SEVEN (7).' },
    { soal: 'Which number is spelled INCORRECTLY (salah)?', pilihan: ['One', 'Two', 'Tree', 'Four'], jawaban_benar: 'Tree', level: 2, explanation: 'Seharusnya Three. Tree artinya pohon.' },
    // 3 Sukar
    { soal: 'Read and solve: "I have six pencils. My mother gives me four more pencils. How many pencils do I have now?"', pilihan: ['Eight', 'Nine', 'Ten', 'Eleven'], jawaban_benar: 'Ten', level: 3, explanation: '6 + 4 = 10 (Ten).' },
    { soal: 'Which sequence is correct?', pilihan: ['One, Two, Three, Four', 'One, Tree, Two, Four', 'Four, Five, Seven, Six', 'Eight, Nine, Seven, Ten'], jawaban_benar: 'One, Two, Three, Four', level: 3, explanation: 'Urutan dan ejaan yang benar adalah 1, 2, 3, 4.' },
    { soal: 'What number comes before Nine?', pilihan: ['Seven', 'Eight', 'Ten', 'Eleven'], jawaban_benar: 'Eight', level: 3, explanation: 'Sebelum 9 adalah 8 (Eight).' }
  ],
  'k1-bing-05': [
    // 10 Mudah
    { soal: '"Book" in Indonesian is...', pilihan: ['Buku', 'Tas', 'Pensil', 'Meja'], jawaban_benar: 'Buku', level: 1, explanation: 'Book = buku.' },
    { soal: '"Pencil" in Indonesian is...', pilihan: ['Pulpen', 'Pensil', 'Penghapus', 'Buku'], jawaban_benar: 'Pensil', level: 1, explanation: 'Pencil = pensil.' },
    { soal: '"Bag" in Indonesian is...', pilihan: ['Topi', 'Sepatu', 'Tas', 'Baju'], jawaban_benar: 'Tas', level: 1, explanation: 'Bag = tas.' },
    { soal: '"Eraser" in Indonesian is...', pilihan: ['Penggaris', 'Penghapus', 'Papan tulis', 'Kursi'], jawaban_benar: 'Penghapus', level: 1, explanation: 'Eraser = penghapus.' },
    { soal: '"Ruler" in Indonesian is...', pilihan: ['Pensil', 'Buku', 'Penggaris', 'Meja'], jawaban_benar: 'Penggaris', level: 1, explanation: 'Ruler = penggaris.' },
    { soal: '"Desk" in Indonesian is...', pilihan: ['Kursi', 'Meja', 'Lantai', 'Jendela'], jawaban_benar: 'Meja', level: 1, explanation: 'Desk = meja (meja belajar).' },
    { soal: '"Chair" in Indonesian is...', pilihan: ['Meja', 'Kursi', 'Papan tulis', 'Pintu'], jawaban_benar: 'Kursi', level: 1, explanation: 'Chair = kursi.' },
    { soal: '"Pen" in Indonesian is...', pilihan: ['Pensil', 'Pulpen', 'Penghapus', 'Buku'], jawaban_benar: 'Pulpen', level: 1, explanation: 'Pen = pulpen.' },
    { soal: 'I write in my...', pilihan: ['Bag', 'Chair', 'Book', 'Eraser'], jawaban_benar: 'Book', level: 1, explanation: 'Kita menulis di dalam buku (book).' },
    { soal: 'I sit on a...', pilihan: ['Desk', 'Chair', 'Bag', 'Ruler'], jawaban_benar: 'Chair', level: 1, explanation: 'Kita duduk di kursi (chair).' },
    // 7 Sedang
    { soal: 'I have four ___. (buku)', pilihan: ['book', 'books', 'bag', 'bags'], jawaban_benar: 'books', level: 2, explanation: 'Karena lebih dari 1 (empat), gunakan akhiran "s" (books).' },
    { soal: 'A: "How many pencils do you have?"\nB: "I have ___ pencils." (Dua)', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Two', level: 2, explanation: 'Dua = Two.' },
    { soal: 'I use a ___ to draw a straight line. (garis lurus)', pilihan: ['Bag', 'Eraser', 'Ruler', 'Chair'], jawaban_benar: 'Ruler', level: 2, explanation: 'Untuk membuat garis lurus kita butuh penggaris (ruler).' },
    { soal: 'If I make a mistake in writing with a pencil, I use an...', pilihan: ['Pen', 'Eraser', 'Book', 'Desk'], jawaban_benar: 'Eraser', level: 2, explanation: 'Untuk menghapus tulisan pensil kita gunakan penghapus (eraser).' },
    { soal: 'Rearrange these letters: G - A - B', pilihan: ['GBA', 'BGA', 'BAG', 'AGB'], jawaban_benar: 'BAG', level: 2, explanation: 'Membentuk kata BAG (tas).' },
    { soal: 'Translate: "Saya punya tiga pensil."', pilihan: ['I have three pencils.', 'I have two pencils.', 'I have three books.', 'I have four pens.'], jawaban_benar: 'I have three pencils.', level: 2, explanation: 'Saya punya = I have, tiga = three, pensil = pencils.' },
    { soal: 'Which one is NOT in your bag?', pilihan: ['Book', 'Pencil', 'Desk', 'Eraser'], jawaban_benar: 'Desk', level: 2, explanation: 'Meja (desk) tidak dimasukkan ke dalam tas.' },
    // 3 Sukar
    { soal: 'Read the text:\n"I have one bag. In my bag, there are two books, three pencils, and one eraser."\nHow many things (benda) are IN the bag?', pilihan: ['Three', 'Four', 'Five', 'Six'], jawaban_benar: 'Six', level: 3, explanation: '2 buku + 3 pensil + 1 penghapus = 6 benda (Six).' },
    { soal: 'Choose the correct sentence!', pilihan: ['I has two book.', 'I have two book.', 'I have two books.', 'I has two books.'], jawaban_benar: 'I have two books.', level: 3, explanation: 'I berpasangan dengan have. Dua buku harus jamak (books).' },
    { soal: 'What do you say when you want to borrow your friend\'s pencil?', pilihan: ['May I borrow your pencil, please?', 'Give me your pencil!', 'I have a pencil.', 'Where is my pencil?'], jawaban_benar: 'May I borrow your pencil, please?', level: 3, explanation: 'Bolehkah saya pinjam pensilmu = May I borrow your pencil, please?' }
  ],
  'k1-bing-06': [
    // 10 Mudah
    { soal: '"Red" means...', pilihan: ['Biru', 'Merah', 'Kuning', 'Hijau'], jawaban_benar: 'Merah', level: 1, explanation: 'Red = merah.' },
    { soal: '"Blue" means...', pilihan: ['Merah', 'Kuning', 'Biru', 'Hitam'], jawaban_benar: 'Biru', level: 1, explanation: 'Blue = biru.' },
    { soal: '"Yellow" means...', pilihan: ['Hijau', 'Kuning', 'Merah', 'Putih'], jawaban_benar: 'Kuning', level: 1, explanation: 'Yellow = kuning.' },
    { soal: '"Green" means...', pilihan: ['Kuning', 'Biru', 'Hijau', 'Cokelat'], jawaban_benar: 'Hijau', level: 1, explanation: 'Green = hijau.' },
    { soal: '"Black" means...', pilihan: ['Putih', 'Abu-abu', 'Hitam', 'Ungu'], jawaban_benar: 'Hitam', level: 1, explanation: 'Black = hitam.' },
    { soal: '"White" means...', pilihan: ['Hitam', 'Merah', 'Putih', 'Biru'], jawaban_benar: 'Putih', level: 1, explanation: 'White = putih.' },
    { soal: 'An apple is usually...', pilihan: ['Blue', 'Green or Red', 'Black', 'White'], jawaban_benar: 'Green or Red', level: 1, explanation: 'Apel biasanya berwarna merah atau hijau.' },
    { soal: 'The sky is...', pilihan: ['Yellow', 'Green', 'Blue', 'Black'], jawaban_benar: 'Blue', level: 1, explanation: 'Langit cerah berwarna biru (blue).' },
    { soal: 'A banana is...', pilihan: ['Yellow', 'Red', 'Blue', 'Purple'], jawaban_benar: 'Yellow', level: 1, explanation: 'Pisang matang berwarna kuning (yellow).' },
    { soal: 'The grass is...', pilihan: ['Red', 'Blue', 'Green', 'White'], jawaban_benar: 'Green', level: 1, explanation: 'Rumput berwarna hijau (green).' },
    // 7 Sedang
    { soal: '"Purple" in Indonesian is...', pilihan: ['Merah muda', 'Cokelat', 'Ungu', 'Abu-abu'], jawaban_benar: 'Ungu', level: 2, explanation: 'Purple = ungu.' },
    { soal: '"Brown" in Indonesian is...', pilihan: ['Hitam', 'Cokelat', 'Kuning', 'Putih'], jawaban_benar: 'Cokelat', level: 2, explanation: 'Brown = cokelat.' },
    { soal: 'Which color is missing in this rainbow: Red, Orange, Yellow, ___, Blue, Indigo, Violet.', pilihan: ['Black', 'White', 'Green', 'Brown'], jawaban_benar: 'Green', level: 2, explanation: 'Me-Ji-Ku-Hi-Bi-Ni-U (Merah, Jingga, Kuning, Hijau/Green, Biru, Nila, Ungu).' },
    { soal: 'Translate: "Bunga itu berwarna merah."', pilihan: ['The flower is blue.', 'The flower is yellow.', 'The flower is red.', 'The flower is green.'], jawaban_benar: 'The flower is red.', level: 2, explanation: 'Bunga = flower, merah = red.' },
    { soal: 'What is the color of milk?', pilihan: ['Black', 'White', 'Red', 'Blue'], jawaban_benar: 'White', level: 2, explanation: 'Susu berwarna putih (white).' },
    { soal: 'Rearrange these letters: R - E - G - E - N', pilihan: ['ENGER', 'GREEN', 'RGENE', 'NEGER'], jawaban_benar: 'GREEN', level: 2, explanation: 'Membentuk kata GREEN (hijau).' },
    { soal: 'If you mix Red and Yellow, what color do you get?', pilihan: ['Purple', 'Green', 'Orange', 'Black'], jawaban_benar: 'Orange', level: 2, explanation: 'Merah + Kuning = Oranye (Orange).' },
    // 3 Sukar
    { soal: 'Read the text:\n"My garden is very colorful. There are red roses, yellow sunflowers, and green leaves."\nWhat color are the leaves?', pilihan: ['Red', 'Yellow', 'Green', 'Blue'], jawaban_benar: 'Green', level: 3, explanation: 'Teks menyebutkan "green leaves" (daun hijau).' },
    { soal: 'Translate: "Saya punya sebuah tas biru."', pilihan: ['I have a red bag.', 'I have a blue bag.', 'I have a bag blue.', 'I have a green bag.'], jawaban_benar: 'I have a blue bag.', level: 3, explanation: 'Dalam bahasa Inggris kata sifat (warna) mendahului benda: blue bag.' },
    { soal: 'What are the colors of a zebra?', pilihan: ['Red and White', 'Black and White', 'Yellow and Black', 'Green and Blue'], jawaban_benar: 'Black and White', level: 3, explanation: 'Zebra memiliki belang hitam dan putih.' }
  ],
  'k1-bing-07': [
    // 10 Mudah
    { soal: '"Circle" in Indonesian is...', pilihan: ['Persegi', 'Lingkaran', 'Segitiga', 'Bintang'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Circle = lingkaran.' },
    { soal: '"Square" in Indonesian is...', pilihan: ['Lingkaran', 'Persegi (Kotak)', 'Segitiga', 'Garis'], jawaban_benar: 'Persegi (Kotak)', level: 1, explanation: 'Square = persegi.' },
    { soal: '"Triangle" in Indonesian is...', pilihan: ['Persegi', 'Lingkaran', 'Segitiga', 'Persegi panjang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Triangle = segitiga.' },
    { soal: '"Star" in Indonesian is...', pilihan: ['Bulan', 'Matahari', 'Bintang', 'Awan'], jawaban_benar: 'Bintang', level: 1, explanation: 'Star = bintang.' },
    { soal: '"Big" means...', pilihan: ['Kecil', 'Besar', 'Panjang', 'Pendek'], jawaban_benar: 'Besar', level: 1, explanation: 'Big = besar.' },
    { soal: '"Small" means...', pilihan: ['Besar', 'Kecil', 'Tinggi', 'Rendah'], jawaban_benar: 'Kecil', level: 1, explanation: 'Small = kecil.' },
    { soal: 'A wheel (roda) is a...', pilihan: ['Square', 'Triangle', 'Circle', 'Star'], jawaban_benar: 'Circle', level: 1, explanation: 'Roda berbentuk lingkaran (circle).' },
    { soal: 'A slice of pizza usually looks like a...', pilihan: ['Circle', 'Square', 'Triangle', 'Rectangle'], jawaban_benar: 'Triangle', level: 1, explanation: 'Sepotong pizza mirip bentuk segitiga.' },
    { soal: 'An elephant is a ___ animal.', pilihan: ['Small', 'Big', 'Tiny', 'Short'], jawaban_benar: 'Big', level: 1, explanation: 'Gajah adalah hewan yang besar (big).' },
    { soal: 'An ant (semut) is a ___ animal.', pilihan: ['Big', 'Small', 'Huge', 'Giant'], jawaban_benar: 'Small', level: 1, explanation: 'Semut adalah hewan yang sangat kecil (small).' },
    // 7 Sedang
    { soal: '"Rectangle" in Indonesian is...', pilihan: ['Persegi panjang', 'Segitiga', 'Lingkaran', 'Bintang'], jawaban_benar: 'Persegi panjang', level: 2, explanation: 'Rectangle = persegi panjang.' },
    { soal: 'A door (pintu) is usually a...', pilihan: ['Circle', 'Triangle', 'Rectangle', 'Star'], jawaban_benar: 'Rectangle', level: 2, explanation: 'Pintu memiliki 4 sisi dengan sepasang yang lebih panjang (rectangle).' },
    { soal: 'Translate: "Ini adalah sebuah lingkaran besar."', pilihan: ['This is a small circle.', 'This is a big square.', 'This is a big circle.', 'This is a circle big.'], jawaban_benar: 'This is a big circle.', level: 2, explanation: 'Big (sifat) ditaruh sebelum benda (circle): big circle.' },
    { soal: 'Translate: "Itu adalah sebuah kotak kecil."', pilihan: ['That is a big square.', 'That is a small square.', 'That is a small circle.', 'This is a small square.'], jawaban_benar: 'That is a small square.', level: 2, explanation: 'Itu = That, kecil = small, kotak = square.' },
    { soal: 'Rearrange these letters: A - Q - U - S - R - E', pilihan: ['SQUERA', 'SQUARE', 'QUASRE', 'EQUARS'], jawaban_benar: 'SQUARE', level: 2, explanation: 'Membentuk kata SQUARE (persegi).' },
    { soal: 'How many sides does a triangle have? (Berapa sisi segitiga?)', pilihan: ['One', 'Two', 'Three', 'Four'], jawaban_benar: 'Three', level: 2, explanation: 'Segitiga memiliki 3 sisi (three).' },
    { soal: 'How many sides does a square have?', pilihan: ['Two', 'Three', 'Four', 'Five'], jawaban_benar: 'Four', level: 2, explanation: 'Persegi memiliki 4 sisi yang sama panjang (four).' },
    // 3 Sukar
    { soal: 'Read the text:\n"Look at my kite. It is flying high. It has four sides."\nWhat shape might the kite (layang-layang) be?', pilihan: ['Circle', 'Diamond / Kite shape', 'Triangle', 'Star'], jawaban_benar: 'Diamond / Kite shape', level: 3, explanation: 'Layang-layang memiliki bentuk belah ketupat/layang-layang (diamond/kite) yang memiliki 4 sisi.' },
    { soal: 'Choose the correct sentence!', pilihan: ['The ball is a circle big.', 'The ball is a big circle.', 'The ball a big circle is.', 'Is the ball a circle big.'], jawaban_benar: 'The ball is a big circle.', level: 3, explanation: 'Urutan yang benar: Subjek + To Be + a + Kata Sifat (Big) + Kata Benda (Circle).' },
    { soal: 'What is the opposite of "Big"?', pilihan: ['Tall', 'Short', 'Small', 'Long'], jawaban_benar: 'Small', level: 3, explanation: 'Lawan kata besar (big) adalah kecil (small).' }
  ]
};

let sql = `
-- Migration: 054_seed_k1_bing_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-bing-01 sampai 07 (Total 140 soal)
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

fs.writeFileSync('supabase/migrations/054_seed_k1_bing_all.sql', sql);
console.log('Seed file generated: supabase/migrations/054_seed_k1_bing_all.sql (140 soal real k1-bing)');
