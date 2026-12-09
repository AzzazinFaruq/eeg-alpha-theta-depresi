@echo off
setlocal
title Analisis EEG Alpha dan Theta (versi 6)
rem ==============================================================
rem  Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal
rem  EEG antara Pasien Depresi dan Manusia Sehat
rem  Klik dua kali file ini: website akan dipasang lalu dibuka
rem  di browser default. Tidak perlu internet (kecuali font).
rem ==============================================================
set "BATF=%~f0"
set "OUT=%LOCALAPPDATA%\EEG_Alpha_Theta"
if not exist "%OUT%" mkdir "%OUT%"
echo Menyiapkan website di %OUT% ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=[IO.File]::ReadAllText($env:BATF,[Text.Encoding]::UTF8); $m='##'+'HTML-MULAI'+'##'; $i=$s.IndexOf($m); if($i -lt 0){exit 1}; $h=$s.Substring($s.IndexOf([char]10,$i)+1); [IO.File]::WriteAllText((Join-Path $env:OUT 'index.html'),$h,(New-Object Text.UTF8Encoding $false))"
if errorlevel 1 (
  echo Gagal membuat file website. Pastikan PowerShell tersedia.
  pause
  exit /b 1
)
echo Membuka website...
start "" "%OUT%\index.html"
exit /b 0
##HTML-MULAI##
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>Analisis Alpha Theta EEG</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;600&family=IBM+Plex+Serif:wght@500;600&display=swap" rel="stylesheet">
<style>
/* VOICE: klinis, tenang, teliti — laporan laboratorium neurofisiologi.
   IDEA: kertas rekaman EEG: kisi milimeter tipis, jejak tinta, anotasi tangan teknisi.
   PICTURE: jejak EEG nyata (hasil generator) Sehat vs Depresi di F3 & O1, pita alpha/theta ditandai.
   COLOUR and TYPE: kertas putih, tinta grafit; Sehat = hijau-biru #0f7f86, Depresi = magenta #b0215f; IBM Plex Serif judul + Plex Sans.
   LAYOUT: judul + jejak di layar pertama, lalu meja kerja analisis, lalu bab penjelasan seperti lampiran. */
:root{color-scheme:light dark;--bg:light-dark(#fbfbf9,#121416);--paper:light-dark(#ffffff,#1a1d20);--ink:light-dark(#1d2226,#e6e8ea);--mute:light-dark(#5d666d,#9aa3aa);--line:light-dark(#dfe3e6,#2d3237);--grid:light-dark(#eef1f3,#20252a);--h:light-dark(#0f7f86,#3cc2c9);--d:light-dark(#b0215f,#ee5c96);--th:light-dark(#f3e9ff,#2b2140);--al:light-dark(#e6f4ea,#173023);--acc:light-dark(#1d2226,#e6e8ea)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.6 "IBM Plex Sans",system-ui,sans-serif;overflow-x:clip}
h1,h2,h3{font-family:"IBM Plex Serif",Georgia,serif;font-weight:600;line-height:1.12;text-wrap:balance;margin:0 0 .5em}
h2{font-size:clamp(26px,3.2vw,34px)}h3{font-size:20px;margin-top:1.4em}
p{max-width:70ch}a{color:inherit}
.band{padding:clamp(28px,4vw,60px) max(5vw,16px)}.wrap{max-width:1240px;margin:0 auto}
.fig{position:relative;min-height:340px}.fig>svg{position:absolute;inset:0;width:100%;height:100%}
pre,.scroll{overflow-x:auto}code{overflow-wrap:anywhere;font-size:.92em}html{scroll-padding-top:72px;scroll-behavior:smooth}
.mute{color:var(--mute)}.small{font-size:14px}
button,select,input{font:inherit;font-size:16px}
.btn{min-height:44px;padding:0 18px;border-radius:8px;border:1px solid var(--ink);background:var(--ink);color:var(--bg);cursor:pointer;font-weight:500}
.btn.ghost{background:transparent;color:var(--ink);border-color:var(--line)}
.btn:focus-visible,select:focus-visible,input:focus-visible{outline:3px solid var(--h);outline-offset:2px}
.btn:disabled{opacity:.4;cursor:not-allowed}
table{border-collapse:collapse;width:100%;font-size:15px}th,td{padding:8px 10px;border-bottom:1px solid var(--line);text-align:left;vertical-align:top}th{font-weight:600;font-size:14px;color:var(--mute)}td.n,th.n{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}
.H{color:var(--h)}.D{color:var(--d)}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
@media(max-width:600px){table{font-size:13px}.stack thead{display:none}.stack tr{display:grid;padding-block:10px}.stack td{display:flow-root;border:0;padding:3px 0;padding-inline-start:8em;text-align:start}.stack td::before{content:attr(data-l);float:inline-start;width:7.5em;margin-inline-start:-8em;white-space:normal;color:var(--mute)}.stack td:empty{display:none}}
</style>
<script>new MutationObserver(()=>{for(const c of document.querySelectorAll('.stack td:not([data-l])')){let i=0,p=c;while(p=p.previousElementSibling)i+=p.colSpan;c.dataset.l=c.closest('table').rows[0].cells[i]?.textContent||''}}).observe(document,{childList:true,subtree:true})</script>
</head>
<body>

<style>
/* TATA LETAK DASBOR: menu tetap di kiri, konten di kanan; tiap bagian = satu tab (hash URL) */
html{scroll-padding-top:0;scroll-behavior:auto}
.app{display:grid;grid-template-columns:260px minmax(0,1fr);min-height:100vh}
.main{min-width:0}
.tab{display:none;min-height:100vh;border:0!important}.tab.on{display:block;animation:tabin .18s ease-out}
@keyframes tabin{from{opacity:0;transform:translateY(4px)}to{opacity:1;transform:none}}
.side{order:-1;position:sticky;top:0;height:100vh;overflow-y:auto;border-right:1px solid var(--line);background:var(--paper);display:flex;flex-direction:column;gap:6px;padding:22px 14px 18px}
.brand{padding:0 12px 14px;border-bottom:1px solid var(--line);margin-bottom:6px}
.brand b{display:block;font-family:"IBM Plex Serif",serif;font-size:19px;line-height:1.2}
.brand span{font-size:13px;color:var(--mute)}
.brand svg{display:block;width:100%;height:26px;margin-bottom:8px}
.side nav{display:flex;flex-direction:column;gap:2px}
.grp{font-size:12px;letter-spacing:.07em;text-transform:uppercase;color:var(--mute);margin:14px 12px 6px;font-weight:600}
.side nav a{display:flex;align-items:center;gap:11px;min-height:42px;padding:0 12px;border-radius:8px;text-decoration:none;color:var(--mute);font-size:15px;font-weight:500;white-space:nowrap}
.side nav a svg{width:18px;height:18px;flex:none;fill:none;stroke:currentColor;stroke-width:1.7;stroke-linecap:round;stroke-linejoin:round}
.side nav a:hover{background:var(--grid);color:var(--ink)}
.side nav a[aria-current=page]{background:var(--ink);color:var(--bg)}
.side nav a:focus-visible,.side button:focus-visible{outline:3px solid var(--h);outline-offset:2px}
.bdg{margin-left:auto;font-size:12px;font-weight:600;padding:1px 8px;border-radius:20px;background:color-mix(in srgb,var(--h) 16%,transparent);color:var(--h);font-variant-numeric:tabular-nums}
.side nav a[aria-current=page] .bdg{background:color-mix(in srgb,var(--bg) 22%,transparent);color:var(--bg)}
.bdg:empty{display:none}
.sfoot{margin-top:auto;padding:14px 12px 0;border-top:1px solid var(--line);font-size:13px;color:var(--mute);display:grid;gap:10px}
.sfoot button{min-height:38px;border:1px solid var(--line);border-radius:8px;background:transparent;color:var(--ink);cursor:pointer;font-size:14px}
.mbar,.scrim{display:none}
.hamb{width:44px;height:44px;flex:none;display:grid;place-items:center;border:1px solid var(--line);border-radius:8px;background:var(--paper);color:var(--ink);cursor:pointer}
.hamb svg{width:20px;height:20px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round}
.hamb:focus-visible{outline:3px solid var(--h);outline-offset:2px}
/* Layar sempit: menu tetap di kiri sebagai laci penuh tinggi, dibuka dengan tombol hamburger */
@media(max-width:900px){
 .app{display:block}
 .mbar{display:flex;position:sticky;top:0;z-index:4;align-items:center;gap:12px;padding:8px 12px;background:color-mix(in srgb,var(--bg) 92%,transparent);backdrop-filter:blur(6px);border-bottom:1px solid var(--line)}
 .mbar b{font-family:"IBM Plex Serif",serif;font-size:17px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
 .side{position:fixed;left:0;top:0;bottom:0;z-index:20;width:min(280px,84vw);height:auto;visibility:hidden;transform:translateX(-100%);transition:transform .22s ease,visibility 0s .22s}
 .side.open{visibility:visible;transform:none;transition:transform .22s ease;box-shadow:0 0 40px rgba(0,0,0,.28)}
 .scrim{display:block;position:fixed;inset:0;z-index:15;background:rgba(0,0,0,.38);opacity:0;pointer-events:none;transition:opacity .2s}
 .scrim.on{opacity:1;pointer-events:auto}
 html{scroll-padding-top:62px}
 .tab{min-height:calc(100vh - 61px)}
}
.hero{background:var(--paper);background-image:linear-gradient(var(--grid) 1px,transparent 1px),linear-gradient(90deg,var(--grid) 1px,transparent 1px);background-size:24px 24px}
.hero h1{font-size:clamp(28px,3.6vw,44px);max-width:34ch}
.hero .lead{font-size:17px;color:var(--mute);max-width:64ch}
.trace{min-height:380px;margin-top:18px;background:var(--paper);border:1px solid var(--line);border-radius:10px}
.legend{display:flex;gap:18px;flex-wrap:wrap;font-size:14px;margin-top:10px;color:var(--mute)}
.sw{display:inline-block;width:14px;height:10px;border-radius:2px;vertical-align:-1px;margin-right:6px}
.go{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px;margin-top:26px}@media(max-width:760px){.go{grid-template-columns:minmax(0,1fr)}}
.go a{display:block;text-decoration:none;border:1px solid var(--line);border-radius:12px;padding:16px;background:var(--paper)}
.go a:hover{border-color:var(--ink)}.go b{display:block;font-size:16px;margin-bottom:2px}.go span{font-size:14px;color:var(--mute)}
</style>
<div class="app">
<main class="main">
<div class="mbar"><button class="hamb" id="hamb" type="button" aria-label="Buka menu" aria-controls="side" aria-expanded="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg></button><b id="mtitle">EEG · Alpha &amp; Theta</b></div>

<section class="band hero tab" id="beranda"><div class="wrap">
<h1>Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat</h1>
<p class="lead">Unggah rekaman EEG (EDF atau CSV) dari kelompok sehat dan kelompok depresi. Sistem menghitung spektrum daya setiap kanal, mengekstrak daya theta (4–8 Hz) dan alpha (8–13 Hz), lalu menguji perbedaannya antarkelompok secara statistik — seluruhnya di browser Anda, tanpa data dikirim ke server.</p>
<div class="fig trace" id="trace"><svg></svg></div>
<div class="legend"><span><i class="sw" style="background:var(--h)"></i>Subjek sehat (contoh Sehat_04)</span><span><i class="sw" style="background:var(--d)"></i>Subjek depresi (contoh Depresi_07)</span><span>Jejak 4 detik, kanal F3 (frontal kiri) dan O1 (oksipital kiri), data sintetis</span></div>
<div class="go">
 <a href="#analisis"><b>1 · Unggah data →</b><span>Seret file EDF/CSV atau muat dataset contoh, atur parameter, lalu jalankan analisis.</span></a>
 <a href="#hasil"><b>2 · Baca hasil →</b><span>Perbandingan kelompok, spektrum, statistik, kinerja model, dan putusan per file.</span></a>
 <a href="#teori"><b>3 · Pelajari dasarnya →</b><span>Teori EEG, alpha &amp; theta, cara kerja perhitungan, dan keterbatasan.</span></a>
</div>
</div></section>

<style>
.work{display:grid;grid-template-columns:minmax(0,1.3fr) minmax(0,1fr);gap:24px;margin-top:18px}
@media(max-width:860px){.work{grid-template-columns:minmax(0,1fr)}}
.drop{border:2px dashed var(--line);border-radius:12px;padding:28px;text-align:center;background:var(--paper);transition:border-color .2s,background .2s}
.drop.on{border-color:var(--h);background:color-mix(in srgb,var(--h) 7%,var(--paper))}
.drop p{margin:6px auto}
.vh{position:absolute;width:1px;height:1px;opacity:0;overflow:hidden;clip:rect(0 0 0 0)}
.row{display:flex;gap:10px;flex-wrap:wrap;align-items:center;margin-top:14px;justify-content:center}
.card{background:var(--paper);border:1px solid var(--line);border-radius:12px;padding:18px}
.set{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px 14px}
.set label{font-size:14px;color:var(--mute);display:grid;gap:4px}
.set select{min-height:44px;width:100%}
.set input{min-height:44px;padding:0 10px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink);width:100%}
select{min-height:40px;padding:0 8px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink)}
.files{margin-top:20px}
.msg{margin-top:12px;font-size:15px}.msg.err{color:var(--d)}
.prog{height:4px;background:var(--line);border-radius:2px;overflow:hidden;margin-top:12px;display:none}.prog i{display:block;height:100%;width:0;background:var(--h);transition:width .15s}
</style>
<section class="band tab" id="analisis"><div class="wrap">
<h2>Unggah rekaman EEG</h2>
<p class="mute">Satu file CSV/EDF = satu subjek. Kelompok dibaca otomatis dari nama file (mengandung <code>sehat</code>/<code>healthy</code>/<code>kontrol</code>/<code>H S1</code> atau <code>depresi</code>/<code>mdd</code>/<code>pasien</code>; kondisi EC/EO juga dibaca) dan bisa diubah di tabel. File berlabel “Belum diketahui” akan diberi putusan Sehat/Depresi oleh model acuan.</p>
<div class="work">
 <div class="drop" id="drop">
  <p><b>Seret file CSV atau EDF ke sini</b></p><p class="mute small">atau</p>
  <div class="row"><label class="btn" for="inp" style="display:inline-flex;align-items:center" tabindex="0">Pilih file CSV / EDF…</label><input id="inp" type="file" multiple class="vh">
  <button class="btn ghost" id="demo">Muat dataset contoh (22 subjek)</button></div>
  <div class="prog" id="prog"><i></i></div>
  <div class="msg" id="msg"></div>
 </div>
 <div class="card">
  <h3 style="margin-top:0">Parameter analisis</h3>
  <div class="set">
   <label>Theta mulai (Hz)<input id="t1" type="number" step="0.5" value="4"></label>
   <label>Theta akhir (Hz)<input id="t2" type="number" step="0.5" value="8"></label>
   <label>Alpha mulai (Hz)<input id="a1" type="number" step="0.5" value="8"></label>
   <label>Alpha akhir (Hz)<input id="a2" type="number" step="0.5" value="13"></label>
   <label>Rentang daya total (Hz)<input id="tot" type="text" value="1-40"></label>
   <label>Fs bila tanpa kolom waktu (Hz)<input id="fs" type="number" value="256"></label>
  </div>
  <h4 style="margin:16px 0 6px;font-size:15px">Pra-proses <span class="small mute" style="font-weight:400">(diterapkan saat file dimuat)</span></h4>
  <div class="set">
   <label>Referensi<select id="ref"><option value="asli">Sesuai rekaman</option><option value="car">Rata-rata kanal (CAR)</option></select></label>
   <label>Tolak segmen bila |amplitudo| &gt; (µV; 0 = mati)<input id="thr" type="number" step="10" min="0" value="100"></label>
   <label style="grid-column:1/-1">Derau pita sempit (garis spektral non-fisiologis)<select id="line"><option value="1">Deteksi &amp; hapus dengan interpolasi spektrum</option><option value="0">Biarkan (hanya ditandai)</option></select></label>
  </div>
  <p class="small mute" style="margin-bottom:0">Spektrum: Welch, jendela Hann 2 detik, tumpang-tindih 50%, hanya segmen bebas artefak. Uji beda: Welch t-test (daya absolut &amp; rasio θ/α dalam skala ln) dengan Mann–Whitney sebagai uji pembanding; koreksi FDR Benjamini–Hochberg, α = 0,05.</p>
 </div>
</div>
<div class="card mcard"><p id="mstat"></p><div class="row" style="margin:0;justify-content:flex-start"><button class="btn ghost" id="mcopy">Salin model</button><button class="btn ghost" id="mimp">Impor model</button><button class="btn ghost" id="mdel">Hapus model</button></div></div>
<textarea id="mtxt" aria-label="Teks model"></textarea>
<div class="files" id="files"></div>
<div class="row" style="justify-content:flex-start"><button class="btn" id="run" disabled>Jalankan analisis</button><button class="btn ghost" id="clear" disabled>Hapus semua file</button></div>
</div></section>

<style>
#hasil{background:var(--paper)}
.finding{font-family:"IBM Plex Serif",serif;font-size:clamp(22px,2.6vw,30px);line-height:1.25;max-width:40ch;margin:0 0 18px}
.kpis{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px}
@media(max-width:860px){.kpis{grid-template-columns:repeat(2,minmax(0,1fr))}}
.kpi{border:1px solid var(--line);border-radius:10px;padding:14px;background:var(--bg)}
.kpi .l{font-size:14px;color:var(--mute)}.kpi .v{font-size:clamp(22px,2.6vw,30px);font-weight:600;font-variant-numeric:tabular-nums;line-height:1.2;margin:4px 0}
.kpi .s{font-size:14px}
.sig{display:inline-block;font-size:13px;padding:1px 8px;border-radius:20px;border:1px solid currentColor}
.psd{min-height:380px;margin-top:8px}
.strips{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:12px}
@media(max-width:860px){.strips{grid-template-columns:repeat(2,minmax(0,1fr))}}
@media(max-width:520px){.strips{grid-template-columns:minmax(0,1fr)}}
.strip{border:1px solid var(--line);border-radius:10px;padding:12px;background:var(--bg)}
.strip h4{margin:0;font-size:15px}.strip .fig{min-height:200px}
.heat td.c{text-align:center;font-variant-numeric:tabular-nums;white-space:nowrap}
.copy{display:flex;gap:10px;flex-wrap:wrap;margin-top:14px}
textarea{width:100%;min-height:140px;font:13px/1.4 ui-monospace,monospace;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink);padding:10px;display:none;margin-top:10px}
.vgrid-old{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,340px),1fr));gap:14px;margin:12px 0}
.vcard{border:2px solid var(--line);border-radius:12px;padding:16px;background:var(--bg);margin-bottom:14px}
.vv{font-family:"IBM Plex Serif",serif;font-size:clamp(28px,3.4vw,40px);font-weight:600;line-height:1.1;margin:4px 0 12px}
.pbar{position:relative;height:10px;border-radius:5px;background:linear-gradient(90deg,var(--h),var(--line) 40%,var(--line) 60%,var(--d));margin:6px 0}
.pbar i{display:none}.pbar b{position:absolute;top:-5px;width:4px;height:20px;margin-left:-2px;background:var(--ink);border-radius:2px}
.fblock{padding:18px}.fblock h4{margin:18px 0 6px;font-size:15px}
.fhead{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.3fr);gap:24px}@media(max-width:860px){.fhead{grid-template-columns:minmax(0,1fr)}}
.fig.spec{min-height:280px}.fig.raw{min-height:260px;border:1px solid var(--line);border-radius:8px;background:var(--paper)}
.slide{display:flex;gap:10px;align-items:center;margin-top:6px}.slide input{flex:1;min-height:44px;accent-color:var(--ink)}
.bars2{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:24px}@media(max-width:700px){.bars2{grid-template-columns:minmax(0,1fr)}}
.bgrp h5{margin:0 0 8px;font-size:14px}.brow{display:grid;grid-template-columns:78px minmax(0,1fr);gap:10px;align-items:center;padding:6px 0;border-bottom:1px solid var(--line);font-size:14px}
.bb{display:grid;gap:3px}.bar{position:relative;height:16px;border-radius:3px;min-width:2px}.bar.thin{height:9px;opacity:.85}
.bar em{position:absolute;left:calc(100% + 6px);top:50%;transform:translateY(-50%);font-style:normal;font-size:12px;white-space:nowrap;color:var(--ink);font-variant-numeric:tabular-nums}.bar.thin em{font-size:11px;color:var(--mute)}
.bb{padding-right:44px}
.mcard{margin-top:18px;display:flex;gap:12px 20px;flex-wrap:wrap;align-items:center;justify-content:space-between}
.mcard p{margin:0;flex:1 1 380px;font-size:15px}
.perf{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:24px}@media(max-width:800px){.perf{grid-template-columns:minmax(0,1fr)}}
.cm td,.cm th{padding:10px 12px}.cm td.ok{background:color-mix(in srgb,var(--h) 12%,transparent)}.cm td.bad{background:color-mix(in srgb,var(--d) 10%,transparent)}.cm td span{display:block}
.coef{display:grid;gap:4px;max-width:760px}.crow{display:grid;grid-template-columns:170px minmax(0,1fr) 56px;gap:10px;align-items:center;font-size:14px}.cbar{position:relative;height:14px;background:linear-gradient(var(--line),var(--line)) center/1px 100% no-repeat}.cbar i{position:absolute;top:2px;bottom:2px;border-radius:2px}
.empty{border:1px dashed var(--line);border-radius:12px;padding:30px;text-align:center;color:var(--mute)}
</style>
<section class="band tab" id="hasil"><div class="wrap">
<h2>Hasil analisis</h2>
<div id="res"><div class="empty">Belum ada hasil. Unggah file atau muat dataset contoh, lalu tekan <b>Jalankan analisis</b>.</div></div>
</div></section>

