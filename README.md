# Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat

Web analisis EEG yang berjalan sepenuhnya di browser: unggah rekaman EEG (EDF/BDF/CSV), lalu web menghitung spektrum daya,
mengekstrak daya theta (4–8 Hz) dan alpha (8–13 Hz), menguji perbedaan kelompok secara statistik, dan mengevaluasi model
deteksi sehat/depresi. Tidak ada data yang dikirim ke server.

**Coba langsung:** https://azzazinfaruq.github.io/eeg-alpha-theta-depresi/

## Isi repositori

| File | Keterangan |
|---|---|
| `index.html` | Web analisis (versi 7, tampilan *pipeline* 7 langkah), satu file, tanpa pustaka eksternal |
| `EEG_Alpha_Theta_v6.bat` | Versi Windows: klik dua kali → halaman dipasang di `%LOCALAPPDATA%` dan dibuka di browser |
| `Panduan_Belajar_EEG_Alpha_Theta.pdf` | Panduan ringkas 7 halaman: rumus, cara model belajar, cara membaca tiap langkah, tabel skenario parameter, tanya-jawab |
| `panduan/` | Sumber PDF (`panduan.html` + gambar), dicetak dengan WeasyPrint |

## Tampilan

Web disusun sebagai *pipeline* bertahap: **0 Mulai → 1 Muat data → 2 Bersihkan sinyal → 3 Spektrum → 4 Fitur →
5 Bandingkan kelompok → 6 Uji model → 7 Kesimpulan**. Setiap langkah punya kotak pengibaratan untuk orang awam dan tombol
*Cara kerja · Rumus · Cara membaca · Kesimpulan*. Rumus dan kesimpulan dihitung dari data yang sedang dimuat, misalnya uji-t
langkah demi langkah per fitur (SE, t, df, p, FDR, d, CI, Mann–Whitney) dan cara model belajar (standardisasi, sigmoid,
log-loss, putaran Newton–Raphson, tabel pemilihan λ, akurasi data latih vs leave-one-out).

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
