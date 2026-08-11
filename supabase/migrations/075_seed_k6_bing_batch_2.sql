
-- Migration: 075_seed_k6_bing_batch_2.sql
-- Description: Seed 20 soal REAL per materi untuk k6-bing-05 sampai 08 (Batch 2)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
(
    'k6-bing-05-01', 'k6-bing-05', 'choose_correct', 'Apa bahasa Inggris dari "Guru"?', '["Doctor","Teacher","Farmer","Pilot"]'::jsonb, '"Teacher"'::jsonb, 1, 10, 'Teacher = Guru.'
  ),
(
    'k6-bing-05-02', 'k6-bing-05', 'choose_correct', 'Orang yang pekerjaannya memeriksa dan mengobati orang sakit di rumah sakit adalah...', '["Teacher","Farmer","Doctor","Police"]'::jsonb, '"Doctor"'::jsonb, 1, 10, 'Doctor = Dokter.'
  ),
(
    'k6-bing-05-03', 'k6-bing-05', 'choose_correct', 'Orang yang pekerjaannya menanam padi di sawah adalah...', '["Farmer","Pilot","Chef","Nurse"]'::jsonb, '"Farmer"'::jsonb, 1, 10, 'Farmer = Petani.'
  ),
(
    'k6-bing-05-04', 'k6-bing-05', 'choose_correct', 'Orang yang pekerjaannya memasak makanan lezat di restoran adalah...', '["Nurse","Chef / Cook","Doctor","Teacher"]'::jsonb, '"Chef / Cook"'::jsonb, 1, 10, 'Chef / Cook = Koki / Juru masak.'
  ),
(
    'k6-bing-05-05', 'k6-bing-05', 'choose_correct', 'Orang yang pekerjaannya membantu dokter merawat orang sakit adalah...', '["Teacher","Nurse","Pilot","Farmer"]'::jsonb, '"Nurse"'::jsonb, 1, 10, 'Nurse = Perawat.'
  ),
(
    'k6-bing-05-06', 'k6-bing-05', 'choose_correct', 'Pekerjaan "Police" dalam bahasa Indonesia berarti...', '["Polisi","Tentara","Pemadam kebakaran","Satpam"]'::jsonb, '"Polisi"'::jsonb, 1, 10, 'Police = Polisi.'
  ),
(
    'k6-bing-05-07', 'k6-bing-05', 'choose_correct', 'Pekerjaan "Dentist" dalam bahasa Indonesia berarti...', '["Dokter umum","Dokter gigi","Dokter hewan","Perawat"]'::jsonb, '"Dokter gigi"'::jsonb, 1, 10, 'Dentist = Dokter gigi.'
  ),
(
    'k6-bing-05-08', 'k6-bing-05', 'choose_correct', 'Orang yang menerbangkan pesawat terbang disebut...', '["Driver","Pilot","Sailor","Captain"]'::jsonb, '"Pilot"'::jsonb, 1, 10, 'Pilot = Pilot / Penerbang.'
  ),
(
    'k6-bing-05-09', 'k6-bing-05', 'choose_correct', 'Apa bahasa Inggris dari "Nelayan"?', '["Farmer","Fisherman","Sailor","Driver"]'::jsonb, '"Fisherman"'::jsonb, 1, 10, 'Fisherman = Nelayan.'
  ),
(
    'k6-bing-05-10', 'k6-bing-05', 'choose_correct', 'Tukang pos dalam bahasa Inggris adalah...', '["Postman","Policeman","Fireman","Superman"]'::jsonb, '"Postman"'::jsonb, 1, 10, 'Postman = Tukang pos.'
  ),
(
    'k6-bing-05-11', 'k6-bing-05', 'choose_correct', 'A ... works in a library.', '["Librarian","Teacher","Doctor","Nurse"]'::jsonb, '"Librarian"'::jsonb, 2, 10, 'Librarian = Pustakawan.'
  ),