<style>
.flow{display:grid;grid-template-columns:repeat(6,minmax(0,1fr));gap:0;margin:22px 0;counter-reset:s}
@media(max-width:900px){.flow{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}}
.st{position:relative;padding:16px 16px 16px 0;border-top:3px solid var(--ink)}
.st b{display:block;font-size:16px;margin-bottom:4px}.st span{font-size:14px;color:var(--mute);display:block;padding-right:6px}
.st::before{counter-increment:s;content:counter(s);position:absolute;top:-15px;left:0;width:26px;height:26px;border-radius:50%;background:var(--ink);color:var(--bg);font-size:13px;display:grid;place-items:center;font-weight:600}
.st{padding-top:22px}
.cols{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px 40px}@media(max-width:800px){.cols{grid-template-columns:minmax(0,1fr)}}
.eq{background:var(--paper);border:1px solid var(--line);border-left:3px solid var(--ink);padding:10px 14px;border-radius:6px;font-family:"IBM Plex Serif",serif;font-size:17px;margin:10px 0;overflow-x:auto}
</style>
<section class="band tab" id="alur"><div class="wrap">
<h2>Alur kerja sistem</h2>
<p>Dari file mentah sampai kesimpulan, setiap subjek melewati enam tahap yang sama dengan pengaturan yang sama, sehingga perbandingan antarkelompok adil.</p>
<div class="flow">
 <div class="st"><b>Input data</b><span>EDF/BDF atau CSV per subjek (µV). Label kelompok &amp; kondisi (EC/EO) dari nama file; file duplikat dideteksi dari isinya.</span></div>
 <div class="st"><b>Pra-proses</b><span>Referensi asli atau rata-rata (CAR), potong segmen 2 dtk, tolak segmen beramplitudo ekstrem, deteksi &amp; hapus derau pita sempit.</span></div>
 <div class="st"><b>Spektrum daya</b><span>Welch PSD dari segmen yang lolos: jendela Hann periodik 2 dtk, tumpang-tindih 50%, resolusi 0,5 Hz.</span></div>
 <div class="st"><b>Ekstraksi fitur</b><span>Daya absolut &amp; relatif theta dan alpha, rasio θ/α, FAA, frekuensi puncak (PAF) dan pusat (CoG) alpha.</span></div>
 <div class="st"><b>Uji statistik</b><span>Welch t-test (skala ln untuk daya absolut &amp; rasio), Mann–Whitney, 95% CI, Cohen’s d, koreksi FDR.</span></div>
 <div class="st"><b>Model &amp; evaluasi</b><span>Regresi logistik L2, leave-one-out bersarang, ROC/AUC, uji permutasi; putusan per file baru.</span></div>
</div>
</div></section>

<section class="band tab" id="cara" style="background:var(--paper)"><div class="wrap">
<h2>Cara kerja perhitungan</h2>
<div class="cols">
<div>
<h3>1. Membaca sinyal</h3>
<p><b>EDF/BDF</b>: header dibaca sesuai standar EDF (16-bit) atau BDF (24-bit); nilai digital diubah ke fisik dengan <i>x</i> = (d − d<sub>min</sub>)·(p<sub>max</sub> − p<sub>min</sub>)/(d<sub>max</sub> − d<sub>min</sub>) + p<sub>min</sub>, lalu satuan V/mV dikonversi ke µV. Label <code>EEG Fp1-LE</code> dibersihkan menjadi <code>Fp1</code>; kanal non-10–20 diabaikan. <b>CSV</b>: kolom <code>time</code>/<code>waktu</code>/<code>t</code> dipakai untuk <i>f<sub>s</sub></i> = 1/median(Δt); kolom angka lain = kanal.</p>
<h3>2. Pra-proses</h3>
<p><b>Referensi.</b> “Sesuai rekaman” memakai montase asli (dataset Mumtaz: telinga terhubung). “CAR” mengurangkan rata-rata semua kanal pada tiap sampel — mengurangi pengaruh elektroda referensi, tetapi bergantung pada cakupan kanal.</p>
<p><b>Penolakan artefak.</b> Sinyal dipotong segmen sepanjang <i>L</i> (≈2 dtk) dengan tumpang-tindih 50%. Pada tiap segmen dan tiap kanal, tren linear dibuang lalu dicari |amplitudo| maksimum; bila pada kanal mana pun melebihi ambang (default 100 µV), segmen itu ditolak untuk <i>semua</i> kanal. Kedip mata besar, gerakan, dan elektroda lepas biasanya tertolak; EEG istirahat normal (10–50 µV) lolos.</p>
<p><b>Derau pita sempit.</b> Spektrum resolusi tinggi (segmen ≈8 dtk, Δf ≈ 0,125 Hz) dicari puncak yang (a) ≥ 8× median daya di sekitarnya, (b) lebar setengah-dayanya ≤ 0,4 Hz. Ritme otak tidak sesempit itu, sehingga puncak seperti ini adalah gangguan peralatan/lingkungan. Bin dalam f<sub>0</sub> ± 1 Hz kemudian diganti interpolasi log-daya antara f<sub>0</sub> − 1,5 dan f<sub>0</sub> + 1,5 Hz (<i>spectrum interpolation</i>, Leske &amp; Dalal 2019).</p>
<h3>3. Estimasi spektrum (metode Welch)</h3>
<p>Segmen yang lolos (panjang <i>L</i> = pangkat 2 terkecil ≥ 2·<i>f<sub>s</sub></i>; 512 sampel pada 256 Hz → resolusi 0,5 Hz) dikurangi rata-ratanya, dikalikan jendela Hann periodik <i>w</i>[n] = 0,5 − 0,5·cos(2πn/L), lalu di-FFT:</p>
<div class="eq">P(f) = (1/K) Σ<sub>k</sub> |FFT(w·x<sub>k</sub>)(f)|² / (f<sub>s</sub> · Σ w²)  ×2 (satu sisi)</div>
<p>Satuan µV²/Hz. Merata-ratakan K segmen menurunkan varians estimasi. Hasilnya identik dengan <code>scipy.signal.welch</code> (selisih &lt; 10<sup>−14</sup>).</p>
<h3>4. Daya pita frekuensi</h3>
<div class="eq">Daya pita [a,b) = Σ<sub>a ≤ f &lt; b</sub> P(f) · Δf</div>
<p>Daya relatif = daya pita / daya total (default 1–40 Hz). Daya relatif lebih tahan terhadap perbedaan impedansi elektroda dan ketebalan tengkorak antarsubjek; daya absolut tetap dilaporkan karena keduanya bisa bergerak berlawanan arah.</p>
</div>
<div>
<h3>5. Fitur yang dihitung</h3>
<table class="stack"><thead><tr><th>Fitur</th><th>Definisi</th></tr></thead><tbody>
<tr><td>Theta abs / Alpha abs</td><td>Daya pita (µV²), rata-rata kanal kecuali Fp1/Fp2 (paling terkontaminasi gerak mata)</td></tr>
<tr><td>Theta rel / Alpha rel</td><td>Daya pita ÷ daya total, dalam %, rata-rata kanal yang sama</td></tr>
<tr><td>Rasio θ/α (TAR)</td><td>Rata-rata daya theta ÷ rata-rata daya alpha</td></tr>
<tr><td>FAA</td><td>ln(alpha F4) − ln(alpha F3). Negatif = alpha kiri lebih besar = frontal kiri relatif kurang aktif</td></tr>
<tr><td>PAF</td><td>Puncak spektrum 7–13 Hz (rata-rata kanal O/P), diperhalus interpolasi parabola; kosong bila tidak ada puncak sejati</td></tr>
<tr><td>CoG</td><td>Frekuensi pusat gravitasi alpha: Σ f·P(f) / Σ P(f) pada 7–13 Hz — tetap terdefinisi walau puncak tidak jelas</td></tr>
</tbody></table>
<h3>6. Statistik</h3>
<p>Per fitur: rata-rata ± SD, <b>Welch t-test</b> dua sisi (tidak mengasumsikan varians sama) dengan <b>95% CI</b> selisih rata-rata, dan <b>Cohen’s d</b>. Daya absolut dan rasio θ/α miring ke kanan, jadi diuji dalam skala <b>ln</b>; efeknya dilaporkan sebagai rasio rerata geometrik. <b>Mann–Whitney U</b> (berbasis peringkat, tanpa asumsi normal) menjadi uji pembanding. Karena banyak uji sekaligus, p dikoreksi <b>FDR Benjamini–Hochberg</b> menjadi q per keluarga uji (8 fitur; 4 area; kanal × 2 pita); “signifikan” berarti q &lt; 0,05.</p>
<h3>7. Model deteksi &amp; evaluasinya</h3>
<p><b>Regresi logistik</b> dengan penalti L2 pada 16 fitur (global, per area, FAA, PAF, CoG, ln daya absolut, ln rasio) yang distandardisasi (z-score). Bobot dicari dengan Newton–Raphson (IRLS) — hasilnya identik dengan scikit-learn. Kekuatan penalti λ dipilih dengan validasi silang 5-lipat berstrata (log-loss terkecil).</p>
<div class="eq">P(depresi) = 1 / (1 + e<sup>−(b + Σ w<sub>j</sub> z<sub>j</sub>)</sup>)</div>
<p>Kinerja diukur dengan <b>leave-one-out bersarang</b>: tiap subjek diprediksi oleh model yang seluruh prosesnya (z-score, pemilihan λ, pelatihan) tidak pernah melihat subjek itu. Dilaporkan akurasi (95% CI Wilson), akurasi seimbang, sensitivitas, spesifisitas, PPV/NPV, AUC, dan matriks kebingungan. <b>Uji permutasi</b> (label diacak 100×) menjawab apakah kinerja lebih baik dari kebetulan. Untuk file baru: P ≥ 60% → “Depresi”, P ≤ 40% → “Sehat”, di antaranya “Tidak dapat dipastikan”. Ini <b>bukan diagnosis klinis</b>.</p>
</div>
</div>
</div></section>

<style>
.bands{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:10px;margin:16px 0}
@media(max-width:760px){.bands{grid-template-columns:repeat(2,minmax(0,1fr))}}
.bd{border:1px solid var(--line);border-radius:10px;padding:12px;background:var(--paper)}
.bd b{display:block;font-family:"IBM Plex Serif",serif;font-size:19px}.bd i{font-style:normal;font-size:14px;color:var(--mute)}
.bd svg{width:100%;height:34px;display:block;margin:6px 0}
.bd.hl-t{background:var(--th)}.bd.hl-a{background:var(--al)}
.note{border-left:3px solid var(--d);padding:8px 14px;background:color-mix(in srgb,var(--d) 6%,transparent);border-radius:0 8px 8px 0;margin:14px 0;max-width:78ch}
.refs li{margin:6px 0;font-size:15px}
</style>
<section class="band tab" id="teori"><div class="wrap">
<h2>Teori dasar</h2>
<div class="cols">
<div>
<h3>Apa itu EEG?</h3>
<p>Electroencephalography (EEG) merekam beda potensial listrik di permukaan kulit kepala. Sumber utamanya adalah potensial pascasinaps (bukan potensial aksi) dari ribuan hingga jutaan neuron piramidal korteks yang tersusun sejajar dan aktif serentak. Arus kecil ini dijumlahkan, dilemahkan oleh cairan otak, tengkorak, dan kulit, sehingga amplitudo di kulit kepala hanya sekitar 10–100 µV.</p>
<p>Elektroda dipasang mengikuti <b>sistem internasional 10–20</b>: huruf menunjukkan area (Fp = frontopolar, F = frontal, C = sentral, P = parietal, O = oksipital, T = temporal), angka ganjil = belahan kiri, angka genap = kanan, “z” = garis tengah. Contoh: F3 frontal kiri, F4 frontal kanan, O1 oksipital kiri.</p>
<p>Keunggulan EEG adalah resolusi waktu milidetik, murah, dan non-invasif; kelemahannya resolusi spasial rendah dan rentan artefak (kedip mata, otot, listrik jala-jala 50 Hz).</p>
<h3>Ritme EEG</h3>
<p>Aktivitas EEG tersusun atas osilasi yang dikelompokkan menurut frekuensinya. Batas pita sedikit berbeda antarpenelitian, jadi web ini memungkinkan Anda mengubahnya.</p>
</div>
<div>
<h3>Gelombang alpha (8–13 Hz)</h3>
<p>Ritme dominan orang dewasa yang terjaga, rileks, dengan <b>mata tertutup</b>; paling kuat di area <b>oksipital-parietal</b> dan meredam saat mata dibuka atau saat berkonsentrasi (<i>alpha blocking</i>). Alpha dihasilkan oleh interaksi talamus–korteks dan kini dipahami sebagai mekanisme <b>inhibisi aktif</b>: alpha tinggi di suatu area berarti area itu sedang kurang aktif memproses informasi.</p>
<p>Kaitan dengan depresi: (1) beberapa studi melaporkan daya alpha lebih tinggi pada pasien depresi, ditafsirkan sebagai hipoaktivitas kortikal; (2) <b>asimetri alpha frontal (FAA)</b> — model Davidson menyatakan korteks frontal kiri terkait motivasi mendekat (<i>approach</i>) dan kanan terkait menarik diri (<i>withdrawal</i>). Alpha kiri yang lebih besar berarti frontal kiri kurang aktif, dihipotesiskan sebagai ciri depresi.</p>
<h3>Gelombang theta (4–8 Hz)</h3>
<p>Normal muncul saat mengantuk dan tidur ringan, juga pada <b>frontal midline theta</b> saat tugas memori kerja dan perhatian, yang bersumber dari korteks cingulata anterior (ACC). Pada orang dewasa terjaga dalam keadaan istirahat, theta berlebih sering dianggap tanda penurunan kewaspadaan atau disfungsi kortikal.</p>
<p>Kaitan dengan depresi: sejumlah studi melaporkan theta frontal lebih tinggi pada pasien depresi, dan aktivitas theta di ACC rostral pernah dilaporkan berkaitan dengan respons terhadap antidepresan. Rasio theta/alpha merangkum pergeseran spektrum ke frekuensi lebih lambat.</p>
</div>
</div>
<div class="bands" id="bands"></div>
<div class="note"><b>Catatan ilmiah penting.</b> Temuan EEG pada depresi <b>tidak konsisten</b>. Meta-analisis 16 studi (1.883 pasien MDD, 2.161 kontrol) menemukan efek FAA yang praktis nol (d = −0,007), sehingga FAA tidak layak sebagai penanda diagnostik. Tinjauan 184 studi EEG istirahat juga menunjukkan pola perubahan pita frekuensi tidak khas untuk satu gangguan dan efeknya umumnya kecil. Perbedaan kelompok yang signifikan di sebuah sampel bukan berarti EEG dapat mendiagnosis individu.</div>
<h3>Referensi untuk dibaca</h3>
<ul class="refs">
<li>van der Vinne N, Vollebregt MA, van Putten MJAM, Arns M (2017). Frontal alpha asymmetry as a diagnostic marker in depression: Fact or fiction? A meta-analysis. <i>NeuroImage: Clinical</i> 16:79–87. <a href="https://doi.org/10.1016/j.nicl.2017.07.006">doi:10.1016/j.nicl.2017.07.006</a></li>
<li>Newson JJ, Thiagarajan TC (2019). EEG frequency bands in psychiatric disorders: A review of resting state studies. <i>Frontiers in Human Neuroscience</i> 12:521. <a href="https://doi.org/10.3389/fnhum.2018.00521">doi:10.3389/fnhum.2018.00521</a></li>
<li>Leske S, Dalal SS (2019). Reducing power line noise in EEG and MEG data via spectrum interpolation. <i>NeuroImage</i> 189:763–776. <a href="https://doi.org/10.1016/j.neuroimage.2019.01.026">doi:10.1016/j.neuroimage.2019.01.026</a></li>
<li>Mumtaz W, Xia L, Mohd Yasin MA, Azhar Ali SS, Malik AS (2017). A wavelet-based technique to predict treatment outcome for Major Depressive Disorder. <i>PLoS ONE</i> 12(2):e0171409. <a href="https://doi.org/10.1371/journal.pone.0171409">doi:10.1371/journal.pone.0171409</a></li>
<li>Welch P (1967). The use of fast Fourier transform for the estimation of power spectra. <i>IEEE Trans. Audio Electroacoust.</i> 15(2):70–73.</li>
</ul>
</div></section>

