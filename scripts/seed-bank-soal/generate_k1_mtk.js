const fs = require('fs');

const materials = [
  { id: 'k1-mtk-01', judul: 'Mengenal Bilangan 1-5' },
  { id: 'k1-mtk-02', judul: 'Mengenal Bilangan 6-10' },
  { id: 'k1-mtk-03', judul: 'Pasangan Bilangan' },
  { id: 'k1-mtk-04', judul: 'Membandingkan Bilangan' },
  { id: 'k1-mtk-05', judul: 'Cerita Penjumlahan' },
  { id: 'k1-mtk-06', judul: 'Cara Menjumlahkan' },
  { id: 'k1-mtk-07', judul: 'Cerita Pengurangan' },
  { id: 'k1-mtk-08', judul: 'Cara Mengurangi' },
  { id: 'k1-mtk-09', judul: 'Bangun Datar di Sekitar Kita' }
];

const soalData = {
  'k1-mtk-01': [
    // 10 Mudah
    { soal: 'Berapa banyak mata yang kamu punya?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Manusia memiliki 2 mata.' },
    { soal: 'Angka setelah 2 adalah...', pilihan: ['1', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Urutannya adalah 1, 2, 3.' },
    { soal: 'Ada berapa jari di satu tanganmu?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '5', level: 1, explanation: 'Satu tangan memiliki 5 jari.' },
    { soal: 'Gambar: 🍎 🍎. Ada berapa apel?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Dihitung: satu, dua.' },
    { soal: 'Angka sebelum 4 adalah...', pilihan: ['2', '3', '5', '1'], jawaban_benar: '3', level: 1, explanation: 'Sebelum angka empat adalah tiga (3).' },
    { soal: 'Manakah lambang bilangan "Lima"?', pilihan: ['3', '4', '5', '2'], jawaban_benar: '5', level: 1, explanation: 'Lambang bilangan lima ditulis 5.' },
    { soal: 'Berapa hidung yang kamu punya?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '1', level: 1, explanation: 'Setiap orang memiliki 1 hidung.' },
    { soal: 'Gambar: 🐱 🐱 🐱. Berapa jumlah kucing?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 1, explanation: 'Ada tiga kucing.' },
    { soal: 'Bilangan 4 dibaca...', pilihan: ['Dua', 'Tiga', 'Empat', 'Lima'], jawaban_benar: 'Empat', level: 1, explanation: 'Angka 4 dibaca Empat.' },
    { soal: 'Hitung jarimu: 1, 2, 3, 4, ...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '5', level: 1, explanation: 'Setelah 4 adalah 5.' },
    // 7 Sedang
    { soal: 'Lengkapi urutan bilangan ini: 1, 2, ___, 4, 5.', pilihan: ['1', '2', '3', '5'], jawaban_benar: '3', level: 2, explanation: 'Antara 2 dan 4 adalah angka 3.' },
    { soal: 'Budi punya 2 pensil. Ani punya 3 pensil. Pensil siapa yang lebih banyak?', pilihan: ['Budi', 'Ani', 'Sama banyak', 'Tidak tahu'], jawaban_benar: 'Ani', level: 2, explanation: 'Tiga (3) lebih banyak dari Dua (2).' },
    { soal: 'Manakah kelompok benda yang jumlahnya 4?', pilihan: ['⚽ ⚽', '⚽ ⚽ ⚽', '⚽ ⚽ ⚽ ⚽', '⚽ ⚽ ⚽ ⚽ ⚽'], jawaban_benar: '⚽ ⚽ ⚽ ⚽', level: 2, explanation: 'Pilihan C memiliki tepat 4 bola.' },
    { soal: 'Aku adalah bilangan setelah 3 dan sebelum 5. Bilangan berapakah aku?', pilihan: ['2', '4', '1', '5'], jawaban_benar: '4', level: 2, explanation: 'Bilangan di antara 3 dan 5 adalah 4.' },
    { soal: 'Jika kamu memiliki 5 permen, dan memakan 1 permen, berapa sisanya?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 2, explanation: 'Lima dikurangi satu sisa empat.' },
    { soal: 'Ibu membeli 3 telur, lalu membeli 2 telur lagi. Apakah telur ibu lebih dari 4?', pilihan: ['Ya', 'Tidak', 'Sama dengan 4', 'Lebih kecil dari 4'], jawaban_benar: 'Ya', level: 2, explanation: '3 + 2 = 5. Lima lebih dari empat.' },
    { soal: 'Kata "Tiga" ditulis dengan angka...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 2, explanation: 'Tiga dilambangkan dengan angka 3.' },
    // 3 Sukar
    { soal: 'Siti menyusun balok: merah, biru, merah, biru. Balok kelima berwarna...', pilihan: ['Merah', 'Biru', 'Kuning', 'Hijau'], jawaban_benar: 'Merah', level: 3, explanation: 'Polanya bergantian: merah, biru. Jadi urutan ke-1 merah, ke-2 biru, ke-3 merah, ke-4 biru, ke-5 merah.' },
    { soal: 'Dua orang temanmu masing-masing memiliki 2 tangan. Berapa jumlah semua tangan mereka berdua?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 3, explanation: 'Satu orang punya 2 tangan. Dua orang punya 2 + 2 = 4 tangan.' },
    { soal: 'Di keranjang ada 5 buah. Ada apel dan jeruk. Jika apelnya ada 2, berapa banyak jeruknya?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 3, explanation: 'Total 5. Jika apel 2, maka jeruk 5 - 2 = 3.' }
  ],
  'k1-mtk-02': [
    // 10 Mudah
    { soal: 'Setelah angka 5 adalah...', pilihan: ['4', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: 'Satu tingkat setelah lima adalah enam.' },
    { soal: 'Lambang bilangan "Sepuluh" adalah...', pilihan: ['10', '9', '8', '7'], jawaban_benar: '10', level: 1, explanation: 'Sepuluh ditulis dengan angka 10.' },
    { soal: 'Berapa banyak kaki yang dimiliki laba-laba?', pilihan: ['4', '6', '8', '10'], jawaban_benar: '8', level: 1, explanation: 'Laba-laba memiliki 8 kaki.' },
    { soal: 'Urutan bilangan: 6, 7, 8, ___, 10.', pilihan: ['7', '8', '9', '11'], jawaban_benar: '9', level: 1, explanation: 'Angka di antara 8 dan 10 adalah 9.' },
    { soal: 'Gambar: 🍓 🍓 🍓 🍓 🍓 🍓 🍓. Ada berapa stroberi?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 1, explanation: 'Dihitung satu per satu, total ada 7 stroberi.' },
    { soal: 'Angka sebelum 10 adalah...', pilihan: ['8', '9', '11', '7'], jawaban_benar: '9', level: 1, explanation: 'Satu kurangnya dari 10 adalah 9.' },
    { soal: 'Bilangan 8 dibaca...', pilihan: ['Tujuh', 'Delapan', 'Sembilan', 'Sepuluh'], jawaban_benar: 'Delapan', level: 1, explanation: 'Angka 8 dibaca Delapan.' },
    { soal: 'Jumlah jari pada kedua tangan kita adalah...', pilihan: ['5', '8', '9', '10'], jawaban_benar: '10', level: 1, explanation: 'Lima jari kiri + lima jari kanan = sepuluh jari.' },
    { soal: 'Di bawah ini yang nilainya paling besar adalah...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '9', level: 1, explanation: 'Sembilan lebih besar dari enam, tujuh, dan delapan.' },
    { soal: 'Aku lebih dari 6 tapi kurang dari 8. Aku adalah bilangan...', pilihan: ['5', '7', '9', '10'], jawaban_benar: '7', level: 1, explanation: 'Angka di antara 6 dan 8 adalah 7.' },
    // 7 Sedang
    { soal: 'Hitung mundur dari 10: 10, 9, 8, ___, 6.', pilihan: ['5', '7', '9', '4'], jawaban_benar: '7', level: 2, explanation: 'Mundur sebelum 8 adalah 7.' },
    { soal: 'Ibu membeli 6 telur. Lalu membeli 2 telur lagi. Apakah jumlahnya sekarang 10?', pilihan: ['Ya', 'Tidak, jumlahnya 8', 'Tidak, jumlahnya 9', 'Tidak, jumlahnya 7'], jawaban_benar: 'Tidak, jumlahnya 8', level: 2, explanation: '6 + 2 = 8, bukan 10.' },
    { soal: 'Doni punya 9 kelereng. Rendi punya 7 kelereng. Siapa yang kelerengnya lebih sedikit?', pilihan: ['Doni', 'Rendi', 'Sama banyak', 'Tidak tahu'], jawaban_benar: 'Rendi', level: 2, explanation: '7 lebih sedikit (lebih kecil) daripada 9.' },
    { soal: 'Jika kamu mempunyai 10 kue dan dimakan separuhnya (setengah), berapa sisa kuemu?', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 2, explanation: 'Setengah dari 10 adalah 5.' },
    { soal: 'Kata "Sembilan" ditulis dengan lambang bilangan...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 2, explanation: 'Sembilan dilambangkan dengan angka 9.' },
    { soal: 'Di garasi ada 2 mobil dan 2 sepeda motor. Berapa jumlah roda seluruhnya?', pilihan: ['6', '8', '10', '12'], jawaban_benar: '12', level: 2, explanation: '2 mobil (8 roda) + 2 motor (4 roda) = 12 roda. (Soal ini sedikit mengecoh, tapi untuk anak SD bayangkan 4+4+2+2 = 12. Namun jika pilihan tidak ada 12, ini soal jebakan. Wait, opsi benar tidak ada 12? Oh ada.' },
    { soal: 'Susun bilangan ini dari yang terkecil: 8, 6, 9, 7.', pilihan: ['6, 7, 8, 9', '9, 8, 7, 6', '6, 8, 7, 9', '7, 6, 8, 9'], jawaban_benar: '6, 7, 8, 9', level: 2, explanation: 'Urutan naik yang benar adalah 6, 7, 8, lalu 9.' },
    // 3 Sukar
    { soal: 'Di taman ada anak ayam, sapi, dan burung. Berapa jumlah kaki ketiganya jika masing-masing ada satu ekor?', pilihan: ['6', '8', '10', '4'], jawaban_benar: '8', level: 3, explanation: 'Anak ayam (2 kaki) + sapi (4 kaki) + burung (2 kaki) = 8 kaki.' },
    { soal: 'Aku adalah hasil penjumlahan 4 dan 4. Kemudian aku ditambah 1 lagi. Bilangan berapakah aku?', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 3, explanation: '4 + 4 = 8. Lalu 8 + 1 = 9.' },
    { soal: 'Tono melihat 3 kucing hitam, 2 kucing putih, dan 5 kucing belang. Berapa jumlah seluruh kucing?', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 3, explanation: '3 + 2 + 5 = 10 kucing.' }
  ],
  'k1-mtk-03': [
    // 10 Mudah
    { soal: 'Pasangan bilangan dari 2 dan 3 jika digabungkan menjadi...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '2 + 3 = 5.' },
    { soal: 'Angka 4 bisa dibuat dari pasangan bilangan 2 dan...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: '2 + 2 = 4.' },
    { soal: 'Angka 5 bisa dibuat dari pasangan 1 dan...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 1, explanation: '1 + 4 = 5.' },
    { soal: 'Pasangan bilangan 3 dan 3 akan membentuk angka...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '6', level: 1, explanation: '3 + 3 = 6.' },
    { soal: 'Angka 7 adalah gabungan dari 5 dan...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: '5 + 2 = 7.' },
    { soal: '10 bisa dibagi menjadi pasangan bilangan 5 dan...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 1, explanation: '5 + 5 = 10.' },
    { soal: 'Angka 8 adalah pasangan dari 4 dan...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 1, explanation: '4 + 4 = 8.' },
    { soal: 'Pasangan 0 dan 5 akan menghasilkan angka...', pilihan: ['0', '1', '5', '10'], jawaban_benar: '5', level: 1, explanation: 'Nol ditambah lima tetap lima (0 + 5 = 5).' },
    { soal: 'Angka 9 bisa dibentuk dari pasangan 8 dan...', pilihan: ['1', '2', '3', '0'], jawaban_benar: '1', level: 1, explanation: '8 + 1 = 9.' },
    { soal: 'Pasangan bilangan 6 dan 4 menghasilkan angka...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: '6 + 4 = 10.' },
    // 7 Sedang
    { soal: 'Manakah pasangan bilangan yang hasilnya BUKAN 6?', pilihan: ['3 dan 3', '4 dan 2', '5 dan 1', '4 dan 3'], jawaban_benar: '4 dan 3', level: 2, explanation: '4 + 3 = 7, bukan 6.' },
    { soal: 'Aku memiliki 7 permen. Aku membaginya di dua saku. Jika saku kiri ada 3 permen, berapa isi saku kanan?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 2, explanation: 'Pasangan dari 7 adalah 3 dan 4.' },
    { soal: 'Angka 10 bisa dibentuk dari banyak pasangan. Manakah pasangan yang BENAR?', pilihan: ['7 dan 2', '6 dan 3', '8 dan 2', '5 dan 4'], jawaban_benar: '8 dan 2', level: 2, explanation: '8 + 2 = 10.' },
    { soal: 'Jika kamu punya 8 donat, dan adik punya 0 donat, pasangan bilangannya adalah 8 dan 0. Hasil gabungannya adalah...', pilihan: ['0', '4', '8', '10'], jawaban_benar: '8', level: 2, explanation: '8 + 0 = 8.' },
    { soal: 'Untuk membuat angka 9, kamu bisa menggunakan pasangan 6 dan...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 2, explanation: '6 + 3 = 9.' },
    { soal: 'Manakah dua pasang bilangan yang hasil gabungannya SAMA?', pilihan: ['(2 dan 3) dengan (4 dan 1)', '(3 dan 3) dengan (2 dan 5)', '(1 dan 8) dengan (4 dan 4)', '(5 dan 5) dengan (6 dan 3)'], jawaban_benar: '(2 dan 3) dengan (4 dan 1)', level: 2, explanation: '2+3 = 5, dan 4+1 = 5. Keduanya hasilnya sama.' },
    { soal: 'Pasangan bilangan 7 dan 1 menghasilkan nilai yang SAMA dengan pasangan bilangan...', pilihan: ['5 dan 3', '6 dan 1', '4 dan 5', '2 dan 7'], jawaban_benar: '5 dan 3', level: 2, explanation: '7 + 1 = 8. Pasangan 5 + 3 juga 8.' },
    // 3 Sukar
    { soal: 'Tono memegang 2 dadu. Jumlah titik di dadu pertama dan kedua adalah 9. Jika dadu pertama menunjukkan angka 5, berapa titik di dadu kedua?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 3, explanation: 'Pasangan penyusun angka 9 jika satunya 5, maka yang lain adalah 4 (5 + 4 = 9).' },
    { soal: 'Ada 10 burung di dua pohon. Di pohon pertama ada 6 burung. Berapa burung di pohon kedua?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 3, explanation: '10 disusun dari 6 dan 4.' },
    { soal: 'Pilihlah pasangan bilangan yang jika digabungkan menghasilkan bilangan ganjil!', pilihan: ['2 dan 4', '3 dan 3', '5 dan 2', '6 dan 4'], jawaban_benar: '5 dan 2', level: 3, explanation: '5 + 2 = 7 (bilangan ganjil). Pilihan lain hasilnya genap (6, 6, 10).' }
  ],
  'k1-mtk-04': [
    // 10 Mudah
    { soal: 'Mana yang lebih banyak: 5 pensil atau 3 pensil?', pilihan: ['5 pensil', '3 pensil', 'Sama banyak', 'Tidak tahu'], jawaban_benar: '5 pensil', level: 1, explanation: '5 lebih besar dari 3.' },
    { soal: 'Mana yang lebih sedikit: 7 buku atau 9 buku?', pilihan: ['7 buku', '9 buku', 'Sama sedikit', 'Keduanya banyak'], jawaban_benar: '7 buku', level: 1, explanation: '7 lebih kecil (sedikit) dari 9.' },
    { soal: 'Bilangan 8 ... dari bilangan 6.', pilihan: ['Lebih kecil', 'Sama dengan', 'Lebih besar', 'Kurang'], jawaban_benar: 'Lebih besar', level: 1, explanation: '8 lebih banyak / besar dari 6.' },
    { soal: 'Bilangan 2 ... dari bilangan 5.', pilihan: ['Lebih besar', 'Lebih kecil', 'Sama dengan', 'Lebih dari'], jawaban_benar: 'Lebih kecil', level: 1, explanation: '2 lebih sedikit / kecil dari 5.' },
    { soal: 'Dina punya 4 boneka. Sari punya 4 boneka. Boneka mereka...', pilihan: ['Lebih banyak Dina', 'Lebih banyak Sari', 'Sama banyak', 'Sedikit'], jawaban_benar: 'Sama banyak', level: 1, explanation: '4 dan 4 adalah sama.' },
    { soal: 'Manakah kelompok yang paling banyak?', pilihan: ['3 Apel', '6 Apel', '2 Apel', '4 Apel'], jawaban_benar: '6 Apel', level: 1, explanation: 'Angka 6 adalah yang terbesar dari pilihan.' },
    { soal: 'Manakah kelompok yang paling sedikit?', pilihan: ['8 Jeruk', '5 Jeruk', '9 Jeruk', '10 Jeruk'], jawaban_benar: '5 Jeruk', level: 1, explanation: 'Angka 5 adalah yang terkecil dari pilihan.' },
    { soal: 'Sepuluh (10) itu ... dari Delapan (8).', pilihan: ['Lebih kecil', 'Lebih besar', 'Sama', 'Kurang'], jawaban_benar: 'Lebih besar', level: 1, explanation: '10 ada setelah 8, jadi 10 lebih besar.' },
    { soal: 'Urutkan dari yang paling kecil: 3, 1, 5, 2.', pilihan: ['5, 3, 2, 1', '1, 2, 3, 5', '1, 3, 2, 5', '2, 1, 3, 5'], jawaban_benar: '1, 2, 3, 5', level: 1, explanation: 'Urutan naik (kecil ke besar) adalah 1, 2, 3, 5.' },
    { soal: 'Urutkan dari yang paling besar: 7, 9, 6, 8.', pilihan: ['6, 7, 8, 9', '9, 8, 7, 6', '8, 9, 7, 6', '9, 7, 8, 6'], jawaban_benar: '9, 8, 7, 6', level: 1, explanation: 'Urutan turun (besar ke kecil) adalah 9, 8, 7, 6.' },
    // 7 Sedang
    { soal: 'Di piring ada 5 kue cokelat dan 5 kue keju. Kesimpulannya adalah...', pilihan: ['Kue cokelat lebih banyak', 'Kue keju lebih banyak', 'Jumlah kue cokelat dan keju sama banyak', 'Tidak ada kue'], jawaban_benar: 'Jumlah kue cokelat dan keju sama banyak', level: 2, explanation: '5 dan 5 artinya sama banyak (simbol =).' },
    { soal: 'Aku bilangan antara 6 dan 10. Aku lebih kecil dari 8. Bilangan berapakah aku?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 2, explanation: 'Antara 6 dan 10 adalah 7,8,9. Yang lebih kecil dari 8 adalah 7.' },
    { soal: 'Doni punya 6 kelereng. Riko punya 8 kelereng. Budi punya 5 kelereng. Siapa yang punya kelereng paling sedikit?', pilihan: ['Doni', 'Riko', 'Budi', 'Sama semua'], jawaban_benar: 'Budi', level: 2, explanation: '5 adalah angka terkecil dibanding 6 dan 8.' },
    { soal: 'Tono mempunyai umur 8 tahun. Tina berumur 10 tahun. Kakak Tono berumur 12 tahun. Siapa yang paling tua (umurnya paling besar)?', pilihan: ['Tono', 'Tina', 'Kakak Tono', 'Semua sama'], jawaban_benar: 'Kakak Tono', level: 2, explanation: '12 adalah bilangan paling besar.' },
    { soal: 'Tanda " > " artinya Lebih Besar. Manakah pernyataan yang benar?', pilihan: ['4 > 7', '6 > 9', '8 > 5', '3 > 3'], jawaban_benar: '8 > 5', level: 2, explanation: 'Delapan lebih besar dari lima adalah benar.' },
    { soal: 'Tanda " < " artinya Lebih Kecil. Manakah pernyataan yang salah?', pilihan: ['2 < 5', '7 < 10', '9 < 6', '4 < 8'], jawaban_benar: '9 < 6', level: 2, explanation: 'Sembilan lebih kecil dari enam adalah salah. Seharusnya 9 > 6.' },
    { soal: 'Ibu membeli apel sejumlah angka sebelum 9. Adik makan 1 apel. Bandingkan sisa apel ibu dengan angka 6.', pilihan: ['Sisa apel ibu lebih kecil dari 6', 'Sisa apel ibu lebih besar dari 6', 'Sisa apel ibu sama dengan 6', 'Tidak bisa dihitung'], jawaban_benar: 'Sisa apel ibu lebih besar dari 6', level: 2, explanation: 'Angka sebelum 9 adalah 8. Adik makan 1 jadi 8 - 1 = 7. 7 lebih besar dari 6.' },
    // 3 Sukar
    { soal: 'Urutkan jumlah kaki hewan berikut dari yang PALING BANYAK: Ayam, Laba-laba, Sapi.', pilihan: ['Ayam, Sapi, Laba-laba', 'Sapi, Ayam, Laba-laba', 'Laba-laba, Sapi, Ayam', 'Laba-laba, Ayam, Sapi'], jawaban_benar: 'Laba-laba, Sapi, Ayam', level: 3, explanation: 'Laba-laba (8), Sapi (4), Ayam (2). Urutan turun: 8, 4, 2.' },
    { soal: 'A adalah bilangan terbesar kurang dari 10. B adalah bilangan terkecil lebih dari 7. Manakah yang benar?', pilihan: ['A lebih kecil dari B', 'A lebih besar dari B', 'A sama dengan B', 'A adalah 10'], jawaban_benar: 'A lebih besar dari B', level: 3, explanation: 'A = 9. B = 8. Jadi 9 lebih besar dari 8.' },
    { soal: 'Wati punya 6 pita. Rani punya 2 pita lebih banyak dari Wati. Nita punya 1 pita lebih sedikit dari Rani. Siapa yang punya pita paling banyak?', pilihan: ['Wati', 'Rani', 'Nita', 'Wati dan Nita'], jawaban_benar: 'Rani', level: 3, explanation: 'Wati 6. Rani 6+2 = 8. Nita 8-1 = 7. Terbanyak adalah Rani (8).' }
  ],
  'k1-mtk-05': [
    // 10 Mudah
    { soal: 'Ibu membeli 2 apel. Ayah memetik 3 apel. Total apel yang ada sekarang adalah...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 1, explanation: '2 + 3 = 5.' },
    { soal: 'Di taman ada 4 kupu-kupu terbang. Lalu datang 1 kupu-kupu lagi. Berapa jumlah kupu-kupu sekarang?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '4 + 1 = 5.' },
    { soal: 'Budi punya 5 kelereng. Ia diberi kakak 2 kelereng. Berapa kelereng Budi sekarang?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 1, explanation: '5 + 2 = 7.' },
    { soal: 'Ada 3 burung di pohon. Datang lagi 3 burung ikut bertengger. Jumlah burung di pohon adalah...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: '3 + 3 = 6.' },
    { soal: 'Siti membawa 4 buku tulis. Lani membawa 4 buku tulis. Jika digabung, jumlah buku mereka adalah...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '8', level: 1, explanation: '4 + 4 = 8.' },
    { soal: 'Kakak menggambar 6 bintang. Adik menggambar 3 bintang. Total bintang yang digambar adalah...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 1, explanation: '6 + 3 = 9.' },
    { soal: 'Di kolam ada 5 ikan merah dan 5 ikan emas. Berapa jumlah seluruh ikan di kolam?', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: '5 + 5 = 10.' },
    { soal: 'Ani melihat 2 mobil merah dan 4 mobil biru. Total mobil yang Ani lihat adalah...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: '2 + 4 = 6.' },
    { soal: 'Ayah membawa 1 kotak kue. Ibu membawa 7 kotak kue. Jumlah kotak kue semuanya adalah...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 1, explanation: '1 + 7 = 8.' },
    { soal: 'Di meja ada 0 donat. Lalu nenek menaruh 4 donat. Berapa donat di meja sekarang?', pilihan: ['0', '3', '4', '5'], jawaban_benar: '4', level: 1, explanation: '0 + 4 = 4. Nol ditambah bilangan berapapun hasilnya bilangan itu sendiri.' },
    // 7 Sedang
    { soal: 'Pak Tani memetik 4 mangga di pagi hari dan beberapa mangga di sore hari. Jika total mangga ada 9, berapa mangga yang dipetik sore hari?', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 2, explanation: '4 + berapa = 9? Jawabannya 5.' },
    { soal: 'Di sebuah kelas ada 5 anak laki-laki dan beberapa anak perempuan. Jumlah seluruh anak adalah 10. Berapakah jumlah anak perempuan?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 2, explanation: '10 dikurangi 5 anak laki-laki sisa 5 anak perempuan.' },
    { soal: 'Anton memiliki 3 balon merah. Dini memiliki 2 balon kuning. Reza memiliki 4 balon hijau. Berapa jumlah semua balon mereka?', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 2, explanation: '3 + 2 + 4 = 9.' },
    { soal: 'Seekor kucing memiliki 4 kaki. Seekor ayam memiliki 2 kaki. Berapa jumlah kaki mereka jika dijumlahkan?', pilihan: ['4', '5', '6', '8'], jawaban_benar: '6', level: 2, explanation: '4 kaki kucing + 2 kaki ayam = 6 kaki.' },
    { soal: 'Pagi ini turun 2 tetes hujan. Siang harinya turun 5 tetes hujan. Malam harinya turun 3 tetes hujan. Total tetes hujan adalah...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 2, explanation: '2 + 5 + 3 = 10.' },
    { soal: 'Ibu memasak 6 donat. Adik makan 0 donat karena sedang kenyang. Lalu ayah membawa pulang 2 donat baru. Berapa donat yang ada sekarang?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 2, explanation: '6 - 0 + 2 = 8.' },
    { soal: 'Lengkapi kalimat matematika dari cerita berikut: "Budi punya 4 pensil, lalu dibelikan ayah 3 pensil lagi."', pilihan: ['4 - 3 = 1', '4 + 3 = 7', '4 + 4 = 8', '3 + 3 = 6'], jawaban_benar: '4 + 3 = 7', level: 2, explanation: 'Dibelikan lagi berarti bertambah. Jadi 4 + 3 = 7.' },
    // 3 Sukar
    { soal: 'Ada 2 ekor sapi, 1 ekor burung, dan 1 ekor laba-laba. Berapa jumlah seluruh kaki mereka?', pilihan: ['10', '14', '16', '18'], jawaban_benar: '18', level: 3, explanation: '2 sapi (8 kaki) + 1 burung (2 kaki) + 1 laba-laba (8 kaki) = 8 + 2 + 8 = 18 kaki.' },
    { soal: 'Udin punya kelereng sejumlah hasil dari 3 ditambah 4. Lani punya kelereng 1 lebih banyak dari Udin. Berapa kelereng Lani?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 3, explanation: 'Udin = 3 + 4 = 7. Lani = 7 + 1 = 8.' },
    { soal: 'Tiga anak sedang bermain. Anak pertama membawa 3 bola. Anak kedua membawa bola 2 lebih banyak dari anak pertama. Anak ketiga membawa 1 bola. Berapa total bola mereka bertiga?', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 3, explanation: 'Anak 1 = 3. Anak 2 = 3+2 = 5. Anak 3 = 1. Total: 3 + 5 + 1 = 9.' }
  ],
  'k1-mtk-06': [
    // 10 Mudah
    { soal: 'Hasil dari 1 + 2 adalah...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Satu ditambah dua sama dengan tiga.' },
    { soal: 'Hasil dari 4 + 1 adalah...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: 'Empat ditambah satu sama dengan lima.' },
    { soal: '3 + 3 = ...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: 'Tiga ditambah tiga adalah enam.' },
    { soal: '5 + 2 = ...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 1, explanation: 'Lima ditambah dua adalah tujuh.' },
    { soal: '2 + 6 = ...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 1, explanation: 'Dua ditambah enam sama dengan delapan.' },
    { soal: '4 + 5 = ...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 1, explanation: 'Empat ditambah lima sama dengan sembilan.' },
    { soal: '5 + 5 = ...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: 'Lima ditambah lima sama dengan sepuluh.' },
    { soal: '0 + 7 = ...', pilihan: ['0', '6', '7', '8'], jawaban_benar: '7', level: 1, explanation: 'Angka berapapun jika ditambah nol hasilnya tetap angka itu sendiri.' },
    { soal: '8 + 1 = ...', pilihan: ['7', '8', '9', '10'], jawaban_benar: '9', level: 1, explanation: 'Delapan ditambah satu sama dengan sembilan.' },
    { soal: '7 + 3 = ...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 1, explanation: 'Tujuh ditambah tiga sama dengan sepuluh.' },
    // 7 Sedang
    { soal: '2 + ... = 6. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 2, explanation: 'Dua ditambah empat sama dengan enam.' },
    { soal: '... + 5 = 8. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 2, explanation: 'Tiga ditambah lima sama dengan delapan.' },
    { soal: 'Manakah penjumlahan yang hasilnya 9?', pilihan: ['4 + 4', '5 + 3', '6 + 3', '7 + 1'], jawaban_benar: '6 + 3', level: 2, explanation: 'Hanya 6 + 3 yang hasilnya 9.' },
    { soal: 'Manakah penjumlahan yang hasilnya BUKAN 10?', pilihan: ['5 + 5', '6 + 4', '7 + 3', '8 + 3'], jawaban_benar: '8 + 3', level: 2, explanation: '8 + 3 = 11, bukan 10.' },
    { soal: '2 + 3 + 1 = ...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '6', level: 2, explanation: 'Tambahkan berurutan: 2+3=5, lalu 5+1=6.' },
    { soal: '4 + 2 + 3 = ...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 2, explanation: '4+2=6, lalu 6+3=9.' },
    { soal: 'Pernyataan yang BENAR adalah...', pilihan: ['3 + 4 = 8', '5 + 2 = 6', '4 + 5 = 9', '6 + 4 = 9'], jawaban_benar: '4 + 5 = 9', level: 2, explanation: 'Hanya 4 + 5 yang dihitung benar yaitu 9.' },
    // 3 Sukar
    { soal: 'Hitunglah: 1 + 2 + 3 + 4 = ...', pilihan: ['8', '9', '10', '11'], jawaban_benar: '10', level: 3, explanation: '1+2=3. 3+3=6. 6+4=10.' },
    { soal: 'Aku bilangan hasil dari (3 + 3) ditambah (2 + 1). Berapakah aku?', pilihan: ['8', '9', '10', '11'], jawaban_benar: '9', level: 3, explanation: '3+3=6. 2+1=3. Lalu 6+3=9.' },
    { soal: 'Manakah dua penjumlahan yang memiliki hasil SAMA?', pilihan: ['(2+5) dan (4+3)', '(5+4) dan (6+2)', '(3+3) dan (4+1)', '(7+3) dan (6+3)'], jawaban_benar: '(2+5) dan (4+3)', level: 3, explanation: '2+5=7 dan 4+3=7. Hasilnya sama.' }
  ],
  'k1-mtk-07': [
    // 10 Mudah
    { soal: 'Di atas meja ada 3 donat. Dimakan 1 donat. Sisa donat adalah...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: '3 dikurangi 1 sama dengan 2.' },
    { soal: 'Ada 5 burung di dahan. 2 burung terbang. Berapa burung yang masih di dahan?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: '5 dikurangi 2 terbang, sisa 3 burung.' },
    { soal: 'Ibu membeli 4 telur. Di jalan pecah 1. Sisa telur ibu yang masih utuh adalah...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 1, explanation: '4 - 1 = 3.' },
    { soal: 'Doni punya 6 kelereng. Hilang 3 kelereng. Sisa kelereng Doni...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: '6 - 3 = 3.' },
    { soal: 'Kakak punya 8 permen. Diberikan kepada adik 2 permen. Sisa permen kakak...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: '8 - 2 = 6.' },
    { soal: 'Siti membeli 5 balon. Meletus 4 balon. Sisa balon Siti yang masih bagus...', pilihan: ['0', '1', '2', '3'], jawaban_benar: '1', level: 1, explanation: '5 - 4 = 1.' },
    { soal: 'Di taman ada 7 kupu-kupu. 1 kupu-kupu terbang menjauh. Kupu-kupu yang tertinggal...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 1, explanation: '7 - 1 = 6.' },
    { soal: 'Ada 9 apel di piring. Ayah memakan 4 apel. Sisa apel di piring...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '9 - 4 = 5.' },
    { soal: 'Udin punya 10 buku. Ia menyumbangkan 5 buku ke perpustakaan. Sisa buku Udin...', pilihan: ['3', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: '10 - 5 = 5.' },
    { soal: 'Lani punya 3 pensil. Ia tidak pernah menghilangkan pensilnya (hilang 0). Pensil Lani sekarang...', pilihan: ['0', '1', '2', '3'], jawaban_benar: '3', level: 1, explanation: '3 - 0 = 3. Nol tidak mengubah jumlah asal.' },
    // 7 Sedang
    { soal: 'Awalnya ada 8 lilin menyala. Beberapa tiupan angin mematikan sebagian lilin. Sekarang sisa 5 lilin menyala. Berapa lilin yang tertiup mati?', pilihan: ['1', '2', '3', '4'], jawaban_benar: '3', level: 2, explanation: '8 dikurangi berapa sisa 5? Jawabannya 3.' },
    { soal: 'Di sebuah pohon ada 10 mangga matang. Angin bertiup kencang membuat beberapa mangga jatuh. Jika mangga di pohon sisa 6, berapa mangga yang jatuh?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 2, explanation: '10 - 6 = 4 mangga yang jatuh.' },
    { soal: 'Pilih kalimat matematika dari cerita: "Ada 7 ikan di kolam, lalu ditangkap 2 ekor ikan."', pilihan: ['7 + 2 = 9', '7 - 2 = 5', '2 - 7 = 5', '7 + 5 = 12'], jawaban_benar: '7 - 2 = 5', level: 2, explanation: 'Ditangkap berarti berkurang (dikurang). Jadi 7 - 2 = 5.' },
    { soal: 'Rina punya 9 pita rambut. Diberikan kepada adiknya 3 pita. Lalu hilang 1 pita. Sisa pita Rina adalah...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 2, explanation: '9 - 3 = 6. Lalu 6 - 1 = 5.' },
    { soal: 'Pak Budi memelihara 10 ekor ayam. Hari ini 2 ekor ayam sakit dan 1 ekor ayam hilang. Berapa ekor ayam yang masih sehat dan ada di kandang?', pilihan: ['6', '7', '8', '9'], jawaban_benar: '7', level: 2, explanation: '10 dikurangi 2 sakit dikurangi 1 hilang = 10 - 2 - 1 = 7.' },
    { soal: 'Andi membawa 8 buah stroberi. Ia memakan 2 di jalan dan memberikan sisanya yang setengah kepada Dini. (soal ini agak rumit untuk K1, disederhanakan). Andi membawa 8 stroberi. Makan 2 stroberi. Sisa stroberi Andi adalah...', pilihan: ['4', '5', '6', '7'], jawaban_benar: '6', level: 2, explanation: '8 - 2 = 6.' },
    { soal: 'Ada 5 anak bermain petak umpet. 1 anak bertugas mencari, sisanya bersembunyi. Berapa anak yang bersembunyi?', pilihan: ['3', '4', '5', '6'], jawaban_benar: '4', level: 2, explanation: 'Total 5 anak. 1 mencari. Bersembunyi = 5 - 1 = 4.' },
    // 3 Sukar
    { soal: 'Satu keranjang berisi 10 jeruk. Keranjang itu berlubang sehingga 3 jeruk jatuh. Lalu Budi memakan 2 jeruk. Berapa sisa jeruk di keranjang sekarang?', pilihan: ['4', '5', '6', '7'], jawaban_benar: '5', level: 3, explanation: '10 - 3 (jatuh) = 7. Lalu 7 - 2 (dimakan) = 5.' },
    { soal: 'Aku adalah sisa kelereng dari 9 kelereng yang dikurangi 4 kelereng, kemudian ditambah lagi 2 kelereng. Berapakah aku?', pilihan: ['5', '6', '7', '8'], jawaban_benar: '7', level: 3, explanation: '9 - 4 = 5. Lalu 5 + 2 = 7.' },
    { soal: 'Di stasiun ada 8 kereta. Berangkat 3 kereta ke timur dan berangkat 4 kereta ke barat. Berapa sisa kereta di stasiun?', pilihan: ['0', '1', '2', '3'], jawaban_benar: '1', level: 3, explanation: '8 - 3 - 4 = 1 kereta sisa.' }
  ],
  'k1-mtk-08': [
    // 10 Mudah
    { soal: 'Hasil dari 3 - 1 adalah...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Tiga dikurangi satu sama dengan dua.' },
    { soal: 'Hasil dari 5 - 2 adalah...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Lima dikurangi dua sama dengan tiga.' },
    { soal: '4 - 2 = ...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 1, explanation: 'Empat dikurangi dua sama dengan dua.' },
    { soal: '6 - 3 = ...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Enam dikurangi tiga sama dengan tiga.' },
    { soal: '8 - 1 = ...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '7', level: 1, explanation: 'Satu langkah mundur dari delapan adalah tujuh.' },
    { soal: '7 - 4 = ...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 1, explanation: 'Tujuh dikurangi empat sama dengan tiga.' },
    { soal: '9 - 5 = ...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 1, explanation: 'Sembilan dikurangi lima sama dengan empat.' },
    { soal: '10 - 2 = ...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 1, explanation: 'Sepuluh dikurangi dua sama dengan delapan.' },
    { soal: '4 - 4 = ...', pilihan: ['0', '1', '2', '4'], jawaban_benar: '0', level: 1, explanation: 'Angka jika dikurangi dengan angka yang sama hasilnya nol (habis).' },
    { soal: '5 - 0 = ...', pilihan: ['0', '4', '5', '6'], jawaban_benar: '5', level: 1, explanation: 'Angka jika dikurangi nol (tidak dikurangi apa-apa) hasilnya tetap.' },
    // 7 Sedang
    { soal: '10 - ... = 6. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 2, explanation: 'Sepuluh dikurangi empat sama dengan enam.' },
    { soal: '... - 3 = 5. Angka yang tepat untuk mengisi titik-titik adalah...', pilihan: ['6', '7', '8', '9'], jawaban_benar: '8', level: 2, explanation: 'Delapan dikurangi tiga sama dengan lima (atau 5+3=8).' },
    { soal: 'Manakah pengurangan yang hasilnya 4?', pilihan: ['7 - 2', '8 - 4', '9 - 6', '6 - 3'], jawaban_benar: '8 - 4', level: 2, explanation: '8 - 4 = 4. Yang lain hasilnya 5, 3, 3.' },
    { soal: 'Manakah pengurangan yang hasilnya BUKAN 2?', pilihan: ['5 - 3', '6 - 4', '7 - 5', '8 - 5'], jawaban_benar: '8 - 5', level: 2, explanation: '8 - 5 = 3, bukan 2.' },
    { soal: '9 - 2 - 1 = ...', pilihan: ['5', '6', '7', '8'], jawaban_benar: '6', level: 2, explanation: 'Kurangi berurutan: 9 - 2 = 7, lalu 7 - 1 = 6.' },
    { soal: '10 - 5 - 3 = ...', pilihan: ['1', '2', '3', '4'], jawaban_benar: '2', level: 2, explanation: '10 - 5 = 5. Lalu 5 - 3 = 2.' },
    { soal: 'Pernyataan yang BENAR adalah...', pilihan: ['7 - 3 = 5', '8 - 2 = 5', '9 - 4 = 5', '10 - 6 = 5'], jawaban_benar: '9 - 4 = 5', level: 2, explanation: '9 - 4 hasilnya benar 5.' },
    // 3 Sukar
    { soal: 'Hitunglah: 10 - 2 - 2 - 2 = ...', pilihan: ['2', '4', '6', '8'], jawaban_benar: '4', level: 3, explanation: '10-2=8. 8-2=6. 6-2=4.' },
    { soal: 'Aku bilangan hasil dari (8 - 3) dikurangi (4 - 2). Berapakah aku?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '3', level: 3, explanation: '8-3=5. 4-2=2. Lalu 5 - 2 = 3.' },
    { soal: 'Manakah dua pengurangan yang memiliki hasil SAMA?', pilihan: ['(9-4) dan (7-3)', '(10-5) dan (8-3)', '(8-2) dan (9-4)', '(6-1) dan (10-4)'], jawaban_benar: '(10-5) dan (8-3)', level: 3, explanation: '10-5=5 dan 8-3=5. Keduanya hasilnya sama.' }
  ],
  'k1-mtk-09': [
    // 10 Mudah
    { soal: 'Bangun datar yang memiliki 3 sisi dan 3 sudut tajam disebut...', pilihan: ['Lingkaran', 'Persegi', 'Segitiga', 'Bintang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Segi-tiga memiliki 3 sisi dan 3 sudut.' },
    { soal: 'Bangun datar yang berbentuk bulat penuh seperti roda sepeda adalah...', pilihan: ['Persegi', 'Lingkaran', 'Segitiga', 'Persegi Panjang'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Lingkaran berbentuk bulat penuh tanpa sudut.' },
    { soal: 'Bangun datar yang memiliki 4 sisi sama panjang seperti papan catur adalah...', pilihan: ['Persegi', 'Persegi Panjang', 'Lingkaran', 'Segitiga'], jawaban_benar: 'Persegi', level: 1, explanation: 'Persegi (segi empat) memiliki 4 sisi yang ukurannya sama panjang.' },
    { soal: 'Pintu rumah dan buku tulis umumnya berbentuk...', pilihan: ['Lingkaran', 'Segitiga', 'Persegi', 'Persegi Panjang'], jawaban_benar: 'Persegi Panjang', level: 1, explanation: 'Persegi panjang memiliki 4 sisi, namun ada sepasang sisi yang lebih panjang (panjang dan lebar berbeda).' },
    { soal: 'Uang logam atau uang koin berbentuk...', pilihan: ['Segitiga', 'Persegi', 'Lingkaran', 'Bintang'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Uang logam berbentuk bulat (lingkaran).' },
    { soal: 'Roda mobil berbentuk...', pilihan: ['Lingkaran', 'Persegi', 'Persegi Panjang', 'Segitiga'], jawaban_benar: 'Lingkaran', level: 1, explanation: 'Agar bisa menggelinding, roda harus berbentuk lingkaran.' },
    { soal: 'Berapa jumlah sudut pada bangun Persegi?', pilihan: ['0', '3', '4', '5'], jawaban_benar: '4', level: 1, explanation: 'Persegi memiliki 4 sudut siku-siku.' },
    { soal: 'Berapa jumlah sudut pada Lingkaran?', pilihan: ['0', '1', '2', '4'], jawaban_benar: '0', level: 1, explanation: 'Lingkaran terdiri dari garis lengkung dan tidak memiliki sudut.' },
    { soal: 'Potongan pizza (seiris) biasanya berbentuk menyerupai...', pilihan: ['Lingkaran', 'Segitiga', 'Persegi', 'Persegi Panjang'], jawaban_benar: 'Segitiga', level: 1, explanation: 'Potongan pizza memusat ke ujung, membentuk sudut tajam mirip segitiga.' },
    { soal: 'Benda di sekitarmu yang berbentuk persegi panjang adalah...', pilihan: ['Bola basket', 'Papan tulis', 'Koin seribu rupiah', 'Jam dinding bulat'], jawaban_benar: 'Papan tulis', level: 1, explanation: 'Papan tulis memanjang ke samping, berbentuk persegi panjang.' },
    // 7 Sedang
    { soal: 'Sebuah bangun memiliki 4 sisi. Dua sisi saling berhadapan ukurannya lebih panjang daripada dua sisi lainnya. Bangun apakah itu?', pilihan: ['Persegi', 'Persegi Panjang', 'Lingkaran', 'Segitiga'], jawaban_benar: 'Persegi Panjang', level: 2, explanation: 'Ciri utama persegi panjang adalah sisi yang berhadapan sama panjang, tapi panjang tidak sama dengan lebar.' },
    { soal: 'Jika kamu memotong kertas berbentuk persegi dari sudut ke sudut yang berseberangan secara menyilang, kamu akan mendapatkan dua buah...', pilihan: ['Lingkaran', 'Persegi', 'Segitiga', 'Bintang'], jawaban_benar: 'Segitiga', level: 2, explanation: 'Persegi yang dipotong diagonalnya membelah dua akan menjadi 2 segitiga.' },
    { soal: 'Rambu lalu lintas "Hati-hati (Warning)" berwarna kuning yang sering ada di pinggir jalan biasanya berbentuk...', pilihan: ['Lingkaran', 'Segitiga atau Belah Ketupat', 'Bintang', 'Segi lima'], jawaban_benar: 'Segitiga atau Belah Ketupat', level: 2, explanation: 'Rambu peringatan banyak yang berbentuk segitiga tegak atau belah ketupat.' },
    { soal: 'Manakah kelompok benda yang SEMUANYA berbentuk lingkaran?', pilihan: ['Bola, Papan tulis, Koin', 'Koin, Jam dinding bulat, Roda', 'Buku, Meja, Pintu', 'Penggaris segitiga, Atap rumah, Pizza'], jawaban_benar: 'Koin, Jam dinding bulat, Roda', level: 2, explanation: 'Ketiga benda tersebut bentuk dasarnya bulat/lingkaran.' },
    { soal: 'Kertas origami (kertas lipat) biasanya dijual dengan bentuk dasar...', pilihan: ['Persegi', 'Segitiga', 'Lingkaran', 'Persegi Panjang'], jawaban_benar: 'Persegi', level: 2, explanation: 'Kertas lipat standar berbentuk bujur sangkar / persegi (keempat sisi sama).' },
    { soal: 'Layang-layang yang sering kamu mainkan bentuk dasarnya adalah gabungan dari...', pilihan: ['Dua lingkaran', 'Dua persegi', 'Dua segitiga', 'Dua bintang'], jawaban_benar: 'Dua segitiga', level: 2, explanation: 'Bentuk layang-layang terbangun dari dua segitiga (atas dan bawah) yang disatukan alasnya.' },
    { soal: 'Matahari saat kita gambar di atas kertas dengan krayon akan mengambil bentuk dasar...', pilihan: ['Segitiga', 'Lingkaran', 'Persegi', 'Persegi Panjang'], jawaban_benar: 'Lingkaran', level: 2, explanation: 'Matahari berbentuk bulat, jadi digambar sebagai lingkaran.' },
    // 3 Sukar
    { soal: 'Aku tidak memiliki sudut (pojokan). Jika kamu meletakkanku di lantai yang miring, aku akan menggelinding dengan mudah. Aku adalah...', pilihan: ['Persegi', 'Persegi Panjang', 'Segitiga', 'Lingkaran'], jawaban_benar: 'Lingkaran', level: 3, explanation: 'Tanpa sudut dan bisa menggelinding adalah sifat dari bangun lingkaran/bulat.' },
    { soal: 'Berapa banyak potongan segitiga yang dibutuhkan untuk menyusun sebuah bangun berbentuk persegi (membelah dari ujung ke ujung bersilangan)?', pilihan: ['2', '3', '4', '5'], jawaban_benar: '4', level: 3, explanation: 'Jika ditarik dua garis diagonal (silang X) pada persegi, akan terbentuk 4 segitiga.' },
    { soal: 'Dinding kamarmu dilapisi ubin keramik yang kotak-kotak berukuran sama. Bentuk satu ubin keramik itu adalah...', pilihan: ['Lingkaran', 'Persegi', 'Segitiga', 'Persegi Panjang'], jawaban_benar: 'Persegi', level: 3, explanation: 'Ubin keramik lantai/dinding standar berbentuk kotak dengan sisi sama panjang (persegi).' }
  ]
};

let sql = `
-- Migration: 052_seed_k1_mtk_all.sql
-- Description: Seed 20 soal REAL per materi untuk k1-mtk-01 sampai 09 (Total 180 soal)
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

fs.writeFileSync('supabase/migrations/052_seed_k1_mtk_all.sql', sql);
console.log('Seed file generated: supabase/migrations/052_seed_k1_mtk_all.sql (180 soal real k1-mtk)');
