const fs = require('fs');

const materials = [
  { id: 'k6-bing-05', judul: 'Pekerjaan' },
  { id: 'k6-bing-06', judul: 'Hobi' },
  { id: 'k6-bing-07', judul: 'Masa Lampau (Past Tense)' },
  { id: 'k6-bing-08', judul: 'Bagian Tubuh' }
];

const soalData = {
  'k6-bing-05': [
    // 10 Mudah
    { soal: 'Apa bahasa Inggris dari "Guru"?', pilihan: ['Doctor', 'Teacher', 'Farmer', 'Pilot'], jawaban_benar: 'Teacher', level: 1, explanation: 'Teacher = Guru.' },
    { soal: 'Orang yang pekerjaannya memeriksa dan mengobati orang sakit di rumah sakit adalah...', pilihan: ['Teacher', 'Farmer', 'Doctor', 'Police'], jawaban_benar: 'Doctor', level: 1, explanation: 'Doctor = Dokter.' },
    { soal: 'Orang yang pekerjaannya menanam padi di sawah adalah...', pilihan: ['Farmer', 'Pilot', 'Chef', 'Nurse'], jawaban_benar: 'Farmer', level: 1, explanation: 'Farmer = Petani.' },
    { soal: 'Orang yang pekerjaannya memasak makanan lezat di restoran adalah...', pilihan: ['Nurse', 'Chef / Cook', 'Doctor', 'Teacher'], jawaban_benar: 'Chef / Cook', level: 1, explanation: 'Chef / Cook = Koki / Juru masak.' },
    { soal: 'Orang yang pekerjaannya membantu dokter merawat orang sakit adalah...', pilihan: ['Teacher', 'Nurse', 'Pilot', 'Farmer'], jawaban_benar: 'Nurse', level: 1, explanation: 'Nurse = Perawat.' },
    { soal: 'Pekerjaan "Police" dalam bahasa Indonesia berarti...', pilihan: ['Polisi', 'Tentara', 'Pemadam kebakaran', 'Satpam'], jawaban_benar: 'Polisi', level: 1, explanation: 'Police = Polisi.' },
    { soal: 'Pekerjaan "Dentist" dalam bahasa Indonesia berarti...', pilihan: ['Dokter umum', 'Dokter gigi', 'Dokter hewan', 'Perawat'], jawaban_benar: 'Dokter gigi', level: 1, explanation: 'Dentist = Dokter gigi.' },
    { soal: 'Orang yang menerbangkan pesawat terbang disebut...', pilihan: ['Driver', 'Pilot', 'Sailor', 'Captain'], jawaban_benar: 'Pilot', level: 1, explanation: 'Pilot = Pilot / Penerbang.' },
    { soal: 'Apa bahasa Inggris dari "Nelayan"?', pilihan: ['Farmer', 'Fisherman', 'Sailor', 'Driver'], jawaban_benar: 'Fisherman', level: 1, explanation: 'Fisherman = Nelayan.' },
    { soal: 'Tukang pos dalam bahasa Inggris adalah...', pilihan: ['Postman', 'Policeman', 'Fireman', 'Superman'], jawaban_benar: 'Postman', level: 1, explanation: 'Postman = Tukang pos.' },
    // 7 Sedang
    { soal: 'A ... works in a library.', pilihan: ['Librarian', 'Teacher', 'Doctor', 'Nurse'], jawaban_benar: 'Librarian', level: 2, explanation: 'Librarian = Pustakawan.' },
    { soal: 'A ... designs houses and buildings.', pilihan: ['Carpenter', 'Architect', 'Mechanic', 'Plumber'], jawaban_benar: 'Architect', level: 2, explanation: 'Architect = Arsitek (perancang bangunan).' },
    { soal: 'My father fixes broken cars and motorcycles. He is a...', pilihan: ['Driver', 'Mechanic', 'Pilot', 'Carpenter'], jawaban_benar: 'Mechanic', level: 2, explanation: 'Mechanic = Mekanik / Montir.' },
    { soal: 'A ... makes furniture from wood.', pilihan: ['Tailor', 'Carpenter', 'Mechanic', 'Barber'], jawaban_benar: 'Carpenter', level: 2, explanation: 'Carpenter = Tukang kayu.' },
    { soal: 'If your clothes are torn, you can bring them to a ... to fix them.', pilihan: ['Tailor', 'Carpenter', 'Barber', 'Mechanic'], jawaban_benar: 'Tailor', level: 2, explanation: 'Tailor = Penjahit.' },
    { soal: 'A person who cuts men\'s hair is a...', pilihan: ['Barber', 'Tailor', 'Carpenter', 'Chef'], jawaban_benar: 'Barber', level: 2, explanation: 'Barber = Tukang potong rambut pria / Kapster.' },
    { soal: 'What do you want to be in the future? I want to be a ... because I want to catch criminals.', pilihan: ['Doctor', 'Teacher', 'Police officer', 'Firefighter'], jawaban_benar: 'Police officer', level: 2, explanation: 'Menangkap penjahat adalah tugas polisi.' },
    // 3 Sukar
    { soal: 'Read the text: "Mr. Budi works in a big restaurant. He wears a white hat and a white apron. He prepares delicious food for the customers." What is Mr. Budi\'s job?', pilihan: ['Waiter', 'Chef', 'Manager', 'Cashier'], jawaban_benar: 'Chef', level: 3, explanation: 'Mengenakan topi putih/apron dan memasak makanan = Chef.' },
    { soal: 'An ... writes articles for newspapers or magazines.', pilihan: ['Author', 'Journalist', 'Librarian', 'Architect'], jawaban_benar: 'Journalist', level: 3, explanation: 'Journalist (wartawan/jurnalis) menulis berita/artikel untuk koran/majalah.' },
    { soal: '"Veterinarian" is a doctor who treats...', pilihan: ['Children', 'Teeth', 'Animals', 'Skin'], jawaban_benar: 'Animals', level: 3, explanation: 'Veterinarian (Vet) = Dokter hewan.' }
  ],
  'k6-bing-06': [
    // 10 Mudah
    { soal: 'Apa bahasa Inggris dari "Hobi"?', pilihan: ['Hobby', 'Habit', 'Job', 'Game'], jawaban_benar: 'Hobby', level: 1, explanation: 'Hobby = Hobi / Kegemaran.' },
    { soal: 'Hobi "Membaca" dalam bahasa Inggris adalah...', pilihan: ['Writing', 'Reading', 'Singing', 'Dancing'], jawaban_benar: 'Reading', level: 1, explanation: 'Read + ing = Reading (Membaca).' },
    { soal: 'Hobi "Menyanyi" dalam bahasa Inggris adalah...', pilihan: ['Reading', 'Singing', 'Dancing', 'Cooking'], jawaban_benar: 'Singing', level: 1, explanation: 'Sing + ing = Singing (Menyanyi).' },
    { soal: 'Hobi "Menari" dalam bahasa Inggris adalah...', pilihan: ['Singing', 'Dancing', 'Painting', 'Cooking'], jawaban_benar: 'Dancing', level: 1, explanation: 'Dance + ing = Dancing (Menari).' },
    { soal: 'Hobi "Memasak" dalam bahasa Inggris adalah...', pilihan: ['Cooking', 'Eating', 'Drinking', 'Baking'], jawaban_benar: 'Cooking', level: 1, explanation: 'Cook + ing = Cooking (Memasak).' },
    { soal: 'Hobi "Berenang" dalam bahasa Inggris adalah...', pilihan: ['Running', 'Jumping', 'Swimming', 'Fishing'], jawaban_benar: 'Swimming', level: 1, explanation: 'Swim + ming = Swimming (Berenang).' },
    { soal: 'Hobi "Memancing" dalam bahasa Inggris adalah...', pilihan: ['Swimming', 'Fishing', 'Hunting', 'Camping'], jawaban_benar: 'Fishing', level: 1, explanation: 'Fish + ing = Fishing (Memancing).' },
    { soal: 'I like ... football with my friends every afternoon.', pilihan: ['Playing', 'Reading', 'Watching', 'Making'], jawaban_benar: 'Playing', level: 1, explanation: 'Bermain sepak bola = playing football.' },
    { soal: 'My sister likes ... pictures of flowers and animals using watercolor.', pilihan: ['Singing', 'Painting', 'Reading', 'Dancing'], jawaban_benar: 'Painting', level: 1, explanation: 'Melukis (dengan cat air) = Painting.' },
    { soal: 'Hobi "Bersepeda" dalam bahasa Inggris adalah...', pilihan: ['Running', 'Walking', 'Cycling', 'Driving'], jawaban_benar: 'Cycling', level: 1, explanation: 'Bersepeda = Cycling.' },
    // 7 Sedang
    { soal: 'A: "What is your hobby?"\nB: "My hobby is ... stamps from many countries." (mengumpulkan prangko)', pilihan: ['reading', 'writing', 'collecting', 'playing'], jawaban_benar: 'collecting', level: 2, explanation: 'Mengumpulkan prangko = collecting stamps.' },
    { soal: 'If you like making clothes from yarn using two long needles, your hobby is...', pilihan: ['Sewing', 'Knitting', 'Painting', 'Cooking'], jawaban_benar: 'Knitting', level: 2, explanation: 'Merajut = Knitting.' },
    { soal: 'Sinta likes ... in the garden. She plants beautiful roses and orchids.', pilihan: ['Gardening', 'Farming', 'Playing', 'Reading'], jawaban_benar: 'Gardening', level: 2, explanation: 'Berkebun = Gardening.' },
    { soal: '"I am fond of listening to music." "Fond of" means...', pilihan: ['Hate', 'Dislike', 'Like / Love', 'Want'], jawaban_benar: 'Like / Love', level: 2, explanation: 'Fond of = Menyukai / Gemar.' },
    { soal: 'Anton: "Do you like playing chess?"\nBudi: "No, I don\'t. I prefer ... badminton." (bermain)', pilihan: ['play', 'played', 'playing', 'plays'], jawaban_benar: 'playing', level: 2, explanation: 'Setelah prefer (seperti halnya like/enjoy), gunakan V-ing.' },
    { soal: 'My father likes capturing beautiful moments with his camera. His hobby is...', pilihan: ['Painting', 'Drawing', 'Photography', 'Reading'], jawaban_benar: 'Photography', level: 2, explanation: 'Fotografi (Photography) = hobi memotret.' },
    { soal: 'She enjoys ... novel books in her free time.', pilihan: ['read', 'reads', 'reading', 'readed'], jawaban_benar: 'reading', level: 2, explanation: 'Setelah kata "enjoy" (menikmati) harus diikuti Verb-ing.' },
    // 3 Sukar
    { soal: 'Which sentence is grammatically CORRECT?', pilihan: ['My hobby are reading.', 'I am like swimming.', 'My hobbies are swimming and fishing.', 'He like play football.'], jawaban_benar: 'My hobbies are swimming and fishing.', level: 3, explanation: 'Jika hobi lebih dari satu, gunakan "hobbies are". ("He likes playing", "I like swimming", "My hobby is reading").' },
    { soal: 'Arrange: (1) free - (2) what - (3) in - (4) you - (5) do - (6) do - (7) time - (8) your ?', pilihan: ['2 - 5 - 4 - 6 - 3 - 8 - 1 - 7', '2 - 6 - 4 - 5 - 3 - 8 - 1 - 7', '4 - 5 - 2 - 6 - 3 - 8 - 1 - 7', '2 - 4 - 5 - 6 - 3 - 8 - 1 - 7'], jawaban_benar: '2 - 5 - 4 - 6 - 3 - 8 - 1 - 7', level: 3, explanation: 'What (2) do (5) you (4) do (6) in (3) your (8) free (1) time (7)?' },
    { soal: 'Read the text: "Rina loves being in the kitchen. She often makes cakes, cookies, and bread on weekends." What is Rina\'s hobby?', pilihan: ['Cooking', 'Baking', 'Eating', 'Selling'], jawaban_benar: 'Baking', level: 3, explanation: 'Membuat kue/roti di oven secara spesifik disebut Baking (memanggang).' }
  ],
  'k6-bing-07': [
    // 10 Mudah
    { soal: 'Past Tense digunakan untuk menceritakan kejadian yang...', pilihan: ['Sedang terjadi sekarang', 'Akan terjadi besok', 'Sudah terjadi di masa lalu', 'Terjadi setiap hari'], jawaban_benar: 'Sudah terjadi di masa lalu', level: 1, explanation: 'Past = masa lampau/lalu.' },
    { soal: 'Kata kerja bentuk kedua (Verb 2) dari "Go" (pergi) adalah...', pilihan: ['Goes', 'Going', 'Went', 'Gone'], jawaban_benar: 'Went', level: 1, explanation: 'Go - Went - Gone.' },
    { soal: 'Kata kerja bentuk kedua (Verb 2) dari "Eat" (makan) adalah...', pilihan: ['Eats', 'Eating', 'Ate', 'Eaten'], jawaban_benar: 'Ate', level: 1, explanation: 'Eat - Ate - Eaten.' },
    { soal: 'Keterangan waktu (Time signal) yang sering digunakan dalam Past Tense adalah...', pilihan: ['Tomorrow', 'Yesterday', 'Today', 'Now'], jawaban_benar: 'Yesterday', level: 1, explanation: 'Yesterday = Kemarin.' },
    { soal: 'Apa arti dari "Last night"?', pilihan: ['Tadi malam', 'Besok malam', 'Setiap malam', 'Malam ini'], jawaban_benar: 'Tadi malam', level: 1, explanation: 'Last night = Tadi malam / Semalam.' },
    { soal: 'I ... an apple yesterday.', pilihan: ['eat', 'eats', 'ate', 'eating'], jawaban_benar: 'ate', level: 1, explanation: 'Ada kata "yesterday" (lampau), gunakan V2 (ate).' },
    { soal: 'She ... to school by bus last week.', pilihan: ['go', 'goes', 'went', 'going'], jawaban_benar: 'went', level: 1, explanation: 'Ada kata "last week", gunakan V2 (went).' },
    { soal: 'They ... football two days ago.', pilihan: ['play', 'played', 'plays', 'playing'], jawaban_benar: 'played', level: 1, explanation: 'Regular verb: play + ed = played.' },
    { soal: 'He ... a letter for his mother yesterday.', pilihan: ['write', 'wrote', 'written', 'writing'], jawaban_benar: 'wrote', level: 1, explanation: 'Write - Wrote - Written.' },
    { soal: 'We ... a good movie last night.', pilihan: ['watch', 'watches', 'watched', 'watching'], jawaban_benar: 'watched', level: 1, explanation: 'Regular verb: watch + ed = watched.' },
    // 7 Sedang
    { soal: 'Kalimat negatif dari "I ate an apple" adalah...', pilihan: ['I not eat an apple.', 'I don\'t eat an apple.', 'I didn\'t ate an apple.', 'I didn\'t eat an apple.'], jawaban_benar: 'I didn\'t eat an apple.', level: 2, explanation: 'Gunakan did not (didn\'t) + Verb 1.' },
    { soal: 'Kalimat tanya dari "She went to school" adalah...', pilihan: ['Did she went to school?', 'Did she go to school?', 'Does she go to school?', 'Do she go to school?'], jawaban_benar: 'Did she go to school?', level: 2, explanation: 'Gunakan Did + Subjek + Verb 1.' },
    { soal: 'Verb 2 dari "See" (melihat) adalah...', pilihan: ['Seed', 'Saw', 'Seen', 'Seeing'], jawaban_benar: 'Saw', level: 2, explanation: 'See - Saw - Seen.' },
    { soal: 'Verb 2 dari "Buy" (membeli) adalah...', pilihan: ['Buyed', 'Bought', 'Brought', 'Buying'], jawaban_benar: 'Bought', level: 2, explanation: 'Buy - Bought - Bought.' },
    { soal: 'My mother ... a new bag for me yesterday.', pilihan: ['buy', 'buys', 'bought', 'buyed'], jawaban_benar: 'bought', level: 2, explanation: 'Past tense V2 dari buy adalah bought.' },
    { soal: '... you sleep well last night?', pilihan: ['Do', 'Does', 'Did', 'Are'], jawaban_benar: 'Did', level: 2, explanation: 'Pertanyaan masa lampau menggunakan "Did".' },
    { soal: 'I ... at home last Sunday because it rained hard. (To Be)', pilihan: ['am', 'is', 'was', 'were'], jawaban_benar: 'was', level: 2, explanation: 'To Be lampau untuk subjek "I" adalah "was".' },
    // 3 Sukar
    { soal: 'Which sentence is in the Simple Past Tense?', pilihan: ['She is drinking milk.', 'He walks to the park.', 'They visited the museum last week.', 'I will go to Bali tomorrow.'], jawaban_benar: 'They visited the museum last week.', level: 3, explanation: 'Menggunakan V2 (visited) dan keterangan waktu lampau (last week).' },
    { soal: 'A: "Where did you go last holiday?"\nB: "I ... to the beach and ... a lot of fish." (go, see)', pilihan: ['go, see', 'went, saw', 'go, saw', 'went, see'], jawaban_benar: 'went, saw', level: 3, explanation: 'Dua-duanya kejadian lampau, pakai V2 semua: went, saw.' },
    { soal: 'Ubah kalimat ini menjadi kalimat positif Past Tense: "Did they study English yesterday?"', pilihan: ['They study English yesterday.', 'They studied English yesterday.', 'They studying English yesterday.', 'They studies English yesterday.'], jawaban_benar: 'They studied English yesterday.', level: 3, explanation: 'Kembalikan Verb ke bentuk V2 (studied).' }
  ],
  'k6-bing-08': [
    // 10 Mudah
    { soal: 'Apa bahasa Inggris dari "Kepala"?', pilihan: ['Hand', 'Head', 'Hair', 'Foot'], jawaban_benar: 'Head', level: 1, explanation: 'Head = Kepala.' },
    { soal: 'Apa bahasa Inggris dari "Rambut"?', pilihan: ['Hand', 'Head', 'Hair', 'Ear'], jawaban_benar: 'Hair', level: 1, explanation: 'Hair = Rambut.' },
    { soal: 'Apa bahasa Inggris dari "Mata"?', pilihan: ['Eye', 'Ear', 'Nose', 'Mouth'], jawaban_benar: 'Eye', level: 1, explanation: 'Eye = Mata.' },
    { soal: 'Apa bahasa Inggris dari "Telinga"?', pilihan: ['Eye', 'Ear', 'Nose', 'Mouth'], jawaban_benar: 'Ear', level: 1, explanation: 'Ear = Telinga.' },
    { soal: 'Apa bahasa Inggris dari "Hidung"?', pilihan: ['Eye', 'Ear', 'Nose', 'Mouth'], jawaban_benar: 'Nose', level: 1, explanation: 'Nose = Hidung.' },
    { soal: 'Apa bahasa Inggris dari "Mulut"?', pilihan: ['Eye', 'Ear', 'Nose', 'Mouth'], jawaban_benar: 'Mouth', level: 1, explanation: 'Mouth = Mulut.' },
    { soal: 'Apa bahasa Inggris dari "Tangan"?', pilihan: ['Leg', 'Foot', 'Hand', 'Arm'], jawaban_benar: 'Hand', level: 1, explanation: 'Hand = Tangan (bagian telapak/jari).' },
    { soal: 'Apa bahasa Inggris dari "Kaki"?', pilihan: ['Hand', 'Arm', 'Leg / Foot', 'Neck'], jawaban_benar: 'Leg / Foot', level: 1, explanation: 'Leg (tungkai kaki), Foot (telapak kaki).' },
    { soal: 'We use our ... to see beautiful scenery.', pilihan: ['Ears', 'Eyes', 'Nose', 'Mouth'], jawaban_benar: 'Eyes', level: 1, explanation: 'Melihat (see) menggunakan mata (eyes).' },
    { soal: 'We use our ... to smell food.', pilihan: ['Ears', 'Eyes', 'Nose', 'Mouth'], jawaban_benar: 'Nose', level: 1, explanation: 'Mencium bau (smell) menggunakan hidung (nose).' },
    // 7 Sedang
    { soal: 'We use our ... to hear music.', pilihan: ['Ears', 'Eyes', 'Nose', 'Mouth'], jawaban_benar: 'Ears', level: 2, explanation: 'Mendengar (hear) menggunakan telinga (ears).' },
    { soal: 'We use our ... to chew food. (mengunyah)', pilihan: ['Lips', 'Tongue', 'Teeth', 'Cheek'], jawaban_benar: 'Teeth', level: 2, explanation: 'Mengunyah makanan menggunakan gigi (teeth).' },
    { soal: 'Bentuk jamak (lebih dari satu) dari kata "Tooth" (gigi) adalah...', pilihan: ['Tooths', 'Teeth', 'Teeths', 'Toothies'], jawaban_benar: 'Teeth', level: 2, explanation: 'Tooth (tunggal), Teeth (jamak).' },
    { soal: 'Bentuk jamak dari kata "Foot" (kaki) adalah...', pilihan: ['Foots', 'Feet', 'Feets', 'Footies'], jawaban_benar: 'Feet', level: 2, explanation: 'Foot (tunggal), Feet (jamak).' },
    { soal: 'Jari tangan dalam bahasa Inggris disebut...', pilihan: ['Toe', 'Finger', 'Thumb', 'Nail'], jawaban_benar: 'Finger', level: 2, explanation: 'Jari tangan = Finger. Jari kaki = Toe.' },
    { soal: 'Lutut dalam bahasa Inggris disebut...', pilihan: ['Elbow', 'Shoulder', 'Knee', 'Ankle'], jawaban_benar: 'Knee', level: 2, explanation: 'Lutut = Knee. Siku = Elbow.' },
    { soal: 'Bahu / Pundak dalam bahasa Inggris disebut...', pilihan: ['Neck', 'Chest', 'Stomach', 'Shoulder'], jawaban_benar: 'Shoulder', level: 2, explanation: 'Bahu = Shoulder.' },
    // 3 Sukar
    { soal: 'Which sentence is CORRECT to describe a physical appearance?', pilihan: ['She have long black hair.', 'She has long black hair.', 'She is long black hair.', 'She has a long black hair.'], jawaban_benar: 'She has long black hair.', level: 3, explanation: 'Subjek tunggal (She) pakai "has". Hair umumnya tidak bisa dihitung (uncountable), jadi tidak pakai "a".' },
    { soal: 'What do you call the joint between your upper and lower arm?', pilihan: ['Knee', 'Ankle', 'Elbow', 'Wrist'], jawaban_benar: 'Elbow', level: 3, explanation: 'Sendi di lengan (antara lengan atas dan bawah) adalah siku (Elbow).' },
    { soal: 'If you have a pain in your stomach, you have a...', pilihan: ['Toothache', 'Headache', 'Stomachache', 'Backache'], jawaban_benar: 'Stomachache', level: 3, explanation: 'Sakit perut = Stomachache (-ache artinya rasa sakit).' }
  ]
};

let sql = `
-- Migration: 075_seed_k6_bing_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bing-05 sampai 08 (Batch 2)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = soalData[m.id];

  if(questions) {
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
  }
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

fs.writeFileSync('supabase/migrations/075_seed_k6_bing_batch_2.sql', sql);
console.log('Seed file generated: supabase/migrations/075_seed_k6_bing_batch_2.sql (Batch 2 k6-bing)');