<section class="band tab" id="format" style="background:var(--paper)"><div class="wrap">
<h2>Format data &amp; keterbatasan</h2>
<div class="cols">
<div>
<h3>Format CSV yang diterima</h3>
<pre class="eq" style="font:13px/1.5 ui-monospace,monospace">time,Fp1,Fp2,F3,F4,C3,C4,O1,O2
0.0000,12.41,10.03,-3.22,4.18,...
0.0039,11.87,9.64,-2.95,4.51,...</pre>
<ul>
<li>Satu file = satu subjek, rekaman istirahat (idealnya mata tertutup, ≥ 60 detik untuk riset sungguhan).</li>
<li>Pemisah koma, titik koma, atau tab. Desimal titik (desimal koma didukung bila pemisah titik koma).</li>
<li>Nilai dalam µV. Kolom waktu opsional (detik).</li>
<li>Nama kanal 10–20 (F3, F4, O1, …) diperlukan untuk FAA dan PAF; fitur lain tetap dihitung dengan nama kanal apa pun.</li>
<li><b>File EDF (.edf) bisa diunggah langsung.</b> Label seperti <code>EEG Fp1-LE</code> dibersihkan menjadi <code>Fp1</code>, satuan V/mV dikonversi ke µV, dan kanal non-10–20 (mis. A2-A1, 23A-23R) diabaikan.</li><li>Format lain (EEGLAB .set, BrainVision, .mat) perlu diekspor ke CSV atau EDF dulu, misalnya dengan MNE-Python.</li>
</ul>
<h3>Dataset asli yang disarankan</h3>
<p><b>Mumtaz (2016), figshare</b>: pasien MDD dan kontrol sehat, 19 kanal 10–20 (referensi telinga terhubung), 256 Hz, ±5 menit mata tertutup (EC) dan mata terbuka (EO), format EDF. Unduh file berakhiran <code>EC.edf</code> (misalnya <code>MDD S1 EC.edf</code>, <code>H S1 EC.edf</code>) lalu unggah langsung ke sini. Halaman: “MDD Patients and Healthy Controls EEG Data (New)” — <a href="https://doi.org/10.6084/m9.figshare.4244171.v2">doi.org/10.6084/m9.figshare.4244171.v2</a> (lisensi CC BY 4.0).</p>
<p class="small"><b>Catatan kualitas data (diperiksa Desember 2026):</b> dari 64 file EC, 6 tidak bisa diunduh dari figshare (H S12, H S18, MDD S4, S8, S12, S16), sehingga tersedia 28 sehat + 30 MDD. Dua pasang file isinya identik byte-per-byte (H S27 = H S30, MDD S33 = MDD S34) → setelah duplikat dibuang tersisa <b>27 sehat + 29 MDD</b>. Sepuluh file sehat (dan 1 MDD) mengandung derau pita sempit 4,4–5,6 Hz beserta harmoniknya; tanpa penghapusan, derau ini memalsukan “theta lebih tinggi pada orang sehat”.</p>
<h3>Tentang dataset contoh</h3>
<p>Dataset contoh adalah <b>sinyal sintetis</b> (bukan rekaman pasien): derau 1/f, osilasi alpha dan theta dengan amplitudo dan fase yang berfluktuasi, artefak kedip mata di Fp1/Fp2, dan derau listrik 50 Hz. Kelompok depresi <b>sengaja</b> dibuat dengan alpha dan theta lebih tinggi, FAA negatif, dan puncak alpha lebih lambat, dengan variasi antarsubjek besar. Gunanya hanya menguji bahwa alur kerja mampu menemukan perbedaan yang memang ada — <b>bukan bukti ilmiah</b>. 256 Hz, 20 detik, 8 kanal.</p>
<details><summary>Kunci jawaban file uji</summary><p class="small">Uji_01 dibangkitkan dengan parameter kelompok Depresi; Uji_02 dengan parameter kelompok Sehat. Gunakan untuk memeriksa bagian “penilaian file tanpa label”.</p></details>
</div>
<div>
<h3>Keterbatasan yang perlu ditulis di laporan</h3>
<ul>
<li><b>Pembersihan artefak masih sederhana.</b> Ada penolakan segmen berdasarkan amplitudo dan penghapusan derau pita sempit, tetapi tidak ada ICA. Artefak kecil (otot ringan, gerak mata pelan) bisa lolos; karena itu Fp1/Fp2 tidak dipakai untuk rata-rata global.</li>
<li><b>Tanpa filter band-pass di domain waktu</b>; tidak diperlukan untuk daya pita karena spektrum hanya dibaca pada rentang yang dipilih (1–40 Hz), sehingga drift lambat dan 50 Hz tidak ikut terhitung.</li>
<li><b>Banyak uji sekaligus</b> sudah dikoreksi FDR, tetapi pilihan pita, ambang, dan fitur tetap bisa memengaruhi hasil — laporkan analisis sensitivitas (mis. ambang 75/100/150 µV, referensi asli vs CAR).</li>
<li><b>Sampel kecil</b> (puluhan subjek) membuat p dan akurasi tidak stabil; lihat lebar 95% CI, bukan hanya “signifikan/tidak”.</li>
<li>Faktor perancu yang tidak dikontrol: usia, jenis kelamin, obat antidepresan/benzodiazepin, kantuk, perbedaan alat atau sesi rekam antarkelompok.</li>
<li>Penilaian file tanpa label hanyalah kemiripan pola, <b>bukan alat diagnosis klinis</b>.</li>
</ul>
</div>

</div>
<p class="small mute" style="margin-top:30px">Semua perhitungan berjalan lokal di browser. Data yang Anda unggah tidak disimpan maupun dikirim ke mana pun.</p>
</div></section>
</main>
<div class="scrim" id="scrim"></div>
<aside class="side" id="side" aria-label="Menu">
 <div class="brand"><svg viewBox="0 0 200 26" preserveAspectRatio="none" aria-hidden="true"><path d="M0 13 L30 13 L36 6 L42 20 L48 4 L54 22 L60 13 L90 13 L95 9 L100 17 L105 13 L200 13" fill="none" stroke="var(--h)" stroke-width="1.6"/></svg><b>EEG · Alpha &amp; Theta</b><span>Sehat vs depresi</span></div>
 <nav>
  <div class="grp">Kerja</div>
  <a href="#beranda"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 11 12 4l9 7v9h-6v-6H9v6H3z"/></svg>Beranda</a>
  <a href="#analisis"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 16V4m0 0L7 9m5-5 5 5"/><path d="M4 15v5h16v-5"/></svg>Analisis<span class="bdg" id="bFiles"></span></a>
  <a href="#hasil"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 20V10m6 10V4m6 16v-7m4 7H2"/></svg>Hasil<span class="bdg" id="bRes"></span></a>
  <div class="grp">Penjelasan</div>
  <a href="#alur"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="5" cy="12" r="2"/><circle cx="19" cy="12" r="2"/><circle cx="12" cy="5" r="2"/><path d="M7 11l3.5-4.5M14 6.5 17 11"/></svg>Alur kerja</a>
  <a href="#cara"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 4h14v16H5z"/><path d="M8 8h8M8 12h3m2 0h3M8 16h3m2 0h3"/></svg>Cara kerja</a>
  <a href="#teori"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2 12c2-6 4-6 5 0s3 6 5 0 3-6 5 0 3 6 5 0"/></svg>Teori dasar</a>
  <a href="#format"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M14 3H6v18h12V7z"/><path d="M14 3v4h4M9 13h6M9 17h6"/></svg>Format data</a>
 </nav>
 <div class="sfoot"><button id="theme" type="button">Tema: otomatis</button><span>Semua perhitungan berjalan lokal di browser; data tidak dikirim ke mana pun.</span></div>