(
    'k6-bing-05-12', 'k6-bing-05', 'choose_correct', 'A ... designs houses and buildings.', '["Carpenter","Architect","Mechanic","Plumber"]'::jsonb, '"Architect"'::jsonb, 2, 10, 'Architect = Arsitek (perancang bangunan).'
  ),
(
    'k6-bing-05-13', 'k6-bing-05', 'choose_correct', 'My father fixes broken cars and motorcycles. He is a...', '["Driver","Mechanic","Pilot","Carpenter"]'::jsonb, '"Mechanic"'::jsonb, 2, 10, 'Mechanic = Mekanik / Montir.'
  ),
(
    'k6-bing-05-14', 'k6-bing-05', 'choose_correct', 'A ... makes furniture from wood.', '["Tailor","Carpenter","Mechanic","Barber"]'::jsonb, '"Carpenter"'::jsonb, 2, 10, 'Carpenter = Tukang kayu.'
  ),
(
    'k6-bing-05-15', 'k6-bing-05', 'choose_correct', 'If your clothes are torn, you can bring them to a ... to fix them.', '["Tailor","Carpenter","Barber","Mechanic"]'::jsonb, '"Tailor"'::jsonb, 2, 10, 'Tailor = Penjahit.'
  ),
(
    'k6-bing-05-16', 'k6-bing-05', 'choose_correct', 'A person who cuts men''s hair is a...', '["Barber","Tailor","Carpenter","Chef"]'::jsonb, '"Barber"'::jsonb, 2, 10, 'Barber = Tukang potong rambut pria / Kapster.'
  ),
(
    'k6-bing-05-17', 'k6-bing-05', 'choose_correct', 'What do you want to be in the future? I want to be a ... because I want to catch criminals.', '["Doctor","Teacher","Police officer","Firefighter"]'::jsonb, '"Police officer"'::jsonb, 2, 10, 'Menangkap penjahat adalah tugas polisi.'
  ),
(
    'k6-bing-05-18', 'k6-bing-05', 'choose_correct', 'Read the text: "Mr. Budi works in a big restaurant. He wears a white hat and a white apron. He prepares delicious food for the customers." What is Mr. Budi''s job?', '["Waiter","Chef","Manager","Cashier"]'::jsonb, '"Chef"'::jsonb, 3, 10, 'Mengenakan topi putih/apron dan memasak makanan = Chef.'
  ),
(
    'k6-bing-05-19', 'k6-bing-05', 'choose_correct', 'An ... writes articles for newspapers or magazines.', '["Author","Journalist","Librarian","Architect"]'::jsonb, '"Journalist"'::jsonb, 3, 10, 'Journalist (wartawan/jurnalis) menulis berita/artikel untuk koran/majalah.'
  ),
(
    'k6-bing-05-20', 'k6-bing-05', 'choose_correct', '"Veterinarian" is a doctor who treats...', '["Children","Teeth","Animals","Skin"]'::jsonb, '"Animals"'::jsonb, 3, 10, 'Veterinarian (Vet) = Dokter hewan.'
  ),
(
    'k6-bing-06-01', 'k6-bing-06', 'choose_correct', 'Apa bahasa Inggris dari "Hobi"?', '["Hobby","Habit","Job","Game"]'::jsonb, '"Hobby"'::jsonb, 1, 10, 'Hobby = Hobi / Kegemaran.'
  ),
(
    'k6-bing-06-02', 'k6-bing-06', 'choose_correct', 'Hobi "Membaca" dalam bahasa Inggris adalah...', '["Writing","Reading","Singing","Dancing"]'::jsonb, '"Reading"'::jsonb, 1, 10, 'Read + ing = Reading (Membaca).'
  ),
