-- Seed subjects for k4-mtk
INSERT INTO public.subjects (id, kode, nama, icon, kelas, urutan)
VALUES ('k4-mtk', 'mtk', 'Matematika', '🔢', 4, 1)
ON CONFLICT (id) DO UPDATE SET
  nama = EXCLUDED.nama,
  icon = EXCLUDED.icon,
  urutan = EXCLUDED.urutan;

-- Seed materials for k4-mtk
INSERT INTO public.materials (id, kelas, subject_id, judul, deskripsi, file_path, urutan)
VALUES
  ('k4-mtk-01', 4, 'k4-mtk', 'Bilangan Cacah sampai 10.000', 'Bab 1 — Bilangan Cacah', '/buku/kelas4/matematika/k4-mtk-01.html', 1),
  ('k4-mtk-02', 4, 'k4-mtk', 'Pecahan', 'Bab 2 — Pecahan', '/buku/kelas4/matematika/k4-mtk-02.html', 2),
  ('k4-mtk-03', 4, 'k4-mtk', 'Pola Gambar dan Pola Bilangan', 'Bab 3 — Pola Gambar dan Pola Bilangan', '/buku/kelas4/matematika/k4-mtk-03.html', 3),
  ('k4-mtk-04', 4, 'k4-mtk', 'Pengukuran Luas dan Volume', 'Bab 4 — Pengukuran Luas dan Volume', '/buku/kelas4/matematika/k4-mtk-04.html', 4),
  ('k4-mtk-05', 4, 'k4-mtk', 'Bangun Datar', 'Bab 5 — Bangun Datar', '/buku/kelas4/matematika/k4-mtk-05.html', 5),
  ('k4-mtk-06', 4, 'k4-mtk', 'Piktogram dan Diagram Batang', 'Bab 6 — Piktogram dan Diagram Batang', '/buku/kelas4/matematika/k4-mtk-06.html', 6)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  deskripsi = EXCLUDED.deskripsi,
  urutan = EXCLUDED.urutan;