</aside>
</div>
<script>
/* Navigasi tab berbasis hash: #analisis, #hasil, dst. Grafik digambar ulang oleh ResizeObserver saat tab terlihat. */
{const q=s=>document.querySelector(s),side=q('#side'),hb=q('#hamb'),scrim=q('#scrim');
 const menu=o=>{side.classList.toggle('open',o);scrim.classList.toggle('on',o);hb.setAttribute('aria-expanded',o);document.body.style.overflow=o?'hidden':'';if(o)side.querySelector('[aria-current]')?.focus()};
 hb.addEventListener('click',()=>menu(!side.classList.contains('open')));scrim.addEventListener('click',()=>menu(false));
 addEventListener('keydown',e=>{if(e.key==='Escape'&&side.classList.contains('open')){menu(false);hb.focus()}});
 const tabs=[...document.querySelectorAll('.tab')],links=[...document.querySelectorAll('.side nav a')];
 const show=()=>{let id=location.hash.slice(1);if(!tabs.some(t=>t.id===id))id='beranda';
  tabs.forEach(t=>t.classList.toggle('on',t.id===id));
  links.forEach(a=>a.getAttribute('href')==='#'+id?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'));
  const a=links.find(a=>a.getAttribute('href')==='#'+id);document.title=(a?a.firstChild.nextSibling.textContent.trim()+' · ':'')+'Analisis Alpha Theta EEG';
  q('#mtitle').textContent=a?a.firstChild.nextSibling.textContent.trim():'';menu(false);
  window.scrollTo(0,0)};
 links.forEach(a=>a.addEventListener('click',()=>menu(false)));
 addEventListener('hashchange',show);show();addEventListener('load',()=>setTimeout(()=>scrollTo(0,0)));
 const upd=()=>{const b=q('#files p.small b');q('#bFiles').textContent=b?b.textContent.replace(/\D+/g,''):'';q('#bRes').textContent=q('#res .empty')?'':'✓'};
 new MutationObserver(upd).observe(q('#files'),{childList:true});new MutationObserver(upd).observe(q('#res'),{childList:true});upd();
 const T=['otomatis','terang','gelap'],V=['','light','dark'];let ti=Math.max(0,V.indexOf(localStorage.getItem('eegTheme')||''));
 const setT=()=>{V[ti]?document.documentElement.dataset.theme=V[ti]:delete document.documentElement.dataset.theme;q('#theme').textContent='Tema: '+T[ti];try{localStorage.setItem('eegTheme',V[ti])}catch(e){}};
 q('#theme').addEventListener('click',()=>{ti=(ti+1)%3;setT()});setT()}
</script>

<script>
// Generator sinyal EEG sintetis (seeded, reproducible). Dipakai di web & di Node.
const EEG_CH = ['Fp1','Fp2','F3','F4','C3','C4','O1','O2'];
function mulberry32(a){return function(){a|=0;a=a+0x6D2B79F5|0;let t=Math.imul(a^a>>>15,1|a);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296}}
function genSubject(group, seed, fs, dur){
  fs=fs||256; dur=dur||20;
  const r=mulberry32(seed), N=fs*dur;
  const g=()=>{let u=0,v=0;while(u===0)u=r();v=r();return Math.sqrt(-2*Math.log(u))*Math.cos(2*Math.PI*v)};
  const dep = group==='Depresi';
  // parameter individu (variasi antar subjek ~20%)
  const aAmp=(dep?11.5:9)*(1+0.2*g()), tAmp=(dep?6.2:4.3)*(1+0.2*g());
  const aF=(dep?9.7:10.3)+0.4*g(), tF=6+0.4*g();
  const asymL=dep?1.12:0.96, asymR=dep?0.97:1.06; // depresi: alpha kiri > kanan -> FAA negatif
  const wA={Fp1:.35,Fp2:.35,F3:.55*asymL,F4:.55*asymR,C3:.75,C4:.75,O1:1,O2:1};
  const wT={Fp1:.85,Fp2:.85,F3:1,F4:1,C3:.75,C4:.75,O1:.45,O2:.45};
  const out={fs, ch:EEG_CH, data:EEG_CH.map(()=>new Float64Array(N))};
  // sumber alpha & theta bersama (korelasi spasial) + komponen lokal
  function osc(f,amp){
    const s=new Float64Array(N);let ph=r()*6.283,env=1,drift=0;
    for(let i=0;i<N;i++){drift=0.995*drift+0.02*g();env+=0.004*(1-env)+0.012*g();if(env<0.15)env=0.15;
      ph+=2*Math.PI*(f+0.6*drift)/fs;s[i]=amp*env*Math.sin(ph)}return s}
  const A=osc(aF,aAmp), T=osc(tF,tAmp);
  EEG_CH.forEach((c,k)=>{
    const x=out.data[k], aL=osc(aF+0.1*g(),aAmp*0.5), tL=osc(tF,tAmp*0.5), bL=osc(19+2*r(),1.3);
    let b0=0,b1=0,b2=0,b3=0,b4=0,b5=0,b6=0,blink=0;
    for(let i=0;i<N;i++){
      const w=g(); // pink noise (filter Paul Kellet)
      b0=.99886*b0+w*.0555179;b1=.99332*b1+w*.0750759;b2=.969*b2+w*.153852;b3=.8665*b3+w*.3104856;b4=.55*b4+w*.5329522;b5=-.7616*b5-w*.016898;
      const pink=(b0+b1+b2+b3+b4+b5+b6+w*.5362)*.11;b6=w*.115926;
      if(c.startsWith('Fp')&&r()<0.25/fs)blink=1; blink*=0.985; // artefak kedip mata (frekuensi rendah)
      x[i]=wA[c]*(0.75*A[i]+aL[i])+wT[c]*(0.75*T[i]+tL[i])+bL[i]+6*pink+(c.startsWith('Fp')?60*blink*(1-blink)*4:0)+0.8*Math.sin(2*Math.PI*50*i/fs)+1.2*g();
    }
  });
  return out;
}
function sampleSet(){
  const L=[];for(let i=1;i<=10;i++){L.push({name:`Sehat_${String(i).padStart(2,'0')}.csv`,group:'Sehat',seed:1000+i});L.push({name:`Depresi_${String(i).padStart(2,'0')}.csv`,group:'Depresi',seed:2000+i})}
  L.push({name:'Uji_01.csv',group:'Depresi',seed:3001,hidden:true});L.push({name:'Uji_02.csv',group:'Sehat',seed:3002,hidden:true});
  return L;
}
function toCSV(s){const N=s.data[0].length;const rows=['time,'+s.ch.join(',')];for(let i=0;i<N;i++){let l=(i/s.fs).toFixed(4);for(let k=0;k<s.ch.length;k++)l+=','+s.data[k][i].toFixed(2);rows.push(l)}return rows.join('\n')}


{
const $=s=>document.querySelector(s);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const fmt=(x,d=2)=>Number.isFinite(x)?x.toLocaleString('id-ID',{minimumFractionDigits:d,maximumFractionDigits:d}):'–';
const fp=p=>!Number.isFinite(p)?'–':p<0.001?'< 0,001':fmt(p,3);
let files=[];let last=null;let permTok=0;

/* ---------- Gambar jejak hero ---------- */
function traceFig(){
  const s=$('#trace svg');const H0=genSubject('Sehat',1004),D0=genSubject('Depresi',2007);
  const fs=256,n0=4*fs,n=4*fs;const rows=[['Sehat · F3',H0,2,'--h'],['Depresi · F3',D0,2,'--d'],['Sehat · O1',H0,6,'--h'],['Depresi · O1',D0,6,'--d']];
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const gut=W<520?74:110,rh=(H-30)/4;let o='';
    for(let t=0;t<=4;t++){const x=gut+(W-gut-60)*t/4;o+=`<line x1="${x}" x2="${x}" y1="6" y2="${H-24}" stroke="var(--line)"/><text x="${x}" y="${H-8}" font-size="12" fill="var(--mute)" text-anchor="middle">${t} s</text>`}
    rows.forEach(([lab,S,k,c],i)=>{const y0=6+rh*(i+.5),x=S.data[k];let d='';const step=Math.max(1,Math.floor(n/(W-gut)));
      for(let j=0;j<n;j+=step){const X=gut+(W-gut-60)*j/n,Y=y0-x[n0+j]*rh/90;d+=(j?'L':'M')+X.toFixed(1)+' '+Y.toFixed(1)}
      o+=`<text x="8" y="${y0+4}" font-size="${W<520?11:13}" fill="var(${c})" font-weight="600">${lab}</text><path d="${d}" fill="none" stroke="var(${c})" stroke-width="1.1"/>`});
    o+=`<line x1="${W-26}" x2="${W-26}" y1="${6+rh*.5-25*rh/90}" y2="${6+rh*.5+25*rh/90}" stroke="var(--ink)" stroke-width="2"/><text x="${W-26}" y="${6+rh*.5+25*rh/90+16}" font-size="11" text-anchor="middle" fill="var(--mute)">50 µV</text>`;
    s.innerHTML=o};
  const ro=new ResizeObserver(draw);ro.observe(s);
}
traceFig();

/* ---------- Kartu pita frekuensi ---------- */
{const B=[['Delta','0,5–4 Hz','Tidur dalam; patologis bila dominan saat terjaga',2,''],['Theta','4–8 Hz','Kantuk, memori kerja, frontal midline',6,'hl-t'],['Alpha','8–13 Hz','Terjaga rileks, mata tertutup, oksipital',10,'hl-a'],['Beta','13–30 Hz','Konsentrasi aktif, kecemasan, efek obat',20,''],['Gamma','> 30 Hz','Integrasi kognitif; rentan artefak otot',40,'']];
$('#bands').innerHTML=B.map(([n,r,t,f,c])=>{let d='';for(let i=0;i<=200;i++){d+=(i?'L':'M')+i+' '+(17-13*Math.sin(2*Math.PI*f*i/200/2.2)).toFixed(1)}
return `<div class="bd ${c}"><b>${n}</b><i>${r}</i><svg viewBox="0 0 200 34" preserveAspectRatio="none"><path d="${d}" fill="none" stroke="var(--ink)" stroke-width="1.2" vector-effect="non-scaling-stroke"/></svg><span class="small">${t}</span></div>`}).join('')}

/* ---------- Parsing CSV ---------- */
function guessGroup(n){n=n.toLowerCase();if(/depres|mdd|pasien|patient/.test(n))return 'Depresi';if(/sehat|healthy|control|kontrol|normal/.test(n)||/(^|[^a-z])h[\s_]?s?\d/.test(n))return 'Sehat';return 'Belum diketahui'}
function guessCond(n){n=n.toLowerCase();if(/(^|[^a-z])ec([^a-z]|$)|eyesclosed|eyes.closed|mata.?tertutup/.test(n))return 'Mata tertutup';if(/(^|[^a-z])eo([^a-z]|$)|eyesopen|eyes.open|mata.?terbuka/.test(n))return 'Mata terbuka';if(/s\d{3}r02\.edf$/.test(n))return 'Mata tertutup';if(/s\d{3}r01\.edf$/.test(n))return 'Mata terbuka';if(/task|p300|oddball/.test(n))return 'Tugas';return '–'}
const STD1020=new Set('FP1 FPZ FP2 AF7 AF3 AFZ AF4 AF8 F7 F5 F3 F1 FZ F2 F4 F6 F8 FT7 FC5 FC3 FC1 FCZ FC2 FC4 FC6 FT8 T3 T7 C5 C3 C1 CZ C2 C4 C6 T4 T8 TP7 CP5 CP3 CP1 CPZ CP2 CP4 CP6 TP8 T5 P7 P5 P3 P1 PZ P2 P4 P6 P8 T6 PO7 PO3 POZ PO4 PO8 O1 OZ O2'.split(' '));
function cleanCh(l){return l.replace(/\.+$/,'').replace(/^EEG[\s_-]*/i,'').replace(/[-_\s](LE|RE|REF|A1|A2|AVG|M1|M2|CZ)$/i,'').trim()}
function parseEDF(buf,name){
  const u8=new Uint8Array(buf),S=(o,l)=>String.fromCharCode(...u8.subarray(o,o+l)).trim();
  if(buf.byteLength<256)throw Error('file EDF terlalu kecil');
  const hb=+S(184,8),ns=+S(252,4),dur=+S(244,8);let nr=+S(236,8);
  if(!(ns>0)||!(dur>0))throw Error('header EDF tidak valid');
  const F=(off,len)=>Array.from({length:ns},(_,i)=>S(256+off*ns+i*len,len));
  const lab=F(0,16),dim=F(96,8),pmin=F(104,8).map(Number),pmax=F(112,8).map(Number),dmin=F(120,8).map(Number),dmax=F(128,8).map(Number),nsamp=F(216,8).map(Number);
  const bps=u8[0]===255?3:2; /* BDF (BioSemi) = 24-bit, EDF = 16-bit */
  const rec=nsamp.reduce((a,b)=>a+b,0);if(!(nr>0))nr=Math.floor((buf.byteLength-hb)/(rec*bps));
  nr=Math.min(nr,Math.floor((buf.byteLength-hb)/(rec*bps)));
  const dv=new DataView(buf,hb);const cnt={};nsamp.forEach((n,i)=>{if(!/annotation/i.test(lab[i]))cnt[n]=(cnt[n]||0)+1});
  const nMain=+Object.keys(cnt).sort((a,b)=>cnt[b]-cnt[a])[0];const fs=nMain/dur;
  let idx=nsamp.map((n,i)=>i).filter(i=>nsamp[i]===nMain&&!/annotation/i.test(lab[i]));
  const std=idx.filter(i=>STD1020.has(cleanCh(lab[i]).toUpperCase()));if(std.length>=4)idx=std;
  const offs=[];let o=0;nsamp.forEach(n=>{offs.push(o);o+=n});
  const data=idx.map(i=>{const x=new Float64Array(nr*nMain),g=(pmax[i]-pmin[i])/(dmax[i]-dmin[i]||1);
    const d=dim[i].toLowerCase(),sc=d==='v'?1e6:d==='mv'?1e3:d==='nv'?1e-3:1;
    const rd=bps===2?(p=>dv.getInt16(p,true)):(p=>{const v=dv.getUint8(p)|dv.getUint8(p+1)<<8|dv.getInt8(p+2)<<16;return v});
    for(let r=0;r<nr;r++){const base=(r*rec+offs[i])*bps;for(let k=0;k<nMain;k++)x[r*nMain+k]=((rd(base+bps*k)-dmin[i])*g+pmin[i])*sc}return x});
  return {name,fs,ch:idx.map(i=>cleanCh(lab[i])),data,dur:nr*dur};
}
function preSettings(){const r=document.getElementById('ref'),t=document.getElementById('thr'),l=document.getElementById('line');return {ref:r?r.value:'asli',thr:t?Math.max(0,+t.value||0):100,line:l?l.value:'1'}}
/* Deteksi garis spektral: spektrum resolusi tinggi (segmen ±8 dtk, Δf ≈ 0,125 Hz) dirata-rata semua kanal.
   Sebuah frekuensi dianggap derau pita sempit bila (a) dayanya ≥ 8× median sekitarnya (0,5–2 Hz di kiri-kanan),
   (b) merupakan puncak lokal, dan (c) lebar setengah-dayanya ≤ 0,4 Hz. Ritme otak (alpha/theta) jauh lebih lebar. */
function detectLines(data,fs){const n=data[0].length;let L=1;while(L<8*fs)L<<=1;if(L>n)return [];
  const S=data.map(x=>welch(x,fs,L)),df=S[0].df,nb=S[0].P.length,P=new Float64Array(nb);S.forEach(s=>s.P.forEach((v,k)=>P[k]+=v/S.length));
  const out=[];const k0=Math.ceil(1/df),k1=Math.min(nb-2,Math.floor(45/df)),r1=Math.round(0.5/df),r2=Math.round(2/df);
  for(let k=k0;k<=k1;k++){if(!(P[k]>=P[k-1]&&P[k]>=P[k+1]))continue;const nbh=[];for(let j=k-r2;j<=k+r2;j++)if(Math.abs(j-k)>r1&&j>0&&j<nb)nbh.push(P[j]);nbh.sort((a,b)=>a-b);
    const r=P[k]/nbh[nbh.length>>1];if(r<8)continue;let w=0;for(let j=k;j<nb&&P[j]>P[k]/2;j++)w++;for(let j=k-1;j>0&&P[j]>P[k]/2;j--)w++;
    if(w*df<=0.4)out.push({f:k*df,r})}
  return out.filter(a=>!out.some(b=>b!==a&&Math.abs(b.f-a.f)<0.5&&b.r>a.r))}
/* Interpolasi spektrum (Leske & Dalal, 2019): bin dalam f0 ± 1 Hz diganti interpolasi linear log-daya antara f0 − 1,5 Hz dan f0 + 1,5 Hz */
function cleanLines(S,lines){if(!lines.length)return;const df=S.df,P=S.P;
  for(const {f} of lines){const kA=Math.max(1,Math.floor((f-1.5)/df)),kB=Math.min(P.length-1,Math.ceil((f+1.5)/df));if(kB-kA<2)continue;
    const la=Math.log(P[kA]),lb=Math.log(P[kB]);for(let k=kA+1;k<kB;k++)P[k]=Math.exp(la+(lb-la)*(k-kA)/(kB-kA))}}
/* Sidik jari isi data untuk mendeteksi file duplikat (FNV-1a atas sampel kanal pertama) */
function dataHash(data){let h=2166136261;const x=data[0],st=Math.max(1,Math.floor(x.length/4096));for(let i=0;i<x.length;i+=st){const v=Math.round(x[i]*1000);h^=v&0xffff;h=Math.imul(h,16777619);h^=v>>>16;h=Math.imul(h,16777619)}return data.length+':'+x.length+':'+(h>>>0).toString(16)}
/* Pra-proses: (1) re-referensi opsional ke rata-rata kanal (CAR); (2) sinyal dipotong segmen 2 dtk (tumpang-tindih 50%);
   segmen ditolak bila pada kanal mana pun |x − tren linear| melebihi ambang; (3) Welch PSD hanya dari segmen yang diterima. */
function preprocess(o,P){
  const n=o.data[0].length,nc=o.data.length;
  if(P.ref==='car'&&nc>=4){const avg=new Float64Array(n);for(const x of o.data)for(let i=0;i<n;i++)avg[i]+=x[i]/nc;for(const x of o.data)for(let i=0;i<n;i++)x[i]-=avg[i]}
  const L=segLen(o.fs,n),all=[];for(let s=0;s+L<=n;s+=L/2)all.push(s);
  const tm=(L-1)/2;let stt=0;for(let i=0;i<L;i++)stt+=(i-tm)**2;
  const amp=(x,s)=>{let xm=0;for(let i=0;i<L;i++)xm+=x[s+i];xm/=L;let sxt=0;for(let i=0;i<L;i++)sxt+=(i-tm)*(x[s+i]-xm);const b=sxt/stt;let mx=0;for(let i=0;i<L;i++){const v=Math.abs(x[s+i]-xm-b*(i-tm));if(v>mx)mx=v}return mx};
  let keep=all;if(P.thr>0)keep=all.filter(s=>o.data.every(x=>amp(x,s)<=P.thr));
  o.rejFail=false;if(keep.length<3){keep=all;o.rejFail=P.thr>0}
  const ks=new Set(keep);o.bad=all.filter(s=>!ks.has(s));o.L=L;o.nSeg=all.length;o.nKeep=keep.length;
  o.S=o.data.map(x=>welch(x,o.fs,L,keep));
  o.lines=detectLines(o.data,o.fs);o.lineFix=P.line==='1'&&o.lines.length>0;if(o.lineFix)o.S.forEach(s=>cleanLines(s,o.lines));
}
function finalize(o){o.group=o.group||guessGroup(o.name);o.cond=guessCond(o.name);const P=preSettings();o.pre=P.ref+'|'+P.thr+'|'+P.line;o.hash=dataHash(o.data);preprocess(o,P);o.raw=o.data.map(x=>Float32Array.from(x.subarray(0,Math.min(x.length,Math.round(60*o.fs)))));o.dur=o.data[0].length/o.fs;delete o.data;return o}
function parseCSV(text,name){
  const lines=text.split(/\r?\n/).filter(l=>l.trim());if(lines.length<10)throw Error('baris data terlalu sedikit');
  const first=lines[0];const sep=first.includes('\t')?'\t':(first.split(';').length>first.split(',').length?';':',');
  const num=v=>{v=v.trim();if(sep===';')v=v.replace(',','.');return v===''?NaN:Number(v)};
  let head=first.split(sep).map(s=>s.trim().replace(/^"|"$/g,''));let start=1;
  if(head.every(h=>Number.isFinite(num(h)))){head=head.map((_,i)=>'Ch'+(i+1));start=0}
  const ti=head.findIndex(h=>/^(time|waktu|t|timestamp|times?_?s|detik|sec)$/i.test(h));
  const cols=head.map(()=>[]);
  for(let i=start;i<lines.length;i++){const p=lines[i].split(sep);if(p.length<head.length)continue;for(let k=0;k<head.length;k++)cols[k].push(num(p[k]))}
  let fs=+$('#fs').value||256;
  if(ti>=0){const t=cols[ti],dd=[];for(let i=1;i<Math.min(t.length,2000);i++)dd.push(t[i]-t[i-1]);dd.sort((a,b)=>a-b);const m=dd[dd.length>>1];if(m>0){fs=1/m;if(m>0.5)fs=1000/m;fs=Math.round(fs*100)/100}}
  const ch=[],data=[];head.forEach((h,k)=>{if(k===ti)return;const c=cols[k];const ok=c.filter(Number.isFinite).length;if(ok<c.length*0.9)return;
    let mean=0,n=0;for(const v of c)if(Number.isFinite(v)){mean+=v;n++}mean/=n;ch.push(h);data.push(Float64Array.from(c,v=>Number.isFinite(v)?v:mean))});
  if(!ch.length)throw Error('tidak ada kolom kanal numerik');
  return {name,fs,ch,data};
}

/* ---------- DSP ---------- */
function fft(re,im){const n=re.length;for(let i=1,j=0;i<n;i++){let b=n>>1;for(;j&b;b>>=1)j^=b;j^=b;if(i<j){[re[i],re[j]]=[re[j],re[i]];[im[i],im[j]]=[im[j],im[i]]}}
  for(let len=2;len<=n;len<<=1){const a=-2*Math.PI/len,wr=Math.cos(a),wi=Math.sin(a);for(let i=0;i<n;i+=len){let cr=1,ci=0;for(let j=0;j<len/2;j++){const ur=re[i+j],ui=im[i+j],k=i+j+len/2,vr=re[k]*cr-im[k]*ci,vi=re[k]*ci+im[k]*cr;re[i+j]=ur+vr;im[i+j]=ui+vi;re[k]=ur-vr;im[k]=ui-vi;const t=cr*wr-ci*wi;ci=cr*wi+ci*wr;cr=t}}}}
/* Panjang segmen: pangkat 2 terkecil ≥ 2·fs (≈2 detik; 512 sampel pada 256 Hz → resolusi 0,5 Hz) */
function segLen(fs,n){let L=1;while(L<2*fs)L<<=1;if(L>n){L=1;while(L*2<=n)L<<=1}return L}
function welch(x,fs,L,starts){L=L||segLen(fs,x.length);if(!starts){starts=[];for(let s=0;s+L<=x.length;s+=L/2)starts.push(s)}
  /* Hann periodik (sama dengan scipy.signal.welch / MNE) */
  const w=new Float64Array(L);let U=0;for(let i=0;i<L;i++){w[i]=0.5-0.5*Math.cos(2*Math.PI*i/L);U+=w[i]*w[i]}
  const P=new Float64Array(L/2+1);let K=0;const re=new Float64Array(L),im=new Float64Array(L);
  for(const s of starts){let m=0;for(let i=0;i<L;i++)m+=x[s+i];m/=L;for(let i=0;i<L;i++){re[i]=(x[s+i]-m)*w[i];im[i]=0}fft(re,im);
    for(let k=0;k<=L/2;k++)P[k]+=(re[k]*re[k]+im[k]*im[k])*((k===0||k===L/2)?1:2)/(fs*U);K++}
  for(let k=0;k<P.length;k++)P[k]/=K;return {P,df:fs/L}}
const bandP=(S,a,b)=>{let s=0;for(let k=0;k<S.P.length;k++){const f=k*S.df;if(f>=a&&f<b)s+=S.P[k]}return s*S.df};

/* ---------- Statistik ---------- */
function lgam(x){const c=[76.18009172947146,-86.50532032941677,24.01409824083091,-1.231739572450155,.1208650973866179e-2,-.5395239384953e-5];let y=x,t=x+5.5;t-=(x+.5)*Math.log(t);let s=1.000000000190015;for(const v of c)s+=v/++y;return -t+Math.log(2.5066282746310005*s/x)}
function betacf(a,b,x){let qab=a+b,qap=a+1,qam=a-1,c=1,d=1-qab*x/qap;if(Math.abs(d)<1e-30)d=1e-30;d=1/d;let h=d;for(let m=1;m<200;m++){let m2=2*m,aa=m*(b-m)*x/((qam+m2)*(a+m2));d=1+aa*d;if(Math.abs(d)<1e-30)d=1e-30;c=1+aa/c;if(Math.abs(c)<1e-30)c=1e-30;d=1/d;h*=d*c;aa=-(a+m)*(qab+m)*x/((a+m2)*(qap+m2));d=1+aa*d;if(Math.abs(d)<1e-30)d=1e-30;c=1+aa/c;if(Math.abs(c)<1e-30)c=1e-30;d=1/d;const del=d*c;h*=del;if(Math.abs(del-1)<3e-12)break}return h}
function ibeta(a,b,x){if(x<=0)return 0;if(x>=1)return 1;const bt=Math.exp(lgam(a+b)-lgam(a)-lgam(b)+a*Math.log(x)+b*Math.log(1-x));return x<(a+1)/(a+b+2)?bt*betacf(a,b,x)/a:1-bt*betacf(b,a,1-x)/b}
const mean=a=>a.reduce((s,v)=>s+v,0)/a.length;const sd=a=>{const m=mean(a);return Math.sqrt(a.reduce((s,v)=>s+(v-m)**2,0)/(a.length-1))};
function ttest(a,b){a=a.filter(Number.isFinite);b=b.filter(Number.isFinite);if(a.length<2||b.length<2)return {p:NaN,d:NaN,t:NaN};
  const ma=mean(a),mb=mean(b),va=sd(a)**2,vb=sd(b)**2,se=Math.sqrt(va/a.length+vb/b.length),t=(mb-ma)/se;
  const df=(va/a.length+vb/b.length)**2/((va/a.length)**2/(a.length-1)+(vb/b.length)**2/(b.length-1));
  const p=ibeta(df/2,.5,df/(df+t*t));const sp=Math.sqrt(((a.length-1)*va+(b.length-1)*vb)/(a.length+b.length-2));
  const tc=tinv(0.05,df);return {t,df,p,d:(mb-ma)/sp,diff:mb-ma,lo:mb-ma-tc*se,hi:mb-ma+tc*se}}
/* t kritis dua sisi: cari t dengan P(|T|>t)=p (bisection pada fungsi beta tak lengkap) */
function tinv(p,df){let lo=0,hi=1e3;for(let i=0;i<100;i++){const m=(lo+hi)/2;if(ibeta(df/2,.5,df/(df+m*m))>p)lo=m;else hi=m}return (lo+hi)/2}
/* CDF normal baku (erfc, Numerical Recipes, galat < 1,2e-7) */
function ncdf(z){const x=Math.abs(z)/Math.SQRT2,t=1/(1+0.5*x);const r=t*Math.exp(-x*x-1.26551223+t*(1.00002368+t*(0.37409196+t*(0.09678418+t*(-0.18628806+t*(0.27886807+t*(-1.13520398+t*(1.48851587+t*(-0.82215223+t*0.17087277)))))))));return z>=0?1-r/2:r/2}
/* Mann–Whitney U, aproksimasi normal + koreksi ties + koreksi kontinuitas */
function mannw(a,b){a=a.filter(Number.isFinite);b=b.filter(Number.isFinite);const n1=a.length,n2=b.length,n=n1+n2;if(n1<2||n2<2)return {U:NaN,p:NaN};
  const v=[...a.map(x=>[x,0]),...b.map(x=>[x,1])].sort((x,y)=>x[0]-y[0]);let R1=0,tie=0;
  for(let i=0;i<n;){let j=i;while(j+1<n&&v[j+1][0]===v[i][0])j++;const r=(i+j)/2+1,t=j-i+1;tie+=t*t*t-t;for(let k=i;k<=j;k++)if(v[k][1]===0)R1+=r;i=j+1}
  const U=R1-n1*(n1+1)/2,mu=n1*n2/2,sg=Math.sqrt(n1*n2/12*((n+1)-tie/(n*(n-1))));if(!(sg>0))return {U,p:1};
  const z=(Math.abs(U-mu)-0.5)/sg;return {U,p:Math.min(1,2*(1-ncdf(Math.max(0,z)))),rb:1-2*U/(n1*n2)}}
/* Benjamini–Hochberg: ubah daftar p menjadi q (FDR) */
function bh(ps){const idx=ps.map((p,i)=>[p,i]).filter(x=>Number.isFinite(x[0])).sort((x,y)=>x[0]-y[0]);const m=idx.length,q=ps.map(()=>NaN);let prev=1;
  for(let k=m-1;k>=0;k--){const v=Math.min(prev,idx[k][0]*m/(k+1));q[idx[k][1]]=v;prev=v}return q}

/* ---------- File handling ---------- */
function renderFiles(){
  $('#run').disabled=!files.length;$('#clear').disabled=!files.length;
  if(!files.length){$('#files').innerHTML='';return}
  const c={Sehat:0,Depresi:0,'Belum diketahui':0};files.forEach(f=>c[f.group]++);
  const conds=new Set(files.map(f=>f.cond).filter(c=>c!=='–'));
  const warn=conds.size>1?`<p class="msg err">File berisi kondisi rekaman campuran (${[...conds].join(', ')}). Alpha jauh lebih besar saat mata tertutup, jadi jangan dicampur. <button class="btn ghost" id="onlyEC" style="min-height:36px">Pakai hanya mata tertutup</button></p>`:'';
  const P=preSettings(),cur=P.ref+'|'+P.thr+'|'+P.line,stale=files.filter(f=>f.pre!==cur).length;
  const seen={},dup=[];files.forEach((f,i)=>{if(seen[f.hash]!=null)dup.push([files[seen[f.hash]].name,f.name,i]);else seen[f.hash]=i});
  const warn3=dup.length?`<p class="msg err">Isi file identik (duplikat): ${dup.map(d=>esc(d[1])+' = '+esc(d[0])).join('; ')}. Subjek yang sama tidak boleh dihitung dua kali. <button class="btn ghost" id="dedup" style="min-height:36px">Buang duplikat</button></p>`:'';
  const warn2=stale?`<p class="msg err">${stale} file dimuat dengan pengaturan pra-proses yang berbeda dari pengaturan sekarang. Agar adil, hapus lalu muat ulang semua file.</p>`:'';
  $('#files').innerHTML=warn+warn3+warn2+`<p class="small"><b>${files.length} file</b> · <span class="H">${c.Sehat} sehat</span> · <span class="D">${c.Depresi} depresi</span> · ${c['Belum diketahui']} belum diketahui</p>
  <div class="scroll" style="max-height:340px;overflow:auto;border:1px solid var(--line);border-radius:10px;background:var(--paper)"><table class="stack"><thead><tr><th>File</th><th class="n">Fs (Hz)</th><th class="n">Durasi (s)</th><th>Kondisi</th><th class="n">Segmen dipakai</th><th>Derau pita sempit</th><th>Kanal</th><th>Kelompok</th><th></th></tr></thead><tbody>${files.map((f,i)=>`<tr><td>${esc(f.name)}</td><td class="n">${fmt(f.fs,0)}</td><td class="n">${fmt(f.dur,1)}</td><td class="small">${f.cond}</td><td class="n small"${f.rejFail||f.nKeep<0.5*f.nSeg?' style="color:var(--d)"':''}>${f.nKeep}/${f.nSeg}${f.rejFail?' (artefak berat: semua dipakai)':''}</td><td class="small"${f.lines.length?' style="color:var(--d)"':''}>${f.lines.length?f.lines.map(l=>fmt(l.f,2)+' Hz').join(', ')+(f.lineFix?' · dihapus':' · dibiarkan'):'–'}</td><td class="small">${esc(f.ch.join(', '))}</td><td><select data-i="${i}" aria-label="Kelompok ${esc(f.name)}">${['Sehat','Depresi','Belum diketahui'].map(g=>`<option${g===f.group?' selected':''}>${g}</option>`).join('')}</select></td><td><button class="btn ghost" style="min-height:36px;padding:0 10px" data-x="${i}" aria-label="Hapus">✕</button></td></tr>`).join('')}</tbody></table></div>`;
}
['ref','thr','line'].forEach(id=>$('#'+id).addEventListener('change',()=>renderFiles()));
$('#files').addEventListener('change',e=>{if(e.target.dataset.i!=null){files[+e.target.dataset.i].group=e.target.value;renderFiles()}});
$('#files').addEventListener('click',e=>{if(e.target.id==='dedup'){const seen=new Set();const n0=files.length;files=files.filter(f=>{if(seen.has(f.hash))return false;seen.add(f.hash);return true});renderFiles();setMsg(`${n0-files.length} file duplikat dibuang.`);return}if(e.target.id==='onlyEC'){files=files.filter(f=>f.cond==='Mata tertutup');renderFiles();setMsg('Hanya file mata tertutup yang dipakai.');return}const x=e.target.closest('[data-x]');if(x){files.splice(+x.dataset.x,1);renderFiles()}});
function setMsg(t,err){$('#msg').className='msg'+(err?' err':'');$('#msg').innerHTML=t}
function prog(v){const p=$('#prog');p.style.display=v==null?'none':'block';p.firstChild.style.width=(v||0)*100+'%'}
async function addFiles(list){
  const errs=[];let i=0;prog(0);
  for(const f of list){try{const o=finalize(/\.(edf|rec)$/i.test(f.name)?parseEDF(await f.arrayBuffer(),f.name):parseCSV(await f.text(),f.name));files=files.filter(x=>x.name!==o.name);files.push(o)}catch(e){errs.push(esc(f.name)+': '+esc(e.message))}prog(++i/list.length);await new Promise(r=>setTimeout(r,0))}
  prog(null);files.sort((a,b)=>a.name.localeCompare(b.name));renderFiles();
  setMsg(errs.length?'Gagal dibaca: '+errs.join('; '):`${list.length} file dimuat.`,errs.length);
  if(typeof model!=='undefined'&&model&&files.length&&files.every(f=>f.group==='Belum diketahui')){try{analyze();setMsg(`${list.length} file dimuat dan langsung dideteksi — lihat Hasil.`)}catch(e){setMsg('Terjadi galat: '+esc(e.message),true)}}
}
$('#inp').addEventListener('change',e=>{const L=[...e.target.files];e.target.value='';const ok=L.filter(f=>/\.(csv|txt|tsv|edf|rec)$/i.test(f.name)),bad=L.filter(f=>!ok.includes(f));
  if(!ok.length){setMsg('Format tidak didukung: '+esc(bad.map(f=>f.name).join(', '))+'. Gunakan .csv atau .edf.',true);return}
  setMsg('Membaca '+ok.length+' file…');addFiles(ok).then(()=>{if(bad.length)setMsg($('#msg').innerHTML+' Dilewati (format tidak didukung): '+esc(bad.map(f=>f.name).join(', ')),true)})});
const dz=$('#drop');['dragenter','dragover'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.add('on')}));
['dragleave','drop'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.remove('on')}));
dz.addEventListener('drop',e=>addFiles([...e.dataTransfer.files].filter(f=>/\.(csv|txt|tsv|edf|rec)$/i.test(f.name))));
$('#demo').addEventListener('click',async()=>{prog(0);const L=sampleSet();let i=0;
  for(const s of L){const g=genSubject(s.group,s.seed);files=files.filter(x=>x.name!==s.name);files.push(finalize({name:s.name,fs:g.fs,ch:g.ch,data:g.data,group:s.hidden?'Belum diketahui':s.group,synthetic:true}));prog(++i/L.length);if(i%4===0)await new Promise(r=>setTimeout(r,0))}
  prog(null);files.sort((a,b)=>a.name.localeCompare(b.name));renderFiles();setMsg('Dataset contoh dimuat: 10 sehat, 10 depresi, 2 file uji tanpa label. <b>Data ini sintetis</b> — perbedaan kelompoknya sengaja dibangkitkan, jadi hanya untuk memeriksa alur kerja. Tekan <b>Jalankan analisis</b>.');});