(
    'k6-bing-06-03', 'k6-bing-06', 'choose_correct', 'Hobi "Menyanyi" dalam bahasa Inggris adalah...', '["Reading","Singing","Dancing","Cooking"]'::jsonb, '"Singing"'::jsonb, 1, 10, 'Sing + ing = Singing (Menyanyi).'
  ),
(
    'k6-bing-06-04', 'k6-bing-06', 'choose_correct', 'Hobi "Menari" dalam bahasa Inggris adalah...', '["Singing","Dancing","Painting","Cooking"]'::jsonb, '"Dancing"'::jsonb, 1, 10, 'Dance + ing = Dancing (Menari).'
  ),
(
    'k6-bing-06-05', 'k6-bing-06', 'choose_correct', 'Hobi "Memasak" dalam bahasa Inggris adalah...', '["Cooking","Eating","Drinking","Baking"]'::jsonb, '"Cooking"'::jsonb, 1, 10, 'Cook + ing = Cooking (Memasak).'
  ),
(
    'k6-bing-06-06', 'k6-bing-06', 'choose_correct', 'Hobi "Berenang" dalam bahasa Inggris adalah...', '["Running","Jumping","Swimming","Fishing"]'::jsonb, '"Swimming"'::jsonb, 1, 10, 'Swim + ming = Swimming (Berenang).'
  ),
(
    'k6-bing-06-07', 'k6-bing-06', 'choose_correct', 'Hobi "Memancing" dalam bahasa Inggris adalah...', '["Swimming","Fishing","Hunting","Camping"]'::jsonb, '"Fishing"'::jsonb, 1, 10, 'Fish + ing = Fishing (Memancing).'
  ),
(
    'k6-bing-06-08', 'k6-bing-06', 'choose_correct', 'I like ... football with my friends every afternoon.', '["Playing","Reading","Watching","Making"]'::jsonb, '"Playing"'::jsonb, 1, 10, 'Bermain sepak bola = playing football.'
  ),
(
    'k6-bing-06-09', 'k6-bing-06', 'choose_correct', 'My sister likes ... pictures of flowers and animals using watercolor.', '["Singing","Painting","Reading","Dancing"]'::jsonb, '"Painting"'::jsonb, 1, 10, 'Melukis (dengan cat air) = Painting.'
  ),
(
    'k6-bing-06-10', 'k6-bing-06', 'choose_correct', 'Hobi "Bersepeda" dalam bahasa Inggris adalah...', '["Running","Walking","Cycling","Driving"]'::jsonb, '"Cycling"'::jsonb, 1, 10, 'Bersepeda = Cycling.'
  ),
(
    'k6-bing-06-11', 'k6-bing-06', 'choose_correct', 'A: "What is your hobby?"
B: "My hobby is ... stamps from many countries." (mengumpulkan prangko)', '["reading","writing","collecting","playing"]'::jsonb, '"collecting"'::jsonb, 2, 10, 'Mengumpulkan prangko = collecting stamps.'
  ),
(
    'k6-bing-06-12', 'k6-bing-06', 'choose_correct', 'If you like making clothes from yarn using two long needles, your hobby is...', '["Sewing","Knitting","Painting","Cooking"]'::jsonb, '"Knitting"'::jsonb, 2, 10, 'Merajut = Knitting.'
  ),
(
    'k6-bing-06-13', 'k6-bing-06', 'choose_correct', 'Sinta likes ... in the garden. She plants beautiful roses and orchids.', '["Gardening","Farming","Playing","Reading"]'::jsonb, '"Gardening"'::jsonb, 2, 10, 'Berkebun = Gardening.'
  ),
(
    'k6-bing-06-14', 'k6-bing-06', 'choose_correct', '"I am fond of listening to music." "Fond of" means...', '["Hate","Dislike","Like / Love","Want"]'::jsonb, '"Like / Love"'::jsonb, 2, 10, 'Fond of = Menyukai / Gemar.'
  ),
