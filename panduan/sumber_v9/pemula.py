# Lapisan ramah pemula: kotak "Mulai dari sini" per poin + baris "Singkatnya" di bawah tiap subjudul.
# Dijalankan sekali terhadap s0..s7.html (idempoten: blok lama dihapus dulu).
import re, sys

INTRO = {
'p0': dict(
 cerita='Otak menghasilkan listrik yang sangat kecil dan bisa direkam dari kulit kepala; rekamannya disebut <b>EEG</b>. Listrik itu bergelombang. Gelombang yang naik-turun 4–8 kali per detik disebut <b>theta</b>, yang 8–13 kali per detik disebut <b>alpha</b>. Sejumlah penelitian menduga pola alpha dan theta pasien depresi berbeda dari orang sehat. Kita menguji dugaan itu pada 56 rekaman terbuka dengan dua pertanyaan: (1) apakah rata-rata kedua kelompok berbeda, dan (2) apakah komputer bisa menebak seseorang sehat atau depresi dari satu rekaman. Jawaban singkatnya: tidak ada perbedaan yang meyakinkan, dan tebakan komputer setara menebak acak.',
 analogi='Bayangkan menganalisis rekaman suara dua kelompok orkestra. (1) Kumpulkan rekamannya. (2) Buang bagian yang rusak: batuk, ketukan mikrofon, dengung listrik. (3) Pisahkan suara menurut nada. (4) Ukur seberapa keras nada-nada tertentu. (5) Bandingkan kedua kelompok. (6) Latih komputer menebak sebuah rekaman berasal dari kelompok mana. (7) Simpulkan. Tujuh poin di halaman ini mengikuti urutan yang sama.',
 langkah=None,
 istilah=[('EEG','electroencephalography: rekaman tegangan listrik otak dari elektroda di kulit kepala'),
  ('Kanal / elektroda','satu titik rekam di kepala; dataset ini punya 19 kanal'),
  ('Hz (hertz)','jumlah getaran per detik; 10 Hz = 10 kali naik-turun per detik'),
  ('µV (mikrovolt)','sepersejuta volt; amplitudo EEG sekitar 10–100 µV'),
  ('Spektrum / daya','grafik seberapa kuat setiap frekuensi di dalam sinyal'),
  ('Pita','rentang frekuensi bernama, misal theta 4–8 Hz, alpha 8–13 Hz'),
  ('Fitur','satu angka ringkasan dari rekaman, misal “persentase daya alpha”'),
  ('MDD','<i>major depressive disorder</i>, gangguan depresi mayor'),
  ('p dan q','ukuran seberapa mungkin perbedaan muncul karena kebetulan; q adalah p yang sudah dikoreksi karena banyak uji. Bermakna bila &lt; 0,05'),
  ('d (Cohen)','besar perbedaan dalam satuan simpangan baku: 0,2 kecil, 0,5 sedang, 0,8 besar'),
  ('Akurasi, AUC','seberapa sering tebakan model benar; AUC 0,5 = setara lempar koin, 1 = sempurna')],
 rumus=True),
'p1': dict(
 analogi='Seperti menyiapkan bahan sebelum memasak: memastikan bahannya benar, labelnya benar, dan tidak ada yang terhitung dua kali.',
 langkah=['Ambil 58 file rekaman mata tertutup dari figshare.',
  'Baca bagian “kepala” setiap file (jumlah kanal, jumlah sampel per detik, skala), lalu ubah angka mentah menjadi mikrovolt.',
  'Ambil 19 kanal EEG dan abaikan kanal lain.',
  'Beri label dari nama file: <code>H</code> = sehat, <code>MDD</code> = depresi.',
  'Cari file yang isinya kembar persis, lalu sisakan satu. Hasilnya 27 sehat + 29 depresi.'],
 istilah=[('EDF','format file standar untuk rekaman medis: kepala berisi keterangan, badan berisi angka sinyal'),
  ('Sampling 256 Hz','tegangan dicatat 256 kali per detik di setiap kanal'),
  ('Referensi','titik acuan pengukuran tegangan; di sini kedua telinga'),
  ('Mata tertutup (EC)','kondisi istirahat dengan mata terpejam; alpha paling jelas pada kondisi ini'),
  ('Duplikat','dua file berbeda nama tetapi isinya identik; harus disisihkan agar satu orang tidak terhitung dua kali')]),
'p2': dict(
 analogi='Seperti membersihkan rekaman suara dari batuk, ketukan mikrofon, dan dengung listrik sebelum didengarkan. Bagian yang rusak dibuang dan dengungnya ditambal.',
 langkah=['Potong rekaman 5 menit menjadi potongan 2 detik yang saling tumpang separuh.',
  'Luruskan setiap potongan dengan mengurangi garis kemiringannya.',
  'Buang potongan yang memuat lonjakan besar (kedipan, gerakan) di atas 100 µV.',
  'Cari dengung alat, yaitu jarum sangat tajam di satu frekuensi, lalu tambal di spektrum.',
  'Bandingkan banyaknya potongan yang dibuang di kedua kelompok.'],
 istilah=[('Artefak','sinyal yang bukan berasal dari otak: kedipan, otot, gerak kabel, listrik PLN'),
  ('Potongan (segmen)','sepenggal rekaman 2 detik = 512 sampel'),
  ('Ambang θ','batas amplitudo; potongan yang melampauinya dibuang'),
  ('Derau pita sempit','dengung alat pada satu frekuensi yang sangat stabil'),
  ('Interpolasi','menambal celah dengan garis yang menghubungkan kedua sisinya'),
  ('CAR','referensi rata-rata: titik acuan diganti rata-rata semua elektroda')]),
'p3': dict(
 analogi='Prisma memecah cahaya putih menjadi warna-warna. Transformasi Fourier memecah sinyal EEG menjadi “nada-nada” penyusunnya. Grafik hasilnya, yaitu spektrum, menunjukkan seberapa kuat setiap nada.',
 langkah=['Lunakkan kedua ujung setiap potongan 2 detik dengan jendela Hann.',
  'Ubah setiap potongan menjadi spektrum dengan FFT.',
  'Rata-ratakan ratusan spektrum potongan menjadi satu spektrum per kanal (metode Welch).',
  'Periksa kebenaran hitungan: total daya spektrum harus sama dengan varians sinyal (Parseval).',
  'Bandingkan bentuk spektrum rata-rata kedua kelompok.'],
 istilah=[('Domain frekuensi','cara memandang sinyal sebagai campuran gelombang, bukan naik-turun menurut waktu'),
  ('FFT','algoritma cepat untuk transformasi Fourier'),
  ('Resolusi 0,5 Hz','jarak antartitik pada sumbu frekuensi spektrum'),
  ('Jendela Hann','kurva lonceng pengali yang melunakkan ujung potongan agar tidak ada “bocoran”'),
  ('PSD (µV²/Hz)','<i>power spectral density</i>: daya per lebar 1 Hz'),
  ('Skala log','sumbu yang setiap garisnya naik 10 kali lipat; memudahkan melihat nilai kecil dan besar sekaligus')]),
'p4': dict(
 analogi='Dari rapor lengkap, kita hanya mencatat beberapa angka ringkas: rata-rata, nilai tertinggi, selisih dua mata pelajaran. Dari spektrum lengkap pun kita hanya mencatat beberapa angka ringkas yang disebut fitur.',
 langkah=['Jumlahkan daya di pita theta (4–8 Hz) dan alpha (8–13 Hz): daya absolut.',
  'Bagi dengan daya total 1–40 Hz: daya relatif (persen).',
  'Rata-ratakan kanal per area kepala: frontal, sentral, parietal, oksipital.',
  'Hitung rasio theta/alpha dan beda alpha kanan–kiri dahi (FAA).',
  'Cari letak puncak alpha (PAF) dan titik beratnya (CoG).'],
 istilah=[('Daya absolut','luas di bawah kurva spektrum pada satu pita (µV²)'),
  ('Daya relatif','daya pita sebagai persen dari daya total'),
  ('FAA','<i>frontal alpha asymmetry</i>: ln alpha F4 − ln alpha F3'),
  ('PAF','<i>peak alpha frequency</i>: frekuensi tempat alpha paling kuat (sekitar 10 Hz)'),
  ('CoG','<i>center of gravity</i>: frekuensi rata-rata berbobot di pita alpha'),
  ('ln / log','logaritma; mengubah perkalian menjadi penjumlahan dan meratakan data yang sangat miring')]),
'p5': dict(
 analogi='Dua kelas ujian rata-ratanya 75 dan 78. Apakah kelas kedua memang lebih pintar, atau hanya kebetulan? Statistik menjawabnya dengan menimbang tiga hal: seberapa besar bedanya, seberapa tersebar nilainya, dan berapa banyak siswanya.',
 langkah=['Ringkas setiap fitur per kelompok: rata-rata dan simpangan baku.',
  'Hitung t dan p dengan uji-t Welch.',
  'Hitung besar efek d beserta rentang kepercayaannya.',
  'Periksa ulang dengan Mann–Whitney, uji yang hanya memakai peringkat.',
  'Koreksi karena menguji 8 fitur sekaligus (FDR), sehingga didapat nilai q.'],
 istilah=[('Hipotesis nol (H₀)','anggapan awal “tidak ada beda”'),
  ('p','peluang mendapat beda sebesar ini atau lebih bila H₀ benar'),
  ('q','p yang sudah dikoreksi untuk banyak uji; bermakna bila &lt; 0,05'),
  ('CI 95%','rentang nilai sebenarnya yang masih masuk akal menurut data'),
  ('d','besar beda dalam satuan simpangan baku'),
  ('Bermakna (signifikan)','beda sulit dijelaskan oleh kebetulan; tidak sama dengan “penting” atau “besar”')]),
'p6': dict(
 analogi='Seperti siswa yang belajar dari contoh soal lalu diuji dengan soal yang belum pernah dilihatnya. Kalau diuji dengan soal latihan yang sama, nilainya pasti bagus, tetapi menipu. Seluruh Poin 6 adalah cara menguji model secara jujur.',
 langkah=['Samakan skala ke-16 fitur (z-score).',
  'Regresi logistik menggabungkan fitur menjadi satu peluang “depresi” antara 0 dan 1.',
  'Kekuatan rem λ dipilih dengan validasi silang 5-lipat.',
  'Sisihkan satu orang, latih model dengan 55 orang lainnya, lalu tebak orang yang disisihkan. Ulangi untuk ke-56 orang (LOO).',
  'Bandingkan hasilnya dengan tebakan acak lewat uji permutasi.'],
 istilah=[('Model','rumus yang mengubah fitur menjadi tebakan'),
  ('Latih / uji','data untuk belajar / data untuk menilai; tidak boleh sama'),
  ('Overfitting','model menghafal data latih sehingga gagal pada data baru'),
  ('λ (lambda)','kekuatan rem yang mencegah overfitting'),
  ('Sensitivitas / spesifisitas','pasien yang tertangkap / orang sehat yang dikenali sehat'),
  ('AUC','peluang skor pasien acak lebih tinggi daripada skor orang sehat acak; 0,5 = acak')]),
'p7': dict(
 analogi='Seperti hakim yang menimbang semua bukti dari Poin 1–6, memeriksa apakah bukti itu tetap sama bila cara mengukurnya diubah, dan mencari penjelasan lain sebelum memutuskan.',
 langkah=['Jawab kedua pertanyaan penelitian.',
  'Periksa lima kriteria “ada beda yang berguna”.',
  'Ulangi seluruh analisis dengan 19 pengaturan berbeda.',
  'Cari perancu, yaitu penjelasan lain selain depresi.',
  'Bandingkan dengan literatur, lalu tulis keterbatasan dan rekomendasi.'],
 istilah=[('Analisis sensitivitas','mengulang analisis dengan pilihan teknis lain untuk melihat apakah hasil berubah'),
  ('Perancu','faktor lain yang bisa menimbulkan perbedaan, misal pengaturan alat'),
  ('Eksploratif','temuan dari mencoba-coba setelah melihat data; harus dikonfirmasi pada data baru'),
  ('Keterbatasan','hal yang membatasi seberapa jauh kesimpulan boleh ditarik')]),
}