$('#clear').addEventListener('click',()=>{files=[];renderFiles();setMsg('');$('#res').innerHTML='<div class="empty">Belum ada hasil.</div>'});

/* ---------- Analisis ---------- */
/* [kunci, label, satuan, desimal, transformasi uji] — 'ln' = diuji dalam skala logaritma natural karena datanya miring ke kanan */
const FEAT=[['thRel','Theta relatif','%',1,''],['alRel','Alpha relatif','%',1,''],['thAbs','Theta absolut','µV²',2,'ln'],['alAbs','Alpha absolut','µV²',2,'ln'],['tar','Rasio θ/α','',2,'ln'],['faa','Asimetri alpha frontal (FAA)','',3,''],['paf','Frekuensi puncak alpha (PAF)','Hz',2,''],['cog','Frekuensi pusat alpha (CoG)','Hz',2,'']];
const MKEYS=['thRel','alRel','ltar','faa','paf','cog','lthAbs','lalAbs','thRel_F','alRel_F','thRel_C','alRel_C','thRel_P','alRel_P','thRel_O','alRel_O'];
const MLAB={thRel:'Theta relatif',alRel:'Alpha relatif',ltar:'ln rasio θ/α',faa:'FAA',paf:'PAF',cog:'CoG alpha',lthAbs:'ln theta absolut',lalAbs:'ln alpha absolut',thRel_F:'Theta rel. frontal',alRel_F:'Alpha rel. frontal',thRel_C:'Theta rel. sentral',alRel_C:'Alpha rel. sentral',thRel_P:'Theta rel. parietal',alRel_P:'Alpha rel. parietal',thRel_O:'Theta rel. oksipital',alRel_O:'Alpha rel. oksipital'};
/* Area: Fp dipisah dari frontal karena paling terkontaminasi gerak mata */
const region=c=>{c=c.toUpperCase();if(/^FP/.test(c))return 'Fp';if(/^O/.test(c))return 'O';if(/^(PO|P|T5|T6)/.test(c))return 'P';if(/^(FC|FT|CP|TP|C|T3|T4|T7|T8)/.test(c))return 'C';if(/^(AF|F)/.test(c))return 'F';return null};
function bandsNow(){const t1=+$('#t1').value,t2=+$('#t2').value,a1=+$('#a1').value,a2=+$('#a2').value,[o1,o2]=$('#tot').value.split(/[-–]/).map(Number);return {t1,t2,a1,a2,o1,o2}}
function featurize(f,B){
  const S=f.S,per={};
  f.ch.forEach((c,k)=>{const tot=bandP(S[k],B.o1,B.o2),th=bandP(S[k],B.t1,B.t2),al=bandP(S[k],B.a1,B.a2);per[c.toUpperCase()]={th,al,thRel:100*th/tot,alRel:100*al/tot,r:region(c)}});
  const pv=Object.values(per),pg=pv.filter(v=>v.r!=='Fp'),base=pg.length?pg:pv,m=k=>mean(base.map(v=>v[k]));
  const F3=per.F3,F4=per.F4,faa=F3&&F4?Math.log(F4.al)-Math.log(F3.al):NaN;
  /* PAF & CoG dari rata-rata spektrum kanal posterior (O/P); bila tidak ada, semua kanal non-Fp */
  let post=f.ch.map((c,k)=>/^(O|P|PO)/i.test(c)?k:-1).filter(k=>k>=0);if(!post.length)post=f.ch.map((c,k)=>region(c)==='Fp'?-1:k).filter(k=>k>=0);if(!post.length)post=f.ch.map((_,k)=>k);
  const df=S[0].df,nb=S[0].P.length,ap=b=>mean(post.map(k=>S[k].P[b]));
  const b0=Math.ceil(7/df),b1=Math.floor(13/df);let bi=-1,bv=-1,sw=0,sp=0;
  for(let b=b0;b<=b1&&b<nb;b++){const v=ap(b);if(v>bv){bv=v;bi=b}sw+=v;sp+=v*b*df}
  /* Puncak sejati harus lebih tinggi dari kedua tetangganya; posisinya dihaluskan dengan interpolasi parabola */
  let paf=NaN;if(bi>b0&&bi<b1){const a=ap(bi-1),c=ap(bi+1),den=a-2*bv+c;const dl=den<0?0.5*(a-c)/den:0;paf=(bi+dl)*df}
  const cog=sw>0?sp/sw:NaN;
  const spec=[];for(let b=0;b<nb;b++){const fr=b*df;if(fr>=1&&fr<=30)spec.push([fr,mean(S.map(s=>s.P[b]))])}
  /* Indeks roll-off frekuensi rendah: log10 P(1 Hz)/P(3 Hz). Beda sistematis antarkelompok = tanda pengaturan filter perekaman berbeda */
  const pAt=fr=>{const b=Math.round(fr/df);return b<nb?mean(S.map(s=>s.P[b])):NaN};const lf=Math.log10(pAt(1)/pAt(3));
  const o={name:f.name,group:f.group,per,spec,lf,thRel:m('thRel'),alRel:m('alRel'),thAbs:m('th'),alAbs:m('al'),tar:m('th')/m('al'),faa,paf,cog,rej:f.nSeg?1-f.nKeep/f.nSeg:0};
  o.lthAbs=Math.log(o.thAbs);o.lalAbs=Math.log(o.alAbs);o.ltar=Math.log(o.tar);
  ['F','C','P','O'].forEach(r=>{const L=pv.filter(v=>v.r===r);o['thRel_'+r]=L.length?mean(L.map(v=>v.thRel)):o.thRel;o['alRel_'+r]=L.length?mean(L.map(v=>v.alRel)):o.alRel});
  o.fp=f.ch.length+':'+o.thAbs.toPrecision(7)+':'+o.alAbs.toPrecision(7);
  return o;
}
/* ---------- Model deteksi ----------
   Regresi logistik ber-regularisasi L2 (intercept tidak dipenalti), dilatih dengan Newton–Raphson (IRLS).
   Fitur distandardisasi (z-score) memakai rata-rata & SD data latih; nilai hilang diisi rata-rata data latih (z = 0).
   λ dipilih dengan validasi silang 5-lipat berstrata pada data latih (log-loss terkecil).
   Kinerja diukur dengan leave-one-out BERSARANG: tiap subjek diprediksi oleh model (termasuk pemilihan λ & z-score)
   yang dilatih tanpa subjek itu. */
const sigm=z=>1/(1+Math.exp(-z));
const LAMS=[0.3,1,3,10,30,100];
function solve(A,b){const n=b.length;A=A.map(r=>Array.from(r));b=Array.from(b);
  for(let c=0;c<n;c++){let p=c;for(let r=c+1;r<n;r++)if(Math.abs(A[r][c])>Math.abs(A[p][c]))p=r;[A[c],A[p]]=[A[p],A[c]];[b[c],b[p]]=[b[p],b[c]];
    const d=A[c][c]||1e-12;for(let r=c+1;r<n;r++){const f=A[r][c]/d;if(!f)continue;for(let k=c;k<n;k++)A[r][k]-=f*A[c][k];b[r]-=f*b[c]}}
  const x=new Array(n).fill(0);for(let r=n-1;r>=0;r--){let s=b[r];for(let k=r+1;k<n;k++)s-=A[r][k]*x[k];x[r]=s/(A[r][r]||1e-12)}return x}
function trainLR(X,y,lam){const n=X.length,d=X[0].length,D=d+1;let w=new Array(d).fill(0),b=0;
  for(let it=0;it<40;it++){const H=Array.from({length:D},()=>new Float64Array(D)),g=new Float64Array(D);
    for(let i=0;i<n;i++){const xi=X[i];let z=b;for(let j=0;j<d;j++)z+=w[j]*xi[j];const p=sigm(z),r=Math.max(p*(1-p),1e-9),e=p-y[i];
      g[0]+=e;H[0][0]+=r;for(let j=0;j<d;j++){const v=xi[j];g[j+1]+=e*v;H[0][j+1]+=r*v;const rv=r*v;for(let k=j;k<d;k++)H[j+1][k+1]+=rv*xi[k]}}
    for(let j=0;j<D;j++)for(let k=0;k<j;k++)H[j][k]=H[k][j];
    for(let j=0;j<d;j++){g[j+1]+=lam*w[j];H[j+1][j+1]+=lam}
    const st=solve(H,g);let mx=0;b-=st[0];mx=Math.abs(st[0]);for(let j=0;j<d;j++){w[j]-=st[j+1];mx=Math.max(mx,Math.abs(st[j+1]))}
    if(mx<1e-7)break}
  return {w,b}}
function fitModel(lab,keys,lam){
  const raw=lab.map(s=>keys.map(k=>s[k]));const mu=keys.map((_,j)=>{const v=raw.map(r=>r[j]).filter(Number.isFinite);return v.length?mean(v):0});
  const sg=keys.map((_,j)=>{const v=raw.map(r=>r[j]).filter(Number.isFinite);return v.length>1?sd(v)||1:1});
  const X=raw.map(r=>r.map((v,j)=>Number.isFinite(v)?(v-mu[j])/sg[j]:0)),y=lab.map(s=>s.group==='Depresi'?1:0);return {keys,mu,sg,lam,...trainLR(X,y,lam)}}