(
    'k6-bing-06-15', 'k6-bing-06', 'choose_correct', 'Anton: "Do you like playing chess?"
Budi: "No, I don''t. I prefer ... badminton." (bermain)', '["play","played","playing","plays"]'::jsonb, '"playing"'::jsonb, 2, 10, 'Setelah prefer (seperti halnya like/enjoy), gunakan V-ing.'
  ),
(
    'k6-bing-06-16', 'k6-bing-06', 'choose_correct', 'My father likes capturing beautiful moments with his camera. His hobby is...', '["Painting","Drawing","Photography","Reading"]'::jsonb, '"Photography"'::jsonb, 2, 10, 'Fotografi (Photography) = hobi memotret.'
  ),
(
    'k6-bing-06-17', 'k6-bing-06', 'choose_correct', 'She enjoys ... novel books in her free time.', '["read","reads","reading","readed"]'::jsonb, '"reading"'::jsonb, 2, 10, 'Setelah kata "enjoy" (menikmati) harus diikuti Verb-ing.'
  ),
(
    'k6-bing-06-18', 'k6-bing-06', 'choose_correct', 'Which sentence is grammatically CORRECT?', '["My hobby are reading.","I am like swimming.","My hobbies are swimming and fishing.","He like play football."]'::jsonb, '"My hobbies are swimming and fishing."'::jsonb, 3, 10, 'Jika hobi lebih dari satu, gunakan "hobbies are". ("He likes playing", "I like swimming", "My hobby is reading").'
  ),
(
    'k6-bing-06-19', 'k6-bing-06', 'choose_correct', 'Arrange: (1) free - (2) what - (3) in - (4) you - (5) do - (6) do - (7) time - (8) your ?', '["2 - 5 - 4 - 6 - 3 - 8 - 1 - 7","2 - 6 - 4 - 5 - 3 - 8 - 1 - 7","4 - 5 - 2 - 6 - 3 - 8 - 1 - 7","2 - 4 - 5 - 6 - 3 - 8 - 1 - 7"]'::jsonb, '"2 - 5 - 4 - 6 - 3 - 8 - 1 - 7"'::jsonb, 3, 10, 'What (2) do (5) you (4) do (6) in (3) your (8) free (1) time (7)?'
  ),
(
    'k6-bing-06-20', 'k6-bing-06', 'choose_correct', 'Read the text: "Rina loves being in the kitchen. She often makes cakes, cookies, and bread on weekends." What is Rina''s hobby?', '["Cooking","Baking","Eating","Selling"]'::jsonb, '"Baking"'::jsonb, 3, 10, 'Membuat kue/roti di oven secara spesifik disebut Baking (memanggang).'
  ),
(
    'k6-bing-07-01', 'k6-bing-07', 'choose_correct', 'Past Tense digunakan untuk menceritakan kejadian yang...', '["Sedang terjadi sekarang","Akan terjadi besok","Sudah terjadi di masa lalu","Terjadi setiap hari"]'::jsonb, '"Sudah terjadi di masa lalu"'::jsonb, 1, 10, 'Past = masa lampau/lalu.'
  ),
(
    'k6-bing-07-02', 'k6-bing-07', 'choose_correct', 'Kata kerja bentuk kedua (Verb 2) dari "Go" (pergi) adalah...', '["Goes","Going","Went","Gone"]'::jsonb, '"Went"'::jsonb, 1, 10, 'Go - Went - Gone.'
  ),
(
    'k6-bing-07-03', 'k6-bing-07', 'choose_correct', 'Kata kerja bentuk kedua (Verb 2) dari "Eat" (makan) adalah...', '["Eats","Eating","Ate","Eaten"]'::jsonb, '"Ate"'::jsonb, 1, 10, 'Eat - Ate - Eaten.'
  ),
(
    'k6-bing-07-04', 'k6-bing-07', 'choose_correct', 'Keterangan waktu (Time signal) yang sering digunakan dalam Past Tense adalah...', '["Tomorrow","Yesterday","Today","Now"]'::jsonb, '"Yesterday"'::jsonb, 1, 10, 'Yesterday = Kemarin.'
  ),
