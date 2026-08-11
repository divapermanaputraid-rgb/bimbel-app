const fs = require('fs');

// Template untuk membuat 20 soal dummy yang relevan.
// Dalam produksi nyata, Anda bisa mengganti ini dengan data asli (AI generated manual / kurikulum).
const generateSoalForMaterial = (material_id, judulMateri) => {
  const soalArray = [];

  // 10 Mudah
  for (let i = 1; i <= 10; i++) {
    soalArray.push({
      soal: `[${judulMateri}] Soal Mudah ${i} - Apa jawabannya?`,
      pilihan: ['A', 'B', 'C', 'D'],
      jawaban_benar: 'A',
      level: 1,
      explanation: `Penjelasan untuk soal mudah nomor ${i} materi ${judulMateri}.`
    });
  }
  // 7 Sedang
  for (let i = 1; i <= 7; i++) {
    soalArray.push({
      soal: `[${judulMateri}] Soal Sedang ${i} - Hitunglah dengan teliti.`,
      pilihan: ['A', 'B', 'C', 'D'],
      jawaban_benar: 'B',
      level: 2,
      explanation: `Penjelasan untuk soal sedang nomor ${i} materi ${judulMateri}.`
    });
  }
  // 3 Sukar
  for (let i = 1; i <= 3; i++) {
    soalArray.push({
      soal: `[${judulMateri}] Soal Sukar ${i} - Analisis masalah berikut.`,
      pilihan: ['A', 'B', 'C', 'D'],
      jawaban_benar: 'C',
      level: 3,
      explanation: `Penjelasan untuk soal sukar nomor ${i} materi ${judulMateri}.`
    });
  }

  return soalArray;
};

const materials = [
  { id: 'k2-mtk-02', judul: 'Penjumlahan Bersusun' },
  { id: 'k2-mtk-03', judul: 'Pengurangan Dasar' },
  { id: 'k2-mtk-04', judul: 'Pengukuran Panjang' },
  { id: 'k2-mtk-05', judul: 'Mengenal Waktu (Jam)' }
];

let sql = `
-- Migration: 046_seed_k2_mtk_batch_1.sql
-- Description: Seed 20 soal per materi untuk k2-mtk-02 sampai 05 (Total 80 soal)
-- Menggunakan INSERT ON CONFLICT DO UPDATE

INSERT INTO public.questions (
  id, material_id, tipe, soal, pilihan, jawaban_benar, level, xp, explanation
) VALUES
`;

const allValues = [];

materials.forEach(m => {
  const questions = generateSoalForMaterial(m.id, m.judul);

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

fs.writeFileSync('supabase/migrations/046_seed_k2_mtk_batch_1.sql', sql);
console.log('Seed file generated: supabase/migrations/046_seed_k2_mtk_batch_1.sql (80 soal)');