const prob=(M,s)=>{let z=M.b;M.keys.forEach((k,j)=>{const v=s[k];if(Number.isFinite(v))z+=M.w[j]*(v-M.mu[j])/M.sg[j]});return sigm(z)};
const yOf=s=>s.group==='Depresi'?1:0;
function strat(lab,k){const f=lab.map(()=>0);[0,1].forEach(c=>{let i=0;lab.forEach((s,j)=>{if(yOf(s)===c)f[j]=(i++)%k})});return f}
function pickLam(lab,keys){const n1=lab.filter(s=>yOf(s)).length,n0=lab.length-n1,k=Math.min(5,n0,n1);if(k<2)return 1;
  const fo=strat(lab,k);let best=LAMS[0],bl=Infinity;
  for(const lam of LAMS){let ll=0;for(let f=0;f<k;f++){const tr=lab.filter((_,j)=>fo[j]!==f),te=lab.filter((_,j)=>fo[j]===f);const m=fitModel(tr,keys,lam);
      te.forEach(s=>{const p=Math.min(1-1e-9,Math.max(1e-9,prob(m,s)));ll-=yOf(s)?Math.log(p):Math.log(1-p)})}
    if(ll<bl-1e-9){bl=ll;best=lam}}
  return best}
function nestedLOO(lab,keys){return lab.map((s,i)=>{const tr=lab.filter((_,j)=>j!==i);const m=fitModel(tr,keys,pickLam(tr,keys));return prob(m,s)})}
function wilson(k,n){if(!n)return [NaN,NaN];const z=1.959964,p=k/n,d=1+z*z/n,c=(p+z*z/(2*n))/d,h=z*Math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d;return [c-h,c+h]}
function metrics(y,p){const n=y.length;let tp=0,tn=0,fp=0,fn=0;y.forEach((v,i)=>{const q=p[i]>=.5;if(v&&q)tp++;else if(v)fn++;else if(q)fp++;else tn++});
  const P=y.filter(v=>v).length,N=n-P;let auc=0;y.forEach((v,i)=>{if(!v)return;y.forEach((u,j)=>{if(u)return;auc+=p[i]>p[j]?1:p[i]===p[j]?.5:0})});auc/=(P*N)||1;
  const q1=auc/(2-auc),q2=2*auc*auc/(1+auc),se=Math.sqrt((auc*(1-auc)+(P-1)*(q1-auc*auc)+(N-1)*(q2-auc*auc))/((P*N)||1));
  const sens=tp/(P||1),spec=tn/(N||1);
  return {n,tp,tn,fp,fn,acc:(tp+tn)/n,accCI:wilson(tp+tn,n),sens,sensCI:wilson(tp,P),spec,specCI:wilson(tn,N),bal:(sens+spec)/2,auc,aucCI:[Math.max(0,auc-1.96*se),Math.min(1,auc+1.96*se)],ppv:tp/((tp+fp)||1),npv:tn/((tn+fn)||1)}}
/* ROC: titik (1−spesifisitas, sensitivitas) untuk semua ambang */
function roc(y,p){const P=y.filter(v=>v).length,N=y.length-P;const th=[...new Set(p)].sort((a,b)=>b-a);const pts=[[0,0]];
  th.forEach(t=>{let tp=0,fp=0;y.forEach((v,i)=>{if(p[i]>=t){if(v)tp++;else fp++}});pts.push([fp/(N||1),tp/(P||1)])});pts.push([1,1]);return pts}
function buildModel(lab,B){
  const keys=MKEYS.filter(k=>lab.filter(s=>Number.isFinite(s[k])).length>=0.8*lab.length);
  const lam=pickLam(lab,keys);const M={B,...fitModel(lab,keys,lam)};
  const pl=nestedLOO(lab,keys);lab.forEach((s,i)=>s.loo=pl[i]);
  const y=lab.map(yOf),met=metrics(y,pl);
  const ref={};['thRel','alRel','tar','faa','paf','cog','thRel_F','alRel_F','thRel_C','alRel_C','thRel_P','alRel_P','thRel_O','alRel_O'].forEach(k=>{const a=lab.filter(s=>s.group==='Sehat').map(s=>s[k]).filter(Number.isFinite),b=lab.filter(s=>s.group==='Depresi').map(s=>s[k]).filter(Number.isFinite);ref[k]=[mean(a),sd(a),mean(b),sd(b)]});
  const grid=[];for(let x=1;x<=30;x+=0.5)grid.push(x);const itp=(sp,x)=>{for(let j=1;j<sp.length;j++)if(sp[j][0]>=x){const [f0,p0]=sp[j-1],[f1,p1]=sp[j];return Math.log10(p0+(p1-p0)*(x-f0)/((f1-f0)||1))}return NaN};
  const gs=g=>grid.map(x=>mean(lab.filter(s=>s.group===g).map(s=>itp(s.spec,x)).filter(Number.isFinite)));
  M.refSpec={f:grid,h:gs('Sehat'),d:gs('Depresi')};
  return Object.assign(M,{nH:lab.filter(s=>s.group==='Sehat').length,nD:lab.filter(s=>s.group==='Depresi').length,loo:met.acc,met,ref,cv:{y,p:pl.map(v=>+v.toFixed(4))},fps:lab.map(s=>s.fp),date:new Date().toLocaleString('id-ID')});
}
/* Uji permutasi: label diacak N kali, seluruh prosedur (termasuk pemilihan λ) diulang; p = (1 + #akurasi_acak ≥ akurasi_asli)/(N + 1) */
async function permTest(lab,keys,obs,N,onp,stop){let ge=0,done=0;const r=mulberry32(12345);const ys=lab.map(s=>s.group);
  for(let t=0;t<N;t++){if(stop())break;const sh=ys.slice();for(let i=sh.length-1;i>0;i--){const j=Math.floor(r()*(i+1));[sh[i],sh[j]]=[sh[j],sh[i]]}
    const L2=lab.map((s,i)=>Object.assign(Object.create(s),{group:sh[i]}));const pl=nestedLOO(L2,keys);const m=metrics(L2.map(yOf),pl);
    if(m.bal>=obs-1e-12)ge++;done++;onp(done/N);await new Promise(res=>setTimeout(res,0))}
  return {N:done,ge,p:(1+ge)/(1+done)}}
/* MODEL BAWAAN: diisi dengan model yang dilatih dari data EEG asli berlabel (mis. dataset Mumtaz). null = belum ada. */
const BUILTIN=null;
let model=null;try{model=JSON.parse(localStorage.getItem('eegModel2')||'null')}catch(e){}if(!model&&BUILTIN)model=BUILTIN;
function saveModel(){try{model?localStorage.setItem('eegModel2',JSON.stringify(model)):localStorage.removeItem('eegModel2')}catch(e){}renderModel()}
const pct0=v=>fmt(100*v,0)+'%';const ci0=c=>`${fmt(100*c[0],0)}–${fmt(100*c[1],0)}%`;
function renderModel(){
  const mt=model&&model.met;
  $('#mstat').innerHTML=model?`<b>${model===BUILTIN?'Model bawaan aktif':'Model aktif'}</b>: dilatih dari <span class="H">${model.nH} sehat</span> + <span class="D">${model.nD} depresi</span> (${esc(model.date)}). ${mt?`Validasi leave-one-out bersarang: akurasi <b>${pct0(mt.acc)}</b> (95% CI ${ci0(mt.accCI)}), sensitivitas ${pct0(mt.sens)}, spesifisitas ${pct0(mt.spec)}, AUC ${fmt(mt.auc,2)}.`:''} File berlabel “Belum diketahui” akan langsung diberi hasil deteksi.`:'<b>Belum ada model.</b> Unggah file berlabel (minimal 2 sehat + 2 depresi; disarankan seluruh data acuan), lalu jalankan analisis — model dibuat otomatis dan disimpan di browser ini.';
  $('#mdel').disabled=!model||model===BUILTIN;$('#mcopy').disabled=!model}
/* Zona abu-abu 40–60%: probabilitas dekat 50% berarti pola file berada di daerah tumpang-tindih kedua kelompok */
const verdict=p=>p>=.6?['Depresi','--d']:p<=.4?['Sehat','--h']:['Tidak dapat dipastikan','--mute'];
function analyze(){
  const B=bandsNow();if(!(B.t1<B.t2&&B.a1<B.a2&&B.o1<B.o2))return setMsg('Periksa batas pita frekuensi.',true);
  const subj=files.map(f=>featurize(f,B));
  const G=g=>subj.filter(s=>s.group===g),H=G('Sehat'),D=G('Depresi'),U=G('Belum diketahui');
  const comp=H.length>=2&&D.length>=2;let built=false;
  if(comp){model=buildModel([...H,...D],B);built=true;saveModel()}
  let M=model;if(M&&!built){const same=['t1','t2','a1','a2','o1','o2'].every(k=>M.B[k]===B[k]);if(!same){const sub=files.map(f=>featurize(f,M.B));sub.forEach((s,i)=>Object.assign(subj[i],{_m:s}))}}
  U.forEach(s=>{if(!M)return;const src=s._m||s;s.p=prob(M,src);s.leak=M.fps.includes(src.fp)});
  let stats=[],chan=[];
  if(comp){
    stats=FEAT.map(([k,l,u,dp,tr])=>{const a=H.map(s=>s[k]).filter(Number.isFinite),b=D.map(s=>s[k]).filter(Number.isFinite);const T=tr==='ln'?(v=>v.filter(x=>x>0).map(Math.log)):(v=>v);
      const tt=ttest(T(a),T(b)),mw=mannw(a,b);return {k,l,u,dp,tr,mh:mean(a),sh:sd(a),md:mean(b),sdd:sd(b),gh:tr==='ln'?Math.exp(mean(T(a))):NaN,gd:tr==='ln'?Math.exp(mean(T(b))):NaN,...tt,mwp:mw.p,rb:mw.rb}});
    const q=bh(stats.map(s=>s.p)),qm=bh(stats.map(s=>s.mwp));stats.forEach((s,i)=>{s.q=q[i];s.qmw=qm[i]});
    const common=[...new Set(subj.flatMap(s=>Object.keys(s.per)))].filter(c=>subj.every(s=>s.per[c]));
    chan=common.map(c=>({c,th:ttest(H.map(s=>s.per[c].thRel),D.map(s=>s.per[c].thRel)),al:ttest(H.map(s=>s.per[c].alRel),D.map(s=>s.per[c].alRel)),thH:mean(H.map(s=>s.per[c].thRel)),thD:mean(D.map(s=>s.per[c].thRel)),alH:mean(H.map(s=>s.per[c].alRel)),alD:mean(D.map(s=>s.per[c].alRel))}));
    const qc=bh(chan.flatMap(c=>[c.th.p,c.al.p]));chan.forEach((c,i)=>{c.th.q=qc[2*i];c.al.q=qc[2*i+1]})}
  const syn=files.some(f=>f.synthetic),pres=[...new Set(files.map(f=>f.pre))];
  const rejG=g=>{const L=files.filter(f=>f.group===g);return L.length?mean(L.map(f=>f.nSeg?1-f.nKeep/f.nSeg:0)):NaN};
  const lnG=g=>files.filter(f=>f.group===g&&f.lines.length).length,dupN=files.length-new Set(files.map(f=>f.hash)).size;
  const lfT=comp?mannw(H.map(s=>s.lf),D.map(s=>s.lf)):null,lfM=comp?[mean(H.map(s=>s.lf).filter(Number.isFinite)),mean(D.map(s=>s.lf).filter(Number.isFinite))]:null;
  const pre={lfT,lfM,set:pres,rejH:rejG('Sehat'),rejD:rejG('Depresi'),rejT:comp?ttest(H.map(s=>s.rej),D.map(s=>s.rej)):null,lnH:lnG('Sehat'),lnD:lnG('Depresi'),lnFix:files.some(f=>f.lineFix),dupN};
  last={subj,H,D,U,stats,chan,comp,M,built,band:B,syn,pre};render(last);location.hash='hasil';
}
$('#run').addEventListener('click',()=>{setMsg('Menghitung…');setTimeout(()=>{try{analyze();setMsg('Analisis selesai — hasil ada di tab <a href="#hasil">Hasil</a>.')}catch(e){setMsg('Terjadi galat: '+esc(e.message),true)}},20)});
$('#mdel').addEventListener('click',()=>{model=null;saveModel();if(BUILTIN){model=BUILTIN;renderModel()}});
$('#mcopy').addEventListener('click',async e=>{const t=JSON.stringify(model);try{await navigator.clipboard.writeText(t);e.target.textContent='Tersalin ✓';setTimeout(()=>e.target.textContent='Salin model',1600)}catch(err){$('#mtxt').style.display='block';$('#mtxt').value=t;$('#mtxt').select()}});
$('#mimp').addEventListener('click',()=>{const ta=$('#mtxt');if(ta.style.display!=='block'||!ta.value.trim()){ta.style.display='block';ta.value='';ta.placeholder='Tempel teks model di sini, lalu tekan “Impor model” lagi';ta.focus();return}
  try{const m=JSON.parse(ta.value);if(!m.keys||!m.w||!m.mu)throw 0;model=m;saveModel();ta.style.display='none';setMsg('Model berhasil diimpor.')}catch(e){setMsg('Teks model tidak valid.',true)}});
renderModel();