(
    'k6-bing-07-05', 'k6-bing-07', 'choose_correct', 'Apa arti dari "Last night"?', '["Tadi malam","Besok malam","Setiap malam","Malam ini"]'::jsonb, '"Tadi malam"'::jsonb, 1, 10, 'Last night = Tadi malam / Semalam.'
  ),
(
    'k6-bing-07-06', 'k6-bing-07', 'choose_correct', 'I ... an apple yesterday.', '["eat","eats","ate","eating"]'::jsonb, '"ate"'::jsonb, 1, 10, 'Ada kata "yesterday" (lampau), gunakan V2 (ate).'
  ),
(
    'k6-bing-07-07', 'k6-bing-07', 'choose_correct', 'She ... to school by bus last week.', '["go","goes","went","going"]'::jsonb, '"went"'::jsonb, 1, 10, 'Ada kata "last week", gunakan V2 (went).'
  ),
(
    'k6-bing-07-08', 'k6-bing-07', 'choose_correct', 'They ... football two days ago.', '["play","played","plays","playing"]'::jsonb, '"played"'::jsonb, 1, 10, 'Regular verb: play + ed = played.'
  ),
(
    'k6-bing-07-09', 'k6-bing-07', 'choose_correct', 'He ... a letter for his mother yesterday.', '["write","wrote","written","writing"]'::jsonb, '"wrote"'::jsonb, 1, 10, 'Write - Wrote - Written.'
  ),
(
    'k6-bing-07-10', 'k6-bing-07', 'choose_correct', 'We ... a good movie last night.', '["watch","watches","watched","watching"]'::jsonb, '"watched"'::jsonb, 1, 10, 'Regular verb: watch + ed = watched.'
  ),
(
    'k6-bing-07-11', 'k6-bing-07', 'choose_correct', 'Kalimat negatif dari "I ate an apple" adalah...', '["I not eat an apple.","I don't eat an apple.","I didn't ate an apple.","I didn't eat an apple."]'::jsonb, '"I didn't eat an apple."'::jsonb, 2, 10, 'Gunakan did not (didn''t) + Verb 1.'
  ),
(
    'k6-bing-07-12', 'k6-bing-07', 'choose_correct', 'Kalimat tanya dari "She went to school" adalah...', '["Did she went to school?","Did she go to school?","Does she go to school?","Do she go to school?"]'::jsonb, '"Did she go to school?"'::jsonb, 2, 10, 'Gunakan Did + Subjek + Verb 1.'
  ),
(
    'k6-bing-07-13', 'k6-bing-07', 'choose_correct', 'Verb 2 dari "See" (melihat) adalah...', '["Seed","Saw","Seen","Seeing"]'::jsonb, '"Saw"'::jsonb, 2, 10, 'See - Saw - Seen.'
  ),
(
    'k6-bing-07-14', 'k6-bing-07', 'choose_correct', 'Verb 2 dari "Buy" (membeli) adalah...', '["Buyed","Bought","Brought","Buying"]'::jsonb, '"Bought"'::jsonb, 2, 10, 'Buy - Bought - Bought.'
  ),
(
    'k6-bing-07-15', 'k6-bing-07', 'choose_correct', 'My mother ... a new bag for me yesterday.', '["buy","buys","bought","buyed"]'::jsonb, '"bought"'::jsonb, 2, 10, 'Past tense V2 dari buy adalah bought.'
  ),
(
    'k6-bing-07-16', 'k6-bing-07', 'choose_correct', '... you sleep well last night?', '["Do","Does","Did","Are"]'::jsonb, '"Did"'::jsonb, 2, 10, 'Pertanyaan masa lampau menggunakan "Did".'
  ),
