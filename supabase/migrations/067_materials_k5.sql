-- Seed subjects for k5
INSERT INTO public.subjects (id, kode, nama, icon, kelas, urutan)
VALUES 
  ('k5-mtk', 'mtk', 'Matematika', '🔢', 5, 1),
  ('k5-bind', 'bind', 'Bahasa Indonesia', '📖', 5, 2),
  ('k5-bing', 'bing', 'Bahasa Inggris', '🇬🇧', 5, 4)
ON CONFLICT (id) DO UPDATE SET
  nama = EXCLUDED.nama,
  icon = EXCLUDED.icon,
  urutan = EXCLUDED.urutan;

-- Seed materials for k5-mtk
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k5-mtk-01', 5, 'k5-mtk', 'Bilangan Cacah Sampai 100.000', 'Bab 1', '/buku/kelas5/matematika/k5-mtk-01.html', 1),
  ('k5-mtk-02', 5, 'k5-mtk', 'KPK dan FPB', 'Bab 2', '/buku/kelas5/matematika/k5-mtk-02.html', 2),
  ('k5-mtk-03', 5, 'k5-mtk', 'Bilangan Pecahan', 'Bab 3', '/buku/kelas5/matematika/k5-mtk-03.html', 3),
  ('k5-mtk-04', 5, 'k5-mtk', 'Keliling Bangun Datar', 'Bab 4', '/buku/kelas5/matematika/k5-mtk-04.html', 4),
  ('k5-mtk-05', 5, 'k5-mtk', 'Luas Daerah Bangun Datar', 'Bab 5', '/buku/kelas5/matematika/k5-mtk-05.html', 5),
  ('k5-mtk-06', 5, 'k5-mtk', 'Sudut', 'Bab 6', '/buku/kelas5/matematika/k5-mtk-06.html', 6),
  ('k5-mtk-07', 5, 'k5-mtk', 'Membandingkan Ciri-Ciri Bangun Datar', 'Bab 7', '/buku/kelas5/matematika/k5-mtk-07.html', 7),
  ('k5-mtk-08', 5, 'k5-mtk', 'Data', 'Bab 8', '/buku/kelas5/matematika/k5-mtk-08.html', 8),
  ('k5-mtk-09', 5, 'k5-mtk', 'Bilangan Cacah Sampai 1.000.000', 'Bab 9', '/buku/kelas5/matematika/k5-mtk-09.html', 9)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;

-- Seed materials for k5-bind
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k5-bind-01', 5, 'k5-bind', 'Aku yang Unik', 'Bab 1', '/buku/kelas5/bahasa-indonesia/k5-bind-01.html', 1),
  ('k5-bind-02', 5, 'k5-bind', 'Buku Jendela Dunia', 'Bab 2', '/buku/kelas5/bahasa-indonesia/k5-bind-02.html', 2),
  ('k5-bind-03', 5, 'k5-bind', 'Ekspresi Diri Melalui Hobi', 'Bab 3', '/buku/kelas5/bahasa-indonesia/k5-bind-03.html', 3),
  ('k5-bind-04', 5, 'k5-bind', 'Belajar Berwirausaha', 'Bab 4', '/buku/kelas5/bahasa-indonesia/k5-bind-04.html', 4),
  ('k5-bind-05', 5, 'k5-bind', 'Menjadi Warga Dunia', 'Bab 5', '/buku/kelas5/bahasa-indonesia/k5-bind-05.html', 5),
  ('k5-bind-06', 5, 'k5-bind', 'Cinta Indonesia', 'Bab 6', '/buku/kelas5/bahasa-indonesia/k5-bind-06.html', 6),
  ('k5-bind-07', 5, 'k5-bind', 'Sayangi Bumi', 'Bab 7', '/buku/kelas5/bahasa-indonesia/k5-bind-07.html', 7),
  ('k5-bind-08', 5, 'k5-bind', 'Bergerak Bersama', 'Bab 8', '/buku/kelas5/bahasa-indonesia/k5-bind-08.html', 8)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;

-- Seed materials for k5-bing
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k5-bing-01', 5, 'k5-bing', 'What delicious bakso!', 'Unit 1', '/buku/kelas5/bahasa-inggris/k5-bing-01.html', 1),
  ('k5-bing-02', 5, 'k5-bing', 'I want an ice cream cone', 'Unit 2', '/buku/kelas5/bahasa-inggris/k5-bing-02.html', 2),
  ('k5-bing-03', 5, 'k5-bing', 'How much is it?', 'Unit 3', '/buku/kelas5/bahasa-inggris/k5-bing-03.html', 3),
  ('k5-bing-04', 5, 'k5-bing', 'I have got a stomachache', 'Unit 4', '/buku/kelas5/bahasa-inggris/k5-bing-04.html', 4),
  ('k5-bing-05', 5, 'k5-bing', 'What a nice skirt!', 'Unit 5', '/buku/kelas5/bahasa-inggris/k5-bing-05.html', 5),
  ('k5-bing-06', 5, 'k5-bing', 'Parts of our body that work together', 'Unit 6', '/buku/kelas5/bahasa-inggris/k5-bing-06.html', 6),
  ('k5-bing-07', 5, 'k5-bing', 'How tall are you?', 'Unit 7', '/buku/kelas5/bahasa-inggris/k5-bing-07.html', 7),
  ('k5-bing-08', 5, 'k5-bing', 'The giraffe is taller than the deer', 'Unit 8', '/buku/kelas5/bahasa-inggris/k5-bing-08.html', 8),
  ('k5-bing-09', 5, 'k5-bing', 'The elephant is the biggest', 'Unit 9', '/buku/kelas5/bahasa-inggris/k5-bing-09.html', 9),
  ('k5-bing-10', 5, 'k5-bing', 'I like playing "balap karung"', 'Unit 10', '/buku/kelas5/bahasa-inggris/k5-bing-10.html', 10)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;