/* ---------- Render hasil ---------- */
const REG=[['F','Frontal'],['C','Sentral'],['P','Parietal'],['O','Oksipital']];
function fileBlocks(R){
  const M=R.M;const feats=[['thRel','Theta relatif (%)',1],['alRel','Alpha relatif (%)',1],['tar','Rasio θ/α',2],['faa','FAA',2],['paf','Puncak alpha (Hz)',2],['cog','Pusat alpha CoG (Hz)',2]];
  const hasRef=k=>M&&M.ref&&M.ref[k];
  let h=`<h3 style="margin-top:0">${M?'Hasil deteksi per file':'Profil sinyal per file'}</h3>`;
  if(M)h+=`<p class="small mute">Model: ${M.nH} sehat + ${M.nD} depresi · akurasi leave-one-out ${fmt(100*M.loo,0)}% · regresi logistik pada ${M.keys.length} fitur alpha/theta. Putusan “Tidak dapat dipastikan” bila probabilitas 40–60%.</p>`;
  h+=R.U.map((s,i)=>{const src=s._m||s;const [v,c]=M?verdict(s.p):['','--line'];
   const head=M?`<div class="vv" style="color:var(${c})">${v}</div>
    <div class="pbar"><b style="left:${100*s.p}%"></b></div><div class="small" style="display:flex;justify-content:space-between;gap:8px"><span class="H">Sehat</span><span>Probabilitas pola depresi <b>${fmt(100*s.p,0)}%</b></span><span class="D">Depresi</span></div>
    ${s.leak?'<p class="msg err small">File ini ikut dipakai melatih model, jadi hasilnya tidak valid sebagai uji.</p>':''}`:'';
   const tbl=`<table class="small" style="margin-top:10px"><thead><tr><th>Fitur</th><th class="n">File ini</th>${M?'<th class="n H">Acuan sehat</th><th class="n D">Acuan depresi</th>':''}</tr></thead><tbody>${feats.map(([k,l,d])=>`<tr><td>${l}</td><td class="n"><b>${fmt(src[k],d)}</b></td>${M?`<td class="n">${fmt(M.ref[k][0],d)}</td><td class="n">${fmt(M.ref[k][2],d)}</td>`:''}</tr>`).join('')}</tbody></table>`;
   const f=files.find(x=>x.name===s.name);const dur=f&&f.raw?f.raw[0].length/f.fs:0;
   const bars=['th','al'].map(b=>{const key=b==='th'?'thRel':'alRel';const rows=REG.map(([r,l])=>{const v=src[key+'_'+r];const rh=hasRef(key+'_'+r)?M.ref[key+'_'+r]:null;return {l,v,h:rh&&rh[0],d:rh&&rh[2]}});
     const mx=Math.max(...rows.flatMap(x=>[x.v,x.h||0,x.d||0]))*1.08||1;
     return `<div class="bgrp"><h5>${b==='th'?'Theta':'Alpha'} relatif per area (%)</h5>${rows.map(x=>`<div class="brow"><span class="bl">${x.l}</span><div class="bb">
       <div class="bar" style="width:${100*x.v/mx}%;background:var(--ink)"><em>${fmt(x.v,1)}</em></div>
       ${x.h!=null?`<div class="bar thin" style="width:${100*x.h/mx}%;background:var(--h)"><em>${fmt(x.h,1)}</em></div><div class="bar thin" style="width:${100*x.d/mx}%;background:var(--d)"><em>${fmt(x.d,1)}</em></div>`:''}</div></div>`).join('')}</div>`}).join('');
   return `<div class="vcard fblock" style="border-color:var(${c})">
    <div class="fhead"><div><div class="small mute">${esc(s.name)} · ${esc(f?f.cond:'')} · ${f?f.ch.length:''} kanal · ${f?fmt(f.dur,0):''} detik</div>${head}${tbl}</div>
     <div><h4>Spektrum daya</h4><div class="fig spec" id="ps${i}"><svg></svg></div><div class="legend small"><span><i class="sw" style="background:var(--ink)"></i>File ini</span>${M&&M.refSpec?'<span><i class="sw" style="background:var(--h)"></i>Rata-rata acuan sehat</span><span><i class="sw" style="background:var(--d)"></i>Rata-rata acuan depresi</span>':''}</div></div></div>
    <h4>Sinyal EEG mentah</h4>${f&&f.bad&&f.bad.length?'<p class="small mute" style="margin:0 0 6px">Latar merah muda = segmen yang ditolak karena artefak.</p>':''}${dur?`<div class="fig raw" id="raw${i}" style="height:${Math.max(260,f.ch.length*22+40)}px"><svg></svg></div>
     <label class="small mute slide">Mulai detik ke-<b id="rt${i}">0</b><input type="range" min="0" max="${Math.max(0,Math.floor(dur-10))}" value="0" step="1" data-raw="${i}" aria-label="Geser jendela sinyal"></label>`:'<p class="small mute">Sinyal mentah tidak tersedia untuk file ini.</p>'}
    <h4>Theta &amp; alpha per area otak</h4><div class="bars2">${bars}</div>
    ${M?'<div class="legend small"><span><i class="sw" style="background:var(--ink)"></i>File ini</span><span><i class="sw" style="background:var(--h)"></i>Acuan sehat</span><span><i class="sw" style="background:var(--d)"></i>Acuan depresi</span></div>':''}
   </div>`}).join('');
  if(M)h+=`<p class="small mute">${M.loo<0.75?`Dengan akurasi ${fmt(100*M.loo,0)}%, kira-kira ${fmt(100*(1-M.loo),0)} dari 100 putusan bisa salah. `:''}Ini klasifikasi pola sinyal untuk penelitian, <b>bukan diagnosis klinis</b> — diagnosis depresi ditegakkan psikiater/psikolog dengan wawancara klinis.</p>`;
  return h;
}
function drawFileFigs(R){
  R.U.forEach((s,i)=>{const src=s._m||s,f=files.find(x=>x.name===s.name);
    const sv=$('#ps'+i+' svg');if(sv){const B=R.M?R.M.B:R.band;const lines=[[src.spec.map(p=>[p[0],Math.log10(p[1])]),'--ink',2.2,'']];
      if(R.M&&R.M.refSpec){const r=R.M.refSpec;lines.push([r.f.map((x,j)=>[x,r.h[j]]),'--h',1.6,'5 4'],[r.f.map((x,j)=>[x,r.d[j]]),'--d',1.6,'5 4'])}
      lineFig(sv,lines,B)}
    const rv=$('#raw'+i+' svg');if(rv&&f&&f.raw){let st=0;const ro=rawFig(rv,f,()=>st);const inp=document.querySelector(`[data-raw="${i}"]`);inp.addEventListener('input',()=>{st=+inp.value;$('#rt'+i).textContent=st;ro()})}
  });
}
function lineFig(s,lines,B){
  const all=lines.flatMap(l=>l[0].map(p=>p[1])).filter(Number.isFinite);const y0=Math.min(...all)-.15,y1=Math.max(...all)+.15;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=W<520?34:50,r=10,t=22,b=30,X=f=>l+(W-l-r)*(f-1)/29,Y=v=>t+(H-t-b)*(1-(v-y0)/(y1-y0));let o='';
    o+=`<rect x="${X(B.t1)}" y="${t}" width="${X(B.t2)-X(B.t1)}" height="${H-t-b}" fill="var(--th)"/><rect x="${X(B.a1)}" y="${t}" width="${X(B.a2)-X(B.a1)}" height="${H-t-b}" fill="var(--al)"/>`;
    o+=`<text x="${(X(B.t1)+X(B.t2))/2}" y="${t-7}" text-anchor="middle" font-size="12" fill="var(--mute)">theta</text><text x="${(X(B.a1)+X(B.a2))/2}" y="${t-7}" text-anchor="middle" font-size="12" fill="var(--mute)">alpha</text>`;
    for(let f=5;f<=30;f+=5)o+=`<text x="${X(f)}" y="${H-b+17}" text-anchor="middle" font-size="12" fill="var(--mute)">${f}</text>`;
    o+=`<text x="${W-r}" y="${H-3}" text-anchor="end" font-size="11" fill="var(--mute)">Hz</text>`;
    for(let v=Math.ceil(y0);v<=y1;v++)o+=`<line x1="${l}" x2="${W-r}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-5}" y="${Y(v)+4}" text-anchor="end" font-size="11" fill="var(--mute)">10<tspan dy="-5" font-size="9">${v}</tspan></text>`;
    lines.forEach(([pts,c,w,da])=>{o+=`<polyline points="${pts.filter(p=>p[0]>=1&&p[0]<=30&&Number.isFinite(p[1])).map(p=>X(p[0]).toFixed(1)+','+Y(p[1]).toFixed(1)).join(' ')}" fill="none" stroke="var(${c})" stroke-width="${w}" ${da?`stroke-dasharray="${da}"`:''}/>`});
    s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
function rawFig(s,f,getStart){
  const sds=f.raw.map(x=>{let m=0;for(const v of x)m+=v;m/=x.length;let q=0;for(const v of x)q+=(v-m)**2;return Math.sqrt(q/x.length)}).sort((a,b)=>a-b);const sdm=sds[sds.length>>1]||1;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const st=getStart(),n=f.raw.length,gut=W<520?40:52,t=8,b=24,gap=(H-t-b)/n,k=gap/(5*sdm);
    const i0=Math.round(st*f.fs),len=Math.min(Math.round(10*f.fs),f.raw[0].length-i0),pw=W-gut-8;let o='';
    if(f.bad&&f.L)f.bad.forEach(s0=>{const ta=s0/f.fs-st,tb=(s0+f.L)/f.fs-st;if(tb<=0||ta>=10)return;const x0=gut+pw*Math.max(0,ta)/10,x1=gut+pw*Math.min(10,tb)/10;o+=`<rect x="${x0}" y="${t}" width="${x1-x0}" height="${H-t-b}" fill="var(--d)" opacity=".08"/>`});
    for(let sec=0;sec<=10;sec+=2){const x=gut+pw*sec/10;o+=`<line x1="${x}" x2="${x}" y1="${t}" y2="${H-b}" stroke="var(--line)"/><text x="${x}" y="${H-6}" font-size="11" text-anchor="middle" fill="var(--mute)">${st+sec} s</text>`}
    f.raw.forEach((x,c)=>{const y0=t+gap*(c+.5);let m=0;for(let j=0;j<len;j++)m+=x[i0+j];m/=len||1;let d='';
      const per=len/pw;for(let p=0;p<pw;p++){const a=Math.floor(p*per),e=Math.max(a+1,Math.floor((p+1)*per));let lo=Infinity,hi=-Infinity;for(let j=a;j<e&&j<len;j++){const v=x[i0+j]-m;if(v<lo)lo=v;if(v>hi)hi=v}if(lo===Infinity)break;
        const X=(gut+p).toFixed(1),cl=v=>Math.max(-1.6*gap,Math.min(1.6*gap,v*k));d+=(p?'L':'M')+X+' '+(y0-cl(hi)).toFixed(1)+'L'+X+' '+(y0-cl(lo)).toFixed(1)}
      o+=`<text x="${gut-6}" y="${y0+4}" font-size="11" text-anchor="end" fill="var(--mute)">${esc(f.ch[c])}</text><path d="${d}" fill="none" stroke="var(--ink)" stroke-width="0.8" opacity=".85"/>`});
    const sb=50*k;o+=`<line x1="${W-6}" x2="${W-6}" y1="${t+4}" y2="${t+4+Math.min(sb,H/3)}" stroke="var(--d)" stroke-width="2"/>`;
    s.innerHTML=`<defs><clipPath id="cp${s.closest('.fig').id}"><rect x="0" y="0" width="${W}" height="${H-b+2}"/></clipPath></defs><g clip-path="url(#cp${s.closest('.fig').id})">`+o+'</g>'+(sb<H/3?`<text x="${W-12}" y="${t+4+Math.min(sb,H/3)+12}" font-size="10" text-anchor="end" fill="var(--d)">50 µV</text>`:'')};
  const ro=new ResizeObserver(draw);ro.observe(s);return draw;
}
function regionBars(R){
  const se=a=>a.length>1?sd(a)/Math.sqrt(a.length):0;
  return `<h3>Theta &amp; alpha relatif per area otak</h3><p class="small mute">Rata-rata kelompok ± galat baku; p = Welch t-test per area, q = koreksi FDR atas 4 area. Area: frontal (F, tanpa Fp), sentral (C, T3/T4), parietal (P, T5/T6), oksipital (O). Fp1/Fp2 tidak dimasukkan ke rata-rata area maupun rata-rata global karena paling terkontaminasi gerak mata.</p><div class="bars2">${['thRel','alRel'].map(key=>{
    const rows=REG.map(([r,l])=>{const a=R.H.map(s=>s[key+'_'+r]).filter(Number.isFinite),b=R.D.map(s=>s[key+'_'+r]).filter(Number.isFinite);return {l,h:mean(a),hs:se(a),d:mean(b),ds:se(b),p:ttest(a,b).p}});
    const qq=bh(rows.map(x=>x.p));rows.forEach((x,i)=>x.q=qq[i]);
    const mx=Math.max(...rows.flatMap(x=>[x.h+x.hs,x.d+x.ds]))*1.1||1;
    return `<div class="bgrp"><h5>${key==='thRel'?'Theta':'Alpha'} relatif (%)</h5>${rows.map(x=>`<div class="brow"><span class="bl">${x.l}<br><span class="small mute">p ${fp(x.p)} · q ${fp(x.q)}</span></span><div class="bb">
      <div class="bar" style="width:${100*x.h/mx}%;background:var(--h)"><em>${fmt(x.h,1)}</em></div>
      <div class="bar" style="width:${100*x.d/mx}%;background:var(--d)"><em>${fmt(x.d,1)}</em></div></div></div>`).join('')}</div>`}).join('')}</div>
    <div class="legend small"><span><i class="sw" style="background:var(--h)"></i>Sehat (n=${R.H.length})</span><span><i class="sw" style="background:var(--d)"></i>Depresi (n=${R.D.length})</span></div>`;
}
function render(R){
  let h='';
  if(R.syn)h+=`<div class="note" style="max-width:none;margin-top:0"><b>Data sintetis.</b> Sebagian/semua file berasal dari generator contoh, dan perbedaan kelompoknya <b>sengaja dibangkitkan</b> (alpha &amp; theta lebih tinggi, FAA negatif, puncak alpha lebih lambat pada “depresi”). Hasil di bawah hanya membuktikan alur kerja berjalan — bukan temuan ilmiah. Untuk temuan, gunakan data asli (mis. dataset Mumtaz).</div>`;
  {const P=R.pre,s=P.set.map(x=>{const [r,t,l]=x.split('|');return `referensi ${r==='car'?'rata-rata kanal (CAR)':'sesuai rekaman'}, ${+t>0?`segmen dengan |amplitudo| &gt; ${t} µV ditolak`:'tanpa penolakan artefak'}, derau pita sempit ${l==='1'?'dihapus':'dibiarkan'}`}).join(' / ');
   h+=`<p class="small mute">Pra-proses: ${s}.${Number.isFinite(P.rejH)||Number.isFinite(P.rejD)?` Rata-rata segmen ditolak: <span class="H">sehat ${fmt(100*P.rejH,1)}%</span>, <span class="D">depresi ${fmt(100*P.rejD,1)}%</span>${P.rejT&&Number.isFinite(P.rejT.p)?` (beda kelompok p ${fp(P.rejT.p)}${P.rejT.p<0.05?' — <b>berbeda bermakna</b>, kualitas data bisa menjadi perancu':''})`:''}.`:''}${P.set.length>1?' <b class="D">Pengaturan pra-proses antar-file tidak seragam.</b>':''}${P.lnH+P.lnD?` Derau pita sempit terdeteksi pada <span class="H">${P.lnH} file sehat</span> dan <span class="D">${P.lnD} file depresi</span> — ${P.lnFix?'sudah dihapus dengan interpolasi spektrum':'<b class="D">tidak dihapus</b>, sehingga dapat memalsukan perbedaan daya'}.`:''}${P.dupN?` <b class="D">${P.dupN} file duplikat ikut dihitung</b> — buang duplikat dulu.`:''}</p>`;
   if(P.lfT&&P.lfT.p<0.01)h+=`<div class="note" style="max-width:none">Bentuk spektrum di bawah 3 Hz berbeda sistematis antarkelompok (indeks log<sub>10</sub> P(1 Hz)/P(3 Hz): <span class="H">sehat ${fmt(P.lfM[0],2)}</span> vs <span class="D">depresi ${fmt(P.lfM[1],2)}</span>, Mann–Whitney p ${fp(P.lfT.p)}). Ini biasanya tanda <b>pengaturan filter perekaman yang berbeda</b>, bukan perbedaan otak. Pertimbangkan rentang daya total mulai 2 Hz (mis. 2-40) dan sebutkan sebagai keterbatasan.</div>`}
  if(R.U.length&&!R.M)h+=`<div class="vcard" style="border-color:var(--d)"><h3 style="margin-top:0">Belum bisa menentukan sehat atau depresi</h3>
   <p>Semua file berlabel “Belum diketahui” dan belum ada model acuan. Sebuah rekaman EEG tidak bisa dinilai “depresi” atau “sehat” tanpa pembanding — web perlu belajar dulu seperti apa pola kedua kelompok.</p>
   <ol><li>Unggah file acuan berlabel, misalnya seluruh file <code>H S… EC.edf</code> (sehat) dan <code>MDD S… EC.edf</code> (depresi) dari dataset Mumtaz. Label terbaca dari nama file, atau atur di kolom Kelompok.</li>
   <li>Tekan <b>Jalankan analisis</b> sekali. Model dibuat dan disimpan di browser ini.</li>
   <li>Setelah itu cukup unggah file pasien baru (label “Belum diketahui”) — hasil Sehat/Depresi langsung keluar.</li></ol>
   <p class="small mute">File pasien yang diuji sebaiknya tidak ikut menjadi data acuan, agar hasilnya jujur.</p></div>`;
  if(R.U.length)h+=fileBlocks(R);
  if(R.comp){
  const S=k=>R.stats.find(s=>s.k===k);const pct=s=>s.tr==='ln'?100*(Math.exp(s.diff)-1):100*(s.md-s.mh)/Math.abs(s.mh);
  const word=s=>s.diff>0?'lebih tinggi':'lebih rendah';const sig=s=>s.q<0.05;
  const fa=S('faa');
  const ph=s=>{const v=pct(s);return Math.abs(v)<3?`${s.l.toLowerCase()} hampir sama`:`${s.l.toLowerCase()} ${word(s)} ${fmt(Math.abs(v),0)}%${sig(s)?'':' (tidak signifikan setelah koreksi FDR)'}`};
  const finding=`Pada kelompok depresi, ${ph(S('thAbs'))} dan ${ph(S('alAbs'))} dibanding kelompok sehat; dalam daya relatif, ${ph(S('thRel'))} dan ${ph(S('alRel'))}${Number.isFinite(fa.p)?`. Asimetri alpha frontal ${fa.md<fa.mh?'bergeser ke arah negatif':'bergeser ke arah positif'}${sig(fa)?'':' (tidak signifikan)'}`:''}.`;
  const badge=s=>`<span class="sig" style="color:var(${sig(s)?'--d':'--mute'})">p ${fp(s.p)} · q ${fp(s.q)}</span>`;
  const kpi=s=>`<div class="kpi"><div class="l">${s.l}</div><div class="v">${Number.isFinite(s.md)?(s.k==='faa'?fmt(s.md-s.mh,2):(Math.abs(pct(s))<0.5?'0%':(pct(s)>0?'+':'')+fmt(pct(s),0)+'%')):'–'}</div><div class="s"><span class="H">${fmt(s.tr==='ln'?s.gh:s.mh,s.dp)}</span> → <span class="D">${fmt(s.tr==='ln'?s.gd:s.md,s.dp)}</span> ${s.u}${s.tr==='ln'?' (rerata geometrik)':''} · d = ${fmt(s.d,2)}</div><div style="margin-top:6px">${badge(s)}</div></div>`;
  h+=`<h3${R.U.length?'':' style="margin-top:0"'}>Perbandingan kelompok</h3><p class="finding">${esc(finding)}</p>
  <p class="small mute">${R.H.length} subjek sehat vs ${R.D.length} subjek depresi. Angka besar = selisih depresi terhadap sehat (daya absolut: rasio rerata geometrik; FAA: selisih mutlak). p = Welch t-test, q = p setelah koreksi FDR Benjamini–Hochberg atas 8 fitur; “signifikan” bila q &lt; 0,05. Warna <span class="H">hijau-biru</span> = sehat, <span class="D">magenta</span> = depresi.</p>
  <div class="kpis">${['thAbs','alAbs','thRel','faa'].map(k=>kpi(S(k))).join('')}</div>
  <h3>Spektrum daya rata-rata</h3><p class="small mute">Rata-rata semua kanal, skala logaritmik, area tipis = ±1 galat baku. Pita ungu = theta, pita hijau = alpha.</p>
  <div class="fig psd" id="psd"><svg></svg></div>
  ${regionBars(R)}
  <h3>Sebaran per subjek</h3><p class="small mute">Setiap titik satu subjek; garis = rata-rata kelompok; belah ketupat = file uji. Sebaran yang tumpang-tindih menunjukkan seberapa sulit membedakan individu meskipun rata-rata kelompok berbeda.</p>
  <div class="strips">${R.stats.map((s,i)=>`<div class="strip"><h4>${s.l}${s.u?` (${s.u})`:''}</h4><div class="small mute">d = ${fmt(s.d,2)} · ${badge(s)}</div><div class="fig" id="st${i}"><svg></svg></div></div>`).join('')}</div>
  <h3>Ringkasan statistik</h3><p class="small mute">Efek = selisih rata-rata depresi − sehat dengan 95% CI (Welch); untuk fitur bertanda “ln”, uji dilakukan pada logaritma natural sehingga efeknya berupa <b>rasio rerata geometrik</b> depresi/sehat (1 = tidak ada beda). Mann–Whitney (tanpa asumsi normal) sebagai uji pembanding. d = Cohen’s d (pada skala uji).</p>
  <div class="scroll"><table><thead><tr><th>Fitur</th><th class="n">Sehat (rata-rata ± SD)</th><th class="n">Depresi (rata-rata ± SD)</th><th class="n">Efek [95% CI]</th><th class="n">t (df)</th><th class="n">p</th><th class="n">q FDR</th><th class="n">p Mann–Whitney</th><th class="n">d</th></tr></thead><tbody>
  ${R.stats.map(s=>{const ef=s.tr==='ln'?`×${fmt(Math.exp(s.diff),2)} [${fmt(Math.exp(s.lo),2)}–${fmt(Math.exp(s.hi),2)}]`:`${s.diff>0?'+':''}${fmt(s.diff,s.dp)} [${fmt(s.lo,s.dp)}; ${fmt(s.hi,s.dp)}]`;
    return `<tr><td>${s.l}${s.u?` (${s.u})`:''}${s.tr==='ln'?' <span class="small mute">ln</span>':''}</td><td class="n H">${fmt(s.mh,s.dp)} ± ${fmt(s.sh,s.dp)}</td><td class="n D">${fmt(s.md,s.dp)} ± ${fmt(s.sdd,s.dp)}</td><td class="n">${ef}</td><td class="n">${fmt(s.t,2)} (${fmt(s.df,1)})</td><td class="n">${fp(s.p)}</td><td class="n"><b style="color:var(${sig(s)?'--d':'--ink'})">${fp(s.q)}</b></td><td class="n">${fp(s.mwp)}</td><td class="n">${fmt(s.d,2)}</td></tr>`}).join('')}</tbody></table></div>`;
  if(R.chan.length){const cell=(t,a,b)=>{const c=Math.max(-1,Math.min(1,(t.d||0)/1.5));const col=c>0?'--d':'--h';return `<td class="c" style="background:color-mix(in srgb,var(${col}) ${Math.round(Math.abs(c)*45)}%,transparent)">${fmt(a,1)} → ${fmt(b,1)}<br><span class="small">d ${fmt(t.d,2)} · p ${fp(t.p)} · q ${fp(t.q)}</span></td>`};
    h+=`<h3>Perbandingan per kanal (daya relatif %)</h3><p class="small mute">Sel: rata-rata sehat → depresi. Warna magenta = lebih tinggi pada depresi, hijau-biru = lebih rendah; makin pekat makin besar ukuran efeknya. q = p setelah koreksi FDR Benjamini–Hochberg atas ${2*R.chan.length} uji (${R.chan.length} kanal × 2 pita); hanya q &lt; 0,05 yang layak disebut signifikan.</p>
    <div class="scroll"><table class="heat"><thead><tr><th>Kanal</th><th style="text-align:center">Theta relatif</th><th style="text-align:center">Alpha relatif</th></tr></thead><tbody>${R.chan.map(c=>`<tr><td><b>${esc(c.c)}</b></td>${cell(c.th,c.thH,c.thD)}${cell(c.al,c.alH,c.alD)}</tr>`).join('')}</tbody></table></div>`}
  if(R.built&&R.M.met){const M=R.M,mt=M.met,n=mt.n,base=Math.max(M.nH,M.nD)/n;
    const coef=M.keys.map((k,j)=>[k,M.w[j]]).sort((a,b)=>Math.abs(b[1])-Math.abs(a[1]));const cmx=Math.max(...coef.map(c=>Math.abs(c[1])))||1;
    const row=(l,v,c)=>`<tr><td>${l}</td><td class="n"><b>${v}</b></td><td class="n small mute">${c||''}</td></tr>`;
    h+=`<h3>Kinerja model deteksi</h3><p class="small mute">Validasi <b>leave-one-out bersarang</b>: setiap subjek diprediksi oleh model yang dilatih tanpa subjek itu — termasuk standardisasi fitur dan pemilihan kekuatan regularisasi λ (validasi silang 5-lipat di dalam data latih). Ambang klasifikasi 50%. Regresi logistik L2, ${M.keys.length} fitur, λ akhir = ${fmt(M.lam,1)}.</p>
    <div class="perf"><div>
      <table class="cm"><thead><tr><th></th><th class="n">Prediksi sehat</th><th class="n">Prediksi depresi</th></tr></thead><tbody>
      <tr><th class="H">Sebenarnya sehat (${M.nH})</th><td class="n ok">${mt.tn}<span class="small mute"> benar</span></td><td class="n bad">${mt.fp}<span class="small mute"> positif palsu</span></td></tr>
      <tr><th class="D">Sebenarnya depresi (${M.nD})</th><td class="n bad">${mt.fn}<span class="small mute"> negatif palsu</span></td><td class="n ok">${mt.tp}<span class="small mute"> benar</span></td></tr></tbody></table>
      <table class="small" style="margin-top:14px"><thead><tr><th>Metrik</th><th class="n">Nilai</th><th class="n">95% CI</th></tr></thead><tbody>
      ${row('Akurasi',pct0(mt.acc),ci0(mt.accCI))}${row('Akurasi seimbang',pct0(mt.bal),'')}${row('Sensitivitas (depresi terdeteksi)',pct0(mt.sens),ci0(mt.sensCI))}${row('Spesifisitas (sehat dikenali)',pct0(mt.spec),ci0(mt.specCI))}${row('Nilai prediktif positif (PPV)',pct0(mt.ppv),'')}${row('Nilai prediktif negatif (NPV)',pct0(mt.npv),'')}${row('AUC (luas di bawah kurva ROC)',fmt(mt.auc,2),`${fmt(mt.aucCI[0],2)}–${fmt(mt.aucCI[1],2)}`)}${row('Akurasi tebakan kelas terbanyak',pct0(base),'pembanding minimum')}
      </tbody></table></div>
      <div><h4 style="margin:0 0 6px;font-size:15px">Kurva ROC (prediksi leave-one-out)</h4><div class="fig" id="roc" style="min-height:300px"><svg></svg></div></div></div>
    <h4 style="margin:22px 0 6px;font-size:15px">Bobot fitur (koefisien terstandardisasi)</h4><p class="small mute" style="margin-top:0">Positif (magenta) = nilai fitur yang lebih tinggi mendorong ke “depresi”; negatif (hijau-biru) = ke “sehat”. Fitur saling berkorelasi dan dipenalti L2, jadi bobot menunjukkan peran dalam model, bukan efek sebab-akibat satu fitur.</p>
    <div class="coef">${coef.map(([k,w])=>`<div class="crow"><span>${MLAB[k]||k}</span><div class="cbar"><i style="${w>=0?'left:50%':'right:50%'};width:${50*Math.abs(w)/cmx}%;background:var(${w>=0?'--d':'--h'})"></i></div><span class="n small">${w>0?'+':''}${fmt(w,2)}</span></div>`).join('')}</div>
    <h4 style="margin:22px 0 6px;font-size:15px">Uji permutasi: apakah kinerja ini lebih baik dari kebetulan?</h4>
    <p class="small mute" style="margin-top:0">Label sehat/depresi diacak lalu <b>seluruh</b> prosedur (termasuk pemilihan λ dan leave-one-out) diulang. p = proporsi pengacakan yang akurasi seimbangnya ≥ hasil asli (${pct0(mt.bal)}).</p>
    <div class="row" style="justify-content:flex-start;margin-top:0"><button class="btn ghost" id="perm">Jalankan uji permutasi (100×)</button><span class="small mute" id="permres"></span></div>`}
  }
  const col=s=>s.group==='Belum diketahui'?(Number.isFinite(s.p)?`<b style="color:var(${verdict(s.p)[1]})">${verdict(s.p)[0]}</b> <span class="small mute">(${fmt(100*s.p,0)}%)</span>`:''):(Number.isFinite(s.loo)?`<span style="color:var(${s.loo>=.5?'--d':'--h'})">${s.loo>=.5?'Depresi':'Sehat'}</span> ${(s.loo>=.5)===(s.group==='Depresi')?'✓':'<b class="D">✗</b>'} <span class="small mute">(${fmt(100*s.loo,0)}%)</span>`:'');
  h+=`<h3>Fitur per subjek</h3><p class="small mute">Kolom “Deteksi”: untuk file berlabel adalah prediksi leave-one-out (model dilatih tanpa subjek itu), sehingga ✓/✗ menunjukkan kinerja yang jujur; untuk file tanpa label adalah putusan model.</p>
  <div class="scroll" style="max-height:480px;overflow:auto"><table class="stack"><thead><tr><th>Subjek</th><th>Kelompok</th><th class="n">θ rel %</th><th class="n">α rel %</th><th class="n">θ/α</th><th class="n">FAA</th><th class="n">PAF Hz</th><th class="n">CoG Hz</th><th class="n">Segmen ditolak</th><th>Deteksi</th></tr></thead><tbody>
  ${R.subj.map(s=>`<tr><td>${esc(s.name)}</td><td class="${s.group==='Sehat'?'H':s.group==='Depresi'?'D':''}">${s.group}</td><td class="n">${fmt(s.thRel,1)}</td><td class="n">${fmt(s.alRel,1)}</td><td class="n">${fmt(s.tar,2)}</td><td class="n">${fmt(s.faa,2)}</td><td class="n">${fmt(s.paf,2)}</td><td class="n">${fmt(s.cog,2)}</td><td class="n">${fmt(100*s.rej,0)}%</td><td>${col(s)}</td></tr>`).join('')}</tbody></table></div>
  <div class="copy"><button class="btn ghost" id="cp">Salin tabel hasil (CSV)</button>${R.comp?'<button class="btn ghost" id="cps">Salin ringkasan statistik</button>':''}</div><textarea id="ta" readonly aria-label="Hasil CSV"></textarea>`;
  $('#res').innerHTML=h;
  if(R.U.length)drawFileFigs(R);
  if(R.comp){psdFig(R);R.stats.forEach((s,i)=>stripFig($('#st'+i+' svg'),s,R))}
  const tok=++permTok;
  if(R.built&&R.M.met){rocFig($('#roc svg'),roc(R.M.cv.y,R.M.cv.p),R.M.met.auc);
    $('#perm').addEventListener('click',async e=>{e.target.disabled=true;const out=$('#permres');const lab=[...R.H,...R.D];
      const r=await permTest(lab,R.M.keys,R.M.met.bal,100,f=>{out.textContent=`Menghitung… ${Math.round(100*f)}%`},()=>tok!==permTok);
      if(tok!==permTok)return;out.innerHTML=`Hasil: ${r.ge} dari ${r.N} pengacakan mencapai akurasi seimbang ≥ ${pct0(R.M.met.bal)} → <b>p = ${fmt(r.p,3)}</b>${r.p<0.05?' (lebih baik dari kebetulan)':' (belum terbukti lebih baik dari kebetulan)'}.`;e.target.disabled=false})}
  const det=s=>s.group==='Belum diketahui'?(Number.isFinite(s.p)?verdict(s.p)[0]+','+s.p.toFixed(3):','):(Number.isFinite(s.loo)?(s.loo>=.5?'Depresi':'Sehat')+','+s.loo.toFixed(3):',');
  const csv1=()=>['subjek,kelompok,theta_rel_pct,alpha_rel_pct,theta_abs_uV2,alpha_abs_uV2,rasio_theta_alpha,FAA,PAF_Hz,CoG_Hz,segmen_ditolak,deteksi,prob_depresi',...R.subj.map(s=>['"'+s.name+'"',s.group,s.thRel,s.alRel,s.thAbs,s.alAbs,s.tar,s.faa,s.paf,s.cog,s.rej].map((v,i)=>i<2?v:(+v).toFixed(4)).join(',')+','+det(s))].join('\n');
  const csv2=()=>['fitur,skala_uji,mean_sehat,sd_sehat,mean_depresi,sd_depresi,efek,ci_bawah,ci_atas,t,df,p,q_fdr,p_mannwhitney,cohens_d',...R.stats.map(s=>[s.l,s.tr||'asli',s.mh,s.sh,s.md,s.sdd,s.tr==='ln'?Math.exp(s.diff):s.diff,s.tr==='ln'?Math.exp(s.lo):s.lo,s.tr==='ln'?Math.exp(s.hi):s.hi,s.t,s.df,s.p,s.q,s.mwp,s.d].map((v,i)=>i>1?(+v).toPrecision(5):'"'+v+'"').join(','))].join('\n');
  const cp=async(txt,btn)=>{const ta=$('#ta');ta.value=txt;try{await navigator.clipboard.writeText(txt);btn.textContent='Tersalin ✓';setTimeout(()=>btn.textContent=btn.id==='cp'?'Salin tabel hasil (CSV)':'Salin ringkasan statistik',1800)}catch(e){ta.style.display='block';ta.select()}};
  $('#cp').addEventListener('click',e=>cp(csv1(),e.target));if(R.comp)$('#cps').addEventListener('click',e=>cp(csv2(),e.target));
}
function rocFig(s,pts,auc){
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=44,r=12,t=10,b=40,sz=Math.min(W-l-r,H-t-b),X=v=>l+sz*v,Y=v=>t+sz*(1-v);let o='';
    for(let v=0;v<=1.001;v+=.25)o+=`<line x1="${X(v)}" x2="${X(v)}" y1="${t}" y2="${t+sz}" stroke="var(--line)"/><line x1="${l}" x2="${l+sz}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${X(v)}" y="${t+sz+16}" font-size="11" text-anchor="middle" fill="var(--mute)">${fmt(v,2)}</text><text x="${l-6}" y="${Y(v)+4}" font-size="11" text-anchor="end" fill="var(--mute)">${fmt(v,2)}</text>`;
    o+=`<line x1="${X(0)}" y1="${Y(0)}" x2="${X(1)}" y2="${Y(1)}" stroke="var(--mute)" stroke-dasharray="4 4"/>`;
    o+=`<polyline points="${pts.map(p=>X(p[0]).toFixed(1)+','+Y(p[1]).toFixed(1)).join(' ')}" fill="none" stroke="var(--ink)" stroke-width="2"/>`;
    o+=`<text x="${X(.95)}" y="${Y(.06)}" text-anchor="end" font-size="13" fill="var(--ink)">AUC = ${fmt(auc,2)}</text><text x="${X(.5)}" y="${t+sz+34}" text-anchor="middle" font-size="12" fill="var(--mute)">1 − spesifisitas (positif palsu)</text><text transform="translate(12 ${Y(.5)}) rotate(-90)" text-anchor="middle" font-size="12" fill="var(--mute)">sensitivitas</text>`;
    s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
function psdFig(R){
  const s=$('#psd svg');const grp=L=>{if(!L.length)return null;const n=Math.min(...L.map(x=>x.spec.length));const out=[];for(let i=0;i<n;i++){const v=L.map(x=>Math.log10(x.spec[i][1]));const m=mean(v),se=L.length>1?sd(v)/Math.sqrt(L.length):0;out.push([L[0].spec[i][0],m,se])}return out};
  const gh=grp(R.H),gd=grp(R.D);const all=[...gh,...gd];const y0=Math.min(...all.map(p=>p[1]-p[2]))-.1,y1=Math.max(...all.map(p=>p[1]+p[2]))+.1;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=W<520?36:56,r=12,t=26,b=36,X=f=>l+(W-l-r)*(f-1)/29,Y=v=>t+(H-t-b)*(1-(v-y0)/(y1-y0));let o='';
    const B=R.band;o+=`<rect x="${X(B.t1)}" y="${t}" width="${X(B.t2)-X(B.t1)}" height="${H-t-b}" fill="var(--th)"/><rect x="${X(B.a1)}" y="${t}" width="${X(B.a2)-X(B.a1)}" height="${H-t-b}" fill="var(--al)"/>`;
    o+=`<text x="${(X(B.t1)+X(B.t2))/2}" y="${t-8}" text-anchor="middle" font-size="12" fill="var(--mute)">theta</text><text x="${(X(B.a1)+X(B.a2))/2}" y="${t-8}" text-anchor="middle" font-size="12" fill="var(--mute)">alpha</text>`;
    for(let f=5;f<=30;f+=5)o+=`<text x="${X(f)}" y="${H-b+18}" text-anchor="middle" font-size="12" fill="var(--mute)">${f}</text>`;
    o+=`<text x="${W-r}" y="${H-4}" text-anchor="end" font-size="12" fill="var(--mute)">Frekuensi (Hz)</text>`;
    for(let v=Math.ceil(y0);v<=y1;v++)o+=`<line x1="${l}" x2="${W-r}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-6}" y="${Y(v)+4}" text-anchor="end" font-size="12" fill="var(--mute)">${W<520?'':'10'}${W<520?v:'<tspan dy="-6" font-size="9">'+v+'</tspan>'}</text>`;
    if(W>=520)o+=`<text x="4" y="${t-8}" font-size="12" fill="var(--mute)">µV²/Hz</text>`;
    [[gh,'--h'],[gd,'--d']].forEach(([g,c])=>{const up=g.map(p=>X(p[0])+','+Y(p[1]+p[2])).join(' '),dn=g.slice().reverse().map(p=>X(p[0])+','+Y(p[1]-p[2])).join(' ');
      o+=`<polygon points="${up} ${dn}" fill="var(${c})" opacity=".18"/><polyline points="${g.map(p=>X(p[0])+','+Y(p[1])).join(' ')}" fill="none" stroke="var(${c})" stroke-width="2"/>`});
    const lx=W-r-130;o+=`<rect x="${lx}" y="${t+8}" width="122" height="44" rx="6" fill="var(--paper)" stroke="var(--line)"/><line x1="${lx+10}" x2="${lx+30}" y1="${t+23}" y2="${t+23}" stroke="var(--h)" stroke-width="2"/><text x="${lx+36}" y="${t+27}" font-size="12" fill="var(--ink)">Sehat (n=${R.H.length})</text><line x1="${lx+10}" x2="${lx+30}" y1="${t+40}" y2="${t+40}" stroke="var(--d)" stroke-width="2"/><text x="${lx+36}" y="${t+44}" font-size="12" fill="var(--ink)">Depresi (n=${R.D.length})</text>`;
    s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
function stripFig(s,st,R){
  const a=R.H.map(x=>x[st.k]).filter(Number.isFinite),b=R.D.map(x=>x[st.k]).filter(Number.isFinite),u=R.U.map(x=>x[st.k]).filter(Number.isFinite);
  const all=[...a,...b,...u];if(!all.length){s.innerHTML='';return}let lo=Math.min(...all),hi=Math.max(...all);const pad=(hi-lo)*.08||1;lo-=pad;hi+=pad;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=46,t=8,bt=24,Y=v=>t+(H-t-bt)*(1-(v-lo)/(hi-lo));const cols=[[a,'--h','Sehat'],[b,'--d','Depresi']];if(u.length)cols.push([u,'--ink','Uji']);
    const cw=(W-l)/cols.length;let o='';[lo+pad,(lo+hi)/2,hi-pad].forEach(v=>o+=`<line x1="${l}" x2="${W}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-6}" y="${Y(v)+4}" text-anchor="end" font-size="11" fill="var(--mute)">${fmt(v,Math.abs(v)<10?2:0)}</text>`);
    cols.forEach(([v,c,n],i)=>{const cx=l+cw*(i+.5);v.forEach((x,j)=>{const jx=cx+((j*37)%11-5)*cw/30;o+=n==='Uji'?`<rect x="${jx-4}" y="${Y(x)-4}" width="8" height="8" transform="rotate(45 ${jx} ${Y(x)})" fill="none" stroke="var(--ink)" stroke-width="1.5"/>`:`<circle cx="${jx}" cy="${Y(x)}" r="4" fill="var(${c})" opacity=".75"/>`});
      if(n!=='Uji'&&v.length)o+=`<line x1="${cx-cw*.3}" x2="${cx+cw*.3}" y1="${Y(mean(v))}" y2="${Y(mean(v))}" stroke="var(${c})" stroke-width="2.5"/>`;o+=`<text x="${cx}" y="${H-6}" text-anchor="middle" font-size="12" fill="var(${c})">${n}</text>`});
    s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
}
</script>
</body>
</html>