(
    'k6-bing-07-17', 'k6-bing-07', 'choose_correct', 'I ... at home last Sunday because it rained hard. (To Be)', '["am","is","was","were"]'::jsonb, '"was"'::jsonb, 2, 10, 'To Be lampau untuk subjek "I" adalah "was".'
  ),
(
    'k6-bing-07-18', 'k6-bing-07', 'choose_correct', 'Which sentence is in the Simple Past Tense?', '["She is drinking milk.","He walks to the park.","They visited the museum last week.","I will go to Bali tomorrow."]'::jsonb, '"They visited the museum last week."'::jsonb, 3, 10, 'Menggunakan V2 (visited) dan keterangan waktu lampau (last week).'
  ),
(
    'k6-bing-07-19', 'k6-bing-07', 'choose_correct', 'A: "Where did you go last holiday?"
B: "I ... to the beach and ... a lot of fish." (go, see)', '["go, see","went, saw","go, saw","went, see"]'::jsonb, '"went, saw"'::jsonb, 3, 10, 'Dua-duanya kejadian lampau, pakai V2 semua: went, saw.'
  ),
(
    'k6-bing-07-20', 'k6-bing-07', 'choose_correct', 'Ubah kalimat ini menjadi kalimat positif Past Tense: "Did they study English yesterday?"', '["They study English yesterday.","They studied English yesterday.","They studying English yesterday.","They studies English yesterday."]'::jsonb, '"They studied English yesterday."'::jsonb, 3, 10, 'Kembalikan Verb ke bentuk V2 (studied).'
  ),
(
    'k6-bing-08-01', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Kepala"?', '["Hand","Head","Hair","Foot"]'::jsonb, '"Head"'::jsonb, 1, 10, 'Head = Kepala.'
  ),
(
    'k6-bing-08-02', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Rambut"?', '["Hand","Head","Hair","Ear"]'::jsonb, '"Hair"'::jsonb, 1, 10, 'Hair = Rambut.'
  ),
(
    'k6-bing-08-03', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Mata"?', '["Eye","Ear","Nose","Mouth"]'::jsonb, '"Eye"'::jsonb, 1, 10, 'Eye = Mata.'
  ),
(
    'k6-bing-08-04', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Telinga"?', '["Eye","Ear","Nose","Mouth"]'::jsonb, '"Ear"'::jsonb, 1, 10, 'Ear = Telinga.'
  ),
(
    'k6-bing-08-05', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Hidung"?', '["Eye","Ear","Nose","Mouth"]'::jsonb, '"Nose"'::jsonb, 1, 10, 'Nose = Hidung.'
  ),
(
    'k6-bing-08-06', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Mulut"?', '["Eye","Ear","Nose","Mouth"]'::jsonb, '"Mouth"'::jsonb, 1, 10, 'Mouth = Mulut.'
  ),
(
    'k6-bing-08-07', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Tangan"?', '["Leg","Foot","Hand","Arm"]'::jsonb, '"Hand"'::jsonb, 1, 10, 'Hand = Tangan (bagian telapak/jari).'
  ),
(
    'k6-bing-08-08', 'k6-bing-08', 'choose_correct', 'Apa bahasa Inggris dari "Kaki"?', '["Hand","Arm","Leg / Foot","Neck"]'::jsonb, '"Leg / Foot"'::jsonb, 1, 10, 'Leg (tungkai kaki), Foot (telapak kaki).'
  ),
(
    'k6-bing-08-09', 'k6-bing-08', 'choose_correct', 'We use our ... to see beautiful scenery.', '["Ears","Eyes","Nose","Mouth"]'::jsonb, '"Eyes"'::jsonb, 1, 10, 'Melihat (see) menggunakan mata (eyes).'
  ),
(
    'k6-bing-08-10', 'k6-bing-08', 'choose_correct', 'We use our ... to smell food.', '["Ears","Eyes","Nose","Mouth"]'::jsonb, '"Nose"'::jsonb, 1, 10, 'Mencium bau (smell) menggunakan hidung (nose).'
  ),
