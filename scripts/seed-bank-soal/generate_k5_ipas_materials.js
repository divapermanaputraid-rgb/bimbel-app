const fs = require('fs');

const materials = [
  { id: 'k5-ipas-01', judul: 'Melihat karena Cahaya, Mendengar karena Bunyi' },
  { id: 'k5-ipas-02', judul: 'Harmoni dalam Ekosistem' },
  { id: 'k5-ipas-03', judul: 'Magnet, Listrik, dan Teknologi untuk Kehidupan' },
  { id: 'k5-ipas-04', judul: 'Ayo Berkenalan dengan Bumi Kita' },
  { id: 'k5-ipas-05', judul: 'Bagaimana Kita Hidup dan Bertumbuh' },
  { id: 'k5-ipas-06', judul: 'Indonesiaku Kaya Raya' },
  { id: 'k5-ipas-07', judul: 'Daerahku Kebanggaanku' },
  { id: 'k5-ipas-08', judul: 'Bumiku Sayang, Bumiku Malang' }
];

let sql = `
-- Migration: 078_materials_k5_ipas.sql
-- Description: Seed subjects and materials for Kelas 5 IPAS

INSERT INTO public.subjects (id, slug, nama, icon, kelas, urutan)
VALUES
  ('k5-ipas', 'ipas', 'IPAS', '🔬', 5, 3)
ON CONFLICT (id) DO UPDATE SET
  nama = EXCLUDED.nama,
  icon = EXCLUDED.icon,
  kelas = EXCLUDED.kelas,
  urutan = EXCLUDED.urutan;

INSERT INTO public.materials (id, kelas, subject_id, judul, bab, url_materi, urutan)
VALUES
  ('k5-ipas-01', 5, 'k5-ipas', 'Melihat karena Cahaya, Mendengar karena Bunyi', 'Bab 1', '/buku/kelas5/ipas/k5-ipas-01.html', 1),
  ('k5-ipas-02', 5, 'k5-ipas', 'Harmoni dalam Ekosistem', 'Bab 2', '/buku/kelas5/ipas/k5-ipas-02.html', 2),
  ('k5-ipas-03', 5, 'k5-ipas', 'Magnet, Listrik, dan Teknologi untuk Kehidupan', 'Bab 3', '/buku/kelas5/ipas/k5-ipas-03.html', 3),
  ('k5-ipas-04', 5, 'k5-ipas', 'Ayo Berkenalan dengan Bumi Kita', 'Bab 4', '/buku/kelas5/ipas/k5-ipas-04.html', 4),
  ('k5-ipas-05', 5, 'k5-ipas', 'Bagaimana Kita Hidup dan Bertumbuh', 'Bab 5', '/buku/kelas5/ipas/k5-ipas-05.html', 5),
  ('k5-ipas-06', 5, 'k5-ipas', 'Indonesiaku Kaya Raya', 'Bab 6', '/buku/kelas5/ipas/k5-ipas-06.html', 6),
  ('k5-ipas-07', 5, 'k5-ipas', 'Daerahku Kebanggaanku', 'Bab 7', '/buku/kelas5/ipas/k5-ipas-07.html', 7),
  ('k5-ipas-08', 5, 'k5-ipas', 'Bumiku Sayang, Bumiku Malang', 'Bab 8', '/buku/kelas5/ipas/k5-ipas-08.html', 8)
ON CONFLICT (id) DO UPDATE SET
  judul = EXCLUDED.judul,
  bab = EXCLUDED.bab,
  url_materi = EXCLUDED.url_materi,
  urutan = EXCLUDED.urutan;
`;

fs.writeFileSync('supabase/migrations/078_materials_k5_ipas.sql', sql);
console.log('Generated: supabase/migrations/078_materials_k5_ipas.sql');