GIST = {
'p0-1':'Depresi didiagnosis lewat wawancara; para peneliti mencari penanda yang lebih objektif dari EEG, dan alpha serta theta sering disebut sebagai kandidatnya.',
'p0-2':'Dua pertanyaan: apakah rata-rata kedua kelompok berbeda (RQ1), dan apakah kelompok satu orang bisa ditebak dari rekamannya (RQ2).',
'p0-3':'Kita membandingkan dua kelompok yang sudah ada dari satu kali rekaman; tidak ada perlakuan yang diberikan, jadi hasilnya hubungan, bukan sebab-akibat.',
'p0-4':'Data: 56 rekaman EEG mata tertutup sekitar 5 menit dari dataset publik.',
'p0-5':'Tahap 0 adalah perencanaan; tahap 1–7 sama dengan Poin 1–7 di menu. Setiap tahap menjelaskan apa yang dikerjakan dalam penelitian dan di bagian mana aplikasi memperagakannya.',
'p0-6':'Tidak ada perbedaan bermakna antarkelompok, dan model menebak setara acak.',
'p0-7':'Setiap anggota memegang satu poin; Poin 7 dikerjakan bersama.',
'p0-8':'Muat data di Poin 1, jalankan pembersihan di Poin 2; poin-poin lain akan terisi otomatis.',
'p1-1':'Jutaan neuron yang bekerja serempak menghasilkan arus kecil. EEG menangkap “paduan suara” mereka, bukan neuron satu per satu.',
'p1-2':'Elektroda dipasang di posisi standar agar bisa dibandingkan antarorang. Setiap kanal adalah selisih tegangan elektroda itu terhadap telinga.',
'p1-3':'Gelombang EEG dinamai menurut kecepatannya: delta paling lambat, lalu theta, alpha, dan beta. Penelitian ini berfokus pada theta dan alpha.',
'p1-4':'Komputer mengambil 256 “cuplikan” tegangan per detik dan menyimpan masing-masing sebagai bilangan bulat. Rumus 1.4 mengubah bilangan itu kembali ke µV.',
'p1-5':'Data berasal dari penelitian Mumtaz dkk. di Malaysia yang dibagikan terbuka. Kita hanya memakai rekaman mata tertutup.',
'p1-6':'File EDF terdiri atas kepala (keterangan) dan badan (angka sinyal). Membaca kepala dengan benar menjadi syarat semua langkah berikutnya.',
'p1-7':'Label sehat atau depresi diambil dari nama file. Semua rekaman harus dalam kondisi yang sama (mata tertutup) agar perbandingannya adil.',
'p1-8':'Sebelum analisis, data diperiksa: adakah file yang hilang, file kembar, atau durasi yang janggal.',
'p1-9':'Dengan sekitar 28 orang per kelompok, hanya perbedaan yang cukup besar yang bisa terdeteksi. Ini menentukan seberapa yakin kesimpulan kita nanti.',
'p1-10':'Seret file EDF ke kotak di bawah. Halaman akan membaca, memberi label, dan menunjukkan duplikat.',
'p2-1':'Tidak semua yang terekam berasal dari otak. Kedipan, otot rahang, gerak kabel, dan listrik PLN ikut masuk, dan masing-masing punya “sidik jari” sendiri di spektrum.',
'p2-2':'Strateginya sederhana dan transparan: buang yang jelas rusak, tambal dengung alat, lalu periksa apakah hasil berubah bila aturannya diganti.',
'p2-3':'CAR mengganti titik acuan telinga dengan rata-rata semua elektroda. Di sini CAR hanya dipakai untuk memeriksa apakah hasil berubah.',
'p2-4':'Rekaman dipotong menjadi potongan 2 detik yang saling tumpang separuh, sehingga potongan yang rusak bisa dibuang satu per satu.',
'p2-5':'Setiap potongan dikurangi garis lurus yang paling cocok, agar pergeseran lambat (misalnya akibat keringat) tidak dikira lonjakan.',
'p2-6':'Bila satu kanal saja melampaui 100 µV, seluruh potongan itu dibuang dari semua kanal.',
'p2-7':'Dengung alat tampak sebagai jarum yang sangat tajam dan tinggi di spektrum, berbeda dari puncak otak yang lebar. Komputer mencari jarum seperti itu.',
'p2-8':'Jarum dengung dihapus, lalu celahnya ditambal dengan garis yang menghubungkan kedua sisinya, seperti menambal jalan berlubang.',
'p2-9':'Bila satu kelompok jauh lebih “kotor”, perbedaan yang ditemukan nanti bisa akibat kotoran itu, bukan akibat depresi. Karena itu kualitas data ikut dibandingkan.',
'p2-10':'Pilih pengaturan lalu tekan tombol. Tabel menunjukkan berapa potongan yang dibuang dan rekaman mana yang berdengung.',
'p3-1':'Sinyal bisa dilihat sebagai naik-turun tegangan menurut waktu, atau sebagai campuran gelombang berbagai frekuensi. Isinya sama, hanya cara pandangnya berbeda.',
'p3-2':'DFT mengukur seberapa mirip sinyal dengan gelombang sinus di setiap frekuensi. Makin mirip, makin besar nilainya.',
'p3-3':'Potongan 2 detik menghasilkan jarak antartitik 0,5 Hz, sehingga pita theta 4–8 Hz terwakili oleh 8 titik.',
'p3-4':'Memotong sinyal secara tiba-tiba menimbulkan “bocoran” ke frekuensi lain. Jendela Hann melunakkan kedua ujung potongan untuk mengurangi bocoran itu.',
'p3-5':'Periodogram adalah spektrum dari satu potongan. Satuannya dibuat µV²/Hz agar bisa dibandingkan walau panjang potongannya berbeda.',
'p3-6':'Spektrum satu potongan sangat bergerigi. Merata-ratakan ratusan potongan (metode Welch) menghasilkan kurva yang halus dan bisa dipercaya.',
'p3-7':'Pemeriksaan kebenaran: total daya di spektrum harus sama dengan varians sinyal di domain waktu.',
'p3-8':'Spektrum EEG menurun dari frekuensi rendah ke tinggi, dengan “bukit” alpha di sekitar 10 Hz saat mata tertutup.',
'p3-9':'Spektrum dirata-ratakan per kelompok dalam skala log agar orang dengan sinyal sangat besar tidak mendominasi. Indeks LF memeriksa bagian di bawah 3 Hz yang dipengaruhi alat.',
'p3-10':'Garis hijau-biru = sehat, magenta = depresi. Daerah berbayang menunjukkan ketidakpastian rata-ratanya.',
'p4-1':'Daya pita adalah luas di bawah kurva spektrum pada rentang pita itu, misalnya 8–13 Hz untuk alpha.',
'p4-2':'Daya relatif adalah persentase daya pita terhadap daya total 1–40 Hz. Cara ini menghilangkan perbedaan “volume” antarorang, misalnya akibat tebal tengkorak.',
'p4-3':'Kanal yang berdekatan digabung per area agar jumlah angka tidak terlalu banyak. Fp1 dan Fp2 tidak dipakai karena paling terganggu kedipan.',
'p4-4':'Rasio theta/alpha membandingkan gelombang lambat dengan alpha dalam satu angka.',
'p4-5':'FAA adalah beda alpha dahi kanan dan kiri (F4 dan F3) dalam skala log. Hipotesis lama menyebut pasien depresi punya pola asimetri tertentu.',
'p4-6':'PAF adalah frekuensi tempat bukit alpha paling tinggi. Letaknya dihitung lebih halus dari 0,5 Hz dengan mencocokkan sebuah parabola.',
'p4-7':'CoG adalah “titik berat” bukit alpha. Nilainya lebih stabil daripada PAF karena memakai seluruh pita, bukan satu titik puncak.',
'p4-8':'Daya antarorang bisa berbeda puluhan kali lipat. Logaritma membuat sebarannya lebih simetris sehingga cocok untuk uji statistik.',
'p4-9':'Tabel ini merangkum semua fitur dan arah perbedaan yang diduga literatur.',
'p4-10':'Pilih satu rekaman untuk melihat hitungan fiturnya langkah demi langkah. Tabel di bawahnya berisi semua fitur semua subjek dan bisa diunduh sebagai CSV.',
'p5-1':'Kita berangkat dari anggapan “tidak ada beda” (H₀), lalu melihat apakah data cukup janggal di bawah anggapan itu sehingga anggapan itu ditolak.',
'p5-2':'Rata-rata menunjukkan pusat data, simpangan baku menunjukkan sebarannya, dan galat baku menunjukkan seberapa pasti rata-rata itu.',
'p5-3':'t adalah beda rata-rata dibagi ketidakpastiannya. Nilai t yang besar (kira-kira lebih dari 2) berarti beda itu sulit dijelaskan oleh kebetulan.',
'p5-4':'p adalah peluang mendapat beda sebesar ini atau lebih bila sebenarnya tidak ada beda. CI 95% adalah rentang nilai beda yang masih masuk akal.',
'p5-5':'d menyatakan besar beda dalam satuan simpangan baku: 0,2 kecil, 0,5 sedang, 0,8 besar. Berbeda dengan p, nilai d tidak bergantung pada jumlah subjek.',
'p5-6':'Uji cadangan yang hanya memakai urutan (peringkat) data, sehingga tidak terganggu nilai ekstrem atau sebaran yang tidak normal.',
'p5-7':'Menguji 8 fitur sekaligus memperbesar peluang ada yang “bermakna” karena kebetulan. FDR menaikkan standar sehingga temuan palsu tetap terkendali; hasilnya disebut q.',
'p5-8':'Dengan sekitar 28 orang per kelompok, beda sedang (d = 0,5) hanya terdeteksi sekitar 46% kali. Jadi “tidak bermakna” tidak sama dengan “pasti tidak ada beda”.',
'p5-9':'Geser pengaturannya dan lihat sendiri bagaimana p berubah-ubah walaupun beda sebenarnya tetap sama.',
'p5-10':'Lihat kolom q (bermakna bila &lt; 0,05) dan d (besar beda). Setiap titik di gambar adalah satu orang.',
'p6-1':'Beda rata-rata kelompok belum tentu cukup untuk menebak satu orang, karena kedua kelompok bisa sangat tumpang-tindih.',
'p6-2':'Fitur punya satuan berbeda (%, Hz, ln µV²). Semuanya diubah ke skala z (rata-rata 0, sebaran 1) agar sebanding.',
'p6-3':'Model menjumlahkan fitur dengan bobot, lalu fungsi sigmoid mengubah jumlah itu menjadi peluang 0–1. Bila peluangnya di atas 0,5, ditebak depresi.',
'p6-4':'Model belajar dengan memperkecil “hukuman salah tebak” (log-loss) ditambah rem L2 yang mencegah bobot terlalu besar dan menghafal data.',
'p6-5':'Cara cepat mencari bobot terbaik: setiap langkah memperbaiki bobot memakai kemiringan dan kelengkungan kurva kerugian. Biasanya selesai dalam kurang dari 10 langkah.',
'p6-6':'Data latih dibagi menjadi 5 bagian bergiliran, lalu dipilih λ yang paling baik menebak bagian yang disisihkan.',
'p6-7':'Setiap orang bergiliran disisihkan. Model, termasuk pemilihan λ, dilatih ulang tanpa orang itu lalu menebak orang itu, sehingga setiap tebakan adalah tebakan jujur.',
'p6-8':'Akurasi = proporsi tebakan benar; sensitivitas = pasien depresi yang tertangkap; spesifisitas = orang sehat yang dikenali sehat.',
'p6-9':'AUC adalah peluang model memberi skor lebih tinggi kepada pasien acak daripada kepada orang sehat acak: 0,5 = lempar koin, 1 = sempurna.',
'p6-10':'Dengan hanya 56 orang, akurasi masih sangat tidak pasti. Rentang CI menunjukkan seberapa jauh angka itu bisa meleset.',
'p6-11':'Label sehat/depresi diacak 100 kali dan seluruh prosedur diulang. Bila hasil asli tidak lebih baik daripada hasil acak, model tidak mempelajari hal yang nyata.',
'p6-12':'Bandingkan akurasi dengan pembanding kelas mayoritas (51,8%) dan AUC dengan 0,5, lalu lihat p permutasi.',
'p7-1':'Jawaban singkat untuk kedua pertanyaan penelitian, beserta buktinya.',
'p7-2':'Lima pertanyaan sederhana yang harus terjawab “ya” sebelum kita berani menyebut ada perbedaan yang berguna.',
'p7-3':'Seluruh analisis diulang dengan 19 pengaturan. Kesimpulan yang kokoh tidak boleh berubah hanya karena satu pilihan teknis.',
'p7-4':'Perancu adalah penjelasan lain selain depresi. Di sini kedua kelompok tampaknya direkam dengan pengaturan alat berbeda, sehingga “perbedaan” bisa berasal dari alat.',
'p7-5':'Hasil kita dibandingkan dengan penelitian lain, termasuk meta-analisis yang juga tidak menemukan efek yang konsisten.',
'p7-6':'Hal-hal yang membatasi seberapa jauh kesimpulan boleh ditarik.',
'p7-7':'Saran untuk penelitian berikutnya.',
'p7-8':'Rumusan kesimpulan yang siap dipakai di laporan atau presentasi.',
}