(
    'k6-bing-08-11', 'k6-bing-08', 'choose_correct', 'We use our ... to hear music.', '["Ears","Eyes","Nose","Mouth"]'::jsonb, '"Ears"'::jsonb, 2, 10, 'Mendengar (hear) menggunakan telinga (ears).'
  ),
(
    'k6-bing-08-12', 'k6-bing-08', 'choose_correct', 'We use our ... to chew food. (mengunyah)', '["Lips","Tongue","Teeth","Cheek"]'::jsonb, '"Teeth"'::jsonb, 2, 10, 'Mengunyah makanan menggunakan gigi (teeth).'
  ),
(
    'k6-bing-08-13', 'k6-bing-08', 'choose_correct', 'Bentuk jamak (lebih dari satu) dari kata "Tooth" (gigi) adalah...', '["Tooths","Teeth","Teeths","Toothies"]'::jsonb, '"Teeth"'::jsonb, 2, 10, 'Tooth (tunggal), Teeth (jamak).'
  ),
(
    'k6-bing-08-14', 'k6-bing-08', 'choose_correct', 'Bentuk jamak dari kata "Foot" (kaki) adalah...', '["Foots","Feet","Feets","Footies"]'::jsonb, '"Feet"'::jsonb, 2, 10, 'Foot (tunggal), Feet (jamak).'
  ),
(
    'k6-bing-08-15', 'k6-bing-08', 'choose_correct', 'Jari tangan dalam bahasa Inggris disebut...', '["Toe","Finger","Thumb","Nail"]'::jsonb, '"Finger"'::jsonb, 2, 10, 'Jari tangan = Finger. Jari kaki = Toe.'
  ),
(
    'k6-bing-08-16', 'k6-bing-08', 'choose_correct', 'Lutut dalam bahasa Inggris disebut...', '["Elbow","Shoulder","Knee","Ankle"]'::jsonb, '"Knee"'::jsonb, 2, 10, 'Lutut = Knee. Siku = Elbow.'
  ),
(
    'k6-bing-08-17', 'k6-bing-08', 'choose_correct', 'Bahu / Pundak dalam bahasa Inggris disebut...', '["Neck","Chest","Stomach","Shoulder"]'::jsonb, '"Shoulder"'::jsonb, 2, 10, 'Bahu = Shoulder.'
  ),
(
    'k6-bing-08-18', 'k6-bing-08', 'choose_correct', 'Which sentence is CORRECT to describe a physical appearance?', '["She have long black hair.","She has long black hair.","She is long black hair.","She has a long black hair."]'::jsonb, '"She has long black hair."'::jsonb, 3, 10, 'Subjek tunggal (She) pakai "has". Hair umumnya tidak bisa dihitung (uncountable), jadi tidak pakai "a".'
  ),
(
    'k6-bing-08-19', 'k6-bing-08', 'choose_correct', 'What do you call the joint between your upper and lower arm?', '["Knee","Ankle","Elbow","Wrist"]'::jsonb, '"Elbow"'::jsonb, 3, 10, 'Sendi di lengan (antara lengan atas dan bawah) adalah siku (Elbow).'
  ),
(
    'k6-bing-08-20', 'k6-bing-08', 'choose_correct', 'If you have a pain in your stomach, you have a...', '["Toothache","Headache","Stomachache","Backache"]'::jsonb, '"Stomachache"'::jsonb, 3, 10, 'Sakit perut = Stomachache (-ache artinya rasa sakit).'
  )
ON CONFLICT (id) DO UPDATE SET
  soal = EXCLUDED.soal,
  pilihan = EXCLUDED.pilihan,
  jawaban_benar = EXCLUDED.jawaban_benar,
  level = EXCLUDED.level,
  explanation = EXCLUDED.explanation,
  updated_at = NOW();
