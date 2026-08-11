-- Seed subjects for k4-bind and k4-bing
INSERT INTO public.subjects (id, kode, nama, icon, kelas, urutan)
VALUES 
  ('k4-bind', 'bind', 'Bahasa Indonesia', '📖', 4, 2),
  ('k4-bing', 'bing', 'Bahasa Inggris', '🇬🇧', 4, 4)
ON CONFLICT (id) DO UPDATE SET
  nama = EXCLUDED.nama,
  icon = EXCLUDED.icon,
  urutan = EXCLUDED.urutan;

-- Seed materials for k4-bind
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k4-bind-01', 4, 'k4-bind', 'Sudah Besar', 'Bab 1 — Sudah Besar', '/buku/kelas4/bahasa-indonesia/k4-bind-01.html', 1),
  ('k4-bind-02', 4, 'k4-bind', 'Di Bawah Atap', 'Bab 2 — Di Bawah Atap', '/buku/kelas4/bahasa-indonesia/k4-bind-02.html', 2),
  ('k4-bind-03', 4, 'k4-bind', 'Lihat Sekitar', 'Bab 3 — Lihat Sekitar', '/buku/kelas4/bahasa-indonesia/k4-bind-03.html', 3),
  ('k4-bind-04', 4, 'k4-bind', 'Meliuk dan Menerjang', 'Bab 4 — Meliuk dan Menerjang', '/buku/kelas4/bahasa-indonesia/k4-bind-04.html', 4),
  ('k4-bind-05', 4, 'k4-bind', 'Bertukar atau Membayar', 'Bab 5 — Bertukar atau Membayar', '/buku/kelas4/bahasa-indonesia/k4-bind-05.html', 5),
  ('k4-bind-06', 4, 'k4-bind', 'Satu Titik', 'Bab 6 — Satu Titik', '/buku/kelas4/bahasa-indonesia/k4-bind-06.html', 6),
  ('k4-bind-07', 4, 'k4-bind', 'Asal-Usul', 'Bab 7 — Asal-Usul', '/buku/kelas4/bahasa-indonesia/k4-bind-07.html', 7),
  ('k4-bind-08', 4, 'k4-bind', 'Sehatlah Ragaku', 'Bab 8 — Sehatlah Ragaku', '/buku/kelas4/bahasa-indonesia/k4-bind-08.html', 8)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;

-- Seed materials for k4-bing
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k4-bing-01', 4, 'k4-bing', 'What Are You Doing?', 'Unit 1 — What Are You Doing?', '/buku/kelas4/bahasa-inggris/k4-bing-01.html', 1),
  ('k4-bing-02', 4, 'k4-bing', 'There Are 67 English Books', 'Unit 2 — There Are 67 English Books', '/buku/kelas4/bahasa-inggris/k4-bing-02.html', 2),
  ('k4-bing-03', 4, 'k4-bing', 'My Living Room is Beside Kitchen', 'Unit 3 — My Living Room is Beside Kitchen', '/buku/kelas4/bahasa-inggris/k4-bing-03.html', 3),
  ('k4-bing-04', 4, 'k4-bing', 'Cici Cooks in The Kitchen', 'Unit 4 — Cici Cooks in The Kitchen', '/buku/kelas4/bahasa-inggris/k4-bing-04.html', 4),
  ('k4-bing-05', 4, 'k4-bing', 'Where is My Pencil?', 'Unit 5 — Where is My Pencil?', '/buku/kelas4/bahasa-inggris/k4-bing-05.html', 5),
  ('k4-bing-06', 4, 'k4-bing', 'The Stove is in The Kitchen', 'Unit 6 — The Stove is in The Kitchen', '/buku/kelas4/bahasa-inggris/k4-bing-06.html', 6),
  ('k4-bing-07', 4, 'k4-bing', 'I Can Make Fried Egg', 'Unit 7 — I Can Make Fried Egg', '/buku/kelas4/bahasa-inggris/k4-bing-07.html', 7),
  ('k4-bing-08', 4, 'k4-bing', 'Be On Time', 'Unit 8 — Be On Time', '/buku/kelas4/bahasa-inggris/k4-bing-08.html', 8),
  ('k4-bing-09', 4, 'k4-bing', 'I Go to School after Breakfast', 'Unit 9 — I Go to School after Breakfast', '/buku/kelas4/bahasa-inggris/k4-bing-09.html', 9),
  ('k4-bing-10', 4, 'k4-bing', 'He Always Gets Up at 5 O''clock', 'Unit 10 — He Always Gets Up at 5 O''clock', '/buku/kelas4/bahasa-inggris/k4-bing-10.html', 10),
  ('k4-bing-11', 4, 'k4-bing', 'How Do You Go to School?', 'Unit 11 — How Do You Go to School?', '/buku/kelas4/bahasa-inggris/k4-bing-11.html', 11),
  ('k4-bing-12', 4, 'k4-bing', 'He Goes to School by Bike', 'Unit 12 — He Goes to School by Bike', '/buku/kelas4/bahasa-inggris/k4-bing-12.html', 12)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;