RUMUS = ('<p><b>Cara membaca rumus.</b> Rumus tidak perlu dihafal; cukup pahami <i>apa yang dihitung</i>. Di bawah setiap rumus ada daftar arti setiap lambang. '
 'Beberapa tanda yang sering muncul: <b>Σ</b> = jumlahkan semua; <b>x̄</b> (garis di atas) = rata-rata; huruf kecil di bawah seperti x<sub>c</sub> = “untuk kanal c”; '
 '<b>|x|</b> = nilai mutlak (tanpa tanda minus); <b>ln</b> dan <b>log<sub>10</sub></b> = logaritma; <b>[a, b)</b> = dari a sampai sebelum b. '
 'Setiap rumus diberi tanda: <b>inti</b> = perlu dipahami, disertai contoh hitung mini dengan angka kecil yang bisa dihitung pakai kalkulator; <b>lanjutan</b> = cukup tahu gunanya. Dari 53 rumus, 22 tergolong inti. '
 'Setiap blok “Hasil pada data” menunjukkan rumus yang sama diisi dengan angka sungguhan.</p>')

def box(pid, d):
    h = [f'<div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>']
    if d.get('cerita'): h.append(f'<p><b>Ceritanya singkat.</b> {d["cerita"]}</p>')
    h.append(f'<p><b>Pengibaratan.</b> {d["analogi"]}</p>')
    if d.get('langkah'):
        h.append('<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol>' + ''.join(f'<li>{x}</li>' for x in d['langkah']) + '</ol>')
    h.append('<p><b>Istilah penting</b></p><dl class="gl">' + ''.join(f'<dt>{a}</dt><dd>{b}</dd>' for a, b in d['istilah']) + '</dl>')
    if d.get('rumus'): h.append(RUMUS)
    h.append('</div>')
    return '<!--pemula-->' + '\n'.join(h) + '<!--/pemula-->\n'

