# Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat

Web analisis EEG yang berjalan sepenuhnya di browser: unggah rekaman EEG (EDF/BDF/CSV), lalu web menghitung spektrum daya,
mengekstrak daya theta (4–8 Hz) dan alpha (8–13 Hz), menguji perbedaan kelompok secara statistik, dan mengevaluasi model
deteksi sehat/depresi. Tidak ada data yang dikirim ke server.

**Coba langsung:** https://azzazinfaruq.github.io/eeg-alpha-theta-depresi/

## Isi repositori

| File | Keterangan |
|---|---|
| `index.html` | Web analisis versi 9 (satu file, tanpa pustaka eksternal): ringkasan penelitian + 7 poin |
| `EEG_Alpha_Theta_v6.bat` | Versi Windows: klik dua kali → halaman dipasang di `%LOCALAPPDATA%` dan dibuka di browser (isi = `index.html`) |
| `panduan/pdf_per_poin/` | PDF per poin (Ringkasan, 1 Dataset … 7 Kesimpulan), dicetak dari web dengan 27 + 29 rekaman termuat |
| `panduan/sumber_v9/` | Sumber versi 9 (bagian HTML, CSS, JS tampilan, `build.py`) dan hasil analisis sensitivitas. Merakit ulang: `git show f8ebabd:index.html > panduan/sumber_v9/v7.html` (mesin hitung), lalu `python3 panduan/sumber_v9/build.py` |
| `Panduan_Belajar_EEG_Alpha_Theta.pdf`, `panduan/panduan.html` | Panduan lama versi 7 (tidak diperbarui) |

## Tampilan (versi 9)

Ringkasan penelitian (latar belakang, pertanyaan & hipotesis, desain, data, alur kerja penelitian: tahap 0 perencanaan, tahap 1–7 sama dengan Poin 1–7, masing-masing dengan kegiatan penelitian dan bagian aplikasi yang memperagakannya,
hasil utama, pembagian tugas) lalu tujuh poin. Poin 1–6 dibagi ke enam anggota (nama diketik di Ringkasan R.7), Poin 7 dikerjakan bersama:
**1 Dataset → 2 Pembersihan sinyal → 3 Spektrum → 4 Fitur → 5 Perbandingan → 6 Uji model → 7 Kesimpulan**.
Setiap poin berisi spesifikasi (tujuan, masukan, proses, keluaran, parameter), teori dengan 53 rumus bernomor beserta arti
setiap lambang, blok **Hasil pada data** yang menghitung rumus dengan rekaman yang dimuat, pertanyaan penguji, dan butir kunci.
Untuk pemula, setiap poin dibuka dengan kotak *Mulai dari sini* (pengibaratan, langkah dalam bahasa sehari-hari, istilah penting) dan setiap subjudul punya baris *Singkatnya*. Rumus diberi tanda *inti* (22 rumus, masing-masing dengan contoh hitung mini berangka kecil) atau *lanjutan* (cukup tahu gunanya); tombol *Bantuan pemula* di menu menampilkan atau menyembunyikannya. Tombol *Cetak / simpan PDF* pada setiap poin mencetak poin itu saja.

## Alur kerja

1. **Baca** EDF/BDF/CSV → µV; deteksi file duplikat dari isi sinyal.
2. **Pra-proses**: referensi asli atau rata-rata kanal (CAR); segmen 2 detik (tumpang-tindih 50%) ditolak bila |amplitudo| > 100 µV;
   derau pita sempit non-fisiologis dideteksi dan dihapus dengan interpolasi spektrum (Leske & Dalal, 2019).
3. **Spektrum Welch**: jendela Hann periodik 2 detik, resolusi 0,5 Hz.
4. **Fitur**: daya absolut & relatif theta/alpha (tanpa Fp1/Fp2), rasio θ/α, asimetri alpha frontal (FAA),
   frekuensi puncak (PAF, interpolasi parabola) dan pusat alpha (CoG), per area otak.
5. **Statistik**: Welch t-test (skala ln untuk daya absolut & rasio) dengan 95% CI, Mann–Whitney, Cohen's d, koreksi FDR Benjamini–Hochberg.
6. **Model**: regresi logistik L2 (IRLS), λ dipilih dengan validasi silang 5-lipat, evaluasi leave-one-out **bersarang**,
   akurasi/sensitivitas/spesifisitas/AUC dengan CI, kurva ROC, uji permutasi.

Perhitungan sudah divalidasi: Welch identik dengan `scipy.signal.welch` (selisih < 1e-14); t-test, CI, Mann–Whitney, dan FDR
identik dengan SciPy; regresi logistik identik dengan scikit-learn.

## Data

Dataset yang dipakai: **Mumtaz (2016), "MDD Patients and Healthy Controls EEG Data (New)"**, figshare,
[doi:10.6084/m9.figshare.4244171.v2](https://doi.org/10.6084/m9.figshare.4244171.v2), lisensi CC BY 4.0.
Data tidak disertakan di repo ini; unduh file berakhiran `EC.edf` (mata tertutup) dari figshare lalu seret ke web.

Catatan kualitas data (diperiksa Desember 2026):

- 6 dari 64 file EC tidak tersedia di figshare (H S12, H S18, MDD S4, S8, S12, S16).
- H S27 = H S30 dan MDD S33 = MDD S34 identik byte-per-byte → dianalisis **27 sehat + 29 MDD**.
- 10 rekaman sehat (dan 1 MDD) berisi derau pita sempit 4,4–5,6 Hz beserta harmoniknya.
- Bentuk spektrum < 3 Hz berbeda sistematis antarkelompok (kemungkinan pengaturan filter alat berbeda).

## Hasil utama

Setelah pra-proses lengkap, theta dan alpha (absolut, relatif, per area), FAA, PAF, dan CoG **tidak berbeda bermakna**
antara kelompok (semua q ≥ 0,26). Model berbasis fitur ini tidak lebih baik dari kebetulan (akurasi LOO bersarang 46%,
AUC 0,47, uji permutasi p = 0,41). Tanpa menghapus derau pita sempit, muncul perbedaan theta palsu (q = 0,002).
Hasil ini sejalan dengan meta-analisis van der Vinne dkk. (2017) dan tinjauan Newson & Thiagarajan (2019).
Rincian dan analisis sensitivitas ada di PDF panduan.

## Penafian

Alat penelitian dan pembelajaran, **bukan alat diagnosis klinis**.
