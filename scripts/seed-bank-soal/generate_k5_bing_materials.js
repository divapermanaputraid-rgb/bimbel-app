const fs = require('fs');

let sql = `
-- Migration: 079_fix_k5_bing_materials.sql
-- Description: Update k5-bing materials to match actual seed content

DELETE FROM public.materials WHERE id IN ('k5-bing-10');

INSERT INTO public.materials (id, kelas, subject_id, judul, bab, url_materi, urutan)
VALUES
  ('k5-bing-01', 5, 'k5-bing', 'Hewan dan Lingkungannya', 'Unit 1', '/buku/kelas5/bahasa-inggris/k5-bing-01.html', 1),
  ('k5-bing-02', 5, 'k5-bing', 'Tempat dan Peristiwa', 'Unit 2', '/buku/kelas5/bahasa-inggris/k5-bing-02.html', 2),
  ('k5-bing-03', 5, 'k5-bing', 'Cerita Rakyat', 'Unit 3', '/buku/kelas5/bahasa-inggris/k5-bing-03.html', 3),
  ('k5-bing-04', 5, 'k5-bing', 'Hidup di Sekitar Kita', 'Unit 4', '/buku/kelas5/bahasa-inggris/k5-bing-04.html', 4),
  ('k5-bing-05', 5, 'k5-bing', 'Makanan dan Minuman', 'Unit 5', '/buku/kelas5/bahasa-inggris/k5-bing-05.html', 5),
  ('k5-bing-06', 5, 'k5-bing', 'Kegiatan Sehari-hari', 'Unit 6', '/buku/kelas5/bahasa-inggris/k5-bing-06.html', 6),
  ('k5-bing-07', 5, 'k5-bing', 'Alat dan Benda di Sekitar Kita', 'Unit 7', '/buku/kelas5/bahasa-inggris/k5-bing-07.html', 7),
  ('k5-bing-08', 5, 'k5-bing', 'Kamus dan Kamus', 'Unit 8', '/buku/kelas5/bahasa-inggris/k5-bing-08.html', 8),
  ('k5-bing-09', 5, 'k5-bing', 'Kegiatan Bahasa', 'Unit 9', '/buku/kelas5/bahasa-inggris/k5-bing-09.html', 9)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  bab = EXCLUDED.bab,
  url_materi = EXCLUDED.url_materi,
  urutan = EXCLUDED.urutan;
`;

fs.writeFileSync('supabase/migrations/079_fix_k5_bing_materials.sql', sql);
console.log('Generated: supabase/migrations/079_fix_k5_bing_materials.sql');