for i in range(8):
    fn = f's{i}.html'; s = open(fn).read()
    s = re.sub(r'<!--pemula-->.*?<!--/pemula-->\n?', '', s, flags=re.S)
    s = re.sub(r'<p class="gist" data-easy>.*?</p>\n?', '', s, flags=re.S)
    pid = f'p{i}'
    first = f'<h3 id="{pid}-1"'
    assert s.count(first) == 1, fn
    s = s.replace(first, box(pid, INTRO[pid]) + '\n' + first)
    n = 0
    for k, v in GIST.items():
        if not k.startswith(pid + '-'): continue
        m = re.search(rf'<h3 id="{k}"[^>]*>.*?</h3>\n?', s)
        assert m, k
        s = s[:m.end()] + f'<p class="gist" data-easy><b>Singkatnya:</b> {v}</p>\n' + s[m.end():]
        n += 1
    open(fn, 'w').write(s)
    print(fn, 'singkatnya', n)

# ---------- tingkat rumus + contoh hitung mini ----------
MINI = {
'1.1':'Fp1 berpotensial 30 µV dan telinga 5 µV, maka yang terekam v = 30 − 5 = <b>25 µV</b>. Bila potensial telinga naik menjadi 15 µV, rekaman turun menjadi 15 µV walaupun otaknya sama. Itulah pengaruh referensi.',
'1.2':'f<sub>s</sub> = 256 Hz berarti satu cuplikan setiap T<sub>s</sub> = 1/256 ≈ 0,0039 detik (3,9 ms). Rekaman 300 detik berisi N = 256 × 300 = <b>76.800</b> cuplikan per kanal.',
'1.5':'Bilangan tersimpan d = 500. x = (500 − (−32.768)) × 6.554 / 65.535 + (−3.277) = 33.268 × 0,10001 − 3.277 ≈ <b>50,05 µV</b>.',
'2.2':'Rekaman pendek 8 detik: N = 2.048 sampel. K = ⌊(2.048 − 512)/256⌋ + 1 = 6 + 1 = <b>7 potongan</b>, mulai detik 0, 1, 2, …, 6, masing-masing sepanjang 2 detik.',
'2.4':'Pada satu potongan, nilai |x| terbesar di Fp1 = 140 µV (kedipan) dan di O1 = 40 µV. Karena 140 &gt; 100, potongan itu <b>dibuang dari semua kanal</b>, termasuk O1 yang bersih. Bila 285 dari 300 potongan diterima, r = 1 − 285/300 = <b>5%</b>.',
'3.3':'L = 512 → Δf = 256/512 = <b>0,5 Hz</b>, jadi titik spektrum berada di 0; 0,5; 1; …; 128 Hz (257 titik). Dengan potongan 1 detik (L = 256), Δf = 1 Hz dan pita theta [4, 8) hanya terwakili 4 titik (4, 5, 6, 7 Hz).',
'3.6':'Tiga potongan memberi daya di 10 Hz sebesar 6, 9, dan 3 µV²/Hz. Hasil Welch = (6 + 9 + 3)/3 = <b>6 µV²/Hz</b>. Pada data asli yang dirata-ratakan bukan 3, melainkan sekitar 280 potongan per rekaman.',
'4.1':'Spektrum di 10 titik alpha (8; 8,5; …; 12,5 Hz) bernilai 2, 3, 5, 8, 10, 8, 5, 3, 2, 2 µV²/Hz. Jumlahnya 48, dikali Δf = 0,5 Hz: D = <b>24 µV²</b>.',
'4.2':'Bila daya total 1–40 Hz = 80 µV² dan daya alpha 24 µV², alpha relatif = 100 × 24/80 = <b>30%</b>.',
'4.3':'Alpha relatif O1 = 40% dan O2 = 44%, sehingga area oksipital = (40 + 44)/2 = <b>42%</b>.',
'4.4':'Rerata theta 12 µV² dan rerata alpha 24 µV², sehingga TAR = 12/24 = <b>0,5</b>: daya theta separuh daya alpha.',
'4.5':'α<sub>F4</sub> = 6 µV², α<sub>F3</sub> = 5 µV², sehingga FAA = ln(6/5) = ln 1,2 ≈ <b>0,18</b>. Positif berarti alpha kanan lebih besar daripada kiri; nol berarti seimbang.',
'5.1':'Data 2, 4, 6: x̄ = 12/3 = <b>4</b>; s² = [(2−4)² + (4−4)² + (6−4)²]/(3 − 1) = 8/2 = 4, sehingga s = <b>2</b>; SE = 2/√3 ≈ <b>1,15</b>.',
'5.2':'Sehat: 2, 4, 6 (x̄ = 4, s² = 4). Depresi: 5, 7, 9 (x̄ = 7, s² = 4). SE<sub>Δ</sub> = √(4/3 + 4/3) = √2,67 ≈ 1,63, sehingga t = (7 − 4)/1,63 ≈ <b>1,84</b>. Dengan ν = 4 (rumus 5.3), p ≈ <b>0,14</b>: belum bermakna, karena tiap kelompok hanya 3 orang.',
'5.5':'Data contoh 5.2: s<sub>p</sub> = √[(2·4 + 2·4)/(3 + 3 − 2)] = √4 = 2, sehingga d = 3/2 = <b>1,5</b> (besar). Efeknya besar, tetapi p = 0,14: dengan n kecil, efek besar pun bisa tidak bermakna. Karena itu p dan d selalu dilaporkan bersama.',
'6.1':'Alpha relatif seorang subjek 40%, sedangkan data latih punya μ = 33% dan σ = 14%. z = (40 − 33)/14 = <b>0,5</b>: setengah simpangan baku di atas rata-rata.',
'6.2':'Ambil dua fitur saja: b = 0,1; w<sub>1</sub> = 0,5; w<sub>2</sub> = −0,4. Subjek dengan z<sub>1</sub> = 1 dan z<sub>2</sub> = 2: η = 0,1 + 0,5·1 + (−0,4)·2 = <b>−0,2</b>.',
'6.3':'η = −0,2 → p̂ = 1/(1 + e<sup>0,2</sup>) ≈ <b>0,45</b>. Karena 0,45 &lt; 0,5, subjek ditebak <b>sehat</b>. Bobot w<sub>1</sub> = 0,5 berarti OR = e<sup>0,5</sup> ≈ 1,65: naik 1 SD pada fitur 1 melipatkan odds depresi 1,65 kali.',
'6.8':'Empat orang A, B, C, D. Putaran 1: latih dengan B, C, D, lalu tebak A. Putaran 2: latih dengan A, C, D, lalu tebak B. Begitu seterusnya. Hasilnya 4 tebakan, dan <b>tidak ada orang yang ditebak oleh model yang pernah melihatnya</b>. Pada data ini ada 56 putaran, dan setiap putaran memilih λ-nya sendiri.',
'6.9':'20 orang: TP = 8, FN = 2, TN = 6, FP = 4. Akurasi = (8 + 6)/20 = <b>70%</b>; Sens = 8/10 = <b>80%</b>; Spes = 6/10 = <b>60%</b>; BA = (80 + 60)/2 = 70%; PPV = 8/12 ≈ 67%.',
'6.10':'Dua pasien berskor 0,8 dan 0,4; dua orang sehat berskor 0,3 dan 0,6. Bandingkan keempat pasangan pasien–sehat: 0,8 &gt; 0,3 ✓; 0,8 &gt; 0,6 ✓; 0,4 &gt; 0,3 ✓; 0,4 &gt; 0,6 ✗. AUC = 3/4 = <b>0,75</b>.',
'6.13':'Dari B = 100 pengacakan, 40 menghasilkan BA setinggi atau lebih tinggi daripada BA asli, sehingga p = (1 + 40)/(1 + 100) ≈ <b>0,41</b>. Artinya hasil asli tidak istimewa dibanding label acak.',
}
INTI = set(MINI)

for i in range(1, 7):
    fn = f's{i}.html'; s = open(fn).read()
    s = re.sub(r'<div class="mini" data-easy>.*?</div><!--/mini-->\n?', '', s, flags=re.S)
    s = re.sub(r'<span class="lv[^"]*">[^<]*</span>', '', s)
    s = s.replace('<div class="eq" data-lv="inti">', '<div class="eq">').replace('<div class="eq" data-lv="lanjut">', '<div class="eq">')
    out = []; pos = 0; cnt = [0, 0]; pend = []
    for m in re.finditer(r'<div class="eq">(.*?)<span class="no">\((\d+\.\d+)\)</span></div>\n?', s, flags=re.S):
        no = m.group(2); inti = no in INTI
        lv = 'inti' if inti else 'lanjut'
        lab = '<span class="lv inti">inti · wajib paham</span>' if inti else '<span class="lv">lanjutan · cukup tahu gunanya</span>'
        out.append(s[pos:m.start()])
        out.append(f'<div class="eq" data-lv="{lv}">{m.group(1)}{lab}<span class="no">({no})</span></div>\n')
        pos = m.end()
        if inti:
            pend.append(no)
        rest = s[pos:]
        if pend and not re.match(r'\s*<div class="eq">', rest):
            dm = re.match(r'\s*<dl class="sym">.*?</dl>\n?', rest, flags=re.S)
            if dm: out.append(rest[:dm.end()]); pos += dm.end()
            for k in pend: out.append(f'<div class="mini" data-easy><b>Contoh hitung mini ({k})</b> {MINI[k]}</div><!--/mini-->\n')
            pend = []
        cnt[0 if inti else 1] += 1
    out.append(s[pos:]); s = ''.join(out)
    # daftar rumus inti di kotak pemula
    ids = [k for k in MINI if k.startswith(f'{i}.')]
    line = '<p class="ilist"><b>Rumus inti di poin ini:</b> ' + ', '.join(f'({k})' for k in ids) + '. Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p>'
    s = re.sub(r'<p class="ilist">.*?</p>', '', s)
    s = s.replace('<p><b>Istilah penting</b></p>', line + '<p><b>Istilah penting</b></p>', 1)
    open(fn, 'w').write(s); print(fn, 'inti', cnt[0], 'lanjut', cnt[1])
