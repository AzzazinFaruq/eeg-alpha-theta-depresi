@echo off
setlocal
title Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat
rem ==============================================================
rem  Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography
rem  (EEG) antara Pasien Depresi dan Manusia Sehat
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
<title>Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:ital,wght@0,400;0,500;0,600;1,400&family=IBM+Plex+Serif:wght@500;600&display=swap" rel="stylesheet">
<style>
/* Versi 9 — ditulis ulang: ringkasan penelitian + 7 poin (1–6 dibagi ke enam anggota, 7 kesimpulan).
   Bahasa teknis; setiap poin berisi teori, rumus bernomor, hitungan dengan data yang dimuat, interpretasi, dan pertanyaan penguji.
   Mesin hitung (parsing EDF, Welch, statistik, model) sama persis dengan versi 6–7 yang sudah divalidasi terhadap SciPy/scikit-learn. */
:root{color-scheme:light dark;--bg:light-dark(#fbfbf9,#121416);--paper:light-dark(#ffffff,#1a1d20);--ink:light-dark(#1d2226,#e6e8ea);--mute:light-dark(#5a636a,#9aa3aa);--line:light-dark(#dfe3e6,#2d3237);--grid:light-dark(#eef1f3,#20252a);--h:light-dark(#0f7f86,#3cc2c9);--d:light-dark(#b0215f,#ee5c96);--th:light-dark(#f3e9ff,#2b2140);--al:light-dark(#e6f4ea,#173023);--acc:light-dark(#2f5d8a,#8cb8e6);
 --rFp:light-dark(#c9cfd4,#4a5259);--rF:light-dark(#f6d9a3,#6b4e17);--rC:light-dark(#bcd3f7,#27457d);--rP:light-dark(#dcc7f5,#4b2f7a);--rO:light-dark(#bfe5c7,#1f5a2e)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}
html{scroll-behavior:auto}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.62 "IBM Plex Sans",system-ui,sans-serif;overflow-x:clip}
h1,h2,h3,h4{font-family:"IBM Plex Serif",Georgia,serif;font-weight:600;line-height:1.15;text-wrap:balance;margin:0 0 .5em}
h1{font-size:clamp(25px,3vw,36px)}h2{font-size:clamp(24px,2.8vw,31px);margin-top:0}
h3{font-size:21px;margin:2em 0 .55em;padding-top:.6em;border-top:1px solid var(--line);scroll-margin-top:70px}
h4{font-size:17px;margin:1.4em 0 .4em}
p,li{max-width:84ch}a{color:inherit}
.mute{color:var(--mute)}.small{font-size:14px}.H{color:var(--h)}.D{color:var(--d)}
code{font-size:.9em;overflow-wrap:anywhere;background:var(--grid);padding:1px 5px;border-radius:4px}
button,select,input{font:inherit;font-size:16px}
.btn{display:inline-flex;align-items:center;gap:6px;min-height:44px;padding:0 18px;border-radius:8px;border:1px solid var(--ink);background:var(--ink);color:var(--bg);cursor:pointer;font-weight:500;text-decoration:none}
.btn.ghost{background:transparent;color:var(--ink);border-color:var(--line)}
.btn:disabled{opacity:.4;cursor:not-allowed}
.btn:focus-visible,select:focus-visible,input:focus-visible,summary:focus-visible,a:focus-visible{outline:3px solid var(--h);outline-offset:2px}
select{min-height:44px;padding:0 8px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink)}
input[type=number],input[type=text],input[type=search]{min-height:44px;padding:0 10px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink)}
input[type=range]{accent-color:var(--ink);width:100%;min-height:36px}
table{border-collapse:collapse;width:100%;font-size:15px}
th,td{padding:7px 10px;border-bottom:1px solid var(--line);text-align:left;vertical-align:top}
th{font-weight:600;font-size:14px;color:var(--mute)}
td.n,th.n{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}
.scroll{overflow-x:auto}
.tbl-wrap{max-height:440px;overflow:auto;border:1px solid var(--line);border-radius:10px;background:var(--paper)}
.tbl-wrap thead th{position:sticky;top:0;background:var(--paper);z-index:1}
tr.hl td{background:color-mix(in srgb,var(--h) 9%,transparent)}
/* ---------- tata letak ---------- */
.app{display:grid;grid-template-columns:270px minmax(0,1fr);min-height:100vh}
.main{min-width:0}
.side{order:-1;position:sticky;top:0;height:100vh;overflow-y:auto;border-right:1px solid var(--line);background:var(--paper);display:flex;flex-direction:column;gap:6px;padding:20px 14px 16px}
.brand{padding:0 10px 14px;border-bottom:1px solid var(--line);margin-bottom:6px}
.brand b{display:block;font-family:"IBM Plex Serif",serif;font-size:18px;line-height:1.25}
.brand span{font-size:13px;color:var(--mute)}
.brand svg{display:block;width:100%;height:24px;margin-bottom:8px}
.side nav{display:flex;flex-direction:column;gap:2px}
.side nav a{display:grid;grid-template-columns:26px minmax(0,1fr) auto;align-items:center;gap:10px;min-height:46px;padding:4px 10px;border-radius:8px;text-decoration:none;color:var(--mute);font-size:15px;font-weight:500;line-height:1.25}
.side nav a small{display:block;font-size:12px;font-weight:400;color:var(--mute)}
.side nav a:hover{background:var(--grid);color:var(--ink)}
.side nav a[aria-current=page]{background:var(--ink);color:var(--bg)}.side nav a[aria-current=page] small{color:color-mix(in srgb,var(--bg) 75%,transparent)}
.side nav a .n{width:26px;height:26px;border-radius:50%;border:1.5px solid currentColor;display:grid;place-items:center;font-size:12px;font-weight:600}
.side nav a.done .n{background:var(--h);border-color:var(--h);color:#fff}
.side nav a.done:not([aria-current]){color:var(--ink)}
.grp{font-size:12px;letter-spacing:.07em;text-transform:uppercase;color:var(--mute);margin:14px 10px 6px;font-weight:600}
.bdg{font-size:12px;font-weight:600;padding:1px 8px;border-radius:20px;background:color-mix(in srgb,var(--h) 16%,transparent);color:var(--h);font-variant-numeric:tabular-nums}.bdg:empty{display:none}
.sfoot{margin-top:auto;padding:14px 10px 0;border-top:1px solid var(--line);font-size:13px;color:var(--mute);display:grid;gap:10px}
.sfoot button{min-height:38px;border:1px solid var(--line);border-radius:8px;background:transparent;color:var(--ink);cursor:pointer;font-size:14px}
.mbar,.scrim{display:none}
.hamb{width:44px;height:44px;flex:none;display:grid;place-items:center;border:1px solid var(--line);border-radius:8px;background:var(--paper);color:var(--ink);cursor:pointer}
.hamb svg{width:20px;height:20px;fill:none;stroke:currentColor;stroke-width:2;stroke-linecap:round}
@media(max-width:900px){
 .app{display:block}
 .mbar{display:flex;position:sticky;top:0;z-index:4;align-items:center;gap:12px;padding:8px 12px;background:color-mix(in srgb,var(--bg) 92%,transparent);backdrop-filter:blur(6px);border-bottom:1px solid var(--line)}
 .mbar b{font-family:"IBM Plex Serif",serif;font-size:17px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
 .side{position:fixed;left:0;top:0;bottom:0;z-index:20;width:min(290px,86vw);height:auto;visibility:hidden;transform:translateX(-100%);transition:transform .22s ease,visibility 0s .22s}
 .side.open{visibility:visible;transform:none;transition:transform .22s ease;box-shadow:0 0 40px rgba(0,0,0,.28)}
 .scrim{display:block;position:fixed;inset:0;z-index:15;background:rgba(0,0,0,.38);opacity:0;pointer-events:none;transition:opacity .2s}.scrim.on{opacity:1;pointer-events:auto}
}
.tab{display:none;padding:clamp(24px,3.4vw,50px) max(4.5vw,16px) 60px}.tab.on{display:block}
.tab>.wrap{max-width:1080px;margin:0 auto}
@media (prefers-reduced-motion:reduce){*{transition:none!important;animation:none!important}}
/* ---------- komponen isi ---------- */
.kick{font-size:13px;letter-spacing:.1em;text-transform:uppercase;color:var(--mute);font-weight:600;margin:0 0 6px}
.lead{font-size:18px;color:var(--mute);max-width:74ch;margin:0 0 10px}
.phead{display:flex;flex-wrap:wrap;gap:8px 18px;align-items:flex-end;justify-content:space-between}
.owner{font-size:14px;color:var(--mute)}.owner b{color:var(--ink)}
.spec{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:0;border:1px solid var(--line);border-radius:12px;overflow:hidden;margin:18px 0;background:var(--paper)}
.spec>div{padding:10px 14px;border-bottom:1px solid var(--line);border-right:1px solid var(--line)}
.spec>div:nth-child(2n){border-right:0}.spec>div.w{grid-column:1/-1;border-right:0}
.spec b{display:block;font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:var(--acc);margin-bottom:2px}
.spec span{font-size:15px;display:block}
@media(max-width:720px){.spec{grid-template-columns:minmax(0,1fr)}.spec>div{border-right:0}}
.toc{border:1px solid var(--line);border-radius:12px;padding:12px 16px;background:var(--paper);margin:18px 0;columns:2;column-gap:28px;font-size:14.5px}
.toc b{display:block;column-span:all;font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:var(--mute);margin-bottom:6px}
.toc a{display:block;text-decoration:none;padding:3px 0;break-inside:avoid}.toc a:hover{text-decoration:underline}
@media(max-width:720px){.toc{columns:1}}
.blk{border:1px solid var(--line);border-radius:12px;padding:16px 20px;background:var(--paper);margin:16px 0}
.blk>h4:first-child{margin-top:0}
.live{border:1px solid color-mix(in srgb,var(--acc) 45%,var(--line));border-left:4px solid var(--acc);border-radius:12px;padding:16px 20px;background:var(--paper);margin:18px 0}
.live>.lt{display:block;font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:var(--acc);font-weight:600;margin-bottom:6px}
.live>h4:first-of-type{margin-top:2px}
.locked{border:1px dashed var(--line);border-radius:12px;padding:22px;text-align:center;color:var(--mute);margin:16px 0}
.note{border-left:3px solid var(--d);padding:8px 14px;background:color-mix(in srgb,var(--d) 6%,transparent);border-radius:0 8px 8px 0;margin:14px 0;max-width:86ch}
.def{border-left:3px solid var(--acc);padding:8px 14px;background:color-mix(in srgb,var(--acc) 6%,transparent);border-radius:0 8px 8px 0;margin:14px 0;max-width:86ch}
/* rumus */
.eq{display:flex;align-items:center;gap:14px;background:var(--paper);border:1px solid var(--line);border-left:3px solid var(--ink);padding:10px 16px;border-radius:6px;font-family:"IBM Plex Serif",Georgia,serif;font-size:17.5px;line-height:2.3;margin:12px 0;overflow-x:auto}
.eq>.ex{flex:1;white-space:nowrap}.eq>.no{flex:none;font:500 14px "IBM Plex Sans",sans-serif;color:var(--mute);font-variant-numeric:tabular-nums}
.fr{display:inline-flex;flex-direction:column;vertical-align:middle;text-align:center;margin:0 3px;line-height:1.3;font-size:.92em}
.fr>span:first-child{border-bottom:1px solid currentColor;padding:0 5px 2px}.fr>span:last-child{padding:2px 5px 0}
.sq{white-space:nowrap}.sq>.rt{border-top:1px solid currentColor;padding:1px 3px 0;display:inline-block;line-height:1.3}
.big-op{font-size:1.35em;vertical-align:-.12em}
.sym{display:grid;grid-template-columns:minmax(80px,max-content) minmax(0,1fr);gap:3px 16px;margin:6px 0 14px;font-size:14.5px;max-width:92ch}
.sym dt{font-family:"IBM Plex Serif",serif;font-weight:600;white-space:nowrap}.sym dd{margin:0;color:var(--mute)}
@media(max-width:600px){.sym{grid-template-columns:minmax(0,1fr)}.sym dd{margin-bottom:5px}}
.calc{font:14px/1.75 ui-monospace,"IBM Plex Mono",Menlo,monospace;background:var(--bg);border:1px solid var(--line);border-radius:6px;padding:9px 13px;margin:8px 0;overflow-x:auto;white-space:pre}
.calc .c{color:var(--mute)}
/* angka */
.kv{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:10px;margin:10px 0}
.kv div{border:1px solid var(--line);border-radius:10px;padding:10px 12px;background:var(--bg)}.kv b{display:block;font-size:22px;font-variant-numeric:tabular-nums;line-height:1.25}.kv span{font-size:13px;color:var(--mute)}
.pill{display:inline-block;padding:2px 10px;border-radius:20px;font-size:13px;font-weight:600;white-space:nowrap}
.pill.no{background:var(--grid);color:var(--mute)}.pill.yes{background:color-mix(in srgb,var(--d) 16%,transparent);color:var(--d)}.pill.ok{background:color-mix(in srgb,var(--h) 16%,transparent);color:var(--h)}
.ctl{display:flex;flex-wrap:wrap;gap:10px 16px;align-items:end;margin:10px 0}
.ctl label{font-size:14px;color:var(--mute);display:grid;gap:4px}
.ctl input[type=number],.ctl input[type=text]{width:120px}
.ctl label.grow{flex:1 1 220px}
.msg{margin-top:10px;font-size:15px}.msg.err{color:var(--d)}
.prog{height:4px;background:var(--line);border-radius:2px;overflow:hidden;margin-top:12px;display:none}.prog i{display:block;height:100%;width:0;background:var(--h);transition:width .15s}
.drop{border:2px dashed var(--line);border-radius:12px;padding:24px;text-align:center;background:var(--bg)}
.drop.on{border-color:var(--h);background:color-mix(in srgb,var(--h) 7%,var(--bg))}.drop p{margin:6px auto}
.vh{position:absolute;width:1px;height:1px;opacity:0;overflow:hidden;clip:rect(0 0 0 0)}
.row{display:flex;gap:10px;flex-wrap:wrap;align-items:center;justify-content:center;margin-top:12px}
.navb{display:flex;justify-content:space-between;gap:10px;margin-top:40px;flex-wrap:wrap}
/* gambar */
.fig{position:relative;min-height:320px}.fig>svg{position:absolute;inset:0;width:100%;height:100%}
.fig.sm{min-height:220px}.fig.raw{border:1px solid var(--line);border-radius:8px;background:var(--bg)}
.fig.box{border:1px solid var(--line);border-radius:8px;background:var(--bg)}
.g2{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px}.g3{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px}
@media(max-width:860px){.g2,.g3{grid-template-columns:minmax(0,1fr)}}
.cap{font-size:13.5px;color:var(--mute);margin:6px 0 0}
.legend{display:flex;flex-wrap:wrap;gap:6px 16px;margin:8px 0;font-size:14px}.legend span{display:inline-flex;align-items:center;gap:6px}
.sw{display:inline-block;width:14px;height:14px;border-radius:3px;flex:none;border:1px solid var(--line)}
.head{width:100%;max-width:330px;height:auto;display:block;margin:0 auto}
.heads{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:16px;max-width:700px}
/* alur */
.flow{display:grid;gap:0;margin:16px 0}
.fst{display:grid;grid-template-columns:44px minmax(0,1fr);gap:14px;position:relative;padding-bottom:14px}
.fst:not(:last-child)::before{content:'';position:absolute;left:21px;top:44px;bottom:0;width:2px;background:var(--line)}
.fst .fn{width:44px;height:44px;border-radius:50%;display:grid;place-items:center;background:var(--ink);color:var(--bg);font:600 17px "IBM Plex Serif",serif;text-decoration:none;position:relative;z-index:1}
.fst.io .fn{background:var(--paper);color:var(--ink);border:2px solid var(--ink);font-size:13px}
.fst .fb{border:1px solid var(--line);border-radius:12px;padding:12px 16px;background:var(--paper)}
.fst .fb>b{font-family:"IBM Plex Serif",serif;font-size:18px}.fst .fb>b a{text-decoration:none}
.fst .fb ul{margin:6px 0 4px;padding-left:20px;font-size:14.5px}.fst .fb li{margin:2px 0}
.dim{display:inline-block;font:13px ui-monospace,monospace;background:color-mix(in srgb,var(--acc) 12%,transparent);color:var(--ink);padding:2px 8px;border-radius:6px;margin-top:4px}
.bars2{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:24px}@media(max-width:700px){.bars2{grid-template-columns:minmax(0,1fr)}}
.bgrp h5{margin:0 0 8px;font-size:14px}.brow{display:grid;grid-template-columns:86px minmax(0,1fr);gap:10px;align-items:center;padding:6px 0;border-bottom:1px solid var(--line);font-size:14px}
.bb{display:grid;gap:3px;padding-right:44px}.bar{position:relative;height:16px;border-radius:3px;min-width:2px}
.bar em{position:absolute;left:calc(100% + 6px);top:50%;transform:translateY(-50%);font-style:normal;font-size:12px;white-space:nowrap;color:var(--ink);font-variant-numeric:tabular-nums}
.cm td,.cm th{padding:9px 12px}.cm td.ok{background:color-mix(in srgb,var(--h) 12%,transparent)}.cm td.bad{background:color-mix(in srgb,var(--d) 10%,transparent)}
.coef{display:grid;gap:4px;max-width:820px}.crow{display:grid;grid-template-columns:170px minmax(0,1fr) 130px;gap:10px;align-items:center;font-size:14px}.cbar{position:relative;height:14px;background:linear-gradient(var(--line),var(--line)) center/1px 100% no-repeat}.cbar i{position:absolute;top:2px;bottom:2px;border-radius:2px}
.wbars{display:grid;gap:2px;align-items:end;height:90px;margin:8px 0 2px}.wbars i{display:block;background:var(--al);border:1px solid color-mix(in srgb,var(--h) 50%,transparent);border-bottom:0}
.heat td.c{text-align:center;font-variant-numeric:tabular-nums;white-space:nowrap}
.fcards{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}@media(max-width:860px){.fcards{grid-template-columns:minmax(0,1fr)}}
.fcard{border:1px solid var(--line);border-radius:12px;padding:14px 16px;background:var(--bg)}
.fcard h5{margin:0;font-size:16px;font-family:"IBM Plex Serif",serif}.fcard .fig{min-height:190px}
.fhd{display:flex;justify-content:space-between;align-items:flex-start;gap:10px}
.nums{display:flex;flex-wrap:wrap;gap:4px 16px;font-size:14px;margin:6px 0 0}.nums b{font-variant-numeric:tabular-nums}
details.more{border:1px solid var(--line);border-radius:10px;background:var(--bg);margin:10px 0}
details.more>summary{cursor:pointer;padding:10px 14px;font-weight:500;min-height:44px;display:flex;align-items:center;gap:8px;list-style:none}
details.more>summary::-webkit-details-marker{display:none}details.more>summary::before{content:'▸';color:var(--mute)}details.more[open]>summary::before{content:'▾'}
details.more>div{padding:0 14px 12px}
.qa details{border-bottom:1px solid var(--line)}
.qa summary{cursor:pointer;padding:9px 0;font-weight:500;min-height:42px;display:flex;align-items:center;gap:8px;list-style:none}
.qa summary::-webkit-details-marker{display:none}.qa summary::before{content:'T';flex:none;width:22px;height:22px;border-radius:50%;display:grid;place-items:center;font-size:12px;font-weight:700;background:var(--grid);color:var(--mute)}
.qa details>p,.qa details>div{margin:0 0 12px 30px}
.key{counter-reset:k;list-style:none;padding:0}.key li{counter-increment:k;position:relative;padding-left:34px;margin:8px 0}
.key li::before{content:counter(k);position:absolute;left:0;top:1px;width:24px;height:24px;border-radius:50%;background:var(--ink);color:var(--bg);display:grid;place-items:center;font:600 12px system-ui}
.big{font-family:"IBM Plex Serif",serif;font-size:clamp(20px,2.3vw,25px);line-height:1.32;max-width:52ch;margin:4px 0 12px}
.exp td.sg{background:color-mix(in srgb,var(--d) 16%,transparent);font-weight:600}.exp th[colspan]{background:var(--grid);color:var(--ink)}
.bands{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:10px;margin:14px 0}@media(max-width:760px){.bands{grid-template-columns:repeat(2,minmax(0,1fr))}}
.bd{border:1px solid var(--line);border-radius:10px;padding:10px 12px;background:var(--bg);font-size:14px}.bd b{display:block;font-family:"IBM Plex Serif",serif;font-size:18px}.bd i{font-style:normal;color:var(--mute)}
.bd svg{width:100%;height:30px;display:block;margin:6px 0}.bd.hl-t{background:var(--th)}.bd.hl-a{background:var(--al)}
.nm{min-height:36px;width:170px;padding:0 8px}
.ponly{display:none}
.copy{display:flex;gap:10px;flex-wrap:wrap}
textarea{width:100%;min-height:140px;font:13px/1.4 ui-monospace,monospace;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink);padding:10px;display:none;margin-top:10px}
/* ---------- cetak (PDF per poin) ---------- */
@page{size:A4;margin:16mm 15mm 16mm 15mm}
@media print{
 :root{color-scheme:light!important;--bg:#fff;--paper:#fff;--ink:#16191c;--mute:#4f575e;--line:#d3d8dc;--grid:#eef1f3;--th:#f3e9ff;--al:#e6f4ea;--h:#0f7f86;--d:#b0215f;--acc:#2f5d8a;--rFp:#c9cfd4;--rF:#f6d9a3;--rC:#bcd3f7;--rP:#dcc7f5;--rO:#bfe5c7}
 body{font-size:10.5pt;line-height:1.5;background:#fff}
 .side,.mbar,.scrim,.navb,.noprint,.drop,.ctl button,.prbtn{display:none!important}
 .app{display:block}.tab{padding:0}.tab:not(.on){display:none!important}.tab>.wrap{max-width:none}
 .ponly{display:block}
 h1{font-size:20pt}h2{font-size:18pt}h3{font-size:13.5pt;break-after:avoid;margin-top:1.4em}h4{font-size:11.5pt;break-after:avoid}
 p,li{max-width:none}.lead{font-size:11.5pt}
 .eq,.calc,.fcard,.spec,figure,.fig,.kv,tr,.fst,.cm,.bd,.heads{break-inside:avoid}
 .g2,.g3{display:block}.g2>*,.g3>*{margin-bottom:10px}.g3 .fig.sm{min-height:180px}
 select{min-height:0;padding:0 2px;border:0;background:none;appearance:none;-moz-appearance:none;font-size:inherit}
 .tbl-wrap td,.tbl-wrap th{padding:2px 6px}
 input[type=range]{display:none}
 .eq{font-size:11.5pt;line-height:2.1}.eq>.ex{white-space:normal}.calc{font-size:8.6pt;white-space:pre-wrap;line-height:1.6}
 .tbl-wrap{max-height:none!important;overflow:visible!important;border:0}.scroll{overflow:visible}
 table{font-size:9pt}th,td{padding:4px 6px}
 details.more>div,.qa details>p,.qa details>div{display:block}
 a{text-decoration:none}
 .toc{columns:2;font-size:9.5pt}
 .live{border-left-width:3px}
 .fig.raw{max-height:none}
}
.phdr{border-bottom:2px solid var(--ink);padding-bottom:8px;margin-bottom:16px;font-size:9.5pt;color:var(--mute)}
.phdr b{color:var(--ink)}
.fst.done .fn{background:var(--h);border-color:var(--h);color:#fff}
.fst.done .fb{border-color:color-mix(in srgb,var(--h) 45%,var(--line))}
/* lapisan ramah pemula */
.easy{border:1px solid color-mix(in srgb,var(--h) 40%,var(--line));border-radius:12px;padding:14px 20px;background:color-mix(in srgb,var(--h) 6%,var(--paper));margin:20px 0 26px;max-width:92ch}
.easy .ek{font:600 11px/1.2 var(--mono,monospace);letter-spacing:.08em;text-transform:uppercase;color:var(--h);margin:0 0 8px}
.easy p{margin:8px 0}.easy ol{margin:4px 0 8px;padding-left:22px}.easy li{margin:3px 0}
.gl{display:grid;grid-template-columns:minmax(120px,max-content) 1fr;gap:4px 16px;margin:6px 0 4px;font-size:.94em}
.gl dt{font-weight:600}.gl dd{margin:0;color:var(--mute,inherit)}
.gist{margin:-2px 0 12px;padding:6px 12px;border-radius:8px;background:color-mix(in srgb,var(--h) 8%,transparent);max-width:86ch;font-size:.95em}
.gist b{color:var(--h)}
body.nob [data-easy]{display:none!important}
@media (max-width:640px){.gl{grid-template-columns:1fr}.gl dd{margin-bottom:6px}}
@media print{.easy,.gist{break-inside:avoid}}
.eq>.lv{flex:none;margin-left:auto;font:600 10.5px/1.3 "IBM Plex Sans",sans-serif;letter-spacing:.04em;text-transform:uppercase;padding:2px 8px;border-radius:999px;border:1px solid var(--line);color:var(--mute);white-space:nowrap}
.eq>.lv.inti{border-color:var(--h);color:var(--h);background:color-mix(in srgb,var(--h) 10%,transparent)}
.eq[data-lv="inti"]{border-left-color:var(--h)}

.mini{margin:6px 0 16px;padding:8px 14px;border:1px dashed color-mix(in srgb,var(--h) 55%,var(--line));border-radius:8px;max-width:86ch;font-size:.95em;background:color-mix(in srgb,var(--h) 4%,transparent)}
.mini>b:first-child{display:block;color:var(--h);font-size:.86em;letter-spacing:.03em;margin-bottom:2px}
@media print{.mini{break-inside:avoid}.eq>.lv{font-size:7.5pt}}
@media (max-width:640px){.eq{flex-wrap:wrap}.eq>.lv{order:3}}
.fph{font:600 12px/1.3 "IBM Plex Sans",sans-serif;letter-spacing:.06em;text-transform:uppercase;color:var(--h);margin:14px 0 10px;padding-left:58px}
.fph:first-child{margin-top:0}
.fst .fb>.pill{margin-left:6px;font-size:11.5px;vertical-align:2px;text-decoration:none}
.fst .fn{font-size:16px}
@media print{.fph{break-after:avoid}}
.fst .fb>.pill{margin-left:6px;font-size:11.5px;vertical-align:2px}
.inapp{margin:8px 0 6px;padding:6px 10px;border-radius:8px;background:color-mix(in srgb,var(--acc) 8%,transparent);font-size:13.5px;line-height:1.55}
.inapp>b{display:inline-block;margin-right:6px;font:600 10.5px/1 "IBM Plex Sans",sans-serif;letter-spacing:.06em;text-transform:uppercase;color:var(--acc)}

</style>
</head>
<body>
<div class="app">
<main class="main" id="main">
<div class="mbar"><button class="hamb" id="hamb" type="button" aria-label="Buka menu" aria-controls="side" aria-expanded="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg></button><b id="mtitle"></b></div>
<!-- ===================== RINGKASAN ===================== -->
<section class="tab" id="p0"><div class="wrap">
<div class="ponly phdr"><b>Ringkasan penelitian dan alur kerja</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<p class="kick">Ringkasan penelitian</p>
<h1 style="max-width:42ch">Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat</h1>
<p class="lead">Analisis spektral EEG istirahat mata tertutup pada dataset terbuka Mumtaz (2016): daya theta (4–8 Hz) dan alpha (8–13 Hz), asimetri alpha frontal, dan frekuensi alpha dibandingkan antara pasien gangguan depresi mayor (MDD) dan kontrol sehat, lalu diuji kemampuannya mengklasifikasikan individu. Seluruh perhitungan berjalan di browser; tidak ada data yang dikirim ke server.</p>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF ringkasan ini</button>

<nav class="toc" aria-label="Isi ringkasan"><b>Isi</b>
<a href="#p0-1">R.1 Latar belakang</a><a href="#p0-2">R.2 Pertanyaan penelitian dan hipotesis</a><a href="#p0-3">R.3 Desain penelitian</a><a href="#p0-4">R.4 Data</a><a href="#p0-5">R.5 Alur kerja penelitian</a><a href="#p0-6">R.6 Hasil utama</a><a href="#p0-7">R.7 Pembagian tugas</a><a href="#p0-8">R.8 Cara memakai halaman ini</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Ceritanya singkat.</b> Otak menghasilkan listrik yang sangat kecil dan bisa direkam dari kulit kepala; rekamannya disebut <b>EEG</b>. Listrik itu bergelombang. Gelombang yang naik-turun 4–8 kali per detik disebut <b>theta</b>, yang 8–13 kali per detik disebut <b>alpha</b>. Sejumlah penelitian menduga pola alpha dan theta pasien depresi berbeda dari orang sehat. Kita menguji dugaan itu pada 56 rekaman terbuka dengan dua pertanyaan: (1) apakah rata-rata kedua kelompok berbeda, dan (2) apakah komputer bisa menebak seseorang sehat atau depresi dari satu rekaman. Jawaban singkatnya: tidak ada perbedaan yang meyakinkan, dan tebakan komputer setara menebak acak.</p>
<p><b>Pengibaratan.</b> Bayangkan menganalisis rekaman suara dua kelompok orkestra. (1) Kumpulkan rekamannya. (2) Buang bagian yang rusak: batuk, ketukan mikrofon, dengung listrik. (3) Pisahkan suara menurut nada. (4) Ukur seberapa keras nada-nada tertentu. (5) Bandingkan kedua kelompok. (6) Latih komputer menebak sebuah rekaman berasal dari kelompok mana. (7) Simpulkan. Tujuh poin di halaman ini mengikuti urutan yang sama.</p>
<p><b>Istilah penting</b></p><dl class="gl"><dt>EEG</dt><dd>electroencephalography: rekaman tegangan listrik otak dari elektroda di kulit kepala</dd><dt>Kanal / elektroda</dt><dd>satu titik rekam di kepala; dataset ini punya 19 kanal</dd><dt>Hz (hertz)</dt><dd>jumlah getaran per detik; 10 Hz = 10 kali naik-turun per detik</dd><dt>µV (mikrovolt)</dt><dd>sepersejuta volt; amplitudo EEG sekitar 10–100 µV</dd><dt>Spektrum / daya</dt><dd>grafik seberapa kuat setiap frekuensi di dalam sinyal</dd><dt>Pita</dt><dd>rentang frekuensi bernama, misal theta 4–8 Hz, alpha 8–13 Hz</dd><dt>Fitur</dt><dd>satu angka ringkasan dari rekaman, misal “persentase daya alpha”</dd><dt>MDD</dt><dd><i>major depressive disorder</i>, gangguan depresi mayor</dd><dt>p dan q</dt><dd>ukuran seberapa mungkin perbedaan muncul karena kebetulan; q adalah p yang sudah dikoreksi karena banyak uji. Bermakna bila &lt; 0,05</dd><dt>d (Cohen)</dt><dd>besar perbedaan dalam satuan simpangan baku: 0,2 kecil, 0,5 sedang, 0,8 besar</dd><dt>Akurasi, AUC</dt><dd>seberapa sering tebakan model benar; AUC 0,5 = setara lempar koin, 1 = sempurna</dd></dl>
<p><b>Cara membaca rumus.</b> Rumus tidak perlu dihafal; cukup pahami <i>apa yang dihitung</i>. Di bawah setiap rumus ada daftar arti setiap lambang. Beberapa tanda yang sering muncul: <b>Σ</b> = jumlahkan semua; <b>x̄</b> (garis di atas) = rata-rata; huruf kecil di bawah seperti x<sub>c</sub> = “untuk kanal c”; <b>|x|</b> = nilai mutlak (tanpa tanda minus); <b>ln</b> dan <b>log<sub>10</sub></b> = logaritma; <b>[a, b)</b> = dari a sampai sebelum b. Setiap rumus diberi tanda: <b>inti</b> = perlu dipahami, disertai contoh hitung mini dengan angka kecil yang bisa dihitung pakai kalkulator; <b>lanjutan</b> = cukup tahu gunanya. Dari 53 rumus, 22 tergolong inti. Setiap blok “Hasil pada data” menunjukkan rumus yang sama diisi dengan angka sungguhan.</p>
</div><!--/pemula-->

<h3 id="p0-1">R.1 Latar belakang</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Depresi didiagnosis lewat wawancara; para peneliti mencari penanda yang lebih objektif dari EEG, dan alpha serta theta sering disebut sebagai kandidatnya.</p>
<p>Gangguan depresi mayor (<i>major depressive disorder</i>, MDD) ditegakkan secara klinis melalui wawancara terstruktur dan kriteria baku (DSM atau ICD). Sampai sekarang belum ada penanda biologis yang diterima untuk diagnosis. Elektroensefalografi (EEG) istirahat banyak diteliti sebagai calon penanda karena murah, non-invasif, dan beresolusi waktu milidetik. Empat hipotesis yang paling sering diuji pada pita alpha dan theta adalah:</p>
<ol>
<li><b>Hipoaktivasi kortikal</b>: daya alpha lebih tinggi pada MDD, karena alpha dianggap berbanding terbalik dengan aktivitas korteks di bawah elektroda.</li>
<li><b>Asimetri alpha frontal (FAA)</b>: model pendekatan–penghindaran Davidson (1992) memprediksi alpha frontal kiri relatif lebih besar daripada kanan pada MDD, sehingga FAA = ln α<sub>F4</sub> − ln α<sub>F3</sub> lebih rendah.</li>
<li><b>Theta frontal</b>: theta frontal-midline dikaitkan dengan aktivitas korteks singulat anterior rostral, yang diduga berubah pada MDD.</li>
<li><b>Perlambatan alpha</b>: frekuensi puncak alpha (PAF) lebih rendah pada MDD.</li>
</ol>
<p>Bukti empirisnya tidak konsisten. Meta-analisis van der Vinne dkk. (2017) atas 1.883 pasien dan 2.161 kontrol menemukan FAA praktis tidak berbeda (d = −0,007). Tinjauan Newson &amp; Thiagarajan (2019) menyimpulkan bahwa perubahan daya pita EEG pada depresi kecil, heterogen, dan tidak spesifik. Di sisi lain, banyak studi pembelajaran mesin melaporkan akurasi di atas 90% pada dataset yang sama dengan yang dipakai di sini, umumnya dengan validasi pada tingkat potongan (epoch) sehingga potongan dari subjek yang sama berada di data latih dan data uji sekaligus. Penelitian ini menguji ulang hipotesis tersebut dengan pra-pemrosesan yang terdokumentasi, statistik tingkat subjek, dan validasi tanpa kebocoran.</p>

<h3 id="p0-2">R.2 Pertanyaan penelitian dan hipotesis</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Dua pertanyaan: apakah rata-rata kedua kelompok berbeda (RQ1), dan apakah kelompok satu orang bisa ditebak dari rekamannya (RQ2).</p>
<div class="scroll"><table><thead><tr><th style="width:18%">Tingkat</th><th>Pertanyaan</th><th>Hipotesis statistik</th><th style="width:16%">Dijawab di</th></tr></thead><tbody>
<tr><td><b>Kelompok</b></td><td>Apakah rata-rata fitur theta dan alpha berbeda antara kelompok MDD dan kontrol sehat?</td><td>Untuk setiap fitur j: H<sub>0</sub>: μ<sub>D,j</sub> = μ<sub>H,j</sub>; H<sub>1</sub>: μ<sub>D,j</sub> ≠ μ<sub>H,j</sub> (dua sisi). Tingkat signifikansi 0,05 setelah koreksi <i>false discovery rate</i> (FDR) Benjamini–Hochberg atas 8 fitur.</td><td><a href="#p5">Poin 5</a></td></tr>
<tr><td><b>Individu</b></td><td>Apakah kombinasi fitur dapat mengklasifikasikan seorang subjek baru sebagai MDD atau sehat lebih baik daripada peluang?</td><td>H<sub>0</sub>: label kelompok dapat dipertukarkan terhadap fitur (kinerja klasifikasi = tingkat peluang). Diuji dengan uji permutasi pada akurasi seimbang hasil validasi <i>leave-one-out</i> bersarang.</td><td><a href="#p6">Poin 6</a></td></tr>
</tbody></table></div>
<p class="small mute">Kedua pertanyaan berbeda. Rata-rata dua kelompok dapat berbeda bermakna walaupun sebaran individunya hampir seluruhnya tumpang-tindih; sebaliknya klasifikasi individu menuntut pemisahan yang jauh lebih besar.</p>

<h3 id="p0-3">R.3 Desain penelitian</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Kita membandingkan dua kelompok yang sudah ada dari satu kali rekaman; tidak ada perlakuan yang diberikan, jadi hasilnya hubungan, bukan sebab-akibat.</p>
<div class="scroll"><table class="small"><tbody>
<tr><th style="width:26%">Jenis</th><td>Analisis sekunder data terbuka; observasional, potong lintang, kasus–kontrol, dua kelompok independen</td></tr>
<tr><th>Unit analisis</th><td>Subjek (satu rekaman EEG mata tertutup per subjek). Ukuran sampel = jumlah subjek, bukan jumlah potongan atau sampel tegangan.</td></tr>
<tr><th>Variabel independen</th><td>Status diagnosis: MDD (kriteria DSM-IV) atau kontrol sehat, ditetapkan tim peneliti asli</td></tr>
<tr><th>Variabel dependen</th><td>Delapan fitur spektral: daya theta dan alpha relatif (%), daya theta dan alpha absolut (µV²), rasio θ/α, FAA, PAF (Hz), frekuensi pusat alpha/CoG (Hz); ditambah daya relatif per area (frontal, sentral, parietal, oksipital) dan per kanal</td></tr>
<tr><th>Kovariat</th><td>Tidak tersedia pada tingkat subjek (usia, jenis kelamin, keparahan, obat). Dicatat sebagai keterbatasan.</td></tr>
<tr><th>Analisis</th><td>Uji-t Welch (skala ln untuk variabel positif-miring), Mann–Whitney U sebagai uji pembanding, Cohen's d dan 95% CI, FDR Benjamini–Hochberg; regresi logistik L2 dengan validasi <i>leave-one-out</i> bersarang dan uji permutasi</td></tr>
</tbody></table></div>

<h3 id="p0-4">R.4 Data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Data: 56 rekaman EEG mata tertutup sekitar 5 menit dari dataset publik.</p>
<p>Dataset <b>“MDD Patients and Healthy Controls EEG Data (New)”</b> (Mumtaz, 2016; figshare, doi:10.6084/m9.figshare.4244171.v2; CC BY 4.0), dikumpulkan di Hospital Universiti Sains Malaysia (HUSM). Rekaman 19 kanal sistem 10–20, referensi telinga terhubung (<i>linked ears</i>), frekuensi sampling 256 Hz, kondisi istirahat mata tertutup (EC) ±5 menit. Dari 64 subjek pada penelitian asli (34 MDD, 30 sehat), 58 file EC tersedia di figshare dan dua pasang di antaranya identik byte demi byte. Setelah duplikat disisihkan, dianalisis <b class="H">27 subjek sehat</b> dan <b class="D">29 subjek MDD</b>. Rincian di <a href="#p1">Poin 1</a>.</p>

<h3 id="p0-5">R.5 Alur kerja penelitian</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Tahap 0 adalah perencanaan; tahap 1–7 sama dengan Poin 1–7 di menu. Setiap tahap menjelaskan apa yang dikerjakan dalam penelitian dan di bagian mana aplikasi memperagakannya.</p>
<p>Alur penelitian dipetakan langsung ke susunan halaman ini: <b>tahap 0 = Ringkasan</b> dan <b>tahap 1–7 = Poin 1–7</b>. Setiap tahap memuat dua hal: apa yang dikerjakan dalam penelitian sungguhan, dan di bagian mana halaman ini memperagakannya pada data asli (kotak <b>Di aplikasi</b>). Tanda ✓ pada nomor muncul setelah tahap itu dihitung pada data yang dimuat.</p>
<div class="flow" id="flow">

<div class="fst io"><a class="fn" href="#p0-1">0</a><div class="fb"><b><a href="#p0-1">Perencanaan penelitian</a></b> <span class="pill no">sebelum menyentuh data</span><ul>
 <li>Studi literatur: hipotesis hipoaktivasi kortikal (alpha), asimetri alpha frontal (FAA), theta frontal, perlambatan alpha (PAF); hasil antarstudi tidak konsisten.</li>
 <li>Merumuskan RQ1 (beda kelompok) dan RQ2 (klasifikasi individu) beserta hipotesis.</li>
 <li>Desain kasus–kontrol potong lintang dengan data sekunder; menetapkan pita, fitur, ambang artefak, uji statistik, dan cara validasi <i>sebelum</i> melihat hasil; analisis daya (n ≈ 28 per kelompok → daya 46% untuk d = 0,5).</li></ul>
 <div class="inapp"><b>Di aplikasi</b> R.1 latar belakang · R.2 pertanyaan dan hipotesis · R.3 desain · <a href="#p1-9">1.9</a> ukuran sampel · <a href="#p5-8">5.8</a> daya uji</div>
 <span class="dim">luaran: proposal / protokol analisis</span></div></div>

<div class="fst" data-st="p1"><a class="fn" href="#p1">1</a><div class="fb"><b><a href="#p1">Dataset: pengadaan dan kurasi data</a></b><ul>
 <li>Memilih dataset Mumtaz (2016) dengan kriteria inklusi: istirahat mata tertutup, 19 kanal 10–20, 256 Hz, referensi telinga.</li>
 <li>Membaca file EDF dan mengonversi angka mentah ke µV.</li>
 <li>Memeriksa kelengkapan (6 rekaman tidak tersedia) dan duplikat (2 pasang identik), lalu memberi label kelompok.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p1-10">1.10</a>: muat 58 file → tabel rekaman, tombol sisihkan duplikat, hitungan header file (rumus 1.4–1.6)</div>
 <span class="dim">luaran: tabel karakteristik sampel, 27 sehat + 29 MDD</span></div></div>

<div class="fst" data-st="p2"><a class="fn" href="#p2">2</a><div class="fb"><b><a href="#p2">Pembersihan sinyal: pra-pemrosesan</a></b><ul>
 <li>Segmentasi 2 detik, detrending, penolakan potongan &gt; 100 µV.</li>
 <li>Deteksi dan interpolasi derau pita sempit (dengung alat).</li>
 <li>Kendali mutu antarkelompok: laju penolakan dan jumlah rekaman berdengung per kelompok.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p2-10">2.10</a>: pilih referensi, ambang, dan penanganan derau → <i>Jalankan pembersihan</i>; lihat sinyal mentah dengan potongan yang ditolak, spektrum resolusi tinggi, dan tabel per rekaman</div>
 <span class="dim">luaran: data bersih + laporan kendali mutu</span></div></div>

<div class="fst" data-st="p3"><a class="fn" href="#p3">3</a><div class="fb"><b><a href="#p3">Spektrum: analisis spektral</a></b><ul>
 <li>Estimasi PSD metode Welch (Hann 2 detik, Δf = 0,5 Hz), diperiksa dengan teorema Parseval.</li>
 <li>Membandingkan bentuk spektrum kedua kelompok dan memeriksa frekuensi rendah (indeks LF) untuk tanda perbedaan alat.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p3-10">3.10</a>: spektrum rata-rata kelompok, Welch dari dekat (satu potongan vs rata-rata), spektrum satu subjek, indeks LF</div>
 <span class="dim">luaran: gambar spektrum kelompok</span></div></div>

<div class="fst" data-st="p4"><a class="fn" href="#p4">4</a><div class="fb"><b><a href="#p4">Fitur: ekstraksi fitur</a></b><ul>
 <li>Menghitung daya absolut dan relatif theta/alpha, rasio θ/α, FAA, PAF, CoG, dan daya per area.</li>
 <li>Transformasi ln untuk fitur yang sebarannya miring.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p4-10">4.10</a>: hitungan fitur satu rekaman langkah demi langkah, matriks fitur semua subjek, unduh CSV</div>
 <span class="dim">luaran: matriks fitur 56 × 16 + statistik deskriptif</span></div></div>

<div class="fst" data-st="p5"><a class="fn" href="#p5">5</a><div class="fb"><b><a href="#p5">Perbandingan: uji hipotesis (menjawab RQ1)</a></b><ul>
 <li>Uji-t Welch, 95% CI, Cohen's d; dikonfirmasi Mann–Whitney U.</li>
 <li>Koreksi FDR Benjamini–Hochberg karena banyak fitur diuji sekaligus.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p5-10">5.10</a>: tabel 8 fitur (t, p, q, d), sebaran tiap orang, tabel FDR, perbandingan per area dan peta kepala · <a href="#p5-9">5.9</a> simulasi p, d, n</div>
 <span class="dim">luaran: tabel hasil uji + gambar sebaran</span></div></div>

<div class="fst" data-st="p6"><a class="fn" href="#p6">6</a><div class="fb"><b><a href="#p6">Uji model: klasifikasi (menjawab RQ2)</a></b><ul>
 <li>Regresi logistik L2; λ dipilih dengan validasi silang 5-lipat di dalam data latih.</li>
 <li>Evaluasi leave-one-out bersarang; akurasi, sensitivitas, spesifisitas, AUC dengan CI; uji permutasi.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p6-12">6.12</a>: tabel pemilihan λ, putaran Newton–Raphson, bobot model, matriks konfusi, kurva ROC dengan ambang yang bisa digeser, tombol uji permutasi</div>
 <span class="dim">luaran: tabel kinerja model, kurva ROC, p permutasi</span></div></div>

<div class="fst" data-st="p7"><a class="fn" href="#p7">7</a><div class="fb"><b><a href="#p7">Kesimpulan dan pelaporan</a></b><ul>
 <li>Uji kekokohan: analisis diulang dengan 19 konfigurasi; pemeriksaan perancu (pengaturan alat).</li>
 <li>Menilai lima kriteria, membandingkan dengan literatur, menulis keterbatasan dan rekomendasi.</li>
 <li>Menyusun laporan yang memuat semua hasil (termasuk yang tidak bermakna) dan semua parameter agar dapat diulang.</li></ul>
 <div class="inapp"><b>Di aplikasi</b> <a href="#p7-1">7.1–7.8</a>: jawaban RQ, lima kriteria, tabel 19 konfigurasi, perancu, kesimpulan · tombol <i>Cetak / simpan PDF</i> di setiap poin untuk bahan laporan</div>
 <span class="dim">luaran: jawaban RQ1 dan RQ2, laporan, presentasi</span></div></div>
</div>
<p class="note small"><b>Alur tidak selalu lurus.</b> Temuan di tahap 7 (dengung alat lebih sering pada rekaman sehat) bisa membuat kita kembali ke tahap 2. Di aplikasi, coba ubah pengaturan di Poin 2 dan lihat Poin 5–7 ikut berubah. Kaidahnya: aturan yang ditetapkan di tahap 0 tidak diganti setelah melihat hasil; setiap variasi dilaporkan sebagai analisis sensitivitas.</p>

<h3 id="p0-6">R.6 Hasil utama</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Tidak ada perbedaan bermakna antarkelompok, dan model menebak setara acak.</p>
<p class="small mute">Angka di bawah dihitung dengan mesin hitung halaman ini pada 27 + 29 rekaman dengan pengaturan bawaan (ambang 100 µV, derau pita sempit dihapus, daya total 1–40 Hz). Bila data dimuat, angka hidup di setiap poin akan sama.</p>
<div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n H">Sehat</th><th class="n D">MDD</th><th class="n">Efek [95% CI]</th><th class="n">d</th><th class="n">p</th><th class="n">q (FDR)</th></tr></thead><tbody id="r6tab"></tbody></table></div>
<ul>
<li><b>Tingkat kelompok:</b> tidak ada fitur yang berbeda bermakna (semua q ≥ 0,26); |d| terbesar 0,48 (FAA). Uji Mann–Whitney memberi kesimpulan yang sama.</li>
<li><b>Tingkat individu:</b> akurasi <i>leave-one-out</i> bersarang 46% (95% CI 34–59%) terhadap pembanding kelas mayoritas 52%; AUC 0,47 (95% CI 0,32–0,63); uji permutasi p = 0,41. Kinerja setara peluang.</li>
<li><b>Artefak:</b> 12 dari 27 rekaman sehat memuat derau pita sempit, semuanya pada 4,4–5,6 Hz, tepat di pita theta; hanya 1 dari 29 rekaman MDD memuat derau di pita theta (6,0 Hz). Bila derau ini tidak dihapus muncul perbedaan theta relatif palsu (sehat 34,2% vs MDD 17,0%; q = 0,002).</li>
<li><b>Kesimpulan:</b> pada data ini daya theta dan alpha, FAA, dan frekuensi alpha tidak membedakan MDD dari kontrol sehat, baik pada tingkat kelompok maupun individu; sejalan dengan meta-analisis yang ada.</li>
</ul>

<h3 id="p0-7">R.7 Pembagian tugas</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Setiap anggota memegang satu poin; Poin 7 dikerjakan bersama.</p>
<p>Poin 1–6 dibagi kepada enam anggota, satu poin per orang; Poin 7 dikerjakan bersama. Setiap anggota bertanggung jawab memahami teori, rumus, hitungan dengan data, dan menjawab pertanyaan penguji pada poinnya, serta menyerahkan keluarannya kepada anggota berikutnya. Nama yang diketik di sini tersimpan di browser ini dan tampil di kepala setiap poin.</p>
<div class="scroll"><table class="small"><thead><tr><th>Poin</th><th>Anggota</th><th>Cakupan</th><th>Diserahkan ke poin berikutnya</th></tr></thead><tbody>
<tr><td><b>1</b> <a href="#p1">Dataset</a></td><td><input class="nm" data-nm="1" type="text" placeholder="Anggota 1" aria-label="Nama anggota poin 1"></td><td>Dasar EEG, akuisisi dan digitalisasi, sumber dan protokol dataset, format EDF, pelabelan, kontrol kualitas, desain studi</td><td>Sinyal µV 19 kanal per subjek berlabel, tanpa duplikat (56 subjek)</td></tr>
<tr><td><b>2</b> <a href="#p2">Pembersihan sinyal</a></td><td><input class="nm" data-nm="2" type="text" placeholder="Anggota 2" aria-label="Nama anggota poin 2"></td><td>Jenis artefak, referensi, segmentasi, detrending, penolakan amplitudo, deteksi dan interpolasi derau pita sempit, kendali mutu antarkelompok</td><td>Indeks potongan bersih per subjek dan daftar frekuensi derau</td></tr>
<tr><td><b>3</b> <a href="#p3">Spektrum</a></td><td><input class="nm" data-nm="3" type="text" placeholder="Anggota 3" aria-label="Nama anggota poin 3"></td><td>DFT/FFT, resolusi, kebocoran dan jendela Hann, PSD, metode Welch, Parseval, rata-rata kelompok skala log, indeks frekuensi rendah</td><td>PSD 19 kanal × 257 frekuensi per subjek</td></tr>
<tr><td><b>4</b> <a href="#p4">Fitur</a></td><td><input class="nm" data-nm="4" type="text" placeholder="Anggota 4" aria-label="Nama anggota poin 4"></td><td>Daya pita absolut dan relatif, agregasi kanal dan area, rasio θ/α, FAA, PAF, CoG, transformasi log</td><td>Matriks subjek × fitur (56 × 8, dan 56 × 16 untuk model)</td></tr>
<tr><td><b>5</b> <a href="#p5">Perbandingan</a></td><td><input class="nm" data-nm="5" type="text" placeholder="Anggota 5" aria-label="Nama anggota poin 5"></td><td>Uji hipotesis, uji-t Welch, CI, Cohen's d, Mann–Whitney U, koreksi FDR, daya uji</td><td>Tabel efek, p, dan q per fitur, area, dan kanal</td></tr>
<tr><td><b>6</b> <a href="#p6">Uji model</a></td><td><input class="nm" data-nm="6" type="text" placeholder="Anggota 6" aria-label="Nama anggota poin 6"></td><td>Regresi logistik L2, IRLS, validasi silang, LOO bersarang, metrik, ROC/AUC, interval kepercayaan, uji permutasi</td><td>Probabilitas tiap subjek, metrik ± CI, p permutasi</td></tr>
<tr><td><b>7</b> <a href="#p7">Kesimpulan</a></td><td>Semua anggota</td><td>Sintesis lima kriteria, analisis sensitivitas, interpretasi, keterbatasan, rekomendasi</td><td>–</td></tr>
</tbody></table></div>

<h3 id="p0-8">R.8 Cara memakai halaman ini</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Muat data di Poin 1, jalankan pembersihan di Poin 2; poin-poin lain akan terisi otomatis.</p>
<ol>
<li>Unduh file <code>… EC.edf</code> dari figshare lalu muat di <a href="#p1">Poin 1</a>; sisihkan duplikat.</li>
<li>Jalankan pembersihan di <a href="#p2">Poin 2</a>. Spektrum, fitur, statistik, dan model (Poin 3–7) dihitung otomatis.</li>
<li>Setiap poin berisi: spesifikasi (tujuan, masukan, proses, keluaran, parameter), teori dengan rumus bernomor dan definisi setiap lambang, blok <span style="color:var(--acc);font-weight:600">HASIL PADA DATA</span> yang memakai angka rekaman yang dimuat, interpretasi, pertanyaan penguji beserta jawabannya, dan butir kunci.</li>
<li>Tombol <b>Cetak / simpan PDF</b> pada setiap poin menghasilkan dokumen poin itu saja, lengkap dengan angka data yang sedang dimuat.</li>
</ol>
<p class="note small">Alat penelitian dan pembelajaran, <b>bukan alat diagnosis klinis</b>.</p>
<div class="navb"><span></span><a class="btn" href="#p1">Poin 1 · Dataset →</a></div>
</div></section>

<!-- ===================== POIN 1 · DATASET ===================== -->
<section class="tab" id="p1"><div class="wrap">
<div class="ponly phdr"><b>Poin 1 · Dataset</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 1 dari 7</p><h2>Dataset</h2></div><span class="owner">Penanggung jawab: <b data-owner="1">Anggota 1</b></span></div>
<p class="lead">Asal fisiologis sinyal EEG, cara sinyal itu diubah menjadi bilangan, sumber dan protokol dataset Mumtaz, struktur file EDF, pelabelan kelompok, kontrol kualitas data, dan desain statistik yang menentukan seluruh analisis sesudahnya.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Menghasilkan himpunan rekaman yang terbaca benar dalam µV, berlabel benar, kondisinya seragam, dan bebas duplikat.</span></div>
 <div><b>Masukan</b><span>58 file <code>… EC.edf</code> dari figshare (±3,5 MB per file)</span></div>
 <div><b>Proses</b><span>Parsing header EDF → konversi digital ke µV → seleksi 19 kanal 10–20 → label dari nama file → sidik jari isi sinyal → penyisihan duplikat</span></div>
 <div><b>Keluaran</b><span>S = 56 subjek (27 sehat, 29 MDD), tiap subjek x<sub>c</sub>[n] untuk c = 1…19, n = 0…N−1, dalam µV</span></div>
 <div class="w"><b>Parameter tetap</b><span>f<sub>s</sub> = 256 Hz · 19 kanal (Fp1, Fp2, F7, F3, Fz, F4, F8, T3, C3, Cz, C4, T4, T5, P3, Pz, P4, T6, O1, O2) · referensi telinga terhubung · kondisi mata tertutup</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 1</button>
<nav class="toc" aria-label="Isi poin 1"><b>Isi</b>
<a href="#p1-1">1.1 Asal sinyal EEG</a><a href="#p1-2">1.2 Sistem 10–20 dan referensi</a><a href="#p1-3">1.3 Pita frekuensi</a><a href="#p1-4">1.4 Digitalisasi: sampling dan kuantisasi</a><a href="#p1-5">1.5 Sumber dan protokol dataset</a><a href="#p1-6">1.6 Struktur file EDF</a><a href="#p1-7">1.7 Pelabelan dan kondisi</a><a href="#p1-8">1.8 Kontrol kualitas data</a><a href="#p1-9">1.9 Desain statistik dan ukuran sampel</a><a href="#p1-10">1.10 Memuat data</a><a href="#p1-11">1.11 Pertanyaan penguji</a><a href="#p1-12">1.12 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Seperti menyiapkan bahan sebelum memasak: memastikan bahannya benar, labelnya benar, dan tidak ada yang terhitung dua kali.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Ambil 58 file rekaman mata tertutup dari figshare.</li><li>Baca bagian “kepala” setiap file (jumlah kanal, jumlah sampel per detik, skala), lalu ubah angka mentah menjadi mikrovolt.</li><li>Ambil 19 kanal EEG dan abaikan kanal lain.</li><li>Beri label dari nama file: <code>H</code> = sehat, <code>MDD</code> = depresi.</li><li>Cari file yang isinya kembar persis, lalu sisakan satu. Hasilnya 27 sehat + 29 depresi.</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (1.1), (1.2), (1.5). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>EDF</dt><dd>format file standar untuk rekaman medis: kepala berisi keterangan, badan berisi angka sinyal</dd><dt>Sampling 256 Hz</dt><dd>tegangan dicatat 256 kali per detik di setiap kanal</dd><dt>Referensi</dt><dd>titik acuan pengukuran tegangan; di sini kedua telinga</dd><dt>Mata tertutup (EC)</dt><dd>kondisi istirahat dengan mata terpejam; alpha paling jelas pada kondisi ini</dd><dt>Duplikat</dt><dd>dua file berbeda nama tetapi isinya identik; harus disisihkan agar satu orang tidak terhitung dua kali</dd></dl>
</div><!--/pemula-->

<h3 id="p1-1">1.1 Asal sinyal EEG</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Jutaan neuron yang bekerja serempak menghasilkan arus kecil. EEG menangkap “paduan suara” mereka, bukan neuron satu per satu.</p>
<p>EEG kulit kepala merekam selisih potensial listrik antara dua titik di permukaan kepala. Sumber utamanya bukan potensial aksi, melainkan <b>potensial pascasinaps</b> (eksitatori dan inhibitori) pada dendrit apikal <b>neuron piramidal</b> korteks. Neuron-neuron ini tersusun sejajar dan tegak lurus terhadap permukaan korteks, sehingga arus pascasinaps yang terjadi serentak membentuk dipol arus yang searah dan saling menjumlah (medan terbuka). Potensial aksi berlangsung terlalu singkat (±1 ms) dan arahnya tidak serempak, sehingga sumbangannya terhadap EEG kulit kepala dapat diabaikan.</p>
<p>Sinyal harus melewati cairan serebrospinal, tulang tengkorak, dan kulit yang bersifat sebagai konduktor volume. Akibatnya amplitudo di kulit kepala hanya ±10–100 µV, dan setiap elektroda menangkap campuran aktivitas dari area korteks yang luas (beberapa cm²). Diperkirakan diperlukan aktivitas sinkron pada area korteks sekitar 6–10 cm² agar terlihat di kulit kepala.</p>
<div class="def"><b>Konsekuensi untuk analisis.</b> (1) EEG mengukur derajat <i>sinkroni</i> populasi neuron, sehingga daya pita adalah ukuran sinkronisasi, bukan “jumlah aktivitas”. (2) Resolusi spasial rendah: perbedaan antarkanal yang bertetangga sangat berkorelasi. (3) Sinyal non-otak (mata, otot, jantung, alat) sering berorde sama atau lebih besar daripada sinyal otak, sehingga pembersihan (Poin 2) wajib. (4) Faktor non-neural (tebal tengkorak, impedansi kontak, penguatan alat) mengalikan seluruh spektrum, sehingga daya absolut antar-subjek sulit dibandingkan dan daya relatif diperlukan (Poin 4).</div>

<h3 id="p1-2">1.2 Sistem 10–20 dan referensi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Elektroda dipasang di posisi standar agar bisa dibandingkan antarorang. Setiap kanal adalah selisih tegangan elektroda itu terhadap telinga.</p>
<div class="g2"><div>
<div id="head1"></div>
<div class="legend"><span><i class="sw" style="background:var(--rFp)"></i>Fp (prefrontal)</span><span><i class="sw" style="background:var(--rF)"></i>F (frontal)</span><span><i class="sw" style="background:var(--rC)"></i>C, T3, T4 (sentral)</span><span><i class="sw" style="background:var(--rP)"></i>P, T5, T6 (parietal)</span><span><i class="sw" style="background:var(--rO)"></i>O (oksipital)</span></div>
<p class="cap">Gambar 1.1. Posisi 19 elektroda dataset, kepala dilihat dari atas (nasion di atas). Warna menunjukkan pengelompokan area yang dipakai di Poin 4.</p>
</div><div>
<p>Posisi elektroda mengikuti <b>sistem internasional 10–20</b>: jarak antar-elektroda adalah 10% atau 20% dari jarak nasion–inion dan jarak preaurikular kiri–kanan, sehingga posisinya sebanding secara anatomis pada ukuran kepala yang berbeda.</p>
<ul class="small">
<li><b>Huruf</b>: Fp prefrontal, F frontal, C sentral, T temporal, P parietal, O oksipital.</li>
<li><b>Angka</b>: ganjil = hemisfer kiri, genap = kanan; makin besar makin lateral. Akhiran <b>z</b> = garis tengah.</li>
<li><b>T3, T4, T5, T6</b> adalah nomenklatur lama; pada sistem 10–10 disebut T7, T8, P7, P8.</li>
</ul>
<p><b>Referensi.</b> Potensial selalu diukur sebagai selisih terhadap elektroda referensi. Dataset ini memakai referensi <b>telinga terhubung</b> (<i>linked ears</i>, LE): label kanal <code>EEG Fp1-LE</code> berarti V<sub>Fp1</sub> − V<sub>LE</sub>. Pilihan referensi mengubah amplitudo dan topografi, tetapi tidak menghilangkan aktivitas yang sama di semua kanal kecuali dengan re-referensi (Poin 2).</p>
</div></div>
<div class="eq" data-lv="inti"><span class="ex">v<sub>c</sub>(t) = φ<sub>c</sub>(t) − φ<sub>ref</sub>(t)</span><span class="lv inti">inti · wajib paham</span><span class="no">(1.1)</span></div>
<dl class="sym"><dt>v<sub>c</sub>(t)</dt><dd>tegangan yang terekam pada kanal c (µV)</dd><dt>φ<sub>c</sub>(t)</dt><dd>potensial pada elektroda c</dd><dt>φ<sub>ref</sub>(t)</dt><dd>potensial referensi; pada LE ≈ rata-rata potensial kedua mastoid/telinga</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (1.1)</b> Fp1 berpotensial 30 µV dan telinga 5 µV, maka yang terekam v = 30 − 5 = <b>25 µV</b>. Bila potensial telinga naik menjadi 15 µV, rekaman turun menjadi 15 µV walaupun otaknya sama. Itulah pengaruh referensi.</div><!--/mini-->

<h3 id="p1-3">1.3 Pita frekuensi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Gelombang EEG dinamai menurut kecepatannya: delta paling lambat, lalu theta, alpha, dan beta. Penelitian ini berfokus pada theta dan alpha.</p>
<p>Ritme EEG dikelompokkan menurut frekuensinya. Batas pita adalah konvensi; literatur memakai variasi seperti alpha 8–12 Hz atau theta 4–7 Hz. Penelitian ini memakai theta [4, 8) Hz dan alpha [8, 13) Hz, dan menguji pengaruh batas lain di Poin 7.</p>
<div class="bands" id="bands"></div>
<p>Alpha istirahat dominan di area posterior (oksipital–parietal) saat terjaga dengan mata tertutup, dan tertekan ketika mata dibuka (reaktivitas alpha, efek Berger). Theta pada orang dewasa terjaga relatif kecil; theta tinggi saat istirahat dapat menandakan kantuk. Karena alpha sangat bergantung pada kondisi mata, <b>semua rekaman harus dari kondisi yang sama</b>.</p>

<h3 id="p1-4">1.4 Digitalisasi: sampling dan kuantisasi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Komputer mengambil 256 “cuplikan” tegangan per detik dan menyimpan masing-masing sebagai bilangan bulat. Rumus 1.4 mengubah bilangan itu kembali ke µV.</p>
<p>Tegangan analog v(t) dicuplik setiap T<sub>s</sub> detik oleh konverter analog-ke-digital (ADC):</p>
<div class="eq" data-lv="inti"><span class="ex">x[n] = v(n·T<sub>s</sub>),&nbsp;&nbsp; T<sub>s</sub> = <span class="fr"><span>1</span><span>f<sub>s</sub></span></span>,&nbsp;&nbsp; N = f<sub>s</sub> · T</span><span class="lv inti">inti · wajib paham</span><span class="no">(1.2)</span></div>
<dl class="sym"><dt>x[n]</dt><dd>sampel ke-n (n = 0, 1, …, N−1)</dd><dt>f<sub>s</sub></dt><dd>frekuensi sampling, 256 Hz pada dataset ini</dd><dt>T<sub>s</sub></dt><dd>periode sampling, 1/256 = 3,906 ms</dd><dt>T</dt><dd>durasi rekaman (detik); N = jumlah sampel per kanal</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (1.2)</b> f<sub>s</sub> = 256 Hz berarti satu cuplikan setiap T<sub>s</sub> = 1/256 ≈ 0,0039 detik (3,9 ms). Rekaman 300 detik berisi N = 256 × 300 = <b>76.800</b> cuplikan per kanal.</div><!--/mini-->
<p><b>Teorema sampling Nyquist–Shannon.</b> Sinyal yang tidak memiliki komponen di atas f<sub>s</sub>/2 dapat direkonstruksi sempurna dari sampelnya. Komponen di atas batas ini tidak hilang, tetapi muncul sebagai frekuensi semu (<i>aliasing</i>):</p>
<div class="eq" data-lv="lanjut"><span class="ex">f<sub>N</sub> = <span class="fr"><span>f<sub>s</sub></span><span>2</span></span> = 128 Hz,&nbsp;&nbsp;&nbsp; f<sub>alias</sub> = | f − k · f<sub>s</sub> |,&nbsp; k = bilangan bulat yang membuat f<sub>alias</sub> ≤ f<sub>N</sub></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(1.3)</span></div>
<p>Karena itu amplifier memasang filter lolos-rendah analog (<i>anti-aliasing</i>) sebelum ADC. Makalah asli menyebut filter 0,1–70 Hz dan filter takik 50 Hz; header EDF menuliskan <code>HP:0.5Hz LP:80Hz</code>. Keduanya jauh di bawah f<sub>N</sub>, dan pita theta–alpha (4–13 Hz) berada di daerah lolos filter.</p>
<p><b>Kuantisasi.</b> EDF menyimpan setiap sampel sebagai bilangan bulat bertanda 16-bit. Resolusi amplitudo ditentukan oleh rentang fisik dibagi jumlah tingkat digital:</p>
<div class="eq" data-lv="lanjut"><span class="ex">q = <span class="fr"><span>p<sub>max</sub> − p<sub>min</sub></span><span>d<sub>max</sub> − d<sub>min</sub></span></span> = <span class="fr"><span>3.277 − (−3.277)</span><span>32.767 − (−32.768)</span></span> = 0,10001 µV per tingkat</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(1.4)</span></div>
<p>Galat kuantisasi seragam ±q/2 memiliki varians q²/12 ≈ 8,3·10<sup>−4</sup> µV², dapat diabaikan dibanding daya EEG (puluhan µV²).</p>

<h3 id="p1-5">1.5 Sumber dan protokol dataset</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Data berasal dari penelitian Mumtaz dkk. di Malaysia yang dibagikan terbuka. Kita hanya memakai rekaman mata tertutup.</p>
<div class="scroll"><table class="small"><tbody>
<tr><th style="width:26%">Nama</th><td>MDD Patients and Healthy Controls EEG Data (New)</td></tr>
<tr><th>Penyusun dan tahun</th><td>Wajid Mumtaz dkk. (Universiti Teknologi PETRONAS; Universiti Sains Malaysia), 2016</td></tr>
<tr><th>Repositori</th><td>figshare, doi:10.6084/m9.figshare.4244171.v2, lisensi CC BY 4.0</td></tr>
<tr><th>Makalah utama</th><td>Mumtaz W, Xia L, Mohd Yasin MA, Azhar Ali SS, Malik AS (2017). A wavelet-based technique to predict treatment outcome for Major Depressive Disorder. <i>PLoS ONE</i> 12(2):e0171409</td></tr>
<tr><th>Tujuan asli</th><td>Memprediksi respons terhadap antidepresan SSRI dari EEG sebelum pengobatan. Penelitian ini memakai data untuk pertanyaan lain (perbandingan MDD vs sehat).</td></tr>
<tr><th>Lokasi dan etik</th><td>Hospital Universiti Sains Malaysia (HUSM), Kelantan; disetujui komite etik HUSM</td></tr>
</tbody></table></div>
<h4>Peserta</h4>
<div class="scroll"><table class="small"><thead><tr><th></th><th class="D">MDD</th><th class="H">Kontrol sehat</th></tr></thead><tbody>
<tr><td>Jumlah (penelitian asli)</td><td>34 pasien rawat jalan</td><td>30, sepadan usia</td></tr>
<tr><td>Jenis kelamin</td><td>17 laki-laki, 17 perempuan</td><td>21 laki-laki, 9 perempuan</td></tr>
<tr><td>Usia (rerata ± SD)</td><td>40,3 ± 12,9 tahun</td><td>38,3 ± 15,6 tahun</td></tr>
<tr><td>Kriteria</td><td>Memenuhi kriteria diagnosis MDD DSM-IV</td><td>Tanpa gangguan psikiatri</td></tr>
<tr><td>Obat</td><td>Masa <i>washout</i> 2 minggu sebelum perekaman pertama; sesudahnya mulai SSRI</td><td>–</td></tr>
<tr><td>Skala klinis</td><td>BDI-II dan HADS (dinilai klinisi)</td><td>–</td></tr>
</tbody></table></div>
<h4>Protokol perekaman</h4>
<div class="scroll"><table class="small"><tbody>
<tr><th style="width:26%">Amplifier</th><td>Brain Master Discovery 24e (Brainmaster Technologies Inc.)</td></tr>
<tr><th>Elektroda</th><td>Topi EEG 19 sensor ber-gel, sistem 10–20</td></tr>
<tr><th>Referensi</th><td>Telinga terhubung (LE). Pada makalahnya data kemudian direferensi ulang ke <i>infinity reference</i>; file publik tetap berreferensi LE.</td></tr>
<tr><th>Sampling dan filter</th><td>256 Hz; makalah: band-pass 0,1–70 Hz dan takik 50 Hz; header EDF: HP 0,5 Hz, LP 80 Hz</td></tr>
<tr><th>Kondisi</th><td>Mata tertutup (EC) 5 menit, mata terbuka (EO) 5 menit, tugas <i>visual oddball</i> tiga rangsang 10 menit (TASK). Subjek duduk setengah berbaring dan diminta meminimalkan kedipan dan gerakan kepala.</td></tr>
<tr><th>Pra-pemrosesan makalah</th><td>Koreksi artefak mata, otot, dan jantung dengan <i>multiple source eye correction</i> (BESA); dipakai 2 menit data bersih. File publik tampak belum dikoreksi (kedipan masih terlihat), sehingga pembersihan dilakukan sendiri di Poin 2.</td></tr>
</tbody></table></div>
<p class="note small"><b>Label tidak berasal dari EEG.</b> Status MDD atau sehat ditetapkan oleh pemeriksaan klinis tim peneliti asli. Bila EEG dipakai untuk menentukan label lalu diuji terhadap label itu, penalaran menjadi melingkar.</p>

<h3 id="p1-6">1.6 Struktur file EDF</h3>
<p class="gist" data-easy><b>Singkatnya:</b> File EDF terdiri atas kepala (keterangan) dan badan (angka sinyal). Membaca kepala dengan benar menjadi syarat semua langkah berikutnya.</p>
<p><i>European Data Format</i> (Kemp dkk., 1992) terdiri dari header ASCII dan blok data biner. Header umum berukuran 256 byte, diikuti 256 byte untuk setiap sinyal (disusun per field, bukan per sinyal). Blok data berisi <i>data record</i> berurutan; tiap record memuat sampel semua sinyal secara berurutan, masing-masing bilangan bulat 16-bit <i>little-endian</i> komplemen dua.</p>
<div class="g2"><div><h4>Header umum (256 byte)</h4>
<table class="small"><thead><tr><th class="n">Byte</th><th>Isi</th></tr></thead><tbody>
<tr><td class="n">8</td><td>versi format (“0”)</td></tr><tr><td class="n">80</td><td>identitas pasien <span class="mute">(tidak dibaca/ditampilkan)</span></td></tr><tr><td class="n">80</td><td>identitas rekaman</td></tr><tr><td class="n">8 + 8</td><td>tanggal dan jam mulai</td></tr><tr><td class="n">8</td><td>panjang header (byte)</td></tr><tr><td class="n">44</td><td>cadangan</td></tr><tr><td class="n">8</td><td>jumlah data record n<sub>r</sub></td></tr><tr><td class="n">8</td><td>durasi satu record d<sub>r</sub> (detik)</td></tr><tr><td class="n">4</td><td>jumlah sinyal n<sub>s</sub></td></tr></tbody></table></div>
<div><h4>Header per sinyal (n<sub>s</sub> × 256 byte)</h4>
<table class="small"><thead><tr><th class="n">Byte</th><th>Isi</th><th>Nilai pada dataset</th></tr></thead><tbody>
<tr><td class="n">16</td><td>label</td><td><code>EEG Fp1-LE</code> …</td></tr><tr><td class="n">80</td><td>jenis transduser</td><td>kosong</td></tr><tr><td class="n">8</td><td>satuan fisik</td><td>uV</td></tr><tr><td class="n">8 + 8</td><td>p<sub>min</sub>, p<sub>max</sub></td><td>−3277, 3277</td></tr><tr><td class="n">8 + 8</td><td>d<sub>min</sub>, d<sub>max</sub></td><td>−32768, 32767</td></tr><tr><td class="n">80</td><td>pra-filter</td><td>HP:0.5Hz LP:80Hz</td></tr><tr><td class="n">8</td><td>sampel per record</td><td>256</td></tr><tr><td class="n">32</td><td>cadangan</td><td></td></tr></tbody></table></div></div>
<p>Konversi nilai digital d ke nilai fisik adalah pemetaan linear dua titik:</p>
<div class="eq" data-lv="inti"><span class="ex">x = (d − d<sub>min</sub>) · <span class="fr"><span>p<sub>max</sub> − p<sub>min</sub></span><span>d<sub>max</sub> − d<sub>min</sub></span></span> + p<sub>min</sub></span><span class="lv inti">inti · wajib paham</span><span class="no">(1.5)</span></div>
<div class="eq" data-lv="lanjut"><span class="ex">f<sub>s</sub> = <span class="fr"><span>n<sub>samp</sub></span><span>d<sub>r</sub></span></span>,&nbsp;&nbsp; T = n<sub>r</sub> · d<sub>r</sub>,&nbsp;&nbsp; ukuran file = 256 · (1 + n<sub>s</sub>) + 2 · n<sub>r</sub> · <span class="big-op">Σ</span><sub>i</sub> n<sub>samp,i</sub>&nbsp; byte</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(1.6)</span></div>
<dl class="sym"><dt>n<sub>samp,i</sub></dt><dd>jumlah sampel sinyal i dalam satu record (256 untuk semua sinyal di dataset ini)</dd><dt>n<sub>r</sub>, d<sub>r</sub></dt><dd>jumlah record dan durasi satu record (1 detik)</dd><dt>n<sub>s</sub></dt><dd>jumlah sinyal termasuk non-EEG: 21 (35 file) atau 23 (23 file)</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (1.5)</b> Bilangan tersimpan d = 500. x = (500 − (−32.768)) × 6.554 / 65.535 + (−3.277) = 33.268 × 0,10001 − 3.277 ≈ <b>50,05 µV</b>.</div><!--/mini-->
<p>Setiap file memuat 19 kanal EEG, kanal <code>EEG A2-A1</code> (selisih kedua telinga), pada 23 file dua kanal cadangan <code>23A-23R</code> dan <code>24A-24R</code>, serta kanal <code>EDF Annotations</code>. Parser memilih kanal yang frekuensi samplingnya paling umum, membuang anotasi, lalu menyimpan hanya kanal yang namanya (setelah awalan <code>EEG</code> dan akhiran <code>-LE</code> dibuang) termasuk daftar baku 10–20. Satuan dinormalkan ke µV (V × 10<sup>6</sup>, mV × 10<sup>3</sup>).</p>

<h3 id="p1-7">1.7 Pelabelan dan kondisi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Label sehat atau depresi diambil dari nama file. Semua rekaman harus dalam kondisi yang sama (mata tertutup) agar perbandingannya adil.</p>
<p>Nama file berpola <code>&lt;kelompok&gt; S&lt;nomor&gt; &lt;kondisi&gt;.edf</code>, misalnya <code>MDD S7 EC.edf</code>. Beberapa nama mengandung spasi ganda (<code>MDD S11  EC.edf</code>), sehingga pencocokan memakai ekspresi reguler yang toleran spasi.</p>
<div class="scroll"><table class="small"><thead><tr><th>Pola pada nama file (huruf kecil)</th><th>Hasil</th></tr></thead><tbody>
<tr><td><code>/depres|mdd|pasien|patient/</code></td><td>Kelompok = Depresi (y = 1)</td></tr>
<tr><td><code>/sehat|healthy|control|kontrol|normal/</code> atau <code>/(^|[^a-z])h[\s_]?s?\d/</code></td><td>Kelompok = Sehat (y = 0)</td></tr>
<tr><td>lainnya</td><td>Belum diketahui: tidak dipakai dalam uji kelompok dan pelatihan model; hanya diberi prediksi</td></tr>
<tr><td><code>/(^|[^a-z])ec([^a-z]|$)/</code> · <code>eo</code></td><td>Kondisi mata tertutup · mata terbuka</td></tr></tbody></table></div>
<p>Label dapat dikoreksi manual pada tabel di 1.10. Bila kondisi tercampur, halaman memberi peringatan dan tombol untuk menyaring hanya EC.</p>

<h3 id="p1-8">1.8 Kontrol kualitas data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Sebelum analisis, data diperiksa: adakah file yang hilang, file kembar, atau durasi yang janggal.</p>
<p><b>Sidik jari isi sinyal.</b> Dua file dianggap duplikat bila isi sinyalnya identik, terlepas dari namanya. Dari kanal pertama diambil ±4.096 sampel berjarak sama, dibulatkan ke nV, lalu di-<i>hash</i> dengan FNV-1a 32-bit:</p>
<div class="eq" data-lv="lanjut"><span class="ex">h<sub>0</sub> = 2.166.136.261;&nbsp;&nbsp; h ← (h ⊕ b) · 16.777.619&nbsp; mod 2<sup>32</sup>&nbsp;&nbsp; untuk setiap potongan 16-bit b</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(1.7)</span></div>
<p>Sidik jari akhir = (jumlah kanal : jumlah sampel : h). Probabilitas dua rekaman berbeda menghasilkan sidik jari sama dapat diabaikan (≈ 2<sup>−32</sup> per pasangan, ditambah syarat jumlah kanal dan sampel sama).</p>
<div class="scroll"><table class="small"><thead><tr><th>Temuan</th><th>Rincian</th><th>Akibat bila diabaikan</th><th>Tindakan</th></tr></thead><tbody>
<tr><td><b>File tidak tersedia</b></td><td>6 dari 64 file EC tidak ada di figshare: H S12, H S18, MDD S4, MDD S8, MDD S12, MDD S16</td><td>–</td><td>Tersedia 28 H + 30 MDD</td></tr>
<tr><td><b>Duplikat</b></td><td>H S27 ≡ H S30 dan MDD S33 ≡ MDD S34 (identik byte demi byte)</td><td>Pelanggaran independensi; n semu; kebocoran pada validasi silang</td><td>Disisihkan → <b>27 H + 29 MDD</b></td></tr>
<tr><td><b>Durasi bervariasi</b></td><td>180 detik (MDD S3) sampai 376 detik (H S10)</td><td>Jumlah potongan berbeda</td><td>Welch merata-ratakan, sehingga estimasi tetap sebanding; varians estimasi sedikit lebih besar pada rekaman pendek</td></tr>
<tr><td><b>Jumlah sinyal berbeda</b></td><td>21 atau 23 sinyal per file</td><td>Indeks kanal tidak sejajar antar-file</td><td>Kanal dipilih berdasarkan nama, bukan urutan</td></tr>
<tr><td><b>Derau pita sempit</b></td><td>Garis spektral tajam 4,4–5,6 Hz pada 12 rekaman sehat</td><td>Theta palsu</td><td>Dideteksi dan dihapus di Poin 2</td></tr>
<tr><td><b>Perbedaan bentuk spektrum &lt; 3 Hz</b></td><td>Daya 1 Hz jauh lebih rendah pada MDD</td><td>Perancu alat pada daya total</td><td>Dilaporkan di Poin 3, diuji di Poin 7</td></tr>
</tbody></table></div>

<h3 id="p1-9">1.9 Desain statistik dan ukuran sampel</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Dengan sekitar 28 orang per kelompok, hanya perbedaan yang cukup besar yang bisa terdeteksi. Ini menentukan seberapa yakin kesimpulan kita nanti.</p>
<p>Setiap subjek diringkas menjadi satu vektor fitur, sehingga data statistik akhir adalah matriks <b>X</b> ∈ ℝ<sup>S×p</sup> dengan S = 56 baris (subjek) dan vektor label <b>y</b> ∈ {0, 1}<sup>S</sup>. Potongan 2 detik tidak pernah diperlakukan sebagai observasi independen, karena potongan dari subjek yang sama berkorelasi kuat (pseudoreplikasi).</p>
<p><b>Daya uji.</b> Untuk uji dua sisi dua kelompok berukuran n per kelompok, efek terkecil yang dapat dideteksi dengan daya 1 − β mendekati:</p>
<div class="eq" data-lv="lanjut"><span class="ex">d<sub>min</sub> ≈ (z<sub>1−α/2</sub> + z<sub>1−β</sub>) · <span class="sq">√<span class="rt">2/n</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(1.8)</span></div>
<p>Dengan α = 0,05, daya 80% (z = 1,960 dan 0,842), dan n ≈ 28: d<sub>min</sub> ≈ 2,802 × √(2/28) ≈ <b>0,75</b> (sedikit lebih besar bila memakai distribusi t). Penelitian ini memadai untuk mendeteksi efek besar, tetapi tidak untuk efek kecil–sedang (d ≈ 0,2–0,5) yang dilaporkan sebagian literatur. Setelah koreksi FDR, ambang efektif lebih ketat lagi.</p>

<h3 id="p1-10">1.10 Memuat data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Seret file EDF ke kotak di bawah. Halaman akan membaca, memberi label, dan menunjukkan duplikat.</p>
<div class="live"><span class="lt">Hasil pada data</span>
<div class="drop noprint" id="drop">
 <p><b>Seret semua file <code>… EC.edf</code> ke sini</b> (EDF, BDF, atau CSV)</p><p class="mute small">atau</p>
 <div class="row"><label class="btn" for="inp" tabindex="0">Pilih file…</label><input id="inp" type="file" multiple accept=".edf,.bdf,.csv" class="vh"><button class="btn ghost" id="clear" disabled>Hapus semua file</button></div>
 <div class="prog" id="prog1"><i></i></div><div class="msg" id="msg1"></div>
</div>
<div id="o1"></div></div>

<h3 id="p1-11">1.11 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Apa yang sebenarnya diukur EEG?</summary><p>Selisih potensial di kulit kepala akibat penjumlahan potensial pascasinaps sinkron dari populasi neuron piramidal korteks yang tersusun sejajar. Bukan potensial aksi, bukan aktivitas struktur dalam secara langsung.</p></details>
<details><summary>Mengapa hanya kondisi mata tertutup?</summary><p>Alpha istirahat bergantung kuat pada kondisi mata; mencampur EC dan EO akan memasukkan variasi kondisi yang lebih besar daripada efek kelompok. EC juga memiliki artefak kedipan paling sedikit dan alpha paling stabil.</p></details>
<details><summary>Siapa yang menentukan label MDD?</summary><p>Tim klinis penelitian asli menggunakan kriteria DSM-IV. Halaman ini hanya membaca label dari nama file.</p></details>
<details><summary>Mengapa 56 subjek, bukan 64?</summary><p>Enam file EC tidak tersedia di figshare dan dua pasang file identik. Satu file dari setiap pasangan duplikat disisihkan sehingga tersisa 27 sehat dan 29 MDD.</p></details>
<details><summary>Apa bahayanya file duplikat?</summary><p>Satu subjek terhitung dua kali sehingga asumsi independensi dilanggar dan n membesar semu. Pada validasi silang, salinan subjek bisa berada di data latih ketika aslinya diuji, sehingga akurasi naik palsu.</p></details>
<details><summary>Apakah 256 Hz cukup?</summary><p>Ya. Frekuensi Nyquist 128 Hz jauh di atas pita yang dianalisis (1–40 Hz), dan filter alat (LP 70–80 Hz) mencegah aliasing.</p></details>
<details><summary>Mengapa jumlah laki-laki dan perempuan berbeda antarkelompok menjadi masalah?</summary><p>Jenis kelamin dapat berhubungan dengan daya alpha dan frekuensi puncak alpha. Karena proporsinya berbeda (70% vs 50% laki-laki) dan data per subjek tidak tersedia, efeknya tidak dapat dikendalikan secara statistik; ini perancu potensial.</p></details>
<details><summary>Apakah ukuran sampel cukup?</summary><p>Cukup untuk efek besar (d ≈ 0,75 pada daya 80%), tidak cukup untuk efek kecil. Karena itu besar efek dan interval kepercayaan selalu dilaporkan, bukan hanya keputusan signifikan atau tidak.</p></details>
</div>
<h3 id="p1-12">1.12 Butir kunci</h3>
<ol class="key">
<li>EEG mengukur sinkroni potensial pascasinaps neuron piramidal; amplitudonya puluhan µV sehingga artefak mudah mendominasi.</li>
<li>Data: 19 kanal 10–20, referensi telinga terhubung, 256 Hz, mata tertutup ±5 menit; resolusi kuantisasi 0,1 µV.</li>
<li>Label berasal dari diagnosis klinis DSM-IV, bukan dari EEG.</li>
<li>Dari 58 file tersedia, dua pasang identik → dianalisis 27 sehat dan 29 MDD; unit analisis adalah subjek.</li>
<li>Dengan ±28 subjek per kelompok hanya efek besar (d ≳ 0,75) yang dapat dideteksi dengan andal.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p0">← Ringkasan</a><a class="btn" href="#p2">Poin 2 · Pembersihan sinyal →</a></div>
</div></section>

<!-- ===================== POIN 2 · PEMBERSIHAN SINYAL ===================== -->
<section class="tab" id="p2"><div class="wrap">
<div class="ponly phdr"><b>Poin 2 · Pembersihan sinyal</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 2 dari 7</p><h2>Pembersihan sinyal</h2></div><span class="owner">Penanggung jawab: <b data-owner="2">Anggota 2</b></span></div>
<p class="lead">Memisahkan aktivitas kortikal dari kontaminan non-neural: artefak okular dan gerak ditolak per potongan waktu, sedangkan derau instrumen bernada tetap dideteksi di domain frekuensi dan diinterpolasi.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Memastikan daya theta dan alpha yang diukur berasal dari otak, dan bahwa kualitas data kedua kelompok setara.</span></div>
 <div><b>Masukan</b><span>x<sub>c</sub>[n] dalam µV, 19 kanal per subjek (Poin 1)</span></div>
 <div><b>Proses</b><span>Re-referensi (opsional) → segmentasi 2 detik tumpang-tindih 50% → detrending linear → penolakan amplitudo → deteksi derau pita sempit → (di Poin 3) interpolasi spektrum</span></div>
 <div><b>Keluaran</b><span>Himpunan indeks potongan diterima 𝒦<sub>s</sub> per subjek; daftar frekuensi derau f<sub>0</sub>; statistik kualitas per kelompok</span></div>
 <div class="w"><b>Parameter bawaan</b><span>referensi asli (LE) · L = 512 sampel, geseran 256 · ambang θ = 100 µV · rasio puncak ≥ 8 · lebar setengah daya ≤ 0,4 Hz · jendela interpolasi f<sub>0</sub> ± 1 Hz, titik jangkar f<sub>0</sub> ± 1,5 Hz</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 2</button>
<nav class="toc" aria-label="Isi poin 2"><b>Isi</b>
<a href="#p2-1">2.1 Sumber artefak dan tanda spektralnya</a><a href="#p2-2">2.2 Strategi pembersihan</a><a href="#p2-3">2.3 Re-referensi rata-rata (CAR)</a><a href="#p2-4">2.4 Segmentasi</a><a href="#p2-5">2.5 Detrending linear</a><a href="#p2-6">2.6 Penolakan berbasis amplitudo</a><a href="#p2-7">2.7 Deteksi derau pita sempit</a><a href="#p2-8">2.8 Interpolasi spektrum</a><a href="#p2-9">2.9 Kendali mutu antarkelompok</a><a href="#p2-10">2.10 Menjalankan pembersihan</a><a href="#p2-11">2.11 Pertanyaan penguji</a><a href="#p2-12">2.12 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Seperti membersihkan rekaman suara dari batuk, ketukan mikrofon, dan dengung listrik sebelum didengarkan. Bagian yang rusak dibuang dan dengungnya ditambal.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Potong rekaman 5 menit menjadi potongan 2 detik yang saling tumpang separuh.</li><li>Luruskan setiap potongan dengan mengurangi garis kemiringannya.</li><li>Buang potongan yang memuat lonjakan besar (kedipan, gerakan) di atas 100 µV.</li><li>Cari dengung alat, yaitu jarum sangat tajam di satu frekuensi, lalu tambal di spektrum.</li><li>Bandingkan banyaknya potongan yang dibuang di kedua kelompok.</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (2.2), (2.4). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>Artefak</dt><dd>sinyal yang bukan berasal dari otak: kedipan, otot, gerak kabel, listrik PLN</dd><dt>Potongan (segmen)</dt><dd>sepenggal rekaman 2 detik = 512 sampel</dd><dt>Ambang θ</dt><dd>batas amplitudo; potongan yang melampauinya dibuang</dd><dt>Derau pita sempit</dt><dd>dengung alat pada satu frekuensi yang sangat stabil</dd><dt>Interpolasi</dt><dd>menambal celah dengan garis yang menghubungkan kedua sisinya</dd><dt>CAR</dt><dd>referensi rata-rata: titik acuan diganti rata-rata semua elektroda</dd></dl>
</div><!--/pemula-->

<h3 id="p2-1">2.1 Sumber artefak dan tanda spektralnya</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Tidak semua yang terekam berasal dari otak. Kedipan, otot rahang, gerak kabel, dan listrik PLN ikut masuk, dan masing-masing punya “sidik jari” sendiri di spektrum.</p>
<div class="scroll"><table class="small"><thead><tr><th>Sumber</th><th>Mekanisme</th><th>Bentuk di domain waktu</th><th>Tanda spektral</th><th>Topografi</th></tr></thead><tbody>
<tr><td><b>Kedipan dan gerak mata</b></td><td>Bola mata adalah dipol (kornea positif terhadap retina); kelopak yang bergerak mengubah medan</td><td>Defleksi lambat 100–300 µV, 200–400 ms</td><td>Daya besar &lt; 4 Hz, merembes ke theta</td><td>Fp1, Fp2 &gt; F &gt; C</td></tr>
<tr><td><b>Otot (EMG)</b></td><td>Potensial aksi unit motorik otot temporalis, frontalis, leher</td><td>Aktivitas cepat tidak beraturan</td><td>Pita lebar, dominan &gt; 20 Hz, merembes ke beta</td><td>Temporal (T3–T6), frontal</td></tr>
<tr><td><b>Gerak dan elektroda</b></td><td>Perubahan impedansi kontak, potensial kulit, kabel tertarik</td><td>Lompatan atau hanyutan lambat, dapat ribuan µV</td><td>&lt; 2 Hz, pita lebar saat lompatan</td><td>Satu atau beberapa kanal</td></tr>
<tr><td><b>Jantung (EKG)</b></td><td>Medan listrik jantung</td><td>Puncak periodik ±1 Hz</td><td>Harmonik denyut, kecil</td><td>Kiri, dekat referensi telinga</td></tr>
<tr><td><b>Jaringan listrik</b></td><td>Kopling kapasitif 50 Hz (Malaysia)</td><td>Sinus 50 Hz</td><td>Garis 50 Hz, ditekan filter takik</td><td>Semua kanal</td></tr>
<tr><td><b>Instrumen (pita sempit)</b></td><td>Osilasi bernada tetap dari elektronik atau perangkat di sekitar</td><td>Sinus kecil terus-menerus</td><td>Garis sangat tajam (&lt; 0,4 Hz) dengan harmonik; di dataset ini 4,4–5,6 Hz</td><td>Semua kanal</td></tr>
</tbody></table></div>
<p>Dua kategori ini ditangani dengan cara berbeda. Artefak <b>transien</b> (mata, gerak, otot besar) terlokalisasi dalam waktu, sehingga ditangani dengan membuang potongan waktu yang terkontaminasi. Derau <b>stasioner bernada tetap</b> ada di sepanjang rekaman, sehingga membuang potongan tidak membantu; ia ditangani di domain frekuensi.</p>

<h3 id="p2-2">2.2 Strategi pembersihan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Strateginya sederhana dan transparan: buang yang jelas rusak, tambal dengung alat, lalu periksa apakah hasil berubah bila aturannya diganti.</p>
<p>Pipeline ini sengaja memakai aturan sederhana, deterministik, dan sama untuk semua subjek tanpa melihat label kelompok. Metode berbasis dekomposisi seperti <i>independent component analysis</i> (ICA) dapat memisahkan artefak mata dari sinyal otak tanpa membuang potongan, tetapi membutuhkan keputusan per komponen (manual atau dengan klasifikator), sulit direproduksi di browser, dan dengan 19 kanal pemisahannya terbatas. Konsekuensinya: sebagian data dibuang, dan artefak berlevel rendah (misalnya EMG ringan) dapat lolos. Hal ini dinyatakan sebagai keterbatasan, dan pengaruh ambang diuji di Poin 7.</p>
<div class="def">Prinsip yang dijaga: (1) aturan ditetapkan sebelum melihat hasil uji; (2) aturan buta terhadap label; (3) laju penolakan dan derau dibandingkan antarkelompok, karena artefak yang tidak seimbang dapat menghasilkan perbedaan kelompok palsu.</div>

<h3 id="p2-3">2.3 Re-referensi rata-rata (CAR)</h3>
<p class="gist" data-easy><b>Singkatnya:</b> CAR mengganti titik acuan telinga dengan rata-rata semua elektroda. Di sini CAR hanya dipakai untuk memeriksa apakah hasil berubah.</p>
<p>Opsi <i>common average reference</i> mengganti referensi menjadi rata-rata semua kanal pada setiap sampel:</p>
<div class="eq" data-lv="lanjut"><span class="ex">x′<sub>c</sub>[n] = x<sub>c</sub>[n] − <span class="fr"><span>1</span><span>C</span></span> <span class="big-op">Σ</span><sub>j=1</sub><sup>C</sup> x<sub>j</sub>[n]</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(2.1)</span></div>
<dl class="sym"><dt>C</dt><dd>jumlah kanal (19)</dd><dt>x′<sub>c</sub>[n]</dt><dd>sinyal kanal c terhadap rata-rata seluruh kanal</dd></dl>
<p>Karena Σ<sub>c</sub> x′<sub>c</sub>[n] = 0, rank data turun satu. Komponen yang identik di semua kanal, termasuk aktivitas pada elektroda referensi, terhapus. CAR mendekati referensi netral bila cakupan elektroda rapat dan merata; dengan 19 kanal pendekatannya kasar. Di sini CAR dipakai sebagai <b>uji sensitivitas</b>, bukan pengaturan utama.</p>

<h3 id="p2-4">2.4 Segmentasi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Rekaman dipotong menjadi potongan 2 detik yang saling tumpang separuh, sehingga potongan yang rusak bisa dibuang satu per satu.</p>
<p>Sinyal dipotong menjadi potongan sepanjang L sampel dengan geseran H = L/2:</p>
<div class="eq" data-lv="inti"><span class="ex">L = 2<sup>⌈log<sub>2</sub>(2 f<sub>s</sub>)⌉</sup> = 512,&nbsp;&nbsp; s<sub>k</sub> = k · <span class="fr"><span>L</span><span>2</span></span>,&nbsp;&nbsp; K = ⌊ <span class="fr"><span>N − L</span><span>L/2</span></span> ⌋ + 1</span><span class="lv inti">inti · wajib paham</span><span class="no">(2.2)</span></div>
<dl class="sym"><dt>L</dt><dd>panjang potongan: pangkat 2 terkecil ≥ 2·f<sub>s</sub> (syarat FFT radix-2); 512 sampel = 2 detik</dd><dt>s<sub>k</sub></dt><dd>indeks sampel awal potongan ke-k (k = 0 … K−1)</dd><dt>K</dt><dd>jumlah potongan; N = 76.800 (300 detik) memberi K = 299</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (2.2)</b> Rekaman pendek 8 detik: N = 2.048 sampel. K = ⌊(2.048 − 512)/256⌋ + 1 = 6 + 1 = <b>7 potongan</b>, mulai detik 0, 1, 2, …, 6, masing-masing sepanjang 2 detik.</div><!--/mini-->
<p>Panjang 2 detik menentukan resolusi spektrum Δf = 0,5 Hz (Poin 3) dan cukup pendek sehingga satu kedipan hanya menggugurkan sedikit potongan. Tumpang-tindih 50% dengan jendela Hann memulihkan informasi yang diredam jendela di tepi potongan; untuk jendela Hann, 50% adalah tumpang-tindih yang menghasilkan reduksi varians Welch mendekati optimal.</p>

<h3 id="p2-5">2.5 Detrending linear</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Setiap potongan dikurangi garis lurus yang paling cocok, agar pergeseran lambat (misalnya akibat keringat) tidak dikira lonjakan.</p>
<p>Sebelum amplitudo dinilai, setiap potongan dikurangi garis lurus kuadrat terkecil, agar hanyutan potensial elektroda yang lambat tidak menyebabkan potongan yang baik ditolak:</p>
<div class="eq" data-lv="lanjut"><span class="ex">b = <span class="fr"><span><span class="big-op">Σ</span><sub>i</sub> (i − ī)(x[s+i] − x̄)</span><span><span class="big-op">Σ</span><sub>i</sub> (i − ī)<sup>2</sup></span></span>,&nbsp;&nbsp;&nbsp; x̃[i] = x[s+i] − x̄ − b · (i − ī),&nbsp;&nbsp; i = 0 … L−1</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(2.3)</span></div>
<dl class="sym"><dt>ī</dt><dd>(L − 1)/2 = 255,5</dd><dt>x̄</dt><dd>rata-rata potongan</dd><dt>b</dt><dd>kemiringan (µV per sampel)</dd><dt>x̃[i]</dt><dd>residu setelah tren dibuang</dd></dl>
<p>Detrending hanya dipakai untuk kriteria penolakan. Untuk spektrum (Poin 3) potongan hanya dikurangi rata-ratanya (<i>detrend = constant</i>), sama dengan bawaan <code>scipy.signal.welch</code>; komponen tren berada di bawah 1 Hz dan tidak masuk rentang daya yang dianalisis.</p>

<h3 id="p2-6">2.6 Penolakan berbasis amplitudo</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Bila satu kanal saja melampaui 100 µV, seluruh potongan itu dibuang dari semua kanal.</p>
<div class="eq" data-lv="inti"><span class="ex">potongan k ditolak ⇔ <span class="big-op">max</span><sub>c</sub>&nbsp; <span class="big-op">max</span><sub>i</sub> | x̃<sub>c,k</sub>[i] | &gt; θ,&nbsp;&nbsp;&nbsp; laju penolakan r = 1 − <span class="fr"><span>K<sub>pakai</sub></span><span>K</span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(2.4)</span></div>
<dl class="sym"><dt>θ</dt><dd>ambang amplitudo, bawaan 100 µV (0 = penolakan dimatikan)</dd><dt>K<sub>pakai</sub></dt><dd>jumlah potongan yang diterima</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (2.4)</b> Pada satu potongan, nilai |x| terbesar di Fp1 = 140 µV (kedipan) dan di O1 = 40 µV. Karena 140 &gt; 100, potongan itu <b>dibuang dari semua kanal</b>, termasuk O1 yang bersih. Bila 285 dari 300 potongan diterima, r = 1 − 285/300 = <b>5%</b>.</div><!--/mini-->
<p>Potongan ditolak untuk <b>semua kanal</b> bila satu kanal saja melampaui ambang, sehingga spektrum semua kanal berasal dari interval waktu yang sama dan perbandingan antarkanal (misalnya FAA) tidak bias. Nilai 100 µV adalah konvensi umum untuk EEG istirahat dewasa: aktivitas latar normal ±10–50 µV, sedangkan kedipan dan gerak melampaui 100 µV. Bila kurang dari 3 potongan yang lolos, rekaman ditandai “terlalu kotor” dan seluruh potongan dipakai agar spektrum tetap terdefinisi.</p>

<h3 id="p2-7">2.7 Deteksi derau pita sempit</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Dengung alat tampak sebagai jarum yang sangat tajam dan tinggi di spektrum, berbeda dari puncak otak yang lebar. Komputer mencari jarum seperti itu.</p>
<p>Ritme neural memiliki frekuensi yang berfluktuasi, sehingga puncaknya di spektrum lebar (lebar setengah daya alpha umumnya 1–3 Hz). Osilator elektronik bernada sangat stabil sehingga puncaknya hampir selebar satu bin. Deteksi dilakukan pada spektrum beresolusi tinggi agar perbedaan lebar ini terlihat:</p>
<div class="eq" data-lv="lanjut"><span class="ex">L<sub>h</sub> = 2048 (8 detik),&nbsp; Δf<sub>h</sub> = <span class="fr"><span>256</span><span>2048</span></span> = 0,125 Hz,&nbsp;&nbsp; P̄(f) = <span class="fr"><span>1</span><span>C</span></span> <span class="big-op">Σ</span><sub>c</sub> P<sub>c</sub>(f)</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(2.5)</span></div>
<p>Deteksi memakai seluruh rekaman (semua potongan 8 detik, tumpang-tindih 50%). Setiap frekuensi f<sub>0</sub> ∈ [1, 45] Hz yang merupakan maksimum lokal P̄ diuji dengan dua syarat:</p>
<div class="eq" data-lv="lanjut"><span class="ex">r(f<sub>0</sub>) = <span class="fr"><span>P̄(f<sub>0</sub>)</span><span>median{ P̄(f) : 0,5 &lt; |f − f<sub>0</sub>| ≤ 2 Hz }</span></span> ≥ 8&nbsp;&nbsp; dan&nbsp;&nbsp; w<sub>½</sub>(f<sub>0</sub>) = Δf<sub>h</sub> · #{ f : P̄(f) &gt; ½ P̄(f<sub>0</sub>), bersambung dengan f<sub>0</sub> } ≤ 0,4 Hz</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(2.6)</span></div>
<dl class="sym"><dt>r</dt><dd>rasio puncak terhadap lantai spektral lokal; median dipakai karena tahan terhadap puncak lain di sekitar</dd><dt>w<sub>½</sub></dt><dd>lebar penuh pada setengah maksimum (FWHM), dihitung sebagai jumlah bin bersambung di atas setengah tinggi puncak</dd></dl>
<p>Bila dua kandidat berjarak &lt; 0,5 Hz, hanya yang rasionya lebih besar yang dipertahankan. Kehadiran garis pada kelipatan bulat frekuensi yang sama (harmonik 2f<sub>0</sub>, 3f<sub>0</sub>) memperkuat dugaan asal instrumen, karena osilator non-sinusoidal menghasilkan harmonik sedangkan ritme otak tidak menghasilkan deret harmonik setajam itu.</p>

<h3 id="p2-8">2.8 Interpolasi spektrum</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Jarum dengung dihapus, lalu celahnya ditambal dengan garis yang menghubungkan kedua sisinya, seperti menambal jalan berlubang.</p>
<p>Garis yang terdeteksi dihapus pada spektrum Welch yang dipakai untuk fitur (Δf = 0,5 Hz) dengan interpolasi linear pada skala logaritma (Leske &amp; Dalal, 2019):</p>
<div class="eq" data-lv="lanjut"><span class="ex">ln P(f<sub>k</sub>) = ln P(f<sub>A</sub>) + [ ln P(f<sub>B</sub>) − ln P(f<sub>A</sub>) ] · <span class="fr"><span>k − k<sub>A</sub></span><span>k<sub>B</sub> − k<sub>A</sub></span></span>,&nbsp;&nbsp; k<sub>A</sub> &lt; k &lt; k<sub>B</sub></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(2.7)</span></div>
<dl class="sym"><dt>k<sub>A</sub></dt><dd>⌊(f<sub>0</sub> − 1,5)/Δf⌋, titik jangkar kiri</dd><dt>k<sub>B</sub></dt><dd>⌈(f<sub>0</sub> + 1,5)/Δf⌉, titik jangkar kanan</dd><dt>f<sub>k</sub></dt><dd>semua bin di antara kedua jangkar (mencakup f<sub>0</sub> ± 1 Hz)</dd></dl>
<p>Interpolasi di skala log dipakai karena spektrum EEG menurun kira-kira eksponensial/pangkat terhadap frekuensi, sehingga garis lurus di skala log lebih dekat ke bentuk aslinya. Dibanding filter takik (IIR) di domain waktu, interpolasi spektrum tidak menimbulkan osilasi teredam (<i>ringing</i>) dan tidak membuang daya pada pita sekitarnya lebih dari yang diperlukan. Kekurangannya: daya neural sejati di bawah garis tidak diketahui dan diasumsikan sama dengan sekitarnya.</p>

<h3 id="p2-9">2.9 Kendali mutu antarkelompok</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Bila satu kelompok jauh lebih “kotor”, perbedaan yang ditemukan nanti bisa akibat kotoran itu, bukan akibat depresi. Karena itu kualitas data ikut dibandingkan.</p>
<p>Laju penolakan per subjek r<sub>s</sub> (2.4) dibandingkan antara kelompok dengan uji-t Welch (Poin 5). Bila satu kelompok jauh lebih banyak artefaknya, perbedaan fitur dapat merupakan akibat artefak sisa atau jumlah data yang berbeda, bukan akibat diagnosis. Hal yang sama berlaku untuk proporsi rekaman yang mengandung derau pita sempit.</p>

<h3 id="p2-10">2.10 Menjalankan pembersihan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Pilih pengaturan lalu tekan tombol. Tabel menunjukkan berapa potongan yang dibuang dan rekaman mana yang berdengung.</p>
<div class="live"><span class="lt">Hasil pada data</span>
<div class="ctl noprint">
 <label>Referensi<select id="ref"><option value="asli">Sesuai rekaman (telinga, LE)</option><option value="car">Rata-rata semua kanal (CAR)</option></select></label>
 <label>Ambang θ (µV; 0 = mati)<input id="thr" type="number" step="10" min="0" value="100"></label>
 <label>Derau pita sempit<select id="line"><option value="1">Deteksi dan interpolasi</option><option value="0">Hanya deteksi (dibiarkan)</option></select></label>
 <button class="btn" id="run2" disabled>Jalankan pembersihan</button>
</div>
<div class="prog" id="prog2"><i></i></div><div class="msg" id="msg2"></div>
<div id="o2"></div></div>

<h3 id="p2-11">2.11 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Mengapa tidak memakai ICA?</summary><p>ICA memerlukan keputusan per komponen yang sulit dibuat seragam dan direproduksi di browser, dan dengan 19 kanal pemisahan sumbernya terbatas. Penolakan amplitudo bersifat deterministik dan buta label. Kekurangannya (data terbuang, artefak kecil lolos) diakui; pengaruh ambang diuji pada 50, 75, 100, dan 150 µV dan kesimpulan tidak berubah.</p></details>
<details><summary>Mengapa 100 µV?</summary><p>Konvensi umum untuk EEG istirahat dewasa; amplitudo latar normal ±10–50 µV, kedipan dan gerak jauh di atas 100 µV. Hasil diuji pada ambang lain (Poin 7).</p></details>
<details><summary>Mengapa potongan ditolak di semua kanal, bukan hanya di kanal yang kotor?</summary><p>Agar setiap kanal dihitung dari interval waktu yang sama. Fitur yang membandingkan kanal (FAA, area) akan bias bila kanal kiri dan kanan memakai potongan berbeda.</p></details>
<details><summary>Bukankah menghapus puncak spektrum sama dengan memanipulasi data?</summary><p>Aturannya objektif (rasio ≥ 8 dan FWHM ≤ 0,4 Hz), ditetapkan sebelum uji, diterapkan sama pada semua file tanpa melihat label, dapat dimatikan, dan hasil tanpa penghapusan dilaporkan di Poin 7.</p></details>
<details><summary>Bagaimana yakin bahwa puncak 4,4–5,6 Hz bukan theta otak?</summary><p>Lebarnya ≤ 0,4 Hz pada resolusi 0,125 Hz (ritme otak 1–3 Hz), tingginya puluhan hingga ratusan kali lantai spektral, muncul di semua kanal, disertai harmonik pada 2f<sub>0</sub> dan 3f<sub>0</sub>, dan hampir hanya ada pada rekaman satu kelompok. Pola ini khas osilator elektronik.</p></details>
<details><summary>Mengapa interpolasi spektrum, bukan filter takik?</summary><p>Filter takik IIR menimbulkan <i>ringing</i> dan menekan daya di sekitar frekuensi takik; frekuensi derau berbeda per rekaman sehingga setiap file butuh takik berbeda. Interpolasi bekerja langsung pada spektrum yang dipakai untuk fitur dan hanya mengganti bin yang tercemar.</p></details>
<details><summary>Mengapa laju penolakan dibandingkan antarkelompok?</summary><p>Bila artefak tidak seimbang, perbedaan fitur dapat berasal dari artefak sisa atau jumlah data yang berbeda. Kesetaraan kualitas adalah prasyarat interpretasi perbedaan kelompok.</p></details>
</div>
<h3 id="p2-12">2.12 Butir kunci</h3>
<ol class="key">
<li>Artefak transien ditangani dengan menolak potongan 2 detik yang setelah detrending melampaui 100 µV pada kanal mana pun.</li>
<li>Derau instrumen stasioner dideteksi sebagai garis spektral tajam (rasio ≥ 8, FWHM ≤ 0,4 Hz) dan dihapus dengan interpolasi log-linear.</li>
<li>Di dataset ini derau 4,4–5,6 Hz terdapat hampir hanya pada rekaman sehat, tepat di pita theta; tanpa penghapusan muncul perbedaan theta palsu.</li>
<li>Semua aturan buta label dan sama untuk semua subjek; kualitas data dibandingkan antarkelompok.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p1">← Poin 1</a><a class="btn" href="#p3">Poin 3 · Spektrum →</a></div>
</div></section>

<!-- ===================== POIN 3 · SPEKTRUM ===================== -->
<section class="tab" id="p3"><div class="wrap">
<div class="ponly phdr"><b>Poin 3 · Spektrum</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 3 dari 7</p><h2>Spektrum daya</h2></div><span class="owner">Penanggung jawab: <b data-owner="3">Anggota 3</b></span></div>
<p class="lead">Mengestimasi rapat spektral daya (PSD) setiap kanal dengan metode Welch: transformasi Fourier diskret pada potongan berjendela Hann, normalisasi ke µV²/Hz, dan perataan atas potongan yang lolos pembersihan.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Mendapatkan estimasi PSD yang tidak bias dan bervarians rendah, sehingga daya theta dan alpha dapat diukur terpisah.</span></div>
 <div><b>Masukan</b><span>x<sub>c</sub>[n] (µV) dan indeks potongan diterima 𝒦<sub>s</sub> dari Poin 2</span></div>
 <div><b>Proses</b><span>Kurangi rata-rata potongan → kalikan jendela Hann → FFT 512 titik → |X<sub>k</sub>|² dinormalisasi → rata-rata atas potongan → interpolasi garis derau</span></div>
 <div><b>Keluaran</b><span>P<sub>s,c</sub>(f<sub>k</sub>) dalam µV²/Hz, k = 0…256 (0–128 Hz), untuk 56 subjek × 19 kanal</span></div>
 <div class="w"><b>Parameter</b><span>L = 512 (2 detik) · Hann periodik · geseran 256 · satu sisi · skala densitas · Δf = 0,5 Hz. Setara <code>scipy.signal.welch(x, fs=256, window='hann', nperseg=512, noverlap=256, detrend='constant', scaling='density')</code> yang dibatasi pada potongan diterima.</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 3</button>
<nav class="toc" aria-label="Isi poin 3"><b>Isi</b>
<a href="#p3-1">3.1 Domain waktu dan domain frekuensi</a><a href="#p3-2">3.2 Transformasi Fourier diskret</a><a href="#p3-3">3.3 Resolusi frekuensi</a><a href="#p3-4">3.4 Kebocoran spektral dan jendela Hann</a><a href="#p3-5">3.5 Periodogram dan skala densitas</a><a href="#p3-6">3.6 Metode Welch</a><a href="#p3-7">3.7 Teorema Parseval</a><a href="#p3-8">3.8 Bentuk spektrum EEG</a><a href="#p3-9">3.9 Rata-rata kelompok dan indeks frekuensi rendah</a><a href="#p3-10">3.10 Spektrum pada data</a><a href="#p3-11">3.11 Pertanyaan penguji</a><a href="#p3-12">3.12 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Prisma memecah cahaya putih menjadi warna-warna. Transformasi Fourier memecah sinyal EEG menjadi “nada-nada” penyusunnya. Grafik hasilnya, yaitu spektrum, menunjukkan seberapa kuat setiap nada.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Lunakkan kedua ujung setiap potongan 2 detik dengan jendela Hann.</li><li>Ubah setiap potongan menjadi spektrum dengan FFT.</li><li>Rata-ratakan ratusan spektrum potongan menjadi satu spektrum per kanal (metode Welch).</li><li>Periksa kebenaran hitungan: total daya spektrum harus sama dengan varians sinyal (Parseval).</li><li>Bandingkan bentuk spektrum rata-rata kedua kelompok.</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (3.3), (3.6). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>Domain frekuensi</dt><dd>cara memandang sinyal sebagai campuran gelombang, bukan naik-turun menurut waktu</dd><dt>FFT</dt><dd>algoritma cepat untuk transformasi Fourier</dd><dt>Resolusi 0,5 Hz</dt><dd>jarak antartitik pada sumbu frekuensi spektrum</dd><dt>Jendela Hann</dt><dd>kurva lonceng pengali yang melunakkan ujung potongan agar tidak ada “bocoran”</dd><dt>PSD (µV²/Hz)</dt><dd><i>power spectral density</i>: daya per lebar 1 Hz</dd><dt>Skala log</dt><dd>sumbu yang setiap garisnya naik 10 kali lipat; memudahkan melihat nilai kecil dan besar sekaligus</dd></dl>
</div><!--/pemula-->

<h3 id="p3-1">3.1 Domain waktu dan domain frekuensi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Sinyal bisa dilihat sebagai naik-turun tegangan menurut waktu, atau sebagai campuran gelombang berbagai frekuensi. Isinya sama, hanya cara pandangnya berbeda.</p>
<p>Sinyal EEG di domain waktu adalah superposisi osilasi dengan frekuensi, amplitudo, dan fase berbeda ditambah komponen aperiodik. Analisis Fourier menyatakan sinyal sebagai jumlah sinusoid, sehingga daya dapat dipetakan sebagai fungsi frekuensi. Untuk sinyal acak stasioner lemah, besaran yang relevan adalah <b>rapat spektral daya</b> S(f), transformasi Fourier dari fungsi autokovarians (teorema Wiener–Khinchin):</p>
<div class="eq" data-lv="lanjut"><span class="ex">S(f) = <span class="big-op">Σ</span><sub>m=−∞</sub><sup>∞</sup> R(m) · e<sup>−i2πfm/f<sub>s</sub></sup> / f<sub>s</sub>,&nbsp;&nbsp;&nbsp; R(m) = E[(x[n] − μ)(x[n+m] − μ)]</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.1)</span></div>
<p>S(f) tidak diketahui dan harus diestimasi dari rekaman berhingga. Seluruh Poin 3 adalah cara mengestimasinya dengan bias dan varians yang terkendali.</p>

<h3 id="p3-2">3.2 Transformasi Fourier diskret</h3>
<p class="gist" data-easy><b>Singkatnya:</b> DFT mengukur seberapa mirip sinyal dengan gelombang sinus di setiap frekuensi. Makin mirip, makin besar nilainya.</p>
<div class="eq" data-lv="lanjut"><span class="ex">X<sub>k</sub> = <span class="big-op">Σ</span><sub>n=0</sub><sup>L−1</sup> w[n] · (x[n] − x̄) · e<sup>−i 2π k n / L</sup>,&nbsp;&nbsp; k = 0, 1, …, L−1,&nbsp;&nbsp;&nbsp; f<sub>k</sub> = k · <span class="fr"><span>f<sub>s</sub></span><span>L</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.2)</span></div>
<dl class="sym"><dt>X<sub>k</sub></dt><dd>koefisien Fourier kompleks bin ke-k; |X<sub>k</sub>| amplitudo, arg X<sub>k</sub> fase</dd><dt>w[n]</dt><dd>jendela (3.4)</dd><dt>x̄</dt><dd>rata-rata potongan (dikurangkan agar bin 0 tidak membocorkan daya DC)</dd><dt>e<sup>−iθ</sup></dt><dd>cos θ − i sin θ: korelasi potongan dengan kosinus dan sinus berfrekuensi f<sub>k</sub></dd></dl>
<p>Untuk sinyal riil, X<sub>L−k</sub> = X<sub>k</sub>* (simetri konjugat), sehingga cukup bin k = 0 … L/2. <b>FFT</b> (Cooley–Tukey radix-2) menghitung (3.2) dalam O(L log<sub>2</sub> L) operasi, bukan O(L²); untuk L = 512 sekitar 4.600 lawan 262.000 perkalian kompleks. Implementasi di halaman ini adalah FFT radix-2 iteratif dengan permutasi bit-balik.</p>

<h3 id="p3-3">3.3 Resolusi frekuensi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Potongan 2 detik menghasilkan jarak antartitik 0,5 Hz, sehingga pita theta 4–8 Hz terwakili oleh 8 titik.</p>
<div class="eq" data-lv="inti"><span class="ex">Δf = <span class="fr"><span>f<sub>s</sub></span><span>L</span></span> = <span class="fr"><span>256</span><span>512</span></span> = 0,5 Hz,&nbsp;&nbsp; F = <span class="fr"><span>L</span><span>2</span></span> + 1 = 257 bin (0 … 128 Hz)</span><span class="lv inti">inti · wajib paham</span><span class="no">(3.3)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (3.3)</b> L = 512 → Δf = 256/512 = <b>0,5 Hz</b>, jadi titik spektrum berada di 0; 0,5; 1; …; 128 Hz (257 titik). Dengan potongan 1 detik (L = 256), Δf = 1 Hz dan pita theta [4, 8) hanya terwakili 4 titik (4, 5, 6, 7 Hz).</div><!--/mini-->
<p>Δf adalah jarak antar-bin; resolusi efektif (kemampuan memisahkan dua puncak) dibatasi lebar lobus utama jendela, untuk Hann 4 bin = 2 Hz (lebar null-ke-null) atau ±1,44 bin pada −6 dB. Memperpanjang L memperhalus Δf tetapi mengurangi jumlah potongan yang dapat dirata-rata (3.6). Dengan L = 512, pita theta [4, 8) memuat 8 bin (4,0 … 7,5 Hz), alpha [8, 13) 10 bin (8,0 … 12,5 Hz), dan daya total [1, 40) 78 bin.</p>

<h3 id="p3-4">3.4 Kebocoran spektral dan jendela Hann</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Memotong sinyal secara tiba-tiba menimbulkan “bocoran” ke frekuensi lain. Jendela Hann melunakkan kedua ujung potongan untuk mengurangi bocoran itu.</p>
<p>DFT memperlakukan potongan sepanjang L sebagai satu periode sinyal periodik. Bila ujung-ujungnya tidak bersambung, terjadi diskontinuitas yang menyebarkan daya ke seluruh bin (<i>spectral leakage</i>). Mengalikan dengan jendela yang meruncing ke nol di tepi menekan diskontinuitas itu. Jendela Hann periodik:</p>
<div class="eq" data-lv="lanjut"><span class="ex">w[n] = 0,5 − 0,5 · cos( <span class="fr"><span>2π n</span><span>L</span></span> ),&nbsp;&nbsp; n = 0 … L−1</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.4)</span></div>
<div class="scroll"><table class="small"><thead><tr><th>Sifat</th><th>Jendela persegi (tanpa jendela)</th><th>Hann</th></tr></thead><tbody>
<tr><td>Lebar lobus utama (null-ke-null)</td><td>2 bin</td><td>4 bin</td></tr>
<tr><td>Lobus samping tertinggi</td><td>−13 dB</td><td>−31 dB</td></tr>
<tr><td>Laju peluruhan lobus samping</td><td>−6 dB/oktaf</td><td>−18 dB/oktaf</td></tr>
<tr><td>Lebar pita derau ekuivalen (ENBW)</td><td>1,0 bin</td><td>1,5 bin</td></tr>
<tr><td>U = Σ w[n]²</td><td>L</td><td>3L/8 = 192</td></tr></tbody></table></div>
<p>Spektrum EEG memiliki rentang dinamis besar (daya &lt; 4 Hz dapat ratusan kali daya beta). Tanpa jendela, kebocoran dari frekuensi rendah dapat mengangkat estimasi di pita theta–alpha; Hann menukar sedikit resolusi dengan penekanan kebocoran yang jauh lebih baik. Versi <i>periodik</i> (pembagi L, bukan L−1) dipakai karena sifatnya tepat untuk analisis DFT dan sama dengan bawaan SciPy dan MNE.</p>

<h3 id="p3-5">3.5 Periodogram dan skala densitas</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Periodogram adalah spektrum dari satu potongan. Satuannya dibuat µV²/Hz agar bisa dibandingkan walau panjang potongannya berbeda.</p>
<div class="eq" data-lv="lanjut"><span class="ex">P̂<sub>j</sub>(f<sub>k</sub>) = c<sub>k</sub> · <span class="fr"><span>|X<sub>k</sub>|<sup>2</sup></span><span>f<sub>s</sub> · U</span></span>,&nbsp;&nbsp; U = <span class="big-op">Σ</span><sub>n</sub> w[n]<sup>2</sup>,&nbsp;&nbsp; c<sub>k</sub> = 2 untuk 0 &lt; k &lt; L/2;&nbsp; 1 untuk k = 0, L/2</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.5)</span></div>
<dl class="sym"><dt>P̂<sub>j</sub></dt><dd>periodogram berjendela (<i>modified periodogram</i>) potongan ke-j, µV²/Hz</dd><dt>f<sub>s</sub> · U</dt><dd>normalisasi sehingga luas di bawah kurva sama dengan varians potongan, dan energi yang diredam jendela dikompensasi</dd><dt>c<sub>k</sub></dt><dd>faktor 2 menjumlahkan frekuensi negatif ke frekuensi positif (spektrum satu sisi); DC dan Nyquist tidak berpasangan</dd></dl>
<p>Satuan densitas (µV²/Hz) tidak bergantung pada L, sehingga spektrum dari panjang potongan atau alat berbeda dapat dibandingkan. Daya dalam suatu pita diperoleh dengan mengintegrasikan densitas atas frekuensi (Poin 4).</p>

<h3 id="p3-6">3.6 Metode Welch</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Spektrum satu potongan sangat bergerigi. Merata-ratakan ratusan potongan (metode Welch) menghasilkan kurva yang halus dan bisa dipercaya.</p>
<p>Periodogram satu potongan adalah estimator yang <b>tidak konsisten</b>: untuk sinyal Gaussian, P̂(f)/S(f) berdistribusi kira-kira χ²<sub>2</sub>/2, sehingga simpangan bakunya sama dengan nilainya sendiri (koefisien variasi ≈ 1), dan tidak mengecil walau L diperbesar. Welch (1967) merata-ratakan periodogram dari K<sub>pakai</sub> potongan yang tumpang-tindih:</p>
<div class="eq" data-lv="inti"><span class="ex">P(f<sub>k</sub>) = <span class="fr"><span>1</span><span>K<sub>pakai</sub></span></span> <span class="big-op">Σ</span><sub>j ∈ 𝒦</sub> P̂<sub>j</sub>(f<sub>k</sub>),&nbsp;&nbsp;&nbsp; <span class="fr"><span>SD[P(f)]</span><span>S(f)</span></span> ≈ <span class="fr"><span>1</span><span><span class="sq">√<span class="rt">K<sub>ef</sub></span></span></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(3.6)</span></div>
<dl class="sym"><dt>𝒦</dt><dd>himpunan potongan yang diterima di Poin 2</dd><dt>K<sub>ef</sub></dt><dd>jumlah potongan independen ekuivalen; untuk Hann dengan tumpang-tindih 50%, K<sub>ef</sub> ≈ 0,95 K bila semua potongan berurutan dipakai</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (3.6)</b> Tiga potongan memberi daya di 10 Hz sebesar 6, 9, dan 3 µV²/Hz. Hasil Welch = (6 + 9 + 3)/3 = <b>6 µV²/Hz</b>. Pada data asli yang dirata-ratakan bukan 3, melainkan sekitar 280 potongan per rekaman.</div><!--/mini-->
<p>Dengan ±280 potongan, koefisien variasi per bin turun dari ≈ 1 menjadi ≈ 0,06; daya pita yang menjumlahkan beberapa bin lebih stabil lagi. Harga yang dibayar adalah resolusi (ditentukan L, bukan panjang rekaman). Karena potongan yang ditolak dikeluarkan dari rata-rata, PSD hanya mewakili interval bersih rekaman.</p>
<p><b>Validasi.</b> Untuk potongan yang sama, implementasi ini identik dengan <code>scipy.signal.welch</code> (selisih maksimum &lt; 10<sup>−14</sup> relatif).</p>

<h3 id="p3-7">3.7 Teorema Parseval</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Pemeriksaan kebenaran: total daya di spektrum harus sama dengan varians sinyal di domain waktu.</p>
<div class="eq" data-lv="lanjut"><span class="ex"><span class="big-op">Σ</span><sub>k=0</sub><sup>L/2</sup> P(f<sub>k</sub>) · Δf ≈ <span class="fr"><span>1</span><span>N</span></span> <span class="big-op">Σ</span><sub>n</sub> (x[n] − x̄)<sup>2</sup></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.7)</span></div>
<p>Luas di bawah PSD sama dengan varians sinyal. Spektrum tidak menambah atau mengurangi daya, hanya mendistribusikannya ke frekuensi. Inilah dasar menghitung daya pita sebagai luas (penjumlahan bin × Δf) di Poin 4. Kesamaannya tidak eksak karena pengaruh jendela dan perataan potongan.</p>

<h3 id="p3-8">3.8 Bentuk spektrum EEG</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Spektrum EEG menurun dari frekuensi rendah ke tinggi, dengan “bukit” alpha di sekitar 10 Hz saat mata tertutup.</p>
<p>PSD EEG istirahat terdiri dari komponen <b>aperiodik</b> yang menurun kira-kira mengikuti 1/f<sup>χ</sup> (eksponen χ ≈ 1–2) dan komponen <b>periodik</b> berupa puncak di atasnya, terutama puncak alpha di sekitar 8–12 Hz pada kanal posterior saat mata tertutup. Implikasinya: (1) daya “theta” dan “alpha” yang dihitung sebagai luas pita memuat komponen aperiodik juga, sehingga perubahan kemiringan spektrum dapat terbaca sebagai perubahan daya pita; (2) daya relatif bergantung pada seluruh rentang penyebut, termasuk frekuensi rendah yang sensitif terhadap filter alat (3.9). Pemisahan periodik–aperiodik (misalnya FOOOF/specparam) tidak dilakukan di sini dan menjadi rekomendasi (Poin 7).</p>

<h3 id="p3-9">3.9 Rata-rata kelompok dan indeks frekuensi rendah</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Spektrum dirata-ratakan per kelompok dalam skala log agar orang dengan sinyal sangat besar tidak mendominasi. Indeks LF memeriksa bagian di bawah 3 Hz yang dipengaruhi alat.</p>
<p>Spektrum kelompok dirata-rata pada skala log<sub>10</sub>, karena daya antar-subjek berbeda hingga satu orde besaran dan berdistribusi miring:</p>
<div class="eq" data-lv="lanjut"><span class="ex">m<sub>G</sub>(f) = <span class="fr"><span>1</span><span>n<sub>G</sub></span></span> <span class="big-op">Σ</span><sub>s∈G</sub> log<sub>10</sub> P̄<sub>s</sub>(f),&nbsp;&nbsp; SE<sub>G</sub>(f) = <span class="fr"><span>SD<sub>s∈G</sub>[log<sub>10</sub> P̄<sub>s</sub>(f)]</span><span><span class="sq">√<span class="rt">n<sub>G</sub></span></span></span></span>,&nbsp;&nbsp; rasio<sub>D/H</sub> = 10<sup>m<sub>D</sub> − m<sub>H</sub></sup></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.8)</span></div>
<dl class="sym"><dt>P̄<sub>s</sub>(f)</dt><dd>PSD subjek s dirata-rata atas 19 kanal</dd><dt>m<sub>G</sub></dt><dd>rerata log kelompok G (setara log rerata geometrik)</dd><dt>rasio<sub>D/H</sub></dt><dd>perbandingan rerata geometrik spektrum MDD terhadap sehat</dd></dl>
<p>Untuk memeriksa perbedaan pengaturan alat, dihitung indeks bentuk spektrum frekuensi rendah per subjek:</p>
<div class="eq" data-lv="lanjut"><span class="ex">LF<sub>s</sub> = log<sub>10</sub> <span class="fr"><span>P̄<sub>s</sub>(1 Hz)</span><span>P̄<sub>s</sub>(3 Hz)</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(3.9)</span></div>
<p>Pada EEG dengan filter lolos-tinggi 0,1–0,5 Hz, daya di 1 Hz umumnya melebihi daya di 3 Hz (LF &gt; 0). Nilai negatif menunjukkan frekuensi rendah tertekan, misalnya karena konstanta waktu filter yang lebih pendek. Perbedaan LF yang sistematis antarkelompok (diuji Mann–Whitney) mengindikasikan perbedaan instrumen atau pengaturan, bukan fisiologi.</p>

<h3 id="p3-10">3.10 Spektrum pada data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Garis hijau-biru = sehat, magenta = depresi. Daerah berbayang menunjukkan ketidakpastian rata-ratanya.</p>
<div class="live"><span class="lt">Hasil pada data</span><div id="o3"></div></div>

<h3 id="p3-11">3.11 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Mengapa metode Welch, bukan satu FFT untuk seluruh rekaman?</summary><p>Periodogram tunggal tidak konsisten: simpangan bakunya setara nilainya sendiri dan tidak menurun dengan memperpanjang data. Welch merata-ratakan ratusan periodogram sehingga koefisien variasi turun ≈ 1/√K.</p></details>
<details><summary>Mengapa potongan 2 detik?</summary><p>Memberi Δf = 0,5 Hz yang cukup untuk memisahkan theta dan alpha, sambil menghasilkan ratusan potongan untuk perataan. Potongan pendek juga membatasi data yang hilang akibat satu kedipan.</p></details>
<details><summary>Mengapa jendela Hann?</summary><p>Lobus samping −31 dB dengan peluruhan −18 dB/oktaf menekan kebocoran dari frekuensi rendah berdaya besar ke pita theta–alpha; kehilangan resolusinya (lobus utama 4 bin) masih kecil dibanding lebar pita.</p></details>
<details><summary>Mengapa dibagi f<sub>s</sub>·Σw², dan mengapa dikali 2?</summary><p>Normalisasi menghasilkan satuan densitas µV²/Hz dan mengkompensasi redaman jendela, sehingga luas PSD sama dengan varians. Faktor 2 memindahkan daya frekuensi negatif ke frekuensi positif pada spektrum satu sisi.</p></details>
<details><summary>Mengapa tidak memakai filter band-pass sebelum spektrum?</summary><p>Daya pita hanya menjumlahkan bin dalam rentang yang ditentukan, sehingga komponen &lt; 1 Hz dan 50 Hz tidak ikut dihitung. Rata-rata tiap potongan dikurangkan, dan jendela Hann menekan kebocoran dari frekuensi sangat rendah.</p></details>
<details><summary>Mengapa rata-rata kelompok di skala log?</summary><p>Daya antar-subjek berbeda hingga orde besaran dan berdistribusi miring; rata-rata aritmetik didominasi beberapa subjek berdaya besar. Rata-rata log (rerata geometrik) memberi bobot setara dan sesuai dengan cara spektrum ditampilkan.</p></details>
<details><summary>Apa arti peringatan spektrum di bawah 3 Hz?</summary><p>Indeks LF berbeda sistematis antarkelompok, menandakan frekuensi rendah tertekan berbeda, kemungkinan karena pengaturan filter atau perangkat berbeda. Ini perancu instrumen yang memengaruhi daya total dan karenanya daya relatif.</p></details>
</div>
<h3 id="p3-12">3.12 Butir kunci</h3>
<ol class="key">
<li>PSD diestimasi dengan Welch: Hann periodik, L = 512, tumpang-tindih 50%, satu sisi, µV²/Hz, hanya dari potongan bersih.</li>
<li>Δf = 0,5 Hz; theta = 8 bin, alpha = 10 bin, total 1–40 Hz = 78 bin.</li>
<li>Perataan ±280 potongan menurunkan koefisien variasi per bin dari ≈ 1 ke ≈ 0,06.</li>
<li>Luas PSD = varians (Parseval), dasar perhitungan daya pita.</li>
<li>Rata-rata kelompok di skala log; indeks LF memeriksa perbedaan instrumen di bawah 3 Hz.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p2">← Poin 2</a><a class="btn" href="#p4">Poin 4 · Fitur →</a></div>
</div></section>

<!-- ===================== POIN 4 · FITUR ===================== -->
<section class="tab" id="p4"><div class="wrap">
<div class="ponly phdr"><b>Poin 4 · Fitur</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 4 dari 7</p><h2>Ekstraksi fitur</h2></div><span class="owner">Penanggung jawab: <b data-owner="4">Anggota 4</b></span></div>
<p class="lead">Mereduksi PSD 19 kanal × 257 frekuensi per subjek menjadi delapan fitur skalar yang masing-masing mewakili satu hipotesis dari literatur, ditambah daya relatif per area untuk model klasifikasi.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Menyusun variabel dependen yang terdefinisi jelas, dapat ditafsirkan, dan sebanding antar-subjek.</span></div>
 <div><b>Masukan</b><span>P<sub>s,c</sub>(f<sub>k</sub>), µV²/Hz, Δf = 0,5 Hz (Poin 3)</span></div>
 <div><b>Proses</b><span>Integrasi pita → daya relatif → rata-rata 17 kanal dan per area → rasio θ/α → FAA dari F3/F4 → PAF dan CoG dari spektrum posterior → transformasi ln</span></div>
 <div><b>Keluaran</b><span>Matriks 56 × 8 fitur utama; 56 × 16 fitur untuk model (Poin 6)</span></div>
 <div class="w"><b>Parameter bawaan</b><span>theta [4, 8) Hz · alpha [8, 13) Hz · daya total [1, 40) Hz · Fp1/Fp2 dikecualikan dari rata-rata · PAF/CoG pada [7, 13] Hz, kanal O1, O2, P3, P4, Pz</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 4</button>
<nav class="toc" aria-label="Isi poin 4"><b>Isi</b>
<a href="#p4-1">4.1 Daya pita absolut</a><a href="#p4-2">4.2 Daya relatif</a><a href="#p4-3">4.3 Agregasi kanal dan area</a><a href="#p4-4">4.4 Rasio theta/alpha</a><a href="#p4-5">4.5 Asimetri alpha frontal</a><a href="#p4-6">4.6 Frekuensi puncak alpha</a><a href="#p4-7">4.7 Frekuensi pusat alpha</a><a href="#p4-8">4.8 Transformasi logaritma</a><a href="#p4-9">4.9 Ringkasan fitur dan hipotesis</a><a href="#p4-10">4.10 Fitur pada data</a><a href="#p4-11">4.11 Pertanyaan penguji</a><a href="#p4-12">4.12 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Dari rapor lengkap, kita hanya mencatat beberapa angka ringkas: rata-rata, nilai tertinggi, selisih dua mata pelajaran. Dari spektrum lengkap pun kita hanya mencatat beberapa angka ringkas yang disebut fitur.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Jumlahkan daya di pita theta (4–8 Hz) dan alpha (8–13 Hz): daya absolut.</li><li>Bagi dengan daya total 1–40 Hz: daya relatif (persen).</li><li>Rata-ratakan kanal per area kepala: frontal, sentral, parietal, oksipital.</li><li>Hitung rasio theta/alpha dan beda alpha kanan–kiri dahi (FAA).</li><li>Cari letak puncak alpha (PAF) dan titik beratnya (CoG).</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (4.1), (4.2), (4.3), (4.4), (4.5). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>Daya absolut</dt><dd>luas di bawah kurva spektrum pada satu pita (µV²)</dd><dt>Daya relatif</dt><dd>daya pita sebagai persen dari daya total</dd><dt>FAA</dt><dd><i>frontal alpha asymmetry</i>: ln alpha F4 − ln alpha F3</dd><dt>PAF</dt><dd><i>peak alpha frequency</i>: frekuensi tempat alpha paling kuat (sekitar 10 Hz)</dd><dt>CoG</dt><dd><i>center of gravity</i>: frekuensi rata-rata berbobot di pita alpha</dd><dt>ln / log</dt><dd>logaritma; mengubah perkalian menjadi penjumlahan dan meratakan data yang sangat miring</dd></dl>
</div><!--/pemula-->

<h3 id="p4-1">4.1 Daya pita absolut</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Daya pita adalah luas di bawah kurva spektrum pada rentang pita itu, misalnya 8–13 Hz untuk alpha.</p>
<p>Daya dalam pita [a, b) adalah integral PSD atas pita tersebut, diaproksimasi dengan jumlah Riemann:</p>
<div class="eq" data-lv="inti"><span class="ex">D<sub>c</sub>[a, b) = <span class="big-op">∫</span><sub>a</sub><sup>b</sup> S<sub>c</sub>(f) df ≈ <span class="big-op">Σ</span><sub>k : a ≤ f<sub>k</sub> &lt; b</sub> P<sub>c</sub>(f<sub>k</sub>) · Δf&nbsp;&nbsp;&nbsp; [µV²]</span><span class="lv inti">inti · wajib paham</span><span class="no">(4.1)</span></div>
<dl class="sym"><dt>D<sub>c</sub>[a, b)</dt><dd>daya absolut kanal c pada pita [a, b)</dd><dt>[a, b)</dt><dd>selang setengah terbuka: f = a termasuk, f = b tidak, sehingga bin batas 8 Hz hanya dihitung sekali (masuk alpha)</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (4.1)</b> Spektrum di 10 titik alpha (8; 8,5; …; 12,5 Hz) bernilai 2, 3, 5, 8, 10, 8, 5, 3, 2, 2 µV²/Hz. Jumlahnya 48, dikali Δf = 0,5 Hz: D = <b>24 µV²</b>.</div><!--/mini-->
<p>Dengan Δf = 0,5 Hz, theta = Σ 8 bin (4,0…7,5 Hz), alpha = Σ 10 bin (8,0…12,5 Hz), total = Σ 78 bin (1,0…39,5 Hz). Karena tiap bin dengan jendela Hann mewakili energi dari ±1 bin di sekitarnya, batas pita efektif sedikit lebih lebar daripada batas nominal; ini berlaku sama untuk semua subjek.</p>

<h3 id="p4-2">4.2 Daya relatif</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Daya relatif adalah persentase daya pita terhadap daya total 1–40 Hz. Cara ini menghilangkan perbedaan “volume” antarorang, misalnya akibat tebal tengkorak.</p>
<div class="eq" data-lv="inti"><span class="ex">D<sup>rel</sup><sub>c</sub>[a, b) = 100 · <span class="fr"><span>D<sub>c</sub>[a, b)</span><span>D<sub>c</sub>[1, 40)</span></span>&nbsp;&nbsp;&nbsp; [%]</span><span class="lv inti">inti · wajib paham</span><span class="no">(4.2)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (4.2)</b> Bila daya total 1–40 Hz = 80 µV² dan daya alpha 24 µV², alpha relatif = 100 × 24/80 = <b>30%</b>.</div><!--/mini-->
<p>Bila seluruh spektrum subjek dikalikan faktor g (impedansi, ketebalan tengkorak, penguatan), D<sup>rel</sup> tidak berubah karena g saling meniadakan. Daya relatif karenanya lebih sebanding antar-subjek dan antar-alat. Kelemahannya: daya relatif bersifat <b>komposisional</b>; kenaikan daya di pita lain (misalnya beta atau &lt; 4 Hz) menurunkan persentase theta dan alpha walaupun daya keduanya tetap. Rentang penyebut [1, 40) Hz dipilih untuk menghindari hanyutan &lt; 1 Hz dan EMG serta derau 50 Hz di atas 40 Hz.</p>

<h3 id="p4-3">4.3 Agregasi kanal dan area</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Kanal yang berdekatan digabung per area agar jumlah angka tidak terlalu banyak. Fp1 dan Fp2 tidak dipakai karena paling terganggu kedipan.</p>
<div class="eq" data-lv="inti"><span class="ex">F<sub>s</sub> = <span class="fr"><span>1</span><span>|𝒞|</span></span> <span class="big-op">Σ</span><sub>c∈𝒞</sub> F<sub>s,c</sub>,&nbsp;&nbsp;&nbsp; 𝒞 = semua kanal kecuali Fp1, Fp2&nbsp; (|𝒞| = 17)</span><span class="lv inti">inti · wajib paham</span><span class="no">(4.3)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (4.3)</b> Alpha relatif O1 = 40% dan O2 = 44%, sehingga area oksipital = (40 + 44)/2 = <b>42%</b>.</div><!--/mini-->
<p>Fp1 dan Fp2 terletak tepat di atas orbita dan paling terkontaminasi sisa artefak okular yang lolos ambang, sehingga dikecualikan dari rata-rata global dan rata-rata area. Rata-rata per area memakai himpunan kanal berikut:</p>
<div class="scroll"><table class="small"><thead><tr><th>Area</th><th>Kanal</th><th>Catatan</th></tr></thead><tbody>
<tr><td>Frontal (F)</td><td>F7, F3, Fz, F4, F8</td><td>Fp dikecualikan</td></tr>
<tr><td>Sentral (C)</td><td>T3, C3, Cz, C4, T4</td><td>temporal tengah digabung ke sentral</td></tr>
<tr><td>Parietal (P)</td><td>T5, P3, Pz, P4, T6</td><td>temporal posterior digabung ke parietal</td></tr>
<tr><td>Oksipital (O)</td><td>O1, O2</td><td>lokasi alpha istirahat terbesar</td></tr></tbody></table></div>

<h3 id="p4-4">4.4 Rasio theta/alpha</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Rasio theta/alpha membandingkan gelombang lambat dengan alpha dalam satu angka.</p>
<div class="eq" data-lv="inti"><span class="ex">TAR<sub>s</sub> = <span class="fr"><span><span class="fr"><span>1</span><span>|𝒞|</span></span><span class="big-op">Σ</span><sub>c</sub> D<sub>s,c</sub>[4, 8)</span><span><span class="fr"><span>1</span><span>|𝒞|</span></span><span class="big-op">Σ</span><sub>c</sub> D<sub>s,c</sub>[8, 13)</span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(4.4)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (4.4)</b> Rerata theta 12 µV² dan rerata alpha 24 µV², sehingga TAR = 12/24 = <b>0,5</b>: daya theta separuh daya alpha.</div><!--/mini-->
<p>Rasio dari rata-rata (bukan rata-rata rasio per kanal), sehingga kanal berdaya besar tidak didominasi oleh kanal yang penyebutnya kecil. TAR invarian terhadap faktor penguatan dan menggambarkan pergeseran distribusi daya ke frekuensi lambat; peningkatannya dikaitkan dengan kantuk dan perlambatan kortikal.</p>

<h3 id="p4-5">4.5 Asimetri alpha frontal (FAA)</h3>
<p class="gist" data-easy><b>Singkatnya:</b> FAA adalah beda alpha dahi kanan dan kiri (F4 dan F3) dalam skala log. Hipotesis lama menyebut pasien depresi punya pola asimetri tertentu.</p>
<div class="eq" data-lv="inti"><span class="ex">FAA<sub>s</sub> = ln D<sub>s,F4</sub>[8, 13) − ln D<sub>s,F3</sub>[8, 13) = ln <span class="fr"><span>α<sub>F4</sub></span><span>α<sub>F3</sub></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(4.5)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (4.5)</b> α<sub>F4</sub> = 6 µV², α<sub>F3</sub> = 5 µV², sehingga FAA = ln(6/5) = ln 1,2 ≈ <b>0,18</b>. Positif berarti alpha kanan lebih besar daripada kiri; nol berarti seimbang.</div><!--/mini-->
<p>Alpha dianggap berbanding terbalik dengan aktivitas kortikal. FAA &gt; 0 berarti alpha kanan lebih besar, yaitu aktivitas frontal <b>kiri</b> relatif lebih tinggi. Model Davidson memprediksi MDD memiliki aktivitas frontal kiri relatif rendah, sehingga FAA lebih kecil atau negatif. Logaritma membuat ukuran ini simetris (pertukaran kiri–kanan hanya mengubah tanda) dan invarian terhadap penguatan bersama. FAA dihitung dengan referensi yang dipilih; referensi telinga terhubung adalah salah satu referensi yang paling umum dalam literatur FAA.</p>

<h3 id="p4-6">4.6 Frekuensi puncak alpha (PAF)</h3>
<p class="gist" data-easy><b>Singkatnya:</b> PAF adalah frekuensi tempat bukit alpha paling tinggi. Letaknya dihitung lebih halus dari 0,5 Hz dengan mencocokkan sebuah parabola.</p>
<p>PAF dicari pada spektrum rata-rata kanal posterior P̄<sub>post</sub>(f) (O1, O2, P3, P4, Pz) dalam [7, 13] Hz. Bin maksimum k* hanya diterima bila merupakan puncak sejati (bukan di tepi rentang). Posisinya diperhalus dengan interpolasi parabola melalui tiga titik:</p>
<div class="eq" data-lv="lanjut"><span class="ex">δ = <span class="fr"><span>1</span><span>2</span></span> · <span class="fr"><span>P<sub>k*−1</sub> − P<sub>k*+1</sub></span><span>P<sub>k*−1</sub> − 2P<sub>k*</sub> + P<sub>k*+1</sub></span></span>,&nbsp;&nbsp;&nbsp; PAF = (k* + δ) · Δf,&nbsp;&nbsp; |δ| ≤ ½</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(4.6)</span></div>
<p>Turunan: parabola p(u) = A u² + B u + C melalui (−1, P<sub>k*−1</sub>), (0, P<sub>k*</sub>), (1, P<sub>k*+1</sub>) memberi A = (P<sub>k*−1</sub> − 2P<sub>k*</sub> + P<sub>k*+1</sub>)/2 dan B = (P<sub>k*+1</sub> − P<sub>k*−1</sub>)/2; puncaknya di u = −B/(2A) = δ. Tanpa interpolasi PAF terkuantisasi ke kelipatan 0,5 Hz, kasar dibanding perbedaan antar-subjek (±0,5–1 Hz). Bila maksimum berada di tepi rentang, PAF tidak terdefinisi (dikosongkan).</p>

<h3 id="p4-7">4.7 Frekuensi pusat alpha (CoG)</h3>
<p class="gist" data-easy><b>Singkatnya:</b> CoG adalah “titik berat” bukit alpha. Nilainya lebih stabil daripada PAF karena memakai seluruh pita, bukan satu titik puncak.</p>
<div class="eq" data-lv="lanjut"><span class="ex">CoG = <span class="fr"><span><span class="big-op">Σ</span><sub>7 ≤ f<sub>k</sub> ≤ 13</sub> f<sub>k</sub> · P̄<sub>post</sub>(f<sub>k</sub>)</span><span><span class="big-op">Σ</span><sub>7 ≤ f<sub>k</sub> ≤ 13</sub> P̄<sub>post</sub>(f<sub>k</sub>)</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(4.7)</span></div>
<p>Rerata frekuensi berbobot daya (momen pertama spektrum dalam rentang). Lebih stabil daripada PAF pada spektrum tanpa puncak jelas atau dengan puncak ganda, tetapi dipengaruhi kemiringan komponen aperiodik di dalam rentang.</p>

<h3 id="p4-8">4.8 Transformasi logaritma</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Daya antarorang bisa berbeda puluhan kali lipat. Logaritma membuat sebarannya lebih simetris sehingga cocok untuk uji statistik.</p>
<p>Daya absolut dan TAR bernilai positif dengan distribusi miring kanan (kira-kira log-normal). Untuk inferensi parametrik keduanya ditransformasi:</p>
<div class="eq" data-lv="lanjut"><span class="ex">y = ln x,&nbsp;&nbsp; ȳ<sub>D</sub> − ȳ<sub>H</sub> = ln <span class="fr"><span>GM<sub>D</sub></span><span>GM<sub>H</sub></span></span>,&nbsp;&nbsp; GM = exp(ȳ)</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(4.8)</span></div>
<p>Selisih rata-rata pada skala ln sama dengan log rasio rerata geometrik, sehingga efek dilaporkan sebagai rasio (misalnya ×1,12 berarti MDD 12% lebih tinggi). Daya relatif (%) dan FAA, PAF, CoG mendekati simetris dan dianalisis pada skala asli.</p>

<h3 id="p4-9">4.9 Ringkasan fitur dan hipotesis</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Tabel ini merangkum semua fitur dan arah perbedaan yang diduga literatur.</p>
<div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th>Definisi</th><th>Satuan</th><th>Skala uji</th><th>Arah dugaan pada MDD</th></tr></thead><tbody>
<tr><td>Theta relatif</td><td>(4.2) pita [4, 8), rata-rata 17 kanal</td><td>%</td><td>asli</td><td>lebih tinggi (theta frontal)</td></tr>
<tr><td>Alpha relatif</td><td>(4.2) pita [8, 13), rata-rata 17 kanal</td><td>%</td><td>asli</td><td>lebih tinggi (hipoaktivasi)</td></tr>
<tr><td>Theta absolut</td><td>(4.1) rata-rata 17 kanal</td><td>µV²</td><td>ln</td><td>lebih tinggi</td></tr>
<tr><td>Alpha absolut</td><td>(4.1) rata-rata 17 kanal</td><td>µV²</td><td>ln</td><td>lebih tinggi</td></tr>
<tr><td>Rasio θ/α</td><td>(4.4)</td><td>–</td><td>ln</td><td>berubah (pergeseran ke frekuensi lambat)</td></tr>
<tr><td>FAA</td><td>(4.5)</td><td>ln-rasio</td><td>asli</td><td>lebih rendah (Davidson)</td></tr>
<tr><td>PAF</td><td>(4.6)</td><td>Hz</td><td>asli</td><td>lebih rendah (perlambatan)</td></tr>
<tr><td>CoG alpha</td><td>(4.7)</td><td>Hz</td><td>asli</td><td>lebih rendah</td></tr></tbody></table></div>
<p><b>Fitur untuk model (16):</b> theta dan alpha relatif global, ln TAR, FAA, PAF, CoG, ln theta absolut, ln alpha absolut, dan theta serta alpha relatif pada keempat area. Fitur yang kosong pada lebih dari 20% subjek otomatis dikeluarkan dari model.</p>

<h3 id="p4-10">4.10 Fitur pada data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Pilih satu rekaman untuk melihat hitungan fiturnya langkah demi langkah. Tabel di bawahnya berisi semua fitur semua subjek dan bisa diunduh sebagai CSV.</p>
<div class="live"><span class="lt">Hasil pada data</span>
<div class="ctl noprint">
 <label>Theta mulai (Hz)<input id="t1" type="number" step="0.5" value="4"></label>
 <label>Theta akhir (Hz)<input id="t2" type="number" step="0.5" value="8"></label>
 <label>Alpha mulai (Hz)<input id="a1" type="number" step="0.5" value="8"></label>
 <label>Alpha akhir (Hz)<input id="a2" type="number" step="0.5" value="13"></label>
 <label>Daya total (Hz)<input id="tot" type="text" value="1-40"></label>
 <button class="btn" id="run4" disabled>Hitung ulang</button>
</div>
<div class="msg" id="msg4"></div>
<div id="o4"></div></div>

<h3 id="p4-11">4.11 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Mengapa batas pita alpha 8–13 Hz, bukan 8–12 Hz atau pita individual?</summary><p>8–13 Hz adalah definisi klasik IFCN dan paling sering dipakai pada studi FAA dan depresi. Pita 8–12 Hz, sub-pita 8–10/10–13 Hz, dan batas lain diuji di analisis sensitivitas (Poin 7) dan kesimpulan tidak berubah. Pita individual berbasis PAF tidak dipakai karena PAF tidak terdefinisi pada sebagian subjek.</p></details>
<details><summary>Apa beda daya absolut dan relatif, dan mana yang lebih tepat?</summary><p>Absolut (µV²) dipengaruhi faktor non-neural yang mengalikan spektrum; relatif (%) menghilangkan faktor itu tetapi bersifat komposisional. Keduanya dilaporkan karena kelemahannya berbeda; kesimpulan yang sama dari keduanya lebih meyakinkan.</p></details>
<details><summary>Mengapa Fp1 dan Fp2 tidak dipakai?</summary><p>Keduanya paling dekat dengan mata sehingga sisa artefak okular di bawah ambang 100 µV paling besar di sana, terutama pada pita &lt; 8 Hz.</p></details>
<details><summary>Mengapa FAA memakai logaritma?</summary><p>Membuat ukuran simetris terhadap pertukaran kiri–kanan, invarian terhadap faktor penguatan bersama, dan mendekatkan distribusinya ke normal. Ini definisi standar dalam literatur.</p></details>
<details><summary>Bagaimana PAF dihitung lebih halus dari resolusi 0,5 Hz?</summary><p>Dengan interpolasi parabola tiga titik di sekitar bin maksimum (4.6), yang memberi posisi puncak sub-bin dengan geseran |δ| ≤ ½ bin.</p></details>
<details><summary>Mengapa rasio θ/α dihitung dari rata-rata, bukan rata-rata rasio?</summary><p>Rata-rata rasio per kanal sensitif terhadap kanal dengan alpha kecil (penyebut kecil menghasilkan rasio ekstrem). Rasio dari rata-rata lebih stabil.</p></details>
</div>
<h3 id="p4-12">4.12 Butir kunci</h3>
<ol class="key">
<li>Daya pita = Σ P(f<sub>k</sub>)·Δf pada selang setengah terbuka; theta 8 bin, alpha 10 bin.</li>
<li>Daya relatif menghilangkan faktor penguatan tetapi komposisional; daya absolut diuji di skala ln.</li>
<li>Fitur global = rata-rata 17 kanal (tanpa Fp1/Fp2); area F, C, P, O untuk topografi dan model.</li>
<li>FAA = ln α<sub>F4</sub> − ln α<sub>F3</sub>; PAF dengan interpolasi parabola; CoG = rerata frekuensi berbobot daya 7–13 Hz.</li>
<li>Delapan fitur utama masing-masing mewakili satu hipotesis literatur; 16 fitur dipakai model.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p3">← Poin 3</a><a class="btn" href="#p5">Poin 5 · Perbandingan →</a></div>
</div></section>

<!-- ===================== POIN 5 · PERBANDINGAN ===================== -->
<section class="tab" id="p5"><div class="wrap">
<div class="ponly phdr"><b>Poin 5 · Perbandingan kelompok</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 5 dari 7</p><h2>Perbandingan kelompok</h2></div><span class="owner">Penanggung jawab: <b data-owner="5">Anggota 5</b></span></div>
<p class="lead">Inferensi statistik dua kelompok independen untuk setiap fitur: uji-t Welch dengan interval kepercayaan dan besar efek, uji Mann–Whitney U sebagai pembanding non-parametrik, dan pengendalian <i>false discovery rate</i> atas banyak uji.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Menjawab RQ1: apakah rata-rata fitur berbeda antara MDD dan sehat, seberapa besar, dan seberapa pasti.</span></div>
 <div><b>Masukan</b><span>Matriks fitur 56 × 8 (Poin 4) dan label y ∈ {0, 1}</span></div>
 <div><b>Proses</b><span>Statistik deskriptif → (ln bila perlu) → uji-t Welch, df Welch–Satterthwaite, 95% CI → Cohen's d → Mann–Whitney U → FDR Benjamini–Hochberg per keluarga uji</span></div>
 <div><b>Keluaran</b><span>Per fitur: rerata ± SD per kelompok, selisih/rasio [95% CI], t, df, p, q, d, p<sub>MW</sub>, r<sub>rb</sub>; peta efek per area dan kanal</span></div>
 <div class="w"><b>Parameter</b><span>α = 0,05 dua sisi · FDR diterapkan terpisah untuk tiga keluarga: 8 fitur utama; 8 uji area (4 area × 2 pita); 38 uji kanal (19 × 2 pita) · tidak ada uji satu sisi</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 5</button>
<nav class="toc" aria-label="Isi poin 5"><b>Isi</b>
<a href="#p5-1">5.1 Logika uji hipotesis</a><a href="#p5-2">5.2 Statistik deskriptif</a><a href="#p5-3">5.3 Uji-t Welch</a><a href="#p5-4">5.4 Nilai p dan interval kepercayaan</a><a href="#p5-5">5.5 Besar efek: Cohen's d</a><a href="#p5-6">5.6 Uji Mann–Whitney U</a><a href="#p5-7">5.7 Perbandingan berganda: FDR</a><a href="#p5-8">5.8 Daya uji</a><a href="#p5-9">5.9 Simulasi: p, d, dan n</a><a href="#p5-10">5.10 Hasil pada data</a><a href="#p5-11">5.11 Pertanyaan penguji</a><a href="#p5-12">5.12 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Dua kelas ujian rata-ratanya 75 dan 78. Apakah kelas kedua memang lebih pintar, atau hanya kebetulan? Statistik menjawabnya dengan menimbang tiga hal: seberapa besar bedanya, seberapa tersebar nilainya, dan berapa banyak siswanya.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Ringkas setiap fitur per kelompok: rata-rata dan simpangan baku.</li><li>Hitung t dan p dengan uji-t Welch.</li><li>Hitung besar efek d beserta rentang kepercayaannya.</li><li>Periksa ulang dengan Mann–Whitney, uji yang hanya memakai peringkat.</li><li>Koreksi karena menguji 8 fitur sekaligus (FDR), sehingga didapat nilai q.</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (5.1), (5.2), (5.5). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>Hipotesis nol (H₀)</dt><dd>anggapan awal “tidak ada beda”</dd><dt>p</dt><dd>peluang mendapat beda sebesar ini atau lebih bila H₀ benar</dd><dt>q</dt><dd>p yang sudah dikoreksi untuk banyak uji; bermakna bila &lt; 0,05</dd><dt>CI 95%</dt><dd>rentang nilai sebenarnya yang masih masuk akal menurut data</dd><dt>d</dt><dd>besar beda dalam satuan simpangan baku</dd><dt>Bermakna (signifikan)</dt><dd>beda sulit dijelaskan oleh kebetulan; tidak sama dengan “penting” atau “besar”</dd></dl>
</div><!--/pemula-->

<h3 id="p5-1">5.1 Logika uji hipotesis</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Kita berangkat dari anggapan “tidak ada beda” (H₀), lalu melihat apakah data cukup janggal di bawah anggapan itu sehingga anggapan itu ditolak.</p>
<p>Untuk setiap fitur, H<sub>0</sub>: μ<sub>D</sub> = μ<sub>H</sub> melawan H<sub>1</sub>: μ<sub>D</sub> ≠ μ<sub>H</sub>. Statistik uji dihitung dari sampel; nilai p adalah probabilitas memperoleh statistik setidaknya seekstrem yang teramati <b>bila H<sub>0</sub> benar</b>. H<sub>0</sub> ditolak bila p (atau q setelah koreksi) &lt; α.</p>
<div class="scroll"><table class="small"><thead><tr><th></th><th>H<sub>0</sub> benar (tidak ada beda)</th><th>H<sub>0</sub> salah (ada beda)</th></tr></thead><tbody>
<tr><th>Tolak H<sub>0</sub></th><td>Galat tipe I (positif palsu), peluang α</td><td>Benar; peluang = daya uji 1 − β</td></tr>
<tr><th>Gagal menolak H<sub>0</sub></th><td>Benar; peluang 1 − α</td><td>Galat tipe II (negatif palsu), peluang β</td></tr></tbody></table></div>
<p>Dua kesalahan tafsir yang harus dihindari: (1) p bukan probabilitas H<sub>0</sub> benar; (2) p ≥ 0,05 bukan bukti tidak ada beda, hanya tidak cukup bukti adanya beda. Untuk menilai “tidak ada beda yang berarti”, yang dilihat adalah interval kepercayaan besar efek: bila interval itu sempit dan berpusat dekat nol, efek besar dapat disingkirkan.</p>

<h3 id="p5-2">5.2 Statistik deskriptif</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Rata-rata menunjukkan pusat data, simpangan baku menunjukkan sebarannya, dan galat baku menunjukkan seberapa pasti rata-rata itu.</p>
<div class="eq" data-lv="inti"><span class="ex">x̄ = <span class="fr"><span>1</span><span>n</span></span> <span class="big-op">Σ</span><sub>i=1</sub><sup>n</sup> x<sub>i</sub>,&nbsp;&nbsp;&nbsp; s<sup>2</sup> = <span class="fr"><span>1</span><span>n − 1</span></span> <span class="big-op">Σ</span><sub>i=1</sub><sup>n</sup> (x<sub>i</sub> − x̄)<sup>2</sup>,&nbsp;&nbsp;&nbsp; SE(x̄) = <span class="fr"><span>s</span><span><span class="sq">√<span class="rt">n</span></span></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(5.1)</span></div>
<dl class="sym"><dt>n − 1</dt><dd>koreksi Bessel: s² menjadi estimator tak bias bagi σ²</dd><dt>SE</dt><dd>galat baku rerata: simpangan baku distribusi sampling x̄, menyusut ∝ 1/√n</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (5.1)</b> Data 2, 4, 6: x̄ = 12/3 = <b>4</b>; s² = [(2−4)² + (4−4)² + (6−4)²]/(3 − 1) = 8/2 = 4, sehingga s = <b>2</b>; SE = 2/√3 ≈ <b>1,15</b>.</div><!--/mini-->
<p>SD menggambarkan sebaran individu (tidak menyusut dengan n); SE menggambarkan ketidakpastian rerata. Untuk fitur yang diuji di skala ln, yang dilaporkan adalah rerata geometrik GM = exp(mean ln x).</p>

<h3 id="p5-3">5.3 Uji-t Welch</h3>
<p class="gist" data-easy><b>Singkatnya:</b> t adalah beda rata-rata dibagi ketidakpastiannya. Nilai t yang besar (kira-kira lebih dari 2) berarti beda itu sulit dijelaskan oleh kebetulan.</p>
<p>Uji-t Student mengasumsikan varians kedua kelompok sama. Welch (1947) tidak memerlukan asumsi itu, dan bila varians memang sama kehilangan dayanya hampir nol; karena itu Welch dipakai sebagai bawaan (Delacre dkk., 2017).</p>
<div class="eq" data-lv="inti"><span class="ex">t = <span class="fr"><span>x̄<sub>D</sub> − x̄<sub>H</sub></span><span>SE<sub>Δ</sub></span></span>,&nbsp;&nbsp;&nbsp; SE<sub>Δ</sub> = <span class="sq">√<span class="rt"><span class="fr"><span>s<sub>D</sub><sup>2</sup></span><span>n<sub>D</sub></span></span> + <span class="fr"><span>s<sub>H</sub><sup>2</sup></span><span>n<sub>H</sub></span></span></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(5.2)</span></div>
<div class="eq" data-lv="lanjut"><span class="ex">ν = <span class="fr"><span>(v<sub>D</sub> + v<sub>H</sub>)<sup>2</sup></span><span><span class="fr"><span>v<sub>D</sub><sup>2</sup></span><span>n<sub>D</sub> − 1</span></span> + <span class="fr"><span>v<sub>H</sub><sup>2</sup></span><span>n<sub>H</sub> − 1</span></span></span></span>,&nbsp;&nbsp;&nbsp; v<sub>G</sub> = <span class="fr"><span>s<sub>G</sub><sup>2</sup></span><span>n<sub>G</sub></span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(5.3)</span></div>
<dl class="sym"><dt>t</dt><dd>selisih rerata dalam satuan galat bakunya</dd><dt>ν</dt><dd>derajat kebebasan Welch–Satterthwaite; tidak bulat; min(n<sub>D</sub>, n<sub>H</sub>) − 1 ≤ ν ≤ n<sub>D</sub> + n<sub>H</sub> − 2</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (5.2)</b> Sehat: 2, 4, 6 (x̄ = 4, s² = 4). Depresi: 5, 7, 9 (x̄ = 7, s² = 4). SE<sub>Δ</sub> = √(4/3 + 4/3) = √2,67 ≈ 1,63, sehingga t = (7 − 4)/1,63 ≈ <b>1,84</b>. Dengan ν = 4 (rumus 5.3), p ≈ <b>0,14</b>: belum bermakna, karena tiap kelompok hanya 3 orang.</div><!--/mini-->
<p><b>Asumsi:</b> observasi independen (satu nilai per subjek, Poin 1), dan distribusi sampling selisih rerata mendekati normal. Dengan n ≈ 28 per kelompok, teorema limit pusat membuat uji-t cukup tahan terhadap ketidaknormalan sedang; kemiringan kuat ditangani dengan transformasi ln (Poin 4.8) dan diperiksa dengan uji Mann–Whitney.</p>

<h3 id="p5-4">5.4 Nilai p dan interval kepercayaan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> p adalah peluang mendapat beda sebesar ini atau lebih bila sebenarnya tidak ada beda. CI 95% adalah rentang nilai beda yang masih masuk akal.</p>
<div class="eq" data-lv="lanjut"><span class="ex">p = 2 · [1 − F<sub>t,ν</sub>(|t|)] = I<sub>ν/(ν+t²)</sub>( <span class="fr"><span>ν</span><span>2</span></span>, <span class="fr"><span>1</span><span>2</span></span> ),&nbsp;&nbsp;&nbsp; 95% CI = (x̄<sub>D</sub> − x̄<sub>H</sub>) ± t<sub>0,975; ν</sub> · SE<sub>Δ</sub></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(5.4)</span></div>
<dl class="sym"><dt>F<sub>t,ν</sub></dt><dd>fungsi distribusi kumulatif distribusi t dengan ν derajat kebebasan</dd><dt>I<sub>x</sub>(a, b)</dt><dd>fungsi beta tak lengkap teregularisasi; dihitung dengan pecahan berlanjut (Lentz)</dd><dt>t<sub>0,975; ν</sub></dt><dd>kuantil 97,5% distribusi t (≈ 2,01 untuk ν ≈ 50); dihitung dengan pencarian biseksi atas F<sub>t,ν</sub></dd></dl>
<p>Interval 95% berarti: bila prosedur yang sama diulang pada banyak sampel, 95% interval akan memuat selisih sebenarnya. Interval yang memuat 0 setara dengan p ≥ 0,05. Untuk fitur di skala ln, batas interval dieksponensialkan menjadi interval <b>rasio</b> GM<sub>D</sub>/GM<sub>H</sub>; interval yang memuat 1 berarti tidak bermakna.</p>

<h3 id="p5-5">5.5 Besar efek: Cohen's d</h3>
<p class="gist" data-easy><b>Singkatnya:</b> d menyatakan besar beda dalam satuan simpangan baku: 0,2 kecil, 0,5 sedang, 0,8 besar. Berbeda dengan p, nilai d tidak bergantung pada jumlah subjek.</p>
<div class="eq" data-lv="inti"><span class="ex">d = <span class="fr"><span>x̄<sub>D</sub> − x̄<sub>H</sub></span><span>s<sub>p</sub></span></span>,&nbsp;&nbsp;&nbsp; s<sub>p</sub> = <span class="sq">√<span class="rt"><span class="fr"><span>(n<sub>D</sub> − 1)s<sub>D</sub><sup>2</sup> + (n<sub>H</sub> − 1)s<sub>H</sub><sup>2</sup></span><span>n<sub>D</sub> + n<sub>H</sub> − 2</span></span></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(5.5)</span></div>
<dl class="sym"><dt>s<sub>p</sub></dt><dd>simpangan baku gabungan (<i>pooled</i>)</dd><dt>d</dt><dd>selisih rerata dalam satuan SD individu; tidak bergantung pada n</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (5.5)</b> Data contoh 5.2: s<sub>p</sub> = √[(2·4 + 2·4)/(3 + 3 − 2)] = √4 = 2, sehingga d = 3/2 = <b>1,5</b> (besar). Efeknya besar, tetapi p = 0,14: dengan n kecil, efek besar pun bisa tidak bermakna. Karena itu p dan d selalu dilaporkan bersama.</div><!--/mini-->
<p>Patokan Cohen: |d| ≈ 0,2 kecil, 0,5 sedang, 0,8 besar. Di bawah asumsi normal dengan varians sama, d menentukan tumpang-tindih distribusi: proporsi pasangan acak (MDD, sehat) yang urutannya sesuai arah efek adalah Φ(d/√2); untuk d = 0,5 hanya 64%, untuk d = 0,2 hanya 56%. Inilah alasan efek kelompok yang “bermakna” belum tentu berguna untuk diagnosis individu (Poin 6). Nilai p mencampurkan besar efek dengan n; d memisahkan keduanya.</p>

<h3 id="p5-6">5.6 Uji Mann–Whitney U</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Uji cadangan yang hanya memakai urutan (peringkat) data, sehingga tidak terganggu nilai ekstrem atau sebaran yang tidak normal.</p>
<p>Uji non-parametrik berbasis peringkat; tidak mengasumsikan normalitas dan tahan terhadap pencilan. Menguji H<sub>0</sub>: P(X<sub>D</sub> &gt; X<sub>H</sub>) = ½.</p>
<div class="eq" data-lv="lanjut"><span class="ex">U<sub>H</sub> = R<sub>H</sub> − <span class="fr"><span>n<sub>H</sub>(n<sub>H</sub> + 1)</span><span>2</span></span>,&nbsp;&nbsp; μ<sub>U</sub> = <span class="fr"><span>n<sub>H</sub> n<sub>D</sub></span><span>2</span></span>,&nbsp;&nbsp; σ<sub>U</sub> = <span class="sq">√<span class="rt"><span class="fr"><span>n<sub>H</sub> n<sub>D</sub></span><span>12</span></span> [ (n + 1) − <span class="fr"><span><span class="big-op">Σ</span>(t<sub>j</sub><sup>3</sup> − t<sub>j</sub>)</span><span>n(n − 1)</span></span> ]</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(5.6)</span></div>
<div class="eq" data-lv="lanjut"><span class="ex">z = <span class="fr"><span>|U<sub>H</sub> − μ<sub>U</sub>| − 0,5</span><span>σ<sub>U</sub></span></span>,&nbsp;&nbsp; p = 2[1 − Φ(z)],&nbsp;&nbsp;&nbsp; r<sub>rb</sub> = 1 − <span class="fr"><span>2U<sub>H</sub></span><span>n<sub>H</sub> n<sub>D</sub></span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(5.7)</span></div>
<dl class="sym"><dt>R<sub>H</sub></dt><dd>jumlah peringkat subjek sehat setelah semua n = n<sub>H</sub> + n<sub>D</sub> nilai diurutkan; nilai kembar mendapat peringkat rata-rata</dd><dt>t<sub>j</sub></dt><dd>ukuran kelompok nilai kembar ke-j (koreksi ties)</dd><dt>−0,5</dt><dd>koreksi kontinuitas (aproksimasi normal untuk statistik diskret)</dd><dt>r<sub>rb</sub></dt><dd>korelasi rank-biserial ∈ [−1, 1]; positif = MDD cenderung lebih tinggi; r<sub>rb</sub> = 2·P(X<sub>D</sub> &gt; X<sub>H</sub>) − 1</dd></dl>
<p>Implementasi ini sama dengan <code>scipy.stats.mannwhitneyu(…, method='asymptotic', use_continuity=True)</code>. Uji peringkat tidak dipengaruhi transformasi monoton, sehingga dihitung pada skala asli. Bila uji-t dan Mann–Whitney memberi kesimpulan berbeda, hasilnya dianggap tidak kokoh.</p>

<h3 id="p5-7">5.7 Perbandingan berganda: FDR Benjamini–Hochberg</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Menguji 8 fitur sekaligus memperbesar peluang ada yang “bermakna” karena kebetulan. FDR menaikkan standar sehingga temuan palsu tetap terkendali; hasilnya disebut q.</p>
<p>Dengan m uji independen dan semua H<sub>0</sub> benar, peluang setidaknya satu positif palsu adalah 1 − (1 − α)<sup>m</sup>; untuk m = 8 sebesar 34%, untuk m = 38 sebesar 86%. Prosedur Benjamini–Hochberg (1995) mengendalikan <i>false discovery rate</i>, yaitu proporsi harapan positif palsu di antara semua temuan, pada tingkat α:</p>
<div class="eq" data-lv="lanjut"><span class="ex">urutkan p<sub>(1)</sub> ≤ … ≤ p<sub>(m)</sub>;&nbsp;&nbsp; q<sub>(i)</sub> = <span class="big-op">min</span><sub>j ≥ i</sub> { <span class="fr"><span>m · p<sub>(j)</sub></span><span>j</span></span> },&nbsp;&nbsp; q<sub>(i)</sub> ≤ 1;&nbsp;&nbsp; temuan bila q &lt; 0,05</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(5.8)</span></div>
<dl class="sym"><dt>p<sub>(i)</sub></dt><dd>nilai p ke-i setelah diurutkan naik</dd><dt>m · p<sub>(i)</sub> / i</dt><dd>ambang yang makin longgar untuk peringkat yang lebih tinggi</dd><dt>min<sub>j≥i</sub></dt><dd>menjamin q tidak menurun (monoton) terhadap peringkat</dd></dl>
<p>BH lebih bertenaga daripada Bonferroni (yang mengendalikan peluang satu pun positif palsu, p·m) dan valid untuk uji independen atau berkorelasi positif, sebagaimana fitur EEG yang saling berhubungan. Keluarga uji ditetapkan sebelum melihat hasil: 8 fitur utama satu keluarga; area dan kanal masing-masing keluarga tersendiri.</p>

<h3 id="p5-8">5.8 Daya uji</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Dengan sekitar 28 orang per kelompok, beda sedang (d = 0,5) hanya terdeteksi sekitar 46% kali. Jadi “tidak bermakna” tidak sama dengan “pasti tidak ada beda”.</p>
<p>Untuk uji-t dua sisi dengan d sebenarnya, daya ≈ Φ(|d|·√(n<sub>H</sub>n<sub>D</sub>/(n<sub>H</sub>+n<sub>D</sub>)) − z<sub>1−α/2</sub>). Dengan n<sub>H</sub> = 27, n<sub>D</sub> = 29, α = 0,05: d = 0,2 → daya ≈ 11%; d = 0,5 → ≈ 46%; d = 0,8 → ≈ 85%. Setelah koreksi FDR ambang efektif lebih ketat. Jadi “tidak bermakna” di sini wajar bila efek sebenarnya kecil–sedang; karena itu interval kepercayaan d dilaporkan untuk menunjukkan rentang efek yang masih sesuai dengan data.</p>

<h3 id="p5-9">5.9 Simulasi: p, d, dan n</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Geser pengaturannya dan lihat sendiri bagaimana p berubah-ubah walaupun beda sebenarnya tetap sama.</p>
<div class="blk noprint">
<p class="small mute" style="margin-top:0">Data tiruan dari dua distribusi normal dengan SD = 1 dan selisih rerata sebenarnya δ. Uji dihitung dengan fungsi yang sama dengan analisis data.</p>
<div class="ctl">
 <label class="grow">Selisih sebenarnya δ (dalam SD): <b id="smDv">0,5</b><input id="smD" type="range" min="0" max="1.5" step="0.1" value="0.5"></label>
 <label class="grow">n per kelompok: <b id="smNv">28</b><input id="smN" type="range" min="5" max="200" step="1" value="28"></label>
 <button class="btn ghost" id="smNew" type="button">Sampel baru</button>
 <button class="btn ghost" id="smRep" type="button">Ulang 1.000×</button>
</div>
<div class="g2"><div class="fig sm box" id="smFig"><svg></svg></div><div id="smOut"></div></div>
<p class="small">Percobaan yang disarankan: (1) δ = 0, ulang 1.000×: sekitar 5% p &lt; 0,05 (galat tipe I). (2) δ = 0,5, n = 28: daya sekitar 45%. (3) δ = 0,5, n = 150: daya &gt; 95%, sedangkan d tetap ≈ 0,5.</p>
</div>

<h3 id="p5-10">5.10 Hasil pada data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Lihat kolom q (bermakna bila &lt; 0,05) dan d (besar beda). Setiap titik di gambar adalah satu orang.</p>
<div class="live"><span class="lt">Hasil pada data</span><div id="o5"></div></div>

<h3 id="p5-11">5.11 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Mengapa uji-t Welch, bukan uji-t Student atau ANOVA?</summary><p>Welch tidak mengasumsikan varians sama dan hampir tidak kehilangan daya bila varians memang sama. Untuk dua kelompok, ANOVA satu arah setara dengan uji-t Student (F = t²), sehingga tidak memberi informasi tambahan.</p></details>
<details><summary>Apakah data berdistribusi normal? Mengapa tidak diuji Shapiro–Wilk?</summary><p>Uji normalitas formal pada n ≈ 28 dayanya rendah untuk penyimpangan kecil dan terlalu sensitif pada n besar; keputusan berbasis uji pendahuluan juga mengubah tingkat galat tipe I. Pendekatan yang dipakai: transformasi ln untuk variabel positif-miring berdasarkan pengetahuan sebelumnya, dan uji Mann–Whitney sebagai pemeriksaan kekokohan.</p></details>
<details><summary>Apa beda p dan q?</summary><p>p dari satu uji; q adalah p yang disesuaikan Benjamini–Hochberg untuk banyak uji dalam satu keluarga, sehingga di antara fitur yang dinyatakan bermakna (q &lt; 0,05) harapan proporsi positif palsunya ≤ 5%.</p></details>
<details><summary>FAA memiliki p = 0,09 dan d = −0,48. Mengapa tidak disebut kecenderungan bermakna?</summary><p>Setelah koreksi, q = 0,26; interval d memuat nol dan juga memuat efek sedang. Kesimpulan yang tepat: data tidak cukup untuk menyatakan ada atau tidak ada efek sedang; tidak ada bukti efek. Menyebut “kecenderungan” mengundang tafsir berlebihan.</p></details>
<details><summary>Mengapa melaporkan Cohen's d bila sudah ada p?</summary><p>p bergantung pada besar efek dan n sekaligus; d hanya besar efek, sehingga dapat dibandingkan dengan meta-analisis dan dipakai menilai kegunaan praktis. Interval d menunjukkan efek terbesar yang masih sesuai dengan data.</p></details>
<details><summary>Mengapa daya absolut diuji di skala ln?</summary><p>Daya berdistribusi miring kanan dan bersifat multiplikatif antar-subjek. Pada skala ln distribusinya mendekati normal, variansnya lebih stabil, dan selisih rerata menjadi rasio rerata geometrik yang mudah ditafsirkan.</p></details>
<details><summary>Mengapa per kanal tidak ada yang bermakna padahal beberapa p &lt; 0,05?</summary><p>Ada 38 uji kanal. Pada H<sub>0</sub> benar, sekitar 2 di antaranya diharapkan p &lt; 0,05 karena kebetulan; FDR menyaring hal ini.</p></details>
</div>
<h3 id="p5-12">5.12 Butir kunci</h3>
<ol class="key">
<li>Satu nilai per subjek; uji-t Welch dua sisi dengan df Welch–Satterthwaite, daya absolut dan TAR di skala ln.</li>
<li>Setiap fitur dilaporkan dengan selisih/rasio [95% CI], d, p, dan q; Mann–Whitney sebagai pemeriksaan kekokohan.</li>
<li>FDR Benjamini–Hochberg per keluarga uji (8 fitur; 8 area; 38 kanal).</li>
<li>Dengan ±28 per kelompok, daya untuk d = 0,5 hanya ≈ 46%; “tidak bermakna” bukan bukti “tidak ada beda”.</li>
<li>d menentukan tumpang-tindih individu: d = 0,5 berarti hanya 64% pasangan acak berurutan sesuai arah efek.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p4">← Poin 4</a><a class="btn" href="#p6">Poin 6 · Uji model →</a></div>
</div></section>

<!-- ===================== POIN 6 · UJI MODEL ===================== -->
<section class="tab" id="p6"><div class="wrap">
<div class="ponly phdr"><b>Poin 6 · Uji model klasifikasi</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 6 dari 7</p><h2>Uji model klasifikasi</h2></div><span class="owner">Penanggung jawab: <b data-owner="6">Anggota 6</b></span></div>
<p class="lead">Regresi logistik dengan regularisasi L2 memetakan 16 fitur spektral menjadi probabilitas MDD. Kinerjanya diestimasi dengan validasi <i>leave-one-out</i> bersarang sehingga setiap subjek diprediksi oleh model yang tidak pernah melihatnya, lalu diuji terhadap tingkat peluang dengan uji permutasi.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Menjawab RQ2: apakah fitur theta–alpha dapat mengklasifikasikan individu baru lebih baik daripada peluang.</span></div>
 <div><b>Masukan</b><span><b>X</b> ∈ ℝ<sup>56×16</sup>, <b>y</b> ∈ {0,1}<sup>56</sup> (1 = MDD)</span></div>
 <div><b>Proses</b><span>Imputasi rerata dan standardisasi (dari data latih) → regresi logistik L2 via Newton–Raphson → pemilihan λ dengan CV 5-lipat berstrata → LOO bersarang → metrik + CI → uji permutasi</span></div>
 <div><b>Keluaran</b><span>p̂<sub>s</sub> untuk 56 subjek; matriks kebingungan; akurasi, sensitivitas, spesifisitas, akurasi seimbang, AUC dengan 95% CI; p<sub>perm</sub></span></div>
 <div class="w"><b>Parameter</b><span>λ ∈ {0,3; 1; 3; 10; 30; 100} · CV dalam 5 lipatan berstrata · ambang keputusan 0,5 · konvergensi Newton max|Δβ| &lt; 10<sup>−7</sup>, maks. 40 iterasi · permutasi B = 100, seed 12345</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 6</button>
<nav class="toc" aria-label="Isi poin 6"><b>Isi</b>
<a href="#p6-1">6.1 Dari perbedaan kelompok ke klasifikasi individu</a><a href="#p6-2">6.2 Pra-pemrosesan fitur</a><a href="#p6-3">6.3 Model regresi logistik</a><a href="#p6-4">6.4 Fungsi kerugian dan regularisasi L2</a><a href="#p6-5">6.5 Optimasi Newton–Raphson (IRLS)</a><a href="#p6-6">6.6 Pemilihan λ: validasi silang</a><a href="#p6-7">6.7 Leave-one-out bersarang</a><a href="#p6-8">6.8 Metrik kinerja</a><a href="#p6-9">6.9 ROC dan AUC</a><a href="#p6-10">6.10 Interval kepercayaan</a><a href="#p6-11">6.11 Uji permutasi</a><a href="#p6-12">6.12 Hasil pada data</a><a href="#p6-13">6.13 Pertanyaan penguji</a><a href="#p6-14">6.14 Butir kunci</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Seperti siswa yang belajar dari contoh soal lalu diuji dengan soal yang belum pernah dilihatnya. Kalau diuji dengan soal latihan yang sama, nilainya pasti bagus, tetapi menipu. Seluruh Poin 6 adalah cara menguji model secara jujur.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Samakan skala ke-16 fitur (z-score).</li><li>Regresi logistik menggabungkan fitur menjadi satu peluang “depresi” antara 0 dan 1.</li><li>Kekuatan rem λ dipilih dengan validasi silang 5-lipat.</li><li>Sisihkan satu orang, latih model dengan 55 orang lainnya, lalu tebak orang yang disisihkan. Ulangi untuk ke-56 orang (LOO).</li><li>Bandingkan hasilnya dengan tebakan acak lewat uji permutasi.</li></ol>
<p class="ilist"><b>Rumus inti di poin ini:</b> (6.1), (6.2), (6.3), (6.8), (6.9), (6.10), (6.13). Rumus ini punya contoh hitung mini. Rumus lain bertanda <i>lanjutan</i>: cukup pahami gunanya dari baris “Singkatnya”.</p><p><b>Istilah penting</b></p><dl class="gl"><dt>Model</dt><dd>rumus yang mengubah fitur menjadi tebakan</dd><dt>Latih / uji</dt><dd>data untuk belajar / data untuk menilai; tidak boleh sama</dd><dt>Overfitting</dt><dd>model menghafal data latih sehingga gagal pada data baru</dd><dt>λ (lambda)</dt><dd>kekuatan rem yang mencegah overfitting</dd><dt>Sensitivitas / spesifisitas</dt><dd>pasien yang tertangkap / orang sehat yang dikenali sehat</dd><dt>AUC</dt><dd>peluang skor pasien acak lebih tinggi daripada skor orang sehat acak; 0,5 = acak</dd></dl>
</div><!--/pemula-->

<h3 id="p6-1">6.1 Dari perbedaan kelompok ke klasifikasi individu</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Beda rata-rata kelompok belum tentu cukup untuk menebak satu orang, karena kedua kelompok bisa sangat tumpang-tindih.</p>
<p>Poin 5 menilai rata-rata; Poin 6 menilai apakah satu orang dapat ditempatkan pada kelompok yang benar. Kombinasi banyak fitur yang masing-masing lemah dapat memisahkan lebih baik daripada satu fitur, sehingga klasifikasi multivariat dapat menemukan pola yang tidak terlihat pada uji per fitur. Sebaliknya, dengan 16 fitur dan hanya 56 subjek, model mudah <b>overfitting</b>: menghafal derau sampel latih. Karena itu dua hal wajib: regularisasi, dan pengujian pada subjek yang tidak dipakai melatih.</p>
<div class="def"><b>Kebocoran data</b> terjadi bila informasi dari data uji masuk ke pelatihan, misalnya standardisasi atau pemilihan fitur memakai seluruh data, pemilihan λ memakai subjek uji, atau potongan dari subjek yang sama ada di data latih dan uji (validasi tingkat epoch). Semua bentuk ini menaikkan akurasi secara semu. Banyak laporan akurasi &gt; 90% pada dataset ini memakai validasi tingkat epoch.</div>

<h3 id="p6-2">6.2 Pra-pemrosesan fitur</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Fitur punya satuan berbeda (%, Hz, ln µV²). Semuanya diubah ke skala z (rata-rata 0, sebaran 1) agar sebanding.</p>
<div class="eq" data-lv="inti"><span class="ex">z<sub>ij</sub> = <span class="fr"><span>x<sub>ij</sub> − μ<sub>j</sub></span><span>σ<sub>j</sub></span></span>,&nbsp;&nbsp; μ<sub>j</sub>, σ<sub>j</sub> dihitung <b>hanya</b> dari subjek latih</span><span class="lv inti">inti · wajib paham</span><span class="no">(6.1)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (6.1)</b> Alpha relatif seorang subjek 40%, sedangkan data latih punya μ = 33% dan σ = 14%. z = (40 − 33)/14 = <b>0,5</b>: setengah simpangan baku di atas rata-rata.</div><!--/mini-->
<p>Nilai kosong (misalnya PAF tak terdefinisi) diisi rerata fitur pada data latih, yaitu z = 0. Standardisasi membuat semua fitur bersatuan SD sehingga penalti L2 memperlakukan fitur secara setara dan Newton–Raphson terkondisi baik. Fitur dengan σ<sub>j</sub> = 0 diberi σ<sub>j</sub> = 1.</p>

<h3 id="p6-3">6.3 Model regresi logistik</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Model menjumlahkan fitur dengan bobot, lalu fungsi sigmoid mengubah jumlah itu menjadi peluang 0–1. Bila peluangnya di atas 0,5, ditebak depresi.</p>
<div class="eq" data-lv="inti"><span class="ex">η<sub>i</sub> = b + <span class="big-op">Σ</span><sub>j=1</sub><sup>p</sup> w<sub>j</sub> z<sub>ij</sub> = <b>x̃</b><sub>i</sub><sup>⊤</sup><b>β</b>,&nbsp;&nbsp;&nbsp; p̂<sub>i</sub> = σ(η<sub>i</sub>) = <span class="fr"><span>1</span><span>1 + e<sup>−η<sub>i</sub></sup></span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(6.2)</span></div>
<div class="eq" data-lv="inti"><span class="ex">ln <span class="fr"><span>p̂<sub>i</sub></span><span>1 − p̂<sub>i</sub></span></span> = η<sub>i</sub>,&nbsp;&nbsp;&nbsp; OR<sub>j</sub> = e<sup>w<sub>j</sub></sup></span><span class="lv inti">inti · wajib paham</span><span class="no">(6.3)</span></div>
<dl class="sym"><dt>η<sub>i</sub></dt><dd>skor linear (log-odds) subjek i</dd><dt><b>β</b> = (b, w<sub>1</sub>…w<sub>p</sub>)</dt><dd>intersep dan bobot; <b>x̃</b><sub>i</sub> = (1, z<sub>i1</sub>…z<sub>ip</sub>)</dd><dt>σ</dt><dd>fungsi sigmoid (logistik), memetakan ℝ → (0, 1)</dd><dt>OR<sub>j</sub></dt><dd>rasio odds MDD bila fitur j naik 1 SD dan fitur lain tetap</dd></dl>
<div class="mini" data-easy><b>Contoh hitung mini (6.2)</b> Ambil dua fitur saja: b = 0,1; w<sub>1</sub> = 0,5; w<sub>2</sub> = −0,4. Subjek dengan z<sub>1</sub> = 1 dan z<sub>2</sub> = 2: η = 0,1 + 0,5·1 + (−0,4)·2 = <b>−0,2</b>.</div><!--/mini-->
<div class="mini" data-easy><b>Contoh hitung mini (6.3)</b> η = −0,2 → p̂ = 1/(1 + e<sup>0,2</sup>) ≈ <b>0,45</b>. Karena 0,45 &lt; 0,5, subjek ditebak <b>sehat</b>. Bobot w<sub>1</sub> = 0,5 berarti OR = e<sup>0,5</sup> ≈ 1,65: naik 1 SD pada fitur 1 melipatkan odds depresi 1,65 kali.</div><!--/mini-->
<p>Regresi logistik adalah model linear tergeneralisasi dengan fungsi tautan logit dan distribusi Bernoulli. Batas keputusan p̂ = 0,5 ⇔ η = 0 adalah hyperplane di ruang fitur. Dipilih karena sederhana, koefisiennya dapat ditafsirkan, keluarannya probabilitas yang terkalibrasi, dan cocok untuk n kecil.</p>

<h3 id="p6-4">6.4 Fungsi kerugian dan regularisasi L2</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Model belajar dengan memperkecil “hukuman salah tebak” (log-loss) ditambah rem L2 yang mencegah bobot terlalu besar dan menghafal data.</p>
<div class="eq" data-lv="lanjut"><span class="ex">J(<b>β</b>) = − <span class="big-op">Σ</span><sub>i=1</sub><sup>n</sup> [ y<sub>i</sub> ln p̂<sub>i</sub> + (1 − y<sub>i</sub>) ln(1 − p̂<sub>i</sub>) ] + <span class="fr"><span>λ</span><span>2</span></span> <span class="big-op">Σ</span><sub>j=1</sub><sup>p</sup> w<sub>j</sub><sup>2</sup></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.4)</span></div>
<dl class="sym"><dt>suku pertama</dt><dd>negatif log-likelihood Bernoulli (entropi silang / log-loss)</dd><dt>λ</dt><dd>kekuatan penalti; intersep b tidak dipenalti</dd></dl>
<p>Penalti L2 (ridge) menyusutkan bobot ke nol, mengurangi varians estimasi dengan sedikit menambah bias, menstabilkan estimasi bila fitur berkorelasi tinggi (misalnya theta relatif global dan theta relatif frontal), dan menjamin solusi ada walau data terpisah sempurna. Secara Bayes setara dengan prior normal w<sub>j</sub> ~ N(0, 1/λ). Fungsi J cembung tegas, sehingga minimum globalnya tunggal. Setara dengan <code>sklearn.linear_model.LogisticRegression(C = 1/λ)</code>.</p>

<h3 id="p6-5">6.5 Optimasi Newton–Raphson (IRLS)</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Cara cepat mencari bobot terbaik: setiap langkah memperbaiki bobot memakai kemiringan dan kelengkungan kurva kerugian. Biasanya selesai dalam kurang dari 10 langkah.</p>
<div class="eq" data-lv="lanjut"><span class="ex">∇J = <b>X̃</b><sup>⊤</sup>(<b>p̂</b> − <b>y</b>) + λ<b>Iβ</b>,&nbsp;&nbsp;&nbsp; <b>H</b> = <b>X̃</b><sup>⊤</sup><b>W X̃</b> + λ<b>I</b>,&nbsp;&nbsp; <b>W</b> = diag(p̂<sub>i</sub>(1 − p̂<sub>i</sub>))</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.5)</span></div>
<div class="eq" data-lv="lanjut"><span class="ex"><b>β</b><sup>(t+1)</sup> = <b>β</b><sup>(t)</sup> − <b>H</b><sup>−1</sup> ∇J,&nbsp;&nbsp;&nbsp; berhenti bila <span class="big-op">max</span><sub>j</sub> |Δβ<sub>j</sub>| &lt; 10<sup>−7</sup> (maks. 40 iterasi)</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.6)</span></div>
<dl class="sym"><dt>∇J</dt><dd>gradien: jumlah galat prediksi dikali fitur, ditambah tarikan penalti</dd><dt><b>H</b></dt><dd>matriks Hessian (turunan kedua), definit positif; <b>I</b> diagonal dengan 0 pada posisi intersep</dd><dt><b>W</b></dt><dd>bobot per subjek: maksimum 0,25 saat p̂ = 0,5</dd></dl>
<p>Sistem linear <b>H</b>Δ = ∇J diselesaikan dengan eliminasi Gauss berpivot parsial. Newton konvergen kuadratik dekat minimum, biasanya 5–8 iterasi. Karena setiap langkah sama dengan kuadrat terkecil berbobot dengan respons kerja η + (y − p̂)/w, metode ini disebut <i>iteratively reweighted least squares</i>.</p>

<h3 id="p6-6">6.6 Pemilihan λ: validasi silang 5-lipat berstrata</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Data latih dibagi menjadi 5 bagian bergiliran, lalu dipilih λ yang paling baik menebak bagian yang disisihkan.</p>
<div class="eq" data-lv="lanjut"><span class="ex">λ* = arg <span class="big-op">min</span><sub>λ ∈ Λ</sub> <span class="fr"><span>1</span><span>n</span></span> <span class="big-op">Σ</span><sub>k=1</sub><sup>5</sup> <span class="big-op">Σ</span><sub>i ∈ fold k</sub> −[y<sub>i</sub> ln p̂<sub>i</sub><sup>(−k)</sup> + (1 − y<sub>i</sub>) ln(1 − p̂<sub>i</sub><sup>(−k)</sup>)]</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.7)</span></div>
<dl class="sym"><dt>Λ</dt><dd>{0,3; 1; 3; 10; 30; 100}, grid logaritmik</dd><dt>p̂<sup>(−k)</sup></dt><dd>prediksi dari model yang dilatih tanpa lipatan k (standardisasi juga dihitung ulang)</dd><dt>berstrata</dt><dd>setiap lipatan berisi proporsi MDD/sehat yang sama dengan keseluruhan</dd></dl>
<p>Anggota lipatan ditetapkan secara deterministik: dalam setiap kelas, subjek ke-i (menurut urutan nama file) masuk lipatan i mod 5. Hasil karenanya dapat diulang persis. Urutan berbeda menghasilkan pembagian lipatan yang lain dan dapat menggeser akurasi LOO beberapa poin persen (misalnya 46% menjadi 50%); variasi sebesar ini adalah gambaran nyata ketidakpastian validasi silang pada n kecil (Varoquaux, 2018) dan tercakup dalam interval kepercayaan.</p>
<p>Log-loss dipakai (bukan akurasi) karena kontinu dan menilai kalibrasi probabilitas, sehingga pemilihan lebih stabil pada n kecil. Bila beberapa λ hampir sama, λ yang lebih besar (model lebih sederhana) cenderung lebih aman.</p>

<h3 id="p6-7">6.7 Leave-one-out bersarang</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Setiap orang bergiliran disisihkan. Model, termasuk pemilihan λ, dilatih ulang tanpa orang itu lalu menebak orang itu, sehingga setiap tebakan adalah tebakan jujur.</p>
<div class="eq" data-lv="inti"><span class="ex">untuk s = 1 … n:&nbsp; 𝒟<sub>latih</sub> = 𝒟 ∖ {s} → (μ, σ dari 𝒟<sub>latih</sub>) → λ*<sub>(−s)</sub> dari CV 5-lipat di 𝒟<sub>latih</sub> → <b>β</b><sub>(−s)</sub> → p̂<sub>s</sub> = σ(<b>x̃</b><sub>s</sub><sup>⊤</sup><b>β</b><sub>(−s)</sub>)</span><span class="lv inti">inti · wajib paham</span><span class="no">(6.8)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (6.8)</b> Empat orang A, B, C, D. Putaran 1: latih dengan B, C, D, lalu tebak A. Putaran 2: latih dengan A, C, D, lalu tebak B. Begitu seterusnya. Hasilnya 4 tebakan, dan <b>tidak ada orang yang ditebak oleh model yang pernah melihatnya</b>. Pada data ini ada 56 putaran, dan setiap putaran memilih λ-nya sendiri.</div><!--/mini-->
<p>Lingkar luar (LOO, 56 lipatan) mengestimasi kinerja; lingkar dalam (5-lipat) memilih λ. Karena seluruh prosedur, termasuk pemilihan λ dan standardisasi, diulang tanpa subjek uji, estimasi kinerja hampir tak bias untuk model yang dilatih dengan n − 1 subjek. LOO memaksimalkan data latih pada n kecil; varians estimasinya ditangani dengan interval kepercayaan dan uji permutasi. Model akhir untuk ditampilkan (bobot, prediksi file tak berlabel) dilatih pada seluruh 56 subjek dengan λ* dari CV seluruh data.</p>

<h3 id="p6-8">6.8 Metrik kinerja</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Akurasi = proporsi tebakan benar; sensitivitas = pasien depresi yang tertangkap; spesifisitas = orang sehat yang dikenali sehat.</p>
<p>Dengan ambang 0,5, prediksi ŷ<sub>s</sub> = 1 bila p̂<sub>s</sub> ≥ 0,5. Dari matriks kebingungan (TP, FN, TN, FP; positif = MDD):</p>
<div class="eq" data-lv="inti"><span class="ex">Akurasi = <span class="fr"><span>TP + TN</span><span>n</span></span>,&nbsp; Sens = <span class="fr"><span>TP</span><span>TP + FN</span></span>,&nbsp; Spes = <span class="fr"><span>TN</span><span>TN + FP</span></span>,&nbsp; BA = <span class="fr"><span>Sens + Spes</span><span>2</span></span>,&nbsp; PPV = <span class="fr"><span>TP</span><span>TP + FP</span></span>,&nbsp; NPV = <span class="fr"><span>TN</span><span>TN + FN</span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(6.9)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (6.9)</b> 20 orang: TP = 8, FN = 2, TN = 6, FP = 4. Akurasi = (8 + 6)/20 = <b>70%</b>; Sens = 8/10 = <b>80%</b>; Spes = 6/10 = <b>60%</b>; BA = (80 + 60)/2 = 70%; PPV = 8/12 ≈ 67%.</div><!--/mini-->
<p><b>Pembanding:</b> model yang selalu menebak kelas mayoritas memperoleh akurasi max(n<sub>D</sub>, n<sub>H</sub>)/n = 29/56 = 51,8% dan akurasi seimbang 50%. Akurasi seimbang tidak dipengaruhi proporsi kelas, sehingga dipakai sebagai statistik uji permutasi. PPV dan NPV bergantung pada prevalensi; di klinik (prevalensi MDD jauh di bawah 52%) PPV akan jauh lebih rendah daripada di sampel ini.</p>

<h3 id="p6-9">6.9 ROC dan AUC</h3>
<p class="gist" data-easy><b>Singkatnya:</b> AUC adalah peluang model memberi skor lebih tinggi kepada pasien acak daripada kepada orang sehat acak: 0,5 = lempar koin, 1 = sempurna.</p>
<div class="eq" data-lv="inti"><span class="ex">ROC: { (1 − Spes(τ), Sens(τ)) : τ ∈ [0, 1] },&nbsp;&nbsp;&nbsp; AUC = <span class="fr"><span>1</span><span>n<sub>D</sub>n<sub>H</sub></span></span> <span class="big-op">Σ</span><sub>i∈D</sub> <span class="big-op">Σ</span><sub>j∈H</sub> [ 𝟙(p̂<sub>i</sub> &gt; p̂<sub>j</sub>) + ½ 𝟙(p̂<sub>i</sub> = p̂<sub>j</sub>) ]</span><span class="lv inti">inti · wajib paham</span><span class="no">(6.10)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (6.10)</b> Dua pasien berskor 0,8 dan 0,4; dua orang sehat berskor 0,3 dan 0,6. Bandingkan keempat pasangan pasien–sehat: 0,8 &gt; 0,3 ✓; 0,8 &gt; 0,6 ✓; 0,4 &gt; 0,3 ✓; 0,4 &gt; 0,6 ✗. AUC = 3/4 = <b>0,75</b>.</div><!--/mini-->
<p>Kurva ROC menggambarkan semua ambang sekaligus. AUC adalah probabilitas bahwa seorang pasien MDD acak mendapat skor lebih tinggi daripada seorang sehat acak; 0,5 = peluang, 1 = pemisahan sempurna. AUC identik dengan statistik U Mann–Whitney dibagi n<sub>D</sub>n<sub>H</sub>, dan dihitung di sini dengan aturan trapesium atas titik ROC.</p>

<h3 id="p6-10">6.10 Interval kepercayaan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Dengan hanya 56 orang, akurasi masih sangat tidak pasti. Rentang CI menunjukkan seberapa jauh angka itu bisa meleset.</p>
<p><b>Akurasi, sensitivitas, spesifisitas</b> adalah proporsi binomial; interval skor Wilson berperilaku baik pada n kecil dan proporsi dekat 0 atau 1:</p>
<div class="eq" data-lv="lanjut"><span class="ex">CI = <span class="fr"><span>p̂ + <span class="fr"><span>z²</span><span>2n</span></span> ± z<span class="sq">√<span class="rt"><span class="fr"><span>p̂(1 − p̂)</span><span>n</span></span> + <span class="fr"><span>z²</span><span>4n²</span></span></span></span></span><span>1 + <span class="fr"><span>z²</span><span>n</span></span></span></span>,&nbsp;&nbsp; z = 1,96</span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.11)</span></div>
<p><b>AUC</b>: galat baku Hanley &amp; McNeil (1982):</p>
<div class="eq" data-lv="lanjut"><span class="ex">SE(A) = <span class="sq">√<span class="rt"><span class="fr"><span>A(1 − A) + (n<sub>D</sub> − 1)(Q<sub>1</sub> − A²) + (n<sub>H</sub> − 1)(Q<sub>2</sub> − A²)</span><span>n<sub>D</sub> n<sub>H</sub></span></span></span></span>,&nbsp;&nbsp; Q<sub>1</sub> = <span class="fr"><span>A</span><span>2 − A</span></span>,&nbsp; Q<sub>2</sub> = <span class="fr"><span>2A²</span><span>1 + A</span></span></span><span class="lv">lanjutan · cukup tahu gunanya</span><span class="no">(6.12)</span></div>
<p>Interval A ± 1,96·SE dipotong ke [0, 1]. Interval yang memuat 0,5 berarti tidak ada bukti diskriminasi di atas peluang.</p>

<h3 id="p6-11">6.11 Uji permutasi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Label sehat/depresi diacak 100 kali dan seluruh prosedur diulang. Bila hasil asli tidak lebih baik daripada hasil acak, model tidak mempelajari hal yang nyata.</p>
<p>H<sub>0</sub>: label dapat dipertukarkan terhadap fitur. Label diacak B kali (pengacakan Fisher–Yates dengan PRNG mulberry32 ber-seed 12345 agar dapat diulang), dan <b>seluruh</b> prosedur LOO bersarang dijalankan ulang untuk setiap pengacakan:</p>
<div class="eq" data-lv="inti"><span class="ex">p<sub>perm</sub> = <span class="fr"><span>1 + #{ b : BA<sub>b</sub> ≥ BA<sub>obs</sub> }</span><span>1 + B</span></span></span><span class="lv inti">inti · wajib paham</span><span class="no">(6.13)</span></div>
<div class="mini" data-easy><b>Contoh hitung mini (6.13)</b> Dari B = 100 pengacakan, 40 menghasilkan BA setinggi atau lebih tinggi daripada BA asli, sehingga p = (1 + 40)/(1 + 100) ≈ <b>0,41</b>. Artinya hasil asli tidak istimewa dibanding label acak.</div><!--/mini-->
<p>Uji ini tidak mengasumsikan distribusi apa pun dan secara otomatis memperhitungkan optimisme dari pemilihan λ, karena pemilihan itu juga diulang pada data acak. Penambahan 1 pada pembilang dan penyebut membuat p tidak pernah 0 (Phipson &amp; Smyth, 2010). Dengan B = 100, p terkecil yang dapat dicapai ≈ 0,0099; galat Monte Carlo p ≈ √(p(1−p)/B).</p>

<h3 id="p6-12">6.12 Hasil pada data</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Bandingkan akurasi dengan pembanding kelas mayoritas (51,8%) dan AUC dengan 0,5, lalu lihat p permutasi.</p>
<div class="live"><span class="lt">Hasil pada data</span><div id="o6"></div></div>

<h3 id="p6-13">6.13 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Mengapa regresi logistik, bukan SVM, random forest, atau deep learning?</summary><p>Dengan 56 subjek, model berkapasitas tinggi hampir pasti overfitting dan estimasi kinerjanya sangat bervariasi. Bila fitur linear sederhana tidak memisahkan kelompok sama sekali (Poin 5, |d| ≤ 0,48), model non-linear tidak dapat menciptakan informasi yang tidak ada. Regresi logistik memberi probabilitas dan bobot yang dapat ditafsirkan.</p></details>
<details><summary>Mengapa akurasi di bawah 50% padahal pembanding 52%?</summary><p>Pada data tanpa sinyal, LOO cenderung memberi akurasi sedikit di bawah peluang: setiap subjek yang dikeluarkan menggeser rata-rata kelas latih menjauhi dirinya sendiri. Interval 34–59% memuat 50% dan 52%, dan uji permutasi p = 0,41; jadi hasilnya setara peluang.</p></details>
<details><summary>Mengapa LOO bersarang, bukan satu kali pembagian 80/20?</summary><p>Pembagian tunggal pada n = 56 hanya memberi ±11 subjek uji, sehingga estimasi sangat bergantung pada pembagian acak itu. LOO memakai semua subjek sebagai data uji, dan lingkar dalam memastikan pemilihan λ tidak melihat subjek uji.</p></details>
<details><summary>Banyak makalah melaporkan akurasi &gt; 90% pada dataset ini. Mengapa hasil di sini jauh berbeda?</summary><p>Umumnya karena validasi di tingkat potongan: potongan dari subjek yang sama ada di data latih dan uji, sehingga model mengenali identitas subjek atau rekaman, bukan diagnosis. Selain itu fitur sering dipilih pada seluruh data dan derau instrumen yang berbeda per kelompok (Poin 2) dapat dipelajari sebagai “penanda”. Validasi tingkat subjek tanpa kebocoran menghilangkan semua keuntungan ini.</p></details>
<details><summary>Apa arti uji permutasi p = 0,41?</summary><p>41% dari pengacakan label menghasilkan akurasi seimbang setinggi atau lebih tinggi dari hasil sebenarnya. Hasil sebenarnya tidak dapat dibedakan dari model yang belajar dari label acak.</p></details>
<details><summary>Mengapa λ dipilih dengan log-loss, bukan akurasi?</summary><p>Akurasi pada lipatan kecil bersifat diskret dan sangat berderau; log-loss kontinu, menghargai probabilitas yang terkalibrasi, sehingga pemilihan λ lebih stabil.</p></details>
<details><summary>Bisakah ambang selain 0,5 memperbaiki hasil?</summary><p>Ambang menggeser keseimbangan sensitivitas–spesifisitas di sepanjang kurva ROC, tetapi tidak dapat mengubah AUC. Dengan AUC 0,47 tidak ada ambang yang memberi sensitivitas dan spesifisitas tinggi bersamaan; memilih ambang setelah melihat hasil juga merupakan bentuk kebocoran.</p></details>
</div>
<h3 id="p6-14">6.14 Butir kunci</h3>
<ol class="key">
<li>Regresi logistik L2, Newton–Raphson; standardisasi dan imputasi dari data latih saja.</li>
<li>λ dipilih dengan CV 5-lipat berstrata (log-loss) di dalam setiap lipatan LOO luar: tidak ada kebocoran.</li>
<li>Metrik dilaporkan dengan CI (Wilson, Hanley–McNeil) dan dibandingkan dengan pembanding kelas mayoritas.</li>
<li>Uji permutasi mengulang seluruh prosedur pada label acak dan memberi p tanpa asumsi distribusi.</li>
<li>Pada data ini akurasi 46% [34–59%], AUC 0,47 [0,32–0,63], p<sub>perm</sub> = 0,41: setara peluang.</li>
</ol>
<div class="navb"><a class="btn ghost" href="#p5">← Poin 5</a><a class="btn" href="#p7">Poin 7 · Kesimpulan →</a></div>
</div></section>

<!-- ===================== POIN 7 · KESIMPULAN ===================== -->
<section class="tab" id="p7"><div class="wrap">
<div class="ponly phdr"><b>Poin 7 · Kesimpulan</b> · Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal EEG antara Pasien Depresi dan Manusia Sehat · <span data-pdate></span></div>
<div class="phead"><div><p class="kick">Poin 7 dari 7</p><h2>Kesimpulan</h2></div><span class="owner">Penanggung jawab: <b>semua anggota</b></span></div>
<p class="lead">Sintesis hasil Poin 1–6 menjadi jawaban atas dua pertanyaan penelitian, diuji terhadap lima kriteria, analisis sensitivitas atas 19 konfigurasi, dan kemungkinan perancu instrumen; ditutup dengan perbandingan literatur, keterbatasan, dan rekomendasi.</p>
<div class="spec">
 <div><b>Tujuan</b><span>Menarik kesimpulan yang didukung data, beserta batas keberlakuannya.</span></div>
 <div><b>Masukan</b><span>Tabel efek dan q (Poin 5); metrik, CI, dan p permutasi (Poin 6); statistik kualitas data (Poin 2–3)</span></div>
 <div><b>Proses</b><span>Lima kriteria → analisis sensitivitas → evaluasi perancu → perbandingan literatur</span></div>
 <div><b>Keluaran</b><span>Jawaban RQ1 dan RQ2, keterbatasan, rekomendasi</span></div>
</div>
<button class="btn ghost prbtn noprint" type="button" data-print>Cetak / simpan PDF Poin 7</button>
<nav class="toc" aria-label="Isi poin 7"><b>Isi</b>
<a href="#p7-1">7.1 Jawaban pertanyaan penelitian</a><a href="#p7-2">7.2 Lima kriteria</a><a href="#p7-3">7.3 Analisis sensitivitas</a><a href="#p7-4">7.4 Perancu instrumen</a><a href="#p7-5">7.5 Perbandingan dengan literatur</a><a href="#p7-6">7.6 Keterbatasan</a><a href="#p7-7">7.7 Rekomendasi</a><a href="#p7-8">7.8 Rumusan kesimpulan</a><a href="#p7-9">7.9 Pertanyaan penguji</a><a href="#p7-10">7.10 Daftar pustaka</a><a href="#p7-11">7.11 Lampiran: daftar rumus</a></nav>





<!--pemula--><div class="easy" data-easy><p class="ek">Untuk pemula · mulai dari sini</p>
<p><b>Pengibaratan.</b> Seperti hakim yang menimbang semua bukti dari Poin 1–6, memeriksa apakah bukti itu tetap sama bila cara mengukurnya diubah, dan mencari penjelasan lain sebelum memutuskan.</p>
<p><b>Yang dikerjakan, dalam bahasa sehari-hari:</b></p><ol><li>Jawab kedua pertanyaan penelitian.</li><li>Periksa lima kriteria “ada beda yang berguna”.</li><li>Ulangi seluruh analisis dengan 19 pengaturan berbeda.</li><li>Cari perancu, yaitu penjelasan lain selain depresi.</li><li>Bandingkan dengan literatur, lalu tulis keterbatasan dan rekomendasi.</li></ol>
<p><b>Istilah penting</b></p><dl class="gl"><dt>Analisis sensitivitas</dt><dd>mengulang analisis dengan pilihan teknis lain untuk melihat apakah hasil berubah</dd><dt>Perancu</dt><dd>faktor lain yang bisa menimbulkan perbedaan, misal pengaturan alat</dd><dt>Eksploratif</dt><dd>temuan dari mencoba-coba setelah melihat data; harus dikonfirmasi pada data baru</dd><dt>Keterbatasan</dt><dd>hal yang membatasi seberapa jauh kesimpulan boleh ditarik</dd></dl>
</div><!--/pemula-->

<h3 id="p7-1">7.1 Jawaban pertanyaan penelitian</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Jawaban singkat untuk kedua pertanyaan penelitian, beserta buktinya.</p>
<div class="live"><span class="lt">Hasil pada data</span><div id="o7a"></div></div>

<h3 id="p7-2">7.2 Lima kriteria</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Lima pertanyaan sederhana yang harus terjawab “ya” sebelum kita berani menyebut ada perbedaan yang berguna.</p>
<p>Sebuah fitur layak disebut <b>berbeda antara kelompok</b> bila kriteria 1, 2, 3, dan 5 terpenuhi; layak disebut <b>berguna untuk klasifikasi individu</b> bila kriteria 4 juga terpenuhi.</p>
<div class="live"><span class="lt">Hasil pada data</span><div id="o7b"></div></div>

<h3 id="p7-3">7.3 Analisis sensitivitas</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Seluruh analisis diulang dengan 19 pengaturan. Kesimpulan yang kokoh tidak boleh berubah hanya karena satu pilihan teknis.</p>
<p>Kesimpulan yang bergantung pada satu pilihan pra-pemrosesan atau batas pita tidak kokoh. Seluruh pipeline dijalankan ulang untuk 19 konfigurasi dengan mesin hitung halaman ini pada 27 + 29 rekaman. Setiap baris mengubah satu atau dua parameter dari bawaan (D). Sel berwarna menandai q &lt; 0,05 atau akurasi dengan batas bawah CI di atas 52%.</p>
<div class="scroll"><table class="small exp" id="sensTab"></table></div>
<p class="cap">Tabel 7.1. θ% dan α% = daya relatif rata-rata 17 kanal (sehat → MDD); q = FDR atas 8 fitur; akurasi dan AUC dari LOO bersarang; p<sub>perm</sub> dihitung (B = 100) untuk konfigurasi yang akurasinya di atas peluang.</p>
<h4>Pembacaan</h4>
<ol>
<li><b>Konfigurasi yang sah secara metodologis</b> (D, C, E, F, G, I, J, K, L, M, N, O, P, Q): tidak ada satu pun fitur theta atau alpha dengan q &lt; 0,05, dan tidak ada akurasi yang batas bawah CI-nya melampaui 52%. Kesimpulan nol kokoh terhadap referensi, ambang penolakan, rentang daya total, dan batas pita theta/alpha.</li>
<li><b>Derau pita sempit dibiarkan</b> (A, B): muncul “temuan” theta relatif lebih tinggi pada kelompok sehat (34,2% vs 17,0%; q = 0,002) dan akurasi 64% (p<sub>perm</sub> = 0,03). Ini artefak instrumen (Poin 2.7): derau 4,4–5,6 Hz hampir hanya ada pada rekaman sehat.</li>
<li><b>Daya total 2–40 Hz</b> (H) dan <b>pita di luar theta–alpha</b> (R: 15–30 Hz; S: 1–4 Hz): akurasi naik ke 70–73% dan AUC 0,70–0,76. Peningkatan ini tidak datang dari theta atau alpha (q theta/alpha tetap tidak bermakna pada H), melainkan dari perbedaan bentuk spektrum &lt; 3 Hz dan beta yang juga dapat berasal dari instrumen (7.4). Konfigurasi ini juga dipilih setelah melihat data, sehingga bersifat eksploratif.</li>
</ol>

<h3 id="p7-4">7.4 Perancu instrumen</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Perancu adalah penjelasan lain selain depresi. Di sini kedua kelompok tampaknya direkam dengan pengaturan alat berbeda, sehingga “perbedaan” bisa berasal dari alat.</p>
<p>Dua tanda menunjukkan bahwa rekaman kedua kelompok tidak sepenuhnya diperoleh dengan kondisi teknis yang sama:</p>
<div class="scroll"><table class="small"><thead><tr><th>Tanda</th><th class="H">Sehat</th><th class="D">MDD</th><th>Bukti asal instrumen</th></tr></thead><tbody>
<tr><td><b>Derau pita sempit di pita theta</b></td><td>12 dari 27 rekaman</td><td>1 dari 29 (pada 6,0 Hz); 2 lainnya hanya pada 44 Hz</td><td>FWHM ≤ 0,4 Hz, tinggi 50–280× lantai, ada di semua kanal, disertai harmonik dan garis 39–45 Hz</td></tr>
<tr><td><b>Indeks LF = log<sub>10</sub>[P(1 Hz)/P(3 Hz)]</b></td><td>rerata +0,43; 4 dari 27 negatif</td><td>rerata −0,51; 27 dari 29 negatif</td><td>Pemisahan hampir sempurna antarkelompok pada frekuensi yang terutama ditentukan filter lolos-tinggi; tidak ada mekanisme fisiologis yang dikenal untuk perbedaan sebesar ini</td></tr>
</tbody></table></div>
<p>Kemungkinan penjelasan: kedua kelompok direkam pada sesi, konfigurasi perangkat lunak, atau pengaturan filter yang berbeda. Akibatnya, setiap fitur yang memuat informasi &lt; 3 Hz (termasuk penyebut daya relatif bila dimulai dari 1 Hz) atau frekuensi derau dapat “membedakan” kelompok tanpa melibatkan otak. Inilah mekanisme yang paling mungkin di balik akurasi tinggi yang dilaporkan dengan validasi longgar pada dataset ini. Pada konfigurasi bawaan, kedua perancu telah ditekan (derau diinterpolasi; penyebut dimulai dari 1 Hz dan pengaruhnya diuji pada 2–40 Hz) dan hasilnya nol.</p>

<h3 id="p7-5">7.5 Perbandingan dengan literatur</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Hasil kita dibandingkan dengan penelitian lain, termasuk meta-analisis yang juga tidak menemukan efek yang konsisten.</p>
<div class="scroll"><table class="small"><thead><tr><th>Hipotesis</th><th>Literatur</th><th>Penelitian ini</th></tr></thead><tbody>
<tr><td>FAA lebih rendah pada MDD</td><td>Meta-analisis van der Vinne dkk. (2017): 1.883 MDD vs 2.161 kontrol, d = −0,007, tidak bermakna; efek kecil hanya pada subkelompok perempuan dan usia lanjut</td><td>d = −0,48 [CI memuat 0], q = 0,26: tidak ada bukti; arah sesuai Davidson tetapi tidak meyakinkan</td></tr>
<tr><td>Alpha lebih tinggi pada MDD</td><td>Temuan tidak konsisten; Newson &amp; Thiagarajan (2019): perubahan kecil dan heterogen</td><td>Alpha relatif sedikit lebih rendah pada MDD (d = −0,21), tidak bermakna</td></tr>
<tr><td>Theta berubah pada MDD</td><td>Hasil bercampur; theta frontal-midline lebih terkait respons terapi daripada diagnosis (Pizzagalli, 2011; Arns dkk., 2016)</td><td>d = −0,01 (relatif), 0,18 (absolut): tidak ada beda</td></tr>
<tr><td>PAF lebih rendah pada MDD</td><td>Tidak konsisten</td><td>PAF justru sedikit lebih tinggi (d = 0,46), q = 0,26</td></tr>
<tr><td>Klasifikasi MDD dari EEG istirahat</td><td>Banyak laporan 85–99% pada dataset ini, umumnya dengan validasi tingkat epoch; tinjauan independen menyoroti kebocoran dan n kecil</td><td>Validasi tingkat subjek bersarang: 46%, AUC 0,47, setara peluang</td></tr>
</tbody></table></div>

<h3 id="p7-6">7.6 Keterbatasan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Hal-hal yang membatasi seberapa jauh kesimpulan boleh ditarik.</p>
<ol>
<li><b>Ukuran sampel</b>: 27 + 29 subjek; daya ≈ 46% untuk d = 0,5. Efek kecil–sedang tidak dapat disingkirkan.</li>
<li><b>Kovariat tidak tersedia</b> per subjek: usia, jenis kelamin (proporsi laki-laki 70% vs 50%), keparahan, riwayat dan status obat, waktu perekaman.</li>
<li><b>Perancu instrumen</b> yang berbeda antarkelompok (7.4) tidak dapat dipisahkan sepenuhnya dari efek kelompok.</li>
<li><b>Pembersihan</b> berbasis ambang amplitudo; artefak otot ringan dan sisa okular di bawah 100 µV dapat lolos. ICA tidak dipakai.</li>
<li><b>Fitur</b>: daya pita memuat komponen aperiodik; pemisahan periodik–aperiodik tidak dilakukan.</li>
<li><b>Heterogenitas MDD</b>: subtipe dan komorbiditas (misalnya kecemasan) tidak dibedakan.</li>
<li><b>Satu dataset, satu lokasi</b>; tidak ada validasi eksternal.</li>
</ol>

<h3 id="p7-7">7.7 Rekomendasi</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Saran untuk penelitian berikutnya.</p>
<ol>
<li>Laporkan selalu ukuran efek dan CI bersama p; gunakan koreksi berganda yang ditetapkan sebelumnya.</li>
<li>Validasi model selalu pada tingkat subjek dengan seluruh pra-pemrosesan di dalam lipatan; sertakan uji permutasi.</li>
<li>Periksa kualitas dan karakteristik instrumen per kelompok (derau, bentuk spektrum frekuensi rendah, laju penolakan) sebelum menafsirkan perbedaan.</li>
<li>Penelitian lanjutan: sampel lebih besar dan multisenter (mis. TDBRAIN, n &gt; 1.000), kovariat lengkap, pemisahan spektrum periodik–aperiodik (specparam), ICA, dan validasi eksternal.</li>
<li>Arah yang lebih menjanjikan menurut literatur: memprediksi respons terapi (tujuan asli dataset ini) daripada diagnosis.</li>
</ol>

<h3 id="p7-8">7.8 Rumusan kesimpulan</h3>
<p class="gist" data-easy><b>Singkatnya:</b> Rumusan kesimpulan yang siap dipakai di laporan atau presentasi.</p>
<div class="blk" id="o7c"></div>

<h3 id="p7-9">7.9 Pertanyaan penguji</h3>
<div class="qa">
<details><summary>Hasilnya negatif. Apa kontribusi penelitian ini?</summary><p>(1) Estimasi efek dengan CI untuk delapan fitur yang banyak diklaim; (2) bukti bahwa klasifikasi yang benar-benar bebas kebocoran setara peluang pada dataset yang sering dilaporkan &gt; 90%; (3) identifikasi dua perancu instrumen yang dapat menghasilkan temuan palsu; (4) pipeline terbuka yang dapat diulang. Hasil nol yang dilaporkan dengan benar mengurangi bias publikasi.</p></details>
<details><summary>Apakah ini membuktikan EEG tidak berguna untuk depresi?</summary><p>Tidak. Kesimpulan hanya berlaku untuk fitur daya theta–alpha, FAA, dan frekuensi alpha pada EEG istirahat mata tertutup, sampel ini, dan ukuran ini. Efek kecil, subkelompok tertentu, fitur lain (konektivitas, kompleksitas, ERP), atau tujuan lain (respons terapi) tidak diuji.</p></details>
<details><summary>Mengapa tidak memilih konfigurasi dengan akurasi 73%?</summary><p>Konfigurasi itu dipilih setelah melihat hasil (bias analitis), dan peningkatannya berasal dari informasi &lt; 3 Hz yang berbeda karena instrumen, bukan dari theta atau alpha. Melaporkannya sebagai hasil utama adalah <i>p-hacking</i>.</p></details>
<details><summary>Bagaimana jika uji dilakukan per kanal tanpa koreksi?</summary><p>Dari 38 uji, sekitar dua diharapkan p &lt; 0,05 karena kebetulan. Temuan seperti itu tidak dapat dibedakan dari galat tipe I tanpa replikasi.</p></details>
<details><summary>Apa saran utama untuk peneliti berikutnya dengan dataset ini?</summary><p>Hapus derau pita sempit, jangan mengandalkan frekuensi &lt; 3 Hz, validasi pada tingkat subjek dengan prosedur bersarang, dan laporkan uji permutasi.</p></details>
</div>

<h3 id="p7-10">7.10 Daftar pustaka</h3>
<ol class="small">
<li>Arns M, Bruder G, Hegerl U, dkk. (2016). EEG alpha asymmetry as a gender-specific predictor of outcome to acute treatment with different antidepressant medications in the randomized iSPOT-D study. <i>Clinical Neurophysiology</i> 127(1):509–519.</li>
<li>Benjamini Y, Hochberg Y (1995). Controlling the false discovery rate: a practical and powerful approach to multiple testing. <i>Journal of the Royal Statistical Society B</i> 57(1):289–300.</li>
<li>Cohen J (1988). <i>Statistical Power Analysis for the Behavioral Sciences</i>, ed. 2. Hillsdale: Erlbaum.</li>
<li>Davidson RJ (1992). Anterior cerebral asymmetry and the nature of emotion. <i>Brain and Cognition</i> 20(1):125–151.</li>
<li>Delacre M, Lakens D, Leys C (2017). Why psychologists should by default use Welch's t-test instead of Student's t-test. <i>International Review of Social Psychology</i> 30(1):92–101.</li>
<li>Hanley JA, McNeil BJ (1982). The meaning and use of the area under a receiver operating characteristic (ROC) curve. <i>Radiology</i> 143(1):29–36.</li>
<li>Kemp B, Värri A, Rosa AC, Nielsen KD, Gade J (1992). A simple format for exchange of digitized polygraphic recordings. <i>Electroencephalography and Clinical Neurophysiology</i> 82(5):391–393.</li>
<li>Leske S, Dalal SS (2019). Reducing power line noise in EEG and MEG data via spectrum interpolation. <i>NeuroImage</i> 189:763–776.</li>
<li>Mumtaz W (2016). MDD Patients and Healthy Controls EEG Data (New). figshare. doi:10.6084/m9.figshare.4244171.v2.</li>
<li>Mumtaz W, Xia L, Mohd Yasin MA, Azhar Ali SS, Malik AS (2017). A wavelet-based technique to predict treatment outcome for Major Depressive Disorder. <i>PLoS ONE</i> 12(2):e0171409.</li>
<li>Newson JJ, Thiagarajan TC (2019). EEG frequency bands in psychiatric disorders: a review of resting state studies. <i>Frontiers in Human Neuroscience</i> 12:521.</li>
<li>Phipson B, Smyth GK (2010). Permutation p-values should never be zero. <i>Statistical Applications in Genetics and Molecular Biology</i> 9(1):39.</li>
<li>Pizzagalli DA (2011). Frontocingulate dysfunction in depression: toward biomarkers of treatment response. <i>Neuropsychopharmacology</i> 36(1):183–206.</li>
<li>van der Vinne N, Vollebregt MA, van Putten MJAM, Arns M (2017). Frontal alpha asymmetry as a diagnostic marker in depression: fact or fiction? A meta-analysis. <i>NeuroImage: Clinical</i> 16:79–87.</li>
<li>Varoquaux G (2018). Cross-validation failure: small sample sizes lead to large error bars. <i>NeuroImage</i> 180:68–77.</li>
<li>Welch BL (1947). The generalization of “Student's” problem when several different population variances are involved. <i>Biometrika</i> 34(1–2):28–35.</li>
<li>Welch PD (1967). The use of fast Fourier transform for the estimation of power spectra. <i>IEEE Transactions on Audio and Electroacoustics</i> 15(2):70–73.</li>
<li>Wilson EB (1927). Probable inference, the law of succession, and statistical inference. <i>Journal of the American Statistical Association</i> 22(158):209–212.</li>
</ol>

<h3 id="p7-11">7.11 Lampiran: daftar rumus</h3>
<p class="small">★ = rumus inti (perlu dipahami, ada contoh hitung mini); tanpa tanda = rumus lanjutan.</p>
<div class="scroll"><table class="small"><thead><tr><th>No.</th><th>Rumus</th><th>No.</th><th>Rumus</th></tr></thead><tbody id="eqIndex"></tbody></table></div>
<div class="navb"><a class="btn ghost" href="#p6">← Poin 6</a><a class="btn ghost" href="#p0">Kembali ke ringkasan</a></div>
</div></section>

</main>
<div class="scrim" id="scrim"></div>
<aside class="side" id="side" aria-label="Navigasi">
 <div class="brand"><svg viewBox="0 0 240 24" preserveAspectRatio="none" aria-hidden="true"><path d="M0 12 L2 10.7 L4 9.5 L6 8.4 L8 7.3 L10 6.3 L12 5.5 L14 4.9 L16 4.4 L18 4.1 L20 4.0 L22 4.1 L24 4.4 L26 4.9 L28 5.5 L30 6.3 L32 7.3 L34 8.4 L36 9.5 L38 10.7 L40 12.0 L42 13.3 L44 14.5 L46 15.6 L48 16.7 L50 17.7 L52 18.5 L54 19.1 L56 19.6 L58 19.9 L60 20.0 L62 19.9 L64 19.6 L66 19.1 L68 18.5 L70 17.7 L72 16.7 L74 15.6 L76 14.5 L78 13.3 L80 12.0 L82 10.7 L84 9.5 L86 8.4 L88 7.3 L90 6.3 L92 5.5 L94 4.9 L96 4.4 L98 4.1 L100 4.0 L102 4.1 L104 4.4 L106 4.9 L108 5.5 L110 6.3 L112 7.3 L114 8.4 L116 9.5 L118 10.7 L120 12.0 L122 10.5 L124 9.2 L126 8.1 L128 7.4 L130 7.2 L132 7.4 L134 8.1 L136 9.2 L138 10.5 L140 12.0 L142 13.5 L144 14.8 L146 15.9 L148 16.6 L150 16.8 L152 16.6 L154 15.9 L156 14.8 L158 13.5 L160 12.0 L162 10.5 L164 9.2 L166 8.1 L168 7.4 L170 7.2 L172 7.4 L174 8.1 L176 9.2 L178 10.5 L180 12.0 L182 13.5 L184 14.8 L186 15.9 L188 16.6 L190 16.8 L192 16.6 L194 15.9 L196 14.8 L198 13.5 L200 12.0 L202 10.5 L204 9.2 L206 8.1 L208 7.4 L210 7.2 L212 7.4 L214 8.1 L216 9.2 L218 10.5 L220 12.0 L222 13.5 L224 14.8 L226 15.9 L228 16.6 L230 16.8 L232 16.6 L234 15.9 L236 14.8 L238 13.5 L240 12.0" fill="none" stroke="var(--h)" stroke-width="1.6"/></svg><b>EEG alpha &amp; theta: MDD vs sehat</b><span>Dataset Mumtaz (2016) · 27 + 29 subjek</span></div>
 <div class="grp">Ringkasan</div><nav><a href="#p0" data-t="Ringkasan & alur"><span class="n">★</span><span>Ringkasan &amp; alur<small>Penelitian, desain, alur</small></span><span></span></a></nav>
 <div class="grp">Poin 1–6 · satu poin per anggota</div><nav><a href="#p1" data-t="Poin 1 · Dataset"><span class="n">1</span><span>Dataset<small data-owner="1">Anggota 1</small></span><span class="bdg" id="bFiles"></span></a><a href="#p2" data-t="Poin 2 · Pembersihan sinyal"><span class="n">2</span><span>Pembersihan sinyal<small data-owner="2">Anggota 2</small></span><span></span></a><a href="#p3" data-t="Poin 3 · Spektrum"><span class="n">3</span><span>Spektrum<small data-owner="3">Anggota 3</small></span><span></span></a><a href="#p4" data-t="Poin 4 · Fitur"><span class="n">4</span><span>Fitur<small data-owner="4">Anggota 4</small></span><span></span></a><a href="#p5" data-t="Poin 5 · Perbandingan"><span class="n">5</span><span>Perbandingan<small data-owner="5">Anggota 5</small></span><span></span></a><a href="#p6" data-t="Poin 6 · Uji model"><span class="n">6</span><span>Uji model<small data-owner="6">Anggota 6</small></span><span></span></a></nav>
 <div class="grp">Sintesis</div><nav><a href="#p7" data-t="Poin 7 · Kesimpulan"><span class="n">7</span><span>Kesimpulan<small>Semua anggota</small></span><span></span></a></nav>
 <div class="sfoot"><button id="theme" type="button">Tema: otomatis</button><button id="easyBtn" type="button">Bantuan pemula: tampil</button><span>Semua perhitungan berjalan lokal di browser; data tidak dikirim ke mana pun. Alat penelitian dan pembelajaran, bukan alat diagnosis.</span></div>
</aside>
</div>
<script>
{
const TITLE="Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat";
const $=s=>document.querySelector(s);
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const fmt=(x,d=2)=>Number.isFinite(x)?x.toLocaleString('id-ID',{minimumFractionDigits:d,maximumFractionDigits:d}):'–';
const fp=p=>!Number.isFinite(p)?'–':p<0.001?'< 0,001':fmt(p,3);
const REG=[['F','Frontal'],['C','Sentral'],['P','Parietal'],['O','Oksipital']];
function mulberry32(a){return function(){a|=0;a=a+0x6D2B79F5|0;let t=Math.imul(a^a>>>15,1|a);t=t+Math.imul(t^t>>>7,61|t)^t;return((t^t>>>14)>>>0)/4294967296}}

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
  /* meta: angka header untuk ditampilkan di Poin 1 (field identitas pasien tidak dibaca) */
  const pre=F(136,80),i0=idx[0];
  return {name,fs,ch:idx.map(i=>cleanCh(lab[i])),data,dur:nr*dur,meta:{ns,nr,dur,hb,nMain,rec,bps,size:buf.byteLength,pmin:pmin[i0],pmax:pmax[i0],dmin:dmin[i0],dmax:dmax[i0],d0:bps===2?dv.getInt16(offs[i0]*2,true):NaN,pre:pre[i0],drop:lab.filter((_,i)=>!idx.includes(i)).map(s=>s.trim())}};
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
  let fs=256;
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

function lineFig(s,lines,B){
  const all=lines.flatMap(l=>l[0].map(p=>p[1])).filter(Number.isFinite);const y0=Math.min(...all)-.15,y1=Math.max(...all)+.15;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=W<520?34:50,r=10,t=22,b=30,X=f=>l+(W-l-r)*(f-1)/29,Y=v=>t+(H-t-b)*(1-(v-y0)/(y1-y0));let o='';
    o+=`<rect x="${X(B.t1)}" y="${t}" width="${X(B.t2)-X(B.t1)}" height="${H-t-b}" fill="var(--th)"/><rect x="${X(B.a1)}" y="${t}" width="${X(B.a2)-X(B.a1)}" height="${H-t-b}" fill="var(--al)"/>`;
    o+=`<text x="${(X(B.t1)+X(B.t2))/2}" y="${t-7}" text-anchor="middle" font-size="12" fill="var(--mute)">theta</text><text x="${(X(B.a1)+X(B.a2))/2}" y="${t-7}" text-anchor="middle" font-size="12" fill="var(--mute)">alpha</text>`;
    for(let f=5;f<=30;f+=5)o+=`<text x="${X(f)}" y="${H-b+17}" text-anchor="middle" font-size="12" fill="var(--mute)">${f}</text>`;
    o+=`<text x="${W-r}" y="${H-3}" text-anchor="end" font-size="11" fill="var(--mute)">Hz</text>`;
    for(let v=Math.ceil(y0);v<=y1;v++)o+=`<line x1="${l}" x2="${W-r}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-5}" y="${Y(v)+4}" text-anchor="end" font-size="11" fill="var(--mute)">10<tspan dy="-5" font-size="9">${v}</tspan></text>`;
    lines.forEach(([pts,c,w,da])=>{o+=`<polyline points="${pts.filter(p=>p[0]>=1&&p[0]<=30&&Number.isFinite(p[1])).map(p=>X(p[0]).toFixed(1)+','+Y(p[1]).toFixed(1)).join(' ')}" fill="none" stroke="var(${c})" stroke-width="${w}" ${da?`stroke-dasharray="${da}"`:''}/>`});
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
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
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=`<defs><clipPath id="cp${s.closest('.fig').id}"><rect x="0" y="0" width="${W}" height="${H-b+2}"/></clipPath></defs><g clip-path="url(#cp${s.closest('.fig').id})">`+o+'</g>'+(sb<H/3?`<text x="${W-12}" y="${t+4+Math.min(sb,H/3)+12}" font-size="10" text-anchor="end" fill="var(--d)">50 µV</text>`:'')};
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

function rocFig(s,pts,auc){
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=44,r=12,t=10,b=40,sz=Math.min(W-l-r,H-t-b),X=v=>l+sz*v,Y=v=>t+sz*(1-v);let o='';
    for(let v=0;v<=1.001;v+=.25)o+=`<line x1="${X(v)}" x2="${X(v)}" y1="${t}" y2="${t+sz}" stroke="var(--line)"/><line x1="${l}" x2="${l+sz}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${X(v)}" y="${t+sz+16}" font-size="11" text-anchor="middle" fill="var(--mute)">${fmt(v,2)}</text><text x="${l-6}" y="${Y(v)+4}" font-size="11" text-anchor="end" fill="var(--mute)">${fmt(v,2)}</text>`;
    o+=`<line x1="${X(0)}" y1="${Y(0)}" x2="${X(1)}" y2="${Y(1)}" stroke="var(--mute)" stroke-dasharray="4 4"/>`;
    o+=`<polyline points="${pts.map(p=>X(p[0]).toFixed(1)+','+Y(p[1]).toFixed(1)).join(' ')}" fill="none" stroke="var(--ink)" stroke-width="2"/>`;
    o+=`<text x="${X(.95)}" y="${Y(.06)}" text-anchor="end" font-size="13" fill="var(--ink)">AUC = ${fmt(auc,2)}</text><text x="${X(.5)}" y="${t+sz+34}" text-anchor="middle" font-size="12" fill="var(--mute)">1 − spesifisitas (positif palsu)</text><text transform="translate(12 ${Y(.5)}) rotate(-90)" text-anchor="middle" font-size="12" fill="var(--mute)">sensitivitas</text>`;
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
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
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
function stripFig(s,st,R){
  const a=R.H.map(x=>x[st.k]).filter(Number.isFinite),b=R.D.map(x=>x[st.k]).filter(Number.isFinite),u=R.U.map(x=>x[st.k]).filter(Number.isFinite);
  const all=[...a,...b,...u];if(!all.length){s.innerHTML='';return}let lo=Math.min(...all),hi=Math.max(...all);const pad=(hi-lo)*.08||1;lo-=pad;hi+=pad;
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=46,t=8,bt=24,Y=v=>t+(H-t-bt)*(1-(v-lo)/(hi-lo));const cols=[[a,'--h','Sehat'],[b,'--d','Depresi']];if(u.length)cols.push([u,'--ink','Uji']);
    const cw=(W-l)/cols.length;let o='';[lo+pad,(lo+hi)/2,hi-pad].forEach(v=>o+=`<line x1="${l}" x2="${W}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-6}" y="${Y(v)+4}" text-anchor="end" font-size="11" fill="var(--mute)">${fmt(v,Math.abs(v)<10?2:0)}</text>`);
    cols.forEach(([v,c,n],i)=>{const cx=l+cw*(i+.5);v.forEach((x,j)=>{const jx=cx+((j*37)%11-5)*cw/30;o+=n==='Uji'?`<rect x="${jx-4}" y="${Y(x)-4}" width="8" height="8" transform="rotate(45 ${jx} ${Y(x)})" fill="none" stroke="var(--ink)" stroke-width="1.5"/>`:`<circle cx="${jx}" cy="${Y(x)}" r="4" fill="var(${c})" opacity=".75"/>`});
      if(n!=='Uji'&&v.length)o+=`<line x1="${cx-cw*.3}" x2="${cx+cw*.3}" y1="${Y(mean(v))}" y2="${Y(mean(v))}" stroke="var(${c})" stroke-width="2.5"/>`;o+=`<text x="${cx}" y="${H-6}" text-anchor="middle" font-size="12" fill="var(${c})">${n}</text>`});
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);
}
function mlData(lab,keys){const raw=lab.map(s=>keys.map(k=>s[k]));
  const mu=keys.map((_,j)=>{const v=raw.map(r=>r[j]).filter(Number.isFinite);return v.length?mean(v):0});
  const sg=keys.map((_,j)=>{const v=raw.map(r=>r[j]).filter(Number.isFinite);return v.length>1?sd(v)||1:1});
  return {X:raw.map(r=>r.map((v,j)=>Number.isFinite(v)?(v-mu[j])/sg[j]:0)),y:lab.map(yOf),mu,sg}}
function lossOf(X,y,w,b,lam){let L=0;X.forEach((x,i)=>{let z=b;x.forEach((v,j)=>z+=w[j]*v);const p=Math.min(1-1e-12,Math.max(1e-12,sigm(z)));L-=y[i]?Math.log(p):Math.log(1-p)});const pen=lam/2*w.reduce((a,v)=>a+v*v,0);return {L,pen,tot:L+pen}}
/* salinan trainLR yang mencatat setiap putaran (hasil akhirnya identik) */
function trainTrace(X,y,lam){const n=X.length,d=X[0].length,D=d+1;let w=new Array(d).fill(0),b=0;const tr=[{it:0,...lossOf(X,y,w,b,lam),step:NaN,b,w:[...w]}];
  for(let it=0;it<40;it++){const H=Array.from({length:D},()=>new Float64Array(D)),g=new Float64Array(D);
    for(let i=0;i<n;i++){const xi=X[i];let z=b;for(let j=0;j<d;j++)z+=w[j]*xi[j];const p=sigm(z),r=Math.max(p*(1-p),1e-9),e=p-y[i];
      g[0]+=e;H[0][0]+=r;for(let j=0;j<d;j++){const v=xi[j];g[j+1]+=e*v;H[0][j+1]+=r*v;const rv=r*v;for(let k=j;k<d;k++)H[j+1][k+1]+=rv*xi[k]}}
    for(let j=0;j<D;j++)for(let k=0;k<j;k++)H[j][k]=H[k][j];
    for(let j=0;j<d;j++){g[j+1]+=lam*w[j];H[j+1][j+1]+=lam}
    const gn=Math.sqrt(g.reduce((a,v)=>a+v*v,0));const st=solve(H,g);let mx=Math.abs(st[0]);b-=st[0];for(let j=0;j<d;j++){w[j]-=st[j+1];mx=Math.max(mx,Math.abs(st[j+1]))}
    tr.push({it:it+1,...lossOf(X,y,w,b,lam),step:mx,gn,b,w:[...w]});if(mx<1e-7)break}
  return tr}
/* salinan pickLam yang mengembalikan nilai galat setiap λ */
function lamTable(lab,keys){const n1=lab.filter(s=>yOf(s)).length,n0=lab.length-n1,k=Math.min(5,n0,n1);if(k<2)return null;
  const fo=strat(lab,k),rows=[];let best=LAMS[0],bl=Infinity;
  for(const lam of LAMS){let ll=0,ok=0;for(let f=0;f<k;f++){const tr=lab.filter((_,j)=>fo[j]!==f),te=lab.filter((_,j)=>fo[j]===f);const m=fitModel(tr,keys,lam);
      te.forEach(s=>{const p=Math.min(1-1e-9,Math.max(1e-9,prob(m,s)));ll-=yOf(s)?Math.log(p):Math.log(1-p);if((p>=.5)===!!yOf(s))ok++})}
    rows.push({lam,ll,mll:ll/lab.length,acc:ok/lab.length});if(ll<bl-1e-9){bl=ll;best=lam}}
  return {k,rows,best,sizes:[...Array(k)].map((_,f)=>fo.filter(x=>x===f).length)}}
/* ---------- hasil acuan pengaturan bawaan dan analisis sensitivitas (dihitung dengan mesin hitung ini pada 27 + 29 rekaman) ---------- */
const DEF=[["Theta relatif (%)", "16,0 ± 6,2", "15,9 ± 4,9", "-0,06 [-3,06; 2,95]", "-0,01", "0,971", "0,971"], ["Alpha relatif (%)", "34,8 ± 16,7", "31,6 ± 15,0", "-3,25 [-11,78; 5,28]", "-0,21", "0,448", "0,675"], ["Theta absolut (µV²)", "GM 9,36", "GM 10,53", "×1,12 [0,79; 1,60]", "0,18", "0,507", "0,675"], ["Alpha absolut (µV²)", "GM 20,94", "GM 20,08", "×0,96 [0,58; 1,59]", "-0,04", "0,868", "0,971"], ["Rasio θ/α", "GM 0,45", "GM 0,52", "×1,17 [0,77; 1,78]", "0,21", "0,445", "0,675"], ["FAA", "0,151 ± 0,275", "0,053 ± 0,101", "-0,0978 [-0,2121; 0,0165]", "-0,48", "0,091", "0,258"], ["PAF (Hz)", "9,93 ± 0,74", "10,31 ± 0,93", "+0,386 [-0,072; 0,844]", "0,46", "0,097", "0,258"], ["CoG alpha (Hz)", "9,91 ± 0,35", "10,11 ± 0,52", "+0,200 [-0,035; 0,436]", "0,45", "0,094", "0,258"]];
const SENS=[{"g": "Bawaan", "id": "D", "nm": "Bawaan: LE, θ = 100 µV, derau diinterpolasi, total 1–40 Hz, θ 4–8, α 8–13", "thH": 15.99304193725205, "thD": 15.937517268702399, "qth": 0.9705257919303101, "alH": 34.80967236032134, "alD": 31.55811533758489, "qal": 0.6753492085751578, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.4642857142857143, "ci": [0.340198528222902, 0.5929581816104167], "auc": 0.4725415070242657, "lam": 3, "perm": 0.40594059405940597}, {"g": "Pembersihan sinyal", "id": "A", "nm": "Penolakan mati + derau dibiarkan", "thH": 32.060072591196445, "thD": 17.226316106447445, "qth": 0.009522699995666026, "alH": 26.98631119927502, "alD": 27.724367332932513, "qal": 0.8635094052095382, "qfaa": 0.5698458337541878, "minq": 0.009522699995666026, "acc": 0.625, "ci": [0.4940536580553375, 0.7398978575280472], "auc": 0.6053639846743295, "lam": 30, "perm": 0.0396}, {"g": "Pembersihan sinyal", "id": "B", "nm": "Derau pita sempit dibiarkan", "thH": 34.2045089328462, "thD": 16.98918512776678, "qth": 0.001747434671405543, "alH": 28.464668455558083, "alD": 31.074428363905643, "qal": 0.582030976758933, "qfaa": 0.03635800270164416, "minq": 0.001747434671405543, "acc": 0.6428571428571429, "ci": [0.511938876974828, 0.7554342836918976], "auc": 0.7151979565772669, "lam": 10, "perm": 0.0297}, {"g": "Pembersihan sinyal", "id": "C", "nm": "Penolakan amplitudo mati", "thH": 14.718092839926847, "thD": 16.204724388338484, "qth": 0.5737456232681161, "alH": 32.77805708833792, "alD": 28.190320737317965, "qal": 0.5737456232681161, "qfaa": 0.7682176103017306, "minq": 0.37278240301897064, "acc": 0.4642857142857143, "ci": [0.340198528222902, 0.5929581816104167], "auc": 0.44572158365261816, "lam": 100, "perm": null}, {"g": "Pembersihan sinyal", "id": "E", "nm": "Referensi CAR", "thH": 14.945524325476358, "thD": 14.513622534381712, "qth": 0.8000838377975603, "alH": 40.178122249054134, "alD": 35.491060993671745, "qal": 0.4866843376917645, "qfaa": 0.7981567606139587, "minq": 0.2677308861264419, "acc": 0.5714285714285714, "ci": [0.44137620631306307, 0.6923103740202996], "auc": 0.46360153256704983, "lam": 100, "perm": null}, {"g": "Pembersihan sinyal", "id": "I", "nm": "Ambang 50 µV", "thH": 16.692045047656947, "thD": 16.378216177393913, "qth": 0.8442612857797388, "alH": 34.191801834229686, "alD": 32.02367368397989, "qal": 0.8442612857797388, "qfaa": 0.29890515943247387, "minq": 0.29890515943247387, "acc": 0.44642857142857145, "ci": [0.3238672116678365, 0.5758678530821415], "auc": 0.4840357598978289, "lam": 3, "perm": null}, {"g": "Pembersihan sinyal", "id": "F", "nm": "Ambang 75 µV", "thH": 16.428042615185532, "thD": 15.982050537563845, "qth": 0.7714775836219706, "alH": 35.22281113174384, "alD": 32.03147955501383, "qal": 0.7714775836219706, "qfaa": 0.23453054398580234, "minq": 0.23453054398580234, "acc": 0.5, "ci": [0.3733173870785133, 0.6266826129214866], "auc": 0.5466155810983397, "lam": 3, "perm": null}, {"g": "Pembersihan sinyal", "id": "G", "nm": "Ambang 150 µV", "thH": 16.018493381186918, "thD": 15.923971144762215, "qth": 0.9517673307165339, "alH": 34.55015895123944, "alD": 30.725380889784727, "qal": 0.5888493936192666, "qfaa": 0.45733909029812336, "minq": 0.45733909029812336, "acc": 0.48214285714285715, "ci": [0.35668219320687755, 0.6098961617097819], "auc": 0.3959131545338442, "lam": 3, "perm": null}, {"g": "Rentang daya total", "id": "H", "nm": "Daya total 2–40 Hz", "thH": 19.309381009631092, "thD": 17.241946635877863, "qth": 0.3488879560864417, "alH": 39.97814832842979, "alD": 33.461417095462174, "qal": 0.27445328598646035, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.7321428571428571, "ci": [0.6040544396384779, 0.8304269464449507], "auc": 0.7624521072796935, "lam": 3, "perm": 0.0099}, {"g": "Rentang daya total", "id": "J", "nm": "Daya total 1–30 Hz", "thH": 16.6429044374106, "thD": 16.308906937529674, "qth": 0.8679398779072693, "alH": 36.03279074626342, "alD": 32.22142229274619, "qal": 0.6753492085751578, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.5178571428571429, "ci": [0.39010383829021816, 0.6433178067931224], "auc": 0.5823754789272031, "lam": 3, "perm": null}, {"g": "Rentang daya total", "id": "K", "nm": "Daya total 1–45 Hz", "thH": 15.797265743969026, "thD": 15.922320000112522, "qth": 0.9332198141306578, "alH": 34.45297306384974, "alD": 31.523762735471998, "qal": 0.6753492085751578, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.4642857142857143, "ci": [0.340198528222902, 0.5929581816104167], "auc": 0.4674329501915709, "lam": 3, "perm": null}, {"g": "Batas pita theta/alpha", "id": "L", "nm": "Alpha 8–12 Hz", "thH": 15.99304193725205, "thD": 15.937517268702399, "qth": 0.9705257919303101, "alH": 32.580289474816055, "alD": 28.0330848588436, "qal": 0.5214864143336874, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.5535714285714286, "ci": [0.42413214691785855, 0.6761327883321635], "auc": 0.6040868454661558, "lam": 3, "perm": null}, {"g": "Batas pita theta/alpha", "id": "M", "nm": "Theta 4–7,5; alpha 7,5–12,5 Hz", "thH": 14.291067818616133, "thD": 14.090452924907916, "qth": 0.8901585072601619, "alH": 35.610802023431766, "alD": 31.89355261001598, "qal": 0.686723228875076, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.5714285714285714, "ci": [0.44137620631306307, 0.6923103740202996], "auc": 0.6257982120051085, "lam": 3, "perm": null}, {"g": "Batas pita theta/alpha", "id": "N", "nm": "Theta 4–7 Hz", "thH": 12.660780256535213, "thD": 12.330984946102552, "qth": 0.8679398779072693, "alH": 34.80967236032134, "alD": 31.55811533758489, "qal": 0.7055674675784814, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.5178571428571429, "ci": [0.39010383829021816, 0.6433178067931224], "auc": 0.6028097062579821, "lam": 1, "perm": null}, {"g": "Batas pita theta/alpha", "id": "O", "nm": "Theta 3,5–7,5 Hz", "thH": 16.963042743933155, "thD": 17.40196919710455, "qth": 0.8679398779072693, "alH": 34.80967236032134, "alD": 31.55811533758489, "qal": 0.5972863872285954, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.44642857142857145, "ci": [0.3238672116678365, 0.5758678530821415], "auc": 0.4891443167305236, "lam": 3, "perm": null}, {"g": "Batas pita theta/alpha", "id": "P", "nm": "Alpha bawah 8–10 Hz", "thH": 15.99304193725205, "thD": 15.937517268702399, "qth": 0.9705257919303101, "alH": 14.108512625264877, "alD": 12.547759971589189, "qal": 0.6858494193568995, "qfaa": 0.485387622635161, "minq": 0.38681927981311937, "acc": 0.44642857142857145, "ci": [0.3238672116678365, 0.5758678530821415], "auc": 0.4061302681992337, "lam": 1, "perm": null}, {"g": "Batas pita theta/alpha", "id": "Q", "nm": "Alpha atas 10–13 Hz", "thH": 15.99304193725205, "thD": 15.937517268702399, "qth": 0.9850542728159314, "alH": 20.701159735056468, "alD": 19.01035536599571, "qal": 0.8089083464485135, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.39285714285714285, "ci": [0.2758041564850281, 0.5236659730149278], "auc": 0.4482758620689655, "lam": 3, "perm": null}, {"g": "Kontrol: pita di luar theta–alpha", "id": "R", "nm": "Kontrol: “alpha” diganti 15–30 Hz (beta)", "thH": 15.99304193725205, "thD": 15.937517268702399, "qth": 0.9705257919303101, "alH": 11.997092121852484, "alD": 18.689747890180087, "qal": 0.007626840581552746, "qfaa": 0.602583971083083, "minq": 0.0034399526076662125, "acc": 0.6964285714285714, "ci": [0.5666413460816312, 0.8009967498351162], "auc": 0.7637292464878672, "lam": 10, "perm": 0.0099}, {"g": "Kontrol: pita di luar theta–alpha", "id": "S", "nm": "Kontrol: “theta” diganti 1–4 Hz (delta)", "thH": 30.54105015784358, "thD": 27.321574431985134, "qth": 0.7167436646743145, "alH": 34.80967236032134, "alD": 31.55811533758489, "qal": 0.7167436646743145, "qfaa": 0.2578795198754129, "minq": 0.2578795198754129, "acc": 0.7142857142857143, "ci": [0.5852474917786803, 0.8158122492214079], "auc": 0.6973180076628352, "lam": 3, "perm": 0.0099}];
const CONCL_DEF="Pada 27 subjek sehat dan 29 pasien gangguan depresi mayor dari dataset Mumtaz (EEG istirahat mata tertutup, 19 kanal), setelah penolakan potongan berartefak dan interpolasi derau pita sempit, daya theta dan alpha (absolut dan relatif), rasio θ/α, asimetri alpha frontal, dan frekuensi alpha tidak berbeda bermakna antara kedua kelompok (semua q ≥ 0,26; |d| ≤ 0,48), dan model regresi logistik dengan validasi leave-one-out bersarang mencapai akurasi 46% (AUC 0,47; p permutasi 0,41), setara tingkat peluang.";
/* =====================================================================
   TAMPILAN VERSI 9. Mesin hitung di atas (parsing, DSP, statistik, model) tidak diubah dari versi 6–7.
   ===================================================================== */
let files=[];      // satu objek per rekaman: {name,src,fs,ch,dur,hash,group,cond,meta; setelah Poin 2: S,lines,bad,L,nSeg,nKeep,raw,pre}
let R=null;        // hasil Poin 4–6 (fitur, statistik, model)
let preKey=null;   // pengaturan pembersihan yang terakhir dijalankan
let permTok=0,permRes=null;
const tick=()=>new Promise(r=>setTimeout(r,0));
const pct0=v=>fmt(100*v,0)+'%',pct1=v=>fmt(100*v,1)+'%',ci0=c=>`${fmt(100*c[0],0)}–${fmt(100*c[1],0)}%`;
const msg=(id,t,err)=>{const m=$(id);m.className='msg'+(err?' err':'');m.innerHTML=t};
const prog=(id,v)=>{const p=$(id);p.style.display=v==null?'none':'block';p.firstChild.style.width=(v||0)*100+'%'};
const keyOf=P=>P.ref+'|'+P.thr+'|'+P.line;
const processed=()=>files.length>0&&preKey!=null&&files.every(f=>f.S&&f.pre===preKey);
const cnt=g=>files.filter(f=>f.group===g).length;
const labeled=()=>cnt('Sehat')>=2&&cnt('Depresi')>=2;
const pill=(cls,t)=>`<span class="pill ${cls}">${t}</span>`;
const dWord=d=>{d=Math.abs(d);return !Number.isFinite(d)?'–':d<0.2?'sangat kecil':d<0.5?'kecil':d<0.8?'sedang':'besar'};
const lock=(t,href,lbl)=>`<div class="locked">${t}${href?`<br><a class="btn ghost" href="${href}" style="margin-top:12px">${lbl}</a>`:''}</div>`;
const num=v=>Number(v).toLocaleString('id-ID');
const fe=(x,d=2)=>{if(!Number.isFinite(x))return '–';const [m,e]=x.toExponential(d).split('e');return m.replace('.',',')+'·10<sup>'+(+e)+'</sup>'};
const ilog=x=>`10<sup>${x}</sup>`;

/* =====================================================================
   NAVIGASI, TEMA, NAMA ANGGOTA, CETAK
   ===================================================================== */
const TABS=['p0','p1','p2','p3','p4','p5','p6','p7'];
function route(){const h=decodeURIComponent(location.hash.slice(1))||'p0',base=h.split('-')[0],id=TABS.includes(base)?base:'p0';
  document.querySelectorAll('.tab').forEach(t=>t.classList.toggle('on',t.id===id));
  document.querySelectorAll('.side nav a').forEach(a=>{if(a.getAttribute('href')==='#'+id)a.setAttribute('aria-current','page');else a.removeAttribute('aria-current')});
  const a=document.querySelector(`.side nav a[href="#${id}"]`);$('#mtitle').textContent=a?a.dataset.t:'';
  document.title=(id==='p0'?'':a.dataset.t+' · ')+TITLE;
  closeSide();const el=h!==id&&document.getElementById(h);
  if(el)requestAnimationFrame(()=>el.scrollIntoView({block:'start'}));else window.scrollTo(0,0);
  if(id==='p7')renderEqIndex()}
window.addEventListener('hashchange',route);
function closeSide(){$('#side').classList.remove('open');$('#scrim').classList.remove('on');$('#hamb').setAttribute('aria-expanded','false')}
$('#hamb').addEventListener('click',()=>{const o=!$('#side').classList.contains('open');$('#side').classList.toggle('open',o);$('#scrim').classList.toggle('on',o);$('#hamb').setAttribute('aria-expanded',String(o));if(o)$('#side nav a').focus()});
$('#scrim').addEventListener('click',closeSide);
document.addEventListener('keydown',e=>{if(e.key==='Escape')closeSide()});
{const TH=['auto','light','dark'],TL={auto:'otomatis',light:'terang',dark:'gelap'};let t=localStorage.getItem('eegTema')||'auto';
 const set=()=>{if(t==='auto')document.documentElement.removeAttribute('data-theme');else document.documentElement.dataset.theme=t;$('#theme').textContent='Tema: '+TL[t]};set();
 $('#theme').addEventListener('click',()=>{t=TH[(TH.indexOf(t)+1)%3];localStorage.setItem('eegTema',t);set()})}
{const b=$('#easyBtn');let on=localStorage.getItem('eegPemula')!=='0';const set=()=>{document.body.classList.toggle('nob',!on);b.textContent='Bantuan pemula: '+(on?'tampil':'sembunyi');b.setAttribute('aria-pressed',on)};set();b.addEventListener('click',()=>{on=!on;localStorage.setItem('eegPemula',on?'1':'0');set()})}
/* nama anggota: disimpan di browser ini */
let NAMA=[];try{NAMA=JSON.parse(localStorage.getItem('eegNama')||'[]')}catch(e){NAMA=[]}
function showNames(){document.querySelectorAll('[data-owner]').forEach(el=>{const i=+el.dataset.owner;el.textContent=(NAMA[i]||'').trim()||'Anggota '+i});
  document.querySelectorAll('[data-nm]').forEach(el=>{const i=+el.dataset.nm;if(document.activeElement!==el)el.value=NAMA[i]||''})}
document.addEventListener('input',e=>{const el=e.target.closest('[data-nm]');if(!el)return;NAMA[+el.dataset.nm]=el.value;localStorage.setItem('eegNama',JSON.stringify(NAMA));showNames()});
/* cetak: hanya tab aktif; semua rincian yang terlipat dibuka dulu */
let openedForPrint=[];
window.addEventListener('beforeprint',()=>{const tab=document.querySelector('.tab.on');openedForPrint=[...tab.querySelectorAll('details:not([open])')];openedForPrint.forEach(d=>d.open=true);if(tab.id==='p7')renderEqIndex()});
window.addEventListener('afterprint',()=>{openedForPrint.forEach(d=>d.open=false);openedForPrint=[]});
document.addEventListener('click',e=>{if(e.target.closest('[data-print]'))window.print()});
{const d=new Date().toLocaleDateString('id-ID',{day:'numeric',month:'long',year:'numeric'});document.querySelectorAll('[data-pdate]').forEach(el=>el.textContent=d)}

/* =====================================================================
   GAMBAR UMUM
   ===================================================================== */
function niceTicks(a,b,n){const span=b-a||1,st0=Math.pow(10,Math.floor(Math.log10(span/n))),st=[1,2,2.5,5,10].map(m=>m*st0).find(s=>span/s<=n)||st0*10;const o=[];for(let v=Math.ceil(a/st)*st;v<=b+1e-9;v+=st)o.push(+v.toFixed(10));return o}
/* plot garis umum: get() → {x0,x1,y0,y1,xt,yt,xf,yf,xl,yl,bands:[[a,b,var,label]],vlines:[[x,var,label]],series:[{pts,c,w,da,dots}]} */
function plot(svg,get){const draw=()=>{const W=svg.clientWidth,H=svg.clientHeight;if(W<60||H<60)return;const C=get();if(!C){svg.innerHTML='';return}
  const l=W<480?40:54,r=12,t=20,b=36,X=v=>l+(W-l-r)*(v-C.x0)/(C.x1-C.x0),Y=v=>t+(H-t-b)*(1-(v-C.y0)/(C.y1-C.y0));let o='';
  (C.bands||[]).forEach(([a,bb,c,lb])=>{o+=`<rect x="${X(a)}" y="${t}" width="${Math.max(0,X(bb)-X(a))}" height="${H-t-b}" fill="var(${c})"/>`;if(lb)o+=`<text x="${(X(a)+X(bb))/2}" y="${t-6}" text-anchor="middle" font-size="11" fill="var(--mute)">${lb}</text>`});
  (C.yt||[]).forEach(v=>o+=`<line x1="${l}" x2="${W-r}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${l-5}" y="${Y(v)+4}" text-anchor="end" font-size="11" fill="var(--mute)">${C.yf?C.yf(v):fmt(v,Math.abs(v)<10&&v%1?1:0)}</text>`);
  (C.xt||[]).forEach(v=>o+=`<text x="${X(v)}" y="${H-b+16}" text-anchor="middle" font-size="11" fill="var(--mute)">${C.xf?C.xf(v):fmt(v,v%1?1:0)}</text>`);
  if(C.xl)o+=`<text x="${W-r}" y="${H-4}" text-anchor="end" font-size="11" fill="var(--mute)">${C.xl}</text>`;
  if(C.yl)o+=`<text x="4" y="${t-6}" font-size="11" fill="var(--mute)">${C.yl}</text>`;
  (C.vlines||[]).forEach(([x,c,lb])=>{o+=`<line x1="${X(x)}" x2="${X(x)}" y1="${t}" y2="${H-b}" stroke="var(${c})" stroke-dasharray="3 3"/>`;if(lb)o+=`<text x="${X(x)+3}" y="${t+11}" font-size="10" fill="var(${c})">${lb}</text>`});
  C.series.forEach(s=>{const P=s.pts.filter(p=>Number.isFinite(p[1])&&p[0]>=C.x0&&p[0]<=C.x1);if(s.dots)P.forEach(p=>o+=`<circle cx="${X(p[0])}" cy="${Y(p[1])}" r="${s.r||3}" fill="var(${s.c})"/>`);
    else o+=`<polyline points="${P.map(p=>X(p[0]).toFixed(1)+','+Y(Math.max(C.y0,Math.min(C.y1,p[1]))).toFixed(1)).join(' ')}" fill="none" stroke="var(${s.c})" stroke-width="${s.w||1.5}"${s.da?` stroke-dasharray="${s.da}"`:''}/>`});
  if(C.legend){let y=t+6;const lx=W-r-(C.lw||150);o+=`<rect x="${lx-6}" y="${t}" width="${(C.lw||150)}" height="${C.legend.length*17+8}" rx="5" fill="var(--paper)" stroke="var(--line)"/>`;C.legend.forEach(([c,lb,w])=>{y+=17;o+=`<line x1="${lx}" x2="${lx+18}" y1="${y-4}" y2="${y-4}" stroke="var(${c})" stroke-width="${w||2}"/><text x="${lx+24}" y="${y}" font-size="11" fill="var(--ink)">${lb}</text>`})}
  svg.setAttribute('viewBox',`0 0 ${W} ${H}`);svg.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(svg);return draw}
function freshSvg(id){const box=$('#'+id),old=box.querySelector('svg'),n=document.createElementNS('http://www.w3.org/2000/svg','svg');old.replaceWith(n);return n}
const logTicks=(a,b)=>{const o=[];for(let v=Math.ceil(a);v<=b;v++)o.push(v);return o};
const logFmt=v=>{const x=Math.pow(10,v);return x>=1?num(x):fmt(x,-v)};
/* peta kepala 10–20 (dilihat dari atas, hidung di atas) */
const HEAD={FP1:[-.25,-.76],FP2:[.25,-.76],F7:[-.65,-.47],F3:[-.34,-.42],FZ:[0,-.4],F4:[.34,-.42],F8:[.65,-.47],T3:[-.8,0],C3:[-.4,0],CZ:[0,0],C4:[.4,0],T4:[.8,0],T5:[-.65,.47],P3:[-.34,.42],PZ:[0,.4],P4:[.34,.42],T6:[.65,.47],O1:[-.25,.76],O2:[.25,.76]};
const HNAME=k=>k.replace('FP','Fp').replace('Z','z');
function headSvg(fill,tip,cap){let o=`<svg class="head" viewBox="-1.12 -1.18 2.24 2.36" role="img" aria-label="${esc(cap||'Peta elektroda')}"><path d="M-.12 -.97 L0 -1.12 L.12 -.97" fill="none" stroke="var(--mute)" stroke-width=".02"/><ellipse cx="-1" cy="0" rx=".05" ry=".16" fill="none" stroke="var(--mute)" stroke-width=".02"/><ellipse cx="1" cy="0" rx=".05" ry=".16" fill="none" stroke="var(--mute)" stroke-width=".02"/><circle r=".97" fill="none" stroke="var(--mute)" stroke-width=".02"/>`;
  for(const k in HEAD){const [x,y]=HEAD[k];o+=`<g><title>${HNAME(k)}${tip?': '+esc(tip(k)):''}</title><circle cx="${x}" cy="${y}" r=".118" fill="${fill(k)}" stroke="var(--ink)" stroke-width=".012"/><text x="${x}" y="${y+.04}" text-anchor="middle" font-size=".105" font-weight="600" fill="var(--ink)">${HNAME(k)}</text></g>`}
  return o+'</svg>'+(cap?`<p class="cap" style="text-align:center">${cap}</p>`:'')}

/* =====================================================================
   ISI STATIS: peta elektroda, kartu pita, tabel hasil acuan, tabel sensitivitas, daftar rumus
   ===================================================================== */
$('#head1').innerHTML=headSvg(k=>{const r=region(k);return `var(--r${r==='Fp'?'Fp':r})`},k=>({Fp:'prefrontal',F:'frontal',C:'sentral',P:'parietal',O:'oksipital'})[region(k)]);
{const B=[['Delta','0,5–4 Hz','Dominan pada tidur gelombang lambat. Pada orang dewasa terjaga, peningkatan menandakan perlambatan patologis, kantuk berat, atau artefak okular.',2,''],
  ['Theta','4–8 Hz','Kantuk dan transisi tidur; theta frontal-midline saat memori kerja. Rentan tercampur artefak okular dan derau instrumen.',6,'hl-t'],
  ['Alpha','8–13 Hz','Istirahat terjaga dengan mata tertutup, dominan oksipital–parietal; tertekan saat mata dibuka (reaktivitas alpha).',10,'hl-a'],
  ['Beta','13–30 Hz','Aktivasi kortikal dan kewaspadaan; meningkat oleh benzodiazepin. Rentan tercampur EMG.',20,''],
  ['Gamma','> 30 Hz','Pemrosesan lokal berfrekuensi tinggi; di kulit kepala sangat tercampur aktivitas otot.',40,'']];
 $('#bands').innerHTML=B.map(([n,r,t,f,c])=>{let d='';for(let i=0;i<=200;i++)d+=(i?'L':'M')+i+' '+(15-11*Math.sin(2*Math.PI*f*i/200/2.2)).toFixed(1);
  return `<div class="bd ${c}"><b>${n}</b><i>${r}</i><svg viewBox="0 0 200 30" preserveAspectRatio="none" aria-hidden="true"><path d="${d}" fill="none" stroke="var(--ink)" stroke-width="1.2" vector-effect="non-scaling-stroke"/></svg><span class="small">${t}</span></div>`}).join('')}
/* hasil acuan (pengaturan bawaan, 27 + 29 rekaman) — dihitung dengan mesin hitung ini */
$('#r6tab').innerHTML=DEF.map(r=>`<tr><td>${r[0]}</td><td class="n">${r[1]}</td><td class="n">${r[2]}</td><td class="n">${r[3]}</td><td class="n">${r[4]}</td><td class="n">${r[5]}</td><td class="n">${r[6]}</td></tr>`).join('');
{const q=v=>v==null?'–':v<0.001?'&lt; 0,001':fmt(v,3),sg=c=>c?' class="n sg"':' class="n"';
 let o=`<thead><tr><th>ID</th><th>Konfigurasi</th><th class="n">θ% H → D</th><th class="n">q θ</th><th class="n">α% H → D</th><th class="n">q α</th><th class="n">q FAA</th><th class="n">q min (8)</th><th class="n">Akurasi [95% CI]</th><th class="n">AUC</th><th class="n">λ*</th><th class="n">p<sub>perm</sub></th></tr></thead><tbody>`;
 let g0='';SENS.forEach(r=>{if(r.g!==g0){g0=r.g;o+=`<tr><th colspan="12">${r.g}</th></tr>`}
  o+=`<tr${r.id==='D'?' class="hl"':''}><td><b>${r.id}</b></td><td>${r.nm}</td><td class="n">${fmt(r.thH,1)} → ${fmt(r.thD,1)}</td><td${sg(r.qth<0.05)}>${q(r.qth)}</td><td class="n">${fmt(r.alH,1)} → ${fmt(r.alD,1)}</td><td${sg(r.qal<0.05)}>${q(r.qal)}</td><td${sg(r.qfaa<0.05)}>${q(r.qfaa)}</td><td${sg(r.minq<0.05)}>${q(r.minq)}</td><td${sg(r.ci[0]>29/56)}>${pct0(r.acc)} [${ci0(r.ci)}]</td><td class="n">${fmt(r.auc,2)}</td><td class="n">${fmt(r.lam,1)}</td><td${sg(r.perm!=null&&r.perm<0.05)}>${r.perm==null?'–':fmt(r.perm,3)}</td></tr>`});
 $('#sensTab').innerHTML=o+'</tbody>'}
function renderEqIndex(){const eqs=[...document.querySelectorAll('.tab .eq')].map(e=>{let h=e.previousElementSibling;while(h&&h.tagName!=='H3')h=h.previousElementSibling;return [e.querySelector('.no').textContent.replace(/[()]/g,'')+(e.dataset.lv==='inti'?' ★':''),h?h.textContent.replace(/^[\dR]+\.\d+\s*/,''):'']});
  const half=Math.ceil(eqs.length/2);let o='';for(let i=0;i<half;i++){const a=eqs[i],b=eqs[i+half];o+=`<tr><td class="n">${a[0]}</td><td>${esc(a[1])}</td><td class="n">${b?b[0]:''}</td><td>${b?esc(b[1]):''}</td></tr>`}$('#eqIndex').innerHTML=o}

/* =====================================================================
   STATUS DI MENU DAN DI DIAGRAM ALUR
   ===================================================================== */
function updNav(){
  const done={p1:files.length>0&&labeled()&&!dups().length,p2:processed(),p3:!!R,p4:!!R,p5:!!(R&&R.comp),p6:!!(R&&R.M),p7:!!(R&&R.comp)};
  document.querySelectorAll('.side nav a').forEach(a=>{const id=a.getAttribute('href').slice(1),n=a.querySelector('.n');if(!(id in done))return;a.classList.toggle('done',!!done[id]);n.textContent=done[id]?'✓':id.slice(1)});
  document.querySelectorAll('.fst[data-st]').forEach(f=>{const id=f.dataset.st,n=f.querySelector('.fn');f.classList.toggle('done',!!done[id]);n.textContent=done[id]?'✓':id.slice(1)});
  $('#bFiles').textContent=files.length||'';$('#clear').disabled=!files.length;$('#run2').disabled=!files.length;$('#run4').disabled=!processed()}

/* =====================================================================
   POIN 1 — MEMUAT DATA
   ===================================================================== */
async function readFile(f){return /\.(edf|bdf|rec)$/i.test(f.name)?parseEDF(await f.arrayBuffer(),f.name):parseCSV(await f.text(),f.name)}
function invalidate(){R=null;preKey=null;permRes=null;permTok++;files.forEach(f=>{delete f.S;delete f.pre})}
async function addFiles(list){
  list=list.filter(f=>/\.(edf|bdf|rec|csv|txt|tsv)$/i.test(f.name));if(!list.length){msg('#msg1','Tidak ada file EDF/BDF/CSV yang dikenali.',true);return}
  const errs=[];let i=0;prog('#prog1',0);msg('#msg1','Membaca '+list.length+' file…');
  for(const f of list){try{const o=await readFile(f);files=files.filter(x=>x.name!==f.name);
      files.push({name:f.name,src:f,fs:o.fs,ch:o.ch,dur:o.data[0].length/o.fs,N:o.data[0].length,hash:dataHash(o.data),group:guessGroup(f.name),cond:guessCond(f.name),meta:o.meta||null})}
    catch(e){errs.push(esc(f.name)+': '+esc(e.message))}prog('#prog1',++i/list.length);await tick()}
  prog('#prog1',null);files.sort((a,b)=>a.name.localeCompare(b.name));invalidate();
  msg('#msg1',errs.length?'Gagal dibaca: '+errs.join('; '):`${list.length} file dibaca. Periksa tabel di bawah, sisihkan duplikat, lalu lanjut ke Poin 2.`,errs.length);renderAll()}
$('#inp').addEventListener('change',e=>{const L=[...e.target.files];e.target.value='';addFiles(L)});
{const dz=$('#drop');['dragenter','dragover'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.add('on')}));
 ['dragleave','drop'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.remove('on')}));
 dz.addEventListener('drop',e=>addFiles([...e.dataTransfer.files]))}
$('#clear').addEventListener('click',()=>{files=[];invalidate();msg('#msg1','');renderAll()});
const relabel=()=>{if(processed())computeAll();else renderAll()};
$('#o1').addEventListener('change',e=>{if(e.target.dataset.g!=null){files[+e.target.dataset.g].group=e.target.value;relabel()}});
$('#o1').addEventListener('click',e=>{
  if(e.target.id==='dedup'){const seen=new Set(),n0=files.length;files=files.filter(f=>{if(seen.has(f.hash))return false;seen.add(f.hash);return true});msg('#msg1',`${n0-files.length} file duplikat disisihkan.`);relabel();return}
  if(e.target.id==='onlyEC'){files=files.filter(f=>f.cond==='Mata tertutup');relabel();return}
  const x=e.target.closest('[data-x]');if(x){files.splice(+x.dataset.x,1);relabel()}});
const dups=()=>{const seen={},d=[];files.forEach(f=>{if(seen[f.hash]!=null)d.push([seen[f.hash],f.name]);else seen[f.hash]=f.name});return d};
function renderP1(){
  if(!files.length){$('#o1').innerHTML=`<p class="mute small" style="margin-bottom:0">Belum ada file. Unduh berkas <code>… EC.edf</code> dari figshare (doi:10.6084/m9.figshare.4244171.v2), lalu muat di kotak di atas. Semua angka pada blok “Hasil pada data” di Poin 1–7 akan dihitung dari file tersebut.</p>`;return}
  const d=dups(),conds=new Set(files.map(f=>f.cond).filter(c=>c!=='–')),f=files.find(x=>x.meta),m=f&&f.meta;
  const durs=files.map(x=>x.dur),fss=[...new Set(files.map(x=>x.fs))],chs=[...new Set(files.map(x=>x.ch.length))];
  let hdr='';if(m){const g=(m.pmax-m.pmin)/(m.dmax-m.dmin),exp=m.hb+m.nr*m.rec*m.bps,x0=(m.d0-m.dmin)*g+m.pmin;
    hdr=`<h4>Pembacaan header: ${esc(f.name)}</h4>
    <div class="calc">header umum 256 byte + ${m.ns} sinyal × 256 byte = ${num(m.hb)} byte      n<sub>r</sub> = ${m.nr} record × d<sub>r</sub> = ${fmt(m.dur,0)} detik
sinyal yang dipakai: ${f.ch.length} kanal EEG (${esc(f.ch.join(', '))})
sinyal yang dibuang: ${m.ns-f.ch.length} (${esc(m.drop.join(', '))})
<span class="c">(1.6)</span> f<sub>s</sub> = ${m.nMain} sampel / ${fmt(m.dur,0)} detik = <b>${fmt(f.fs,0)} Hz</b>      T = ${m.nr} × ${fmt(m.dur,0)} = <b>${fmt(m.nr*m.dur,0)} detik</b>      N = ${num(m.nr*m.nMain)} sampel per kanal
<span class="c">(1.6)</span> ukuran = 256·(1 + ${m.ns}) + 2 · ${m.nr} · ${m.rec} = ${num(m.hb)} + ${num(m.nr*m.rec*m.bps)} = <b>${num(exp)} byte</b>   <span class="c">ukuran file sebenarnya ${num(m.size)} byte → ${exp===m.size?'cocok':'tidak cocok'}</span>
<span class="c">(1.4)</span> q = (${m.pmax} − (${m.pmin})) / (${m.dmax} − (${m.dmin})) = <b>${fmt(g,5)} µV per tingkat</b>
<span class="c">(1.5)</span> sampel pertama kanal ${esc(f.ch[0])}: d = ${m.d0} → x = (${m.d0} − (${m.dmin})) × ${fmt(g,5)} + (${m.pmin}) = <b>${fmt(x0,2)} µV</b>
pra-filter yang tercatat: ${esc(m.pre||'–')}      sidik jari (1.7): ${esc(f.hash)}</div>`}
  $('#o1').innerHTML=`<div class="kv"><div><b>${files.length}</b><span>file dibaca</span></div><div><b class="H">${cnt('Sehat')}</b><span>sehat (y = 0)</span></div><div><b class="D">${cnt('Depresi')}</b><span>MDD (y = 1)</span></div><div><b>${cnt('Belum diketahui')}</b><span>belum diketahui</span></div><div><b${d.length?' class="D"':''}>${d.length}</b><span>duplikat</span></div></div>
   ${d.length?`<p class="msg err">Isi sinyal identik: ${d.map(x=>esc(x[1])+' ≡ '+esc(x[0])).join('; ')}. <button class="btn ghost" id="dedup" style="min-height:36px">Sisihkan duplikat</button></p>`:''}
   ${conds.size>1?`<p class="msg err">Kondisi rekaman bercampur (${[...conds].join(', ')}). <button class="btn ghost" id="onlyEC" style="min-height:36px">Pakai hanya mata tertutup</button></p>`:''}
   <div class="calc">durasi: ${fmt(Math.min(...durs),0)}–${fmt(Math.max(...durs),0)} detik (rerata ${fmt(mean(durs),0)})      f<sub>s</sub>: ${fss.map(v=>fmt(v,0)).join(', ')} Hz      kanal EEG per file: ${chs.join(', ')}
kondisi: ${[...new Set(files.map(x=>x.cond))].join(', ')}      total sampel: ${num(files.reduce((s,x)=>s+x.N*x.ch.length,0))}</div>
   ${hdr}
   <h4>Daftar rekaman</h4>
   <div class="tbl-wrap"><table><thead><tr><th>File</th><th>Kelompok</th><th>Kondisi</th><th class="n">T (detik)</th><th class="n">N</th><th class="n">f<sub>s</sub></th><th class="n">C</th><th>Sidik jari</th><th class="noprint"></th></tr></thead><tbody>
   ${files.map((f,i)=>`<tr${d.some(x=>x[1]===f.name)?' class="hl"':''}><td>${esc(f.name)}</td><td><select data-g="${i}" aria-label="Kelompok ${esc(f.name)}">${['Sehat','Depresi','Belum diketahui'].map(g=>`<option${g===f.group?' selected':''}>${g}</option>`).join('')}</select></td><td class="small">${f.cond}</td><td class="n">${fmt(f.dur,0)}</td><td class="n">${num(f.N)}</td><td class="n">${fmt(f.fs,0)}</td><td class="n" title="${esc(f.ch.join(', '))}">${f.ch.length}</td><td class="small"><code>${esc(f.hash.split(':')[2])}</code></td><td class="noprint"><button class="btn ghost" style="min-height:34px;padding:0 10px" data-x="${i}" aria-label="Hapus ${esc(f.name)}">✕</button></td></tr>`).join('')}
   </tbody></table></div>
   <h4>Interpretasi</h4><p>${files.length} rekaman terbaca: <span class="H">${cnt('Sehat')} sehat</span> dan <span class="D">${cnt('Depresi')} MDD</span>${cnt('Belum diketahui')?`, ${cnt('Belum diketahui')} tanpa label`:''}. ${d.length?`<b class="D">Terdapat ${d.length} pasangan duplikat</b>; satu file dari setiap pasangan harus disisihkan sebelum analisis agar asumsi independensi tidak dilanggar.`:'Tidak ada duplikat isi sinyal.'} ${conds.size>1?'<b class="D">Kondisi rekaman bercampur.</b>':''} ${labeled()&&!d.length?'Data siap dibersihkan di <a href="#p2-10">Poin 2</a>.':labeled()?'':'Diperlukan minimal 2 rekaman sehat dan 2 MDD untuk analisis kelompok.'}</p>`}

/* =====================================================================
   POIN 2 — PEMBERSIHAN SINYAL
   ===================================================================== */
async function processAll(){
  if(!files.length)return;const P=preSettings(),key=keyOf(P);$('#run2').disabled=true;let i=0;prog('#prog2',0);msg('#msg2',`Membersihkan ${files.length} rekaman…`);
  try{for(const f of files){const o=await readFile(f.src);preprocess(o,P);
      Object.assign(f,{ch:o.ch,S:o.S,lines:o.lines,lineFix:o.lineFix,bad:o.bad,L:o.L,nSeg:o.nSeg,nKeep:o.nKeep,rejFail:o.rejFail,pre:key,
        raw:o.data.map(x=>Float32Array.from(x.subarray(0,Math.min(x.length,Math.round(60*o.fs)))))});prog('#prog2',++i/files.length);await tick()}
    preKey=key;prog('#prog2',null);computeAll();msg('#msg2','Selesai. Spektrum, fitur, statistik, dan model (Poin 3–7) juga sudah dihitung.')}
  catch(e){prog('#prog2',null);msg('#msg2','Terjadi galat: '+esc(e.message),true)}
  $('#run2').disabled=false}
$('#run2').addEventListener('click',processAll);
['ref','thr','line'].forEach(id=>$('#'+id).addEventListener('change',()=>renderP2()));
function rejStats(){const g=n=>files.filter(f=>f.group===n&&f.nSeg).map(f=>1-f.nKeep/f.nSeg);const h=g('Sehat'),d=g('Depresi');return {h,d,t:h.length>1&&d.length>1?ttest(h,d):null,mw:h.length>1&&d.length>1?mannw(h,d):null}}
function renderP2(){
  if(!files.length){$('#o2').innerHTML=lock('Belum ada data. Muat file EDF di Poin 1.','#p1-10','Ke Poin 1');return}
  const P=preSettings(),stale=preKey!=null&&keyOf(P)!==preKey;
  if(!processed()){$('#o2').innerHTML=lock(`${files.length} rekaman siap. Klik <b>Jalankan pembersihan</b>.`);return}
  const rs=rejStats(),ln=g=>files.filter(f=>f.group===g&&f.lines.length).length,theta=g=>files.filter(f=>f.group===g&&f.lines.some(l=>l.f>=4&&l.f<8)).length,fail=files.filter(f=>f.rejFail).length,tot=files.reduce((s,f)=>s+f.nSeg,0),keep=files.reduce((s,f)=>s+f.nKeep,0);
  const fixed=preKey.endsWith('|1'),thr=+preKey.split('|')[1],ref=preKey.split('|')[0];
  const opts=files.map((f,i)=>`<option value="${i}">${esc(f.name)}${f.lines.length?' · derau':''}${f.nKeep<f.nSeg?` · ${f.nSeg-f.nKeep} ditolak`:''}</option>`).join('');
  const sel=Math.max(0,files.findIndex(f=>f.lines.length&&f.nKeep<f.nSeg));
  $('#o2').innerHTML=(stale?`<p class="msg err">Pengaturan sudah diubah tetapi belum dijalankan; hasil di bawah masih memakai pengaturan lama.</p>`:'')+
  `<p class="small mute" style="margin-top:0">Pengaturan yang dipakai: referensi ${ref==='car'?'CAR':'asli (LE)'} · ambang θ = ${thr?thr+' µV':'mati'} · derau pita sempit ${fixed?'diinterpolasi':'<b class="D">dibiarkan</b>'}.</p>
   <div class="kv"><div><b>${pct1(keep/tot)}</b><span>potongan diterima (${num(keep)} dari ${num(tot)})</span></div>
   <div><b><span class="H">${pct1(mean(rs.h))}</span> · <span class="D">${pct1(mean(rs.d))}</span></b><span>laju penolakan rerata sehat · MDD</span></div>
   <div><b><span class="H">${ln('Sehat')}</span> · <span class="D">${ln('Depresi')}</span></b><span>rekaman berderau pita sempit sehat · MDD</span></div>
   <div><b><span class="H">${theta('Sehat')}</span> · <span class="D">${theta('Depresi')}</span></b><span>… dengan derau di pita theta 4–8 Hz</span></div>
   ${fail?`<div><b class="D">${fail}</b><span>rekaman “terlalu kotor” (&lt; 3 potongan lolos)</span></div>`:''}</div>
   <h4>Hitungan untuk satu rekaman</h4>
   <div class="ctl noprint"><label class="grow">Rekaman<select id="p2Sel">${opts}</select></label></div>
   <div id="p2Calc"></div>
   <h4>Sinyal mentah (60 detik pertama)</h4>
   <div class="fig raw" id="rawFig" style="height:420px"><svg></svg></div>
   <label class="small mute noprint" style="display:grid;gap:4px;margin-top:6px">Mulai detik ke-<b id="rawT">0</b><input type="range" min="0" max="50" value="0" step="1" id="rawRange" aria-label="Geser jendela sinyal"></label>
   <p class="cap">Gambar 2.1. Setiap baris satu kanal, 10 detik per tampilan; latar merah muda = potongan yang ditolak menurut (2.4); garis tegak merah di kanan = skala 50 µV.</p>
   <h4>Spektrum resolusi tinggi dan deteksi derau</h4>
   <div class="fig box" id="lnFig" style="min-height:300px"><svg></svg></div>
   <p class="cap">Gambar 2.2. P̄(f) rata-rata semua kanal dengan L<sub>h</sub> = 2048 (Δf = 0,125 Hz) dari 60 detik pertama, skala log. Garis putus-putus magenta = frekuensi yang terdeteksi sebagai derau pita sempit (dari seluruh rekaman) menurut (2.6).</p>
   <h4>Rincian per rekaman</h4>
   <div class="tbl-wrap"><table><thead><tr><th>File</th><th>Kelompok</th><th class="n">K</th><th class="n">K<sub>pakai</sub></th><th class="n">r</th><th>Derau pita sempit: f<sub>0</sub> (rasio)</th></tr></thead><tbody>
   ${files.map(f=>`<tr><td>${esc(f.name)}</td><td class="${f.group==='Sehat'?'H':f.group==='Depresi'?'D':''}">${f.group}</td><td class="n">${f.nSeg}</td><td class="n">${f.nKeep}</td><td class="n"${f.nKeep<0.5*f.nSeg?' style="color:var(--d)"':''}>${pct1(1-f.nKeep/f.nSeg)}${f.rejFail?' *':''}</td><td class="small"${f.lines.length?' style="color:var(--d)"':''}>${f.lines.length?f.lines.map(l=>fmt(l.f,3)+' Hz ('+fmt(l.r,0)+'×)').join(', '):'–'}</td></tr>`).join('')}
   </tbody></table></div>
   <h4>Kendali mutu antarkelompok</h4>
   ${rs.t?`<div class="calc">laju penolakan r<sub>s</sub>:  sehat ${pct1(mean(rs.h))} ± ${pct1(sd(rs.h))} (n = ${rs.h.length})   MDD ${pct1(mean(rs.d))} ± ${pct1(sd(rs.d))} (n = ${rs.d.length})
uji-t Welch (5.2–5.4): t = ${fmt(rs.t.t,3)}, ν = ${fmt(rs.t.df,1)}, p = ${fp(rs.t.p)}      Mann–Whitney (5.6–5.7): p = ${fp(rs.mw.p)}
rekaman berderau: sehat ${ln('Sehat')}/${cnt('Sehat')} (${pct0(ln('Sehat')/cnt('Sehat'))}), MDD ${ln('Depresi')}/${cnt('Depresi')} (${pct0(ln('Depresi')/cnt('Depresi'))})</div>`:''}
   <h4>Interpretasi</h4>${p2Concl()}`;
  $('#p2Sel').value=sel;drawP2()}
function p2Concl(){const rs=rejStats(),ln=g=>files.filter(f=>f.group===g&&f.lines.length).length,theta=g=>files.filter(f=>f.group===g&&f.lines.some(l=>l.f>=4&&l.f<8)).length,fixed=preKey.endsWith('|1'),thr=+preKey.split('|')[1];
  return `<p>${thr>0?`Dengan θ = ${thr} µV, rerata laju penolakan <span class="H">${pct1(mean(rs.h))}</span> (sehat) dan <span class="D">${pct1(mean(rs.d))}</span> (MDD). ${rs.t&&rs.t.p<0.05?`<b class="D">Perbedaannya bermakna (p ${fp(rs.t.p)})</b>: kualitas data kedua kelompok tidak setara dan harus dibahas sebagai perancu.`:`Perbedaannya tidak bermakna (p ${rs.t?fp(rs.t.p):'–'}); dari sisi artefak transien kualitas kedua kelompok setara.`}`:'Penolakan potongan dimatikan; spektrum memuat semua artefak transien.'}</p>
   <p>Derau pita sempit terdeteksi pada <span class="H">${ln('Sehat')} rekaman sehat</span> dan <span class="D">${ln('Depresi')} rekaman MDD</span>; yang jatuh di pita theta: <span class="H">${theta('Sehat')}</span> vs <span class="D">${theta('Depresi')}</span>. ${theta('Sehat')+theta('Depresi')>0?(fixed?'Semua garis diinterpolasi (2.7), sehingga tidak terhitung sebagai daya theta.':`<b class="D">Garis dibiarkan</b>: karena timpang antarkelompok, daya theta salah satu kelompok akan meningkat semu. Konfigurasi ini hanya untuk analisis sensitivitas (Poin 7).`):''}</p>`}
function drawP2(){const i=+$('#p2Sel').value,f=files[i];if(!f||!f.raw)return;const N=Math.round(f.dur*f.fs),L=f.L;
  $('#p2Calc').innerHTML=`<div class="calc"><span class="c">(2.2)</span> N = ${fmt(f.dur,0)} detik × ${fmt(f.fs,0)} Hz = ${num(N)}      L = ${L} (${fmt(L/f.fs,0)} detik)      L/2 = ${L/2}
       K = ⌊(${num(N)} − ${L}) / ${L/2}⌋ + 1 = <b>${f.nSeg}</b>      s<sub>k</sub> = 0, ${L/2}, ${L}, ${3*L/2}, …, ${num((f.nSeg-1)*L/2)}
<span class="c">(2.4)</span> K<sub>pakai</sub> = ${f.nKeep}      r = 1 − ${f.nKeep}/${f.nSeg} = <b>${pct1(1-f.nKeep/f.nSeg)}</b>${f.bad.length?`      potongan ditolak mulai detik: ${f.bad.slice(0,12).map(s=>fmt(s/f.fs,0)).join(', ')}${f.bad.length>12?', …':''}`:''}
<span class="c">(2.6)</span> derau pita sempit: ${f.lines.length?f.lines.map(l=>`f<sub>0</sub> = ${fmt(l.f,3)} Hz, r = ${fmt(l.r,1)}`).join(';  '):'tidak ada'}${f.lines.length?`
<span class="c">(2.7)</span> ${f.lineFix?'diinterpolasi pada spektrum Welch: '+f.lines.map(l=>`bin ${fmt(Math.floor((l.f-1.5)/0.5)*0.5,1)}–${fmt(Math.ceil((l.f+1.5)/0.5)*0.5,1)} Hz sebagai jangkar`).join('; '):'dibiarkan'}`:''}</div>`;
  const rg=$('#rawRange');rg.max=Math.max(0,Math.floor(f.raw[0].length/f.fs-10));rg.value=0;$('#rawT').textContent=0;let st=0;$('#rawFig').style.height=Math.max(320,f.ch.length*20+40)+'px';
  const redraw=rawFig(freshSvg('rawFig'),f,()=>st);rg.oninput=()=>{st=+rg.value;$('#rawT').textContent=st;redraw()};
  /* spektrum resolusi tinggi dari 60 detik pertama */
  let Lh=1;while(Lh<8*f.fs)Lh<<=1;const n=f.raw[0].length;let pts=[];
  if(Lh<=n){const S=f.raw.map(x=>welch(x,f.fs,Lh)),df=S[0].df,nb=S[0].P.length;for(let k=0;k<nb;k++){const fr=k*df;if(fr<1||fr>46)continue;let v=0;S.forEach(s=>v+=s.P[k]/S.length);pts.push([fr,Math.log10(v)])}}
  const ys=pts.map(p=>p[1]);plot(freshSvg('lnFig'),()=>pts.length?{x0:1,x1:46,y0:Math.floor(Math.min(...ys)),y1:Math.ceil(Math.max(...ys)),xt:[5,10,15,20,25,30,35,40,45],xl:'Hz',yl:'µV²/Hz',yt:logTicks(Math.floor(Math.min(...ys)),Math.ceil(Math.max(...ys))),yf:logFmt,
    bands:[[4,8,'--th','theta'],[8,13,'--al','alpha']],vlines:f.lines.map(l=>[l.f,'--d',fmt(l.f,2)]),series:[{pts,c:'--ink',w:1.1}]}:null)}
$('#o2').addEventListener('change',e=>{if(e.target.id==='p2Sel')drawP2()});

/* =====================================================================
   POIN 3 — SPEKTRUM
   ===================================================================== */
const grpSpec=L=>{if(!L.length)return null;const n=Math.min(...L.map(x=>x.spec.length));const out=[];for(let i=0;i<n;i++){const v=L.map(x=>Math.log10(x.spec[i][1]));out.push([L[0].spec[i][0],mean(v),L.length>1?sd(v)/Math.sqrt(L.length):0])}return out};
const bandMean=(g,a,b)=>mean(g.filter(p=>p[0]>=a&&p[0]<b).map(p=>p[1]));
function renderP3(){
  if(!R){$('#o3').innerHTML=lock('Spektrum dihitung setelah pembersihan. Jalankan Poin 2.','#p2-10','Ke Poin 2');return}
  const B=R.band,cmp=R.comp,gh=cmp?grpSpec(R.H):null,gd=cmp?grpSpec(R.D):null,opts=R.subj.map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  const rat=(a,b)=>Math.pow(10,bandMean(gd,a,b)-bandMean(gh,a,b)),P=R.pre;
  const bandRows=[['1–4 Hz (delta)',1,4],[`${fmt(B.t1,1)}–${fmt(B.t2,1)} Hz (theta)`,B.t1,B.t2],[`${fmt(B.a1,1)}–${fmt(B.a2,1)} Hz (alpha)`,B.a1,B.a2],['13–30 Hz (beta)',13,30]];
  $('#o3').innerHTML=`${cmp?`<h4>Spektrum rerata kelompok (3.8)</h4><div class="fig box" id="psd" style="min-height:340px"><svg></svg></div>
   <p class="cap">Gambar 3.1. Rerata log<sub>10</sub> PSD (rata-rata 19 kanal) ± 1 SE per kelompok, 1–30 Hz. Sumbu tegak logaritmik.</p>
   <div class="scroll"><table class="small"><thead><tr><th>Rentang</th><th class="n">rasio rerata geometrik MDD/sehat</th></tr></thead><tbody>${bandRows.map(([l,a,b])=>`<tr><td>${l}</td><td class="n">×${fmt(rat(a,b),2)}</td></tr>`).join('')}<tr><td>1–2 Hz</td><td class="n">×${fmt(rat(1,2),2)}</td></tr></tbody></table></div>`:''}
   <h4>Welch dari dekat: satu potongan lawan rata-rata (3.2–3.6)</h4>
   <div class="ctl noprint"><label class="grow">Rekaman<select id="waSel">${opts}</select></label><label>Kanal<select id="waCh"></select></label><label class="grow">Potongan ke-<b id="waN">1</b> (60 detik pertama)<input type="range" id="waSeg" min="0" max="58" step="1" value="0"></label></div>
   <div class="g3"><div><div class="fig sm box" id="waA"><svg></svg></div><p class="cap">a · x[n] − x̄ (hitam) dan w[n] berskala (biru)</p></div><div><div class="fig sm box" id="waB"><svg></svg></div><p class="cap">b · w[n]·(x[n] − x̄)</p></div><div><div class="fig sm box" id="waC"><svg></svg></div><p class="cap">c · periodogram satu potongan (abu-abu) vs Welch (hitam)</p></div></div>
   <div id="waOut"></div>
   <h4>Spektrum satu subjek terhadap rerata kelompok</h4>
   <div class="ctl noprint"><label class="grow">Rekaman<select id="specSel">${opts}</select></label></div>
   <div class="fig box" id="spec1" style="min-height:300px"><svg></svg></div>
   <p class="cap">Gambar 3.2. P̄<sub>s</sub>(f) subjek terpilih (hitam) dibanding rerata geometrik kelompok sehat (hijau-biru) dan MDD (magenta).</p>
   ${cmp&&P.lfT?`<h4>Indeks frekuensi rendah LF (3.9)</h4>
   <div class="g2"><div class="fig sm box" id="lfFig" style="min-height:240px"><svg></svg></div><div>
   <div class="calc">LF = log<sub>10</sub>[P̄(1 Hz)/P̄(3 Hz)]
sehat: rerata ${fmt(P.lfM[0],2)}, negatif pada ${R.H.filter(s=>s.lf<0).length}/${R.H.length}
MDD:   rerata ${fmt(P.lfM[1],2)}, negatif pada ${R.D.filter(s=>s.lf<0).length}/${R.D.length}
Mann–Whitney: U = ${fmt(P.lfT.U,1)}, p = ${fp(P.lfT.p)}, r<sub>rb</sub> = ${fmt(P.lfT.rb,2)}</div>
   <p class="small">${P.lfT.p<0.01?`<b class="D">Bentuk spektrum di bawah 3 Hz berbeda sangat kuat antarkelompok.</b> Pemisahan sebesar ini pada frekuensi yang terutama ditentukan filter lolos-tinggi menunjukkan perbedaan pengaturan instrumen. Konsekuensinya dibahas di <a href="#p7-4">Poin 7.4</a>.`:'Bentuk spektrum di bawah 3 Hz tidak berbeda bermakna antarkelompok.'}</p></div></div>`:''}
   <h4>Interpretasi</h4>${cmp?`<p>Rerata geometrik spektrum MDD terhadap sehat: theta ×${fmt(rat(B.t1,B.t2),2)}, alpha ×${fmt(rat(B.a1,B.a2),2)}, beta ×${fmt(rat(13,30),2)}, 1–2 Hz ×${fmt(rat(1,2),2)}. Kedua kelompok menunjukkan puncak alpha posterior yang khas EEG mata tertutup; pita kesalahan (± SE) theta dan alpha saling tumpang-tindih. Perbedaan terbesar justru berada di bawah 3 Hz, wilayah yang paling dipengaruhi filter instrumen. Uji formal per fitur dilakukan di Poin 5.</p>`:'<p>Perbandingan kelompok memerlukan minimal 2 rekaman per kelompok.</p>'}`;
  if(cmp)psdFig(R);waInit();drawSpec();
  if(cmp&&P.lfT)stripFig($('#lfFig svg'),{k:'lf'},R)}
function drawSpec(){const sel=$('#specSel');if(!sel)return;const s=R.subj[+sel.value],B=R.band,gh=R.comp?grpSpec(R.H):null,gd=R.comp?grpSpec(R.D):null;
  const me=s.spec.map(p=>[p[0],Math.log10(p[1])]),all=[...me,...(gh||[]),...(gd||[])].map(p=>p[1]),y0=Math.floor(Math.min(...all)),y1=Math.ceil(Math.max(...all));
  plot(freshSvg('spec1'),()=>({x0:1,x1:30,y0,y1,xt:[5,10,15,20,25,30],xl:'Hz',yl:'µV²/Hz',yt:logTicks(y0,y1),yf:logFmt,bands:[[B.t1,B.t2,'--th','theta'],[B.a1,B.a2,'--al','alpha']],
    series:[...(gh?[{pts:gh,c:'--h',w:1.6,da:'5 3'},{pts:gd,c:'--d',w:1.6,da:'5 3'}]:[]),{pts:me,c:'--ink',w:2}],legend:[['--ink',esc(s.name.replace(/\s+/g,' ').slice(0,22)),2],...(gh?[['--h','rerata sehat',1.6],['--d','rerata MDD',1.6]]:[])],lw:160}))}
function waFile(){const sel=$('#waSel');if(!sel)return null;const sj=R.subj[+sel.value];return sj?files.find(x=>x.name===sj.name):null}
function waData(){const f=waFile();if(!f||!f.raw||!f.S)return null;const c=Math.max(0,+$('#waCh').value||0),L=f.L,fs=f.fs,x=f.raw[c],jm=Math.max(0,Math.floor((x.length-L)/(L/2))),j=Math.min(jm,+$('#waSeg').value||0),s0=j*L/2;
  let m=0;for(let i=0;i<L;i++)m+=x[s0+i];m/=L;const seg=[],win=[],hw=[];let mx=1,U=0,v2=0;for(let i=0;i<L;i++){const v=x[s0+i]-m;if(Math.abs(v)>mx)mx=Math.abs(v);v2+=v*v}
  for(let i=0;i<L;i++){const w=0.5-0.5*Math.cos(2*Math.PI*i/L),v=x[s0+i]-m;U+=w*w;seg.push([i/fs,v]);win.push([i/fs,v*w]);hw.push([i/fs,mx*w])}
  /* Parseval untuk 60 detik pertama: varians vs luas PSD Welch */
  let xm=0;for(const v of x)xm+=v;xm/=x.length;let vr=0;for(const v of x)vr+=(v-xm)**2;vr/=x.length;const W60=welch(x,fs,L);let area=0;W60.P.forEach(p=>area+=p*W60.df);
  return {f,c,j,jm,s0,L,fs,seg,win,hw,mx,U,v2:v2/L,one:welch(x,fs,L,[s0]),avg:f.S[c],bad:f.bad.includes(s0),vr,area,K60:jm+1}}
let waDraw=[];
function waInit(){const f=waFile();if(!f||!$('#waCh'))return;const ch=$('#waCh'),o1=f.ch.findIndex(c=>/^O1$/i.test(c));ch.innerHTML=f.ch.map((c,i)=>`<option value="${i}">${esc(c)}</option>`).join('');ch.value=o1>=0?o1:0;
  const sg=$('#waSeg');sg.max=Math.max(0,Math.floor((f.raw[0].length-f.L)/(f.L/2)));sg.value=0;
  const tk=m=>niceTicks(-m,m,4),xt=[0,.5,1,1.5,2],xf=v=>fmt(v,1);
  waDraw=[plot(freshSvg('waA'),()=>{const d=waData();if(!d)return null;const m=d.mx*1.1;return {x0:0,x1:d.L/d.fs,y0:-m,y1:m,xt,xf,xl:'detik',yl:'µV',yt:tk(m),series:[{pts:d.hw,c:'--acc',w:2},{pts:d.seg,c:'--ink',w:1}]}}),
    plot(freshSvg('waB'),()=>{const d=waData();if(!d)return null;const m=d.mx*1.1;return {x0:0,x1:d.L/d.fs,y0:-m,y1:m,xt,xf,xl:'detik',yl:'µV',yt:tk(m),series:[{pts:d.win,c:'--ink',w:1}]}}),
    plot(freshSvg('waC'),()=>{const d=waData();if(!d)return null;const B=R.band,sp=S=>{const p=[];for(let k=0;k<S.P.length;k++){const fr=k*S.df;if(fr>=1&&fr<=30&&S.P[k]>0)p.push([fr,Math.log10(S.P[k])])}return p},a=sp(d.one),b=sp(d.avg),all=[...a,...b].map(p=>p[1]),y0=Math.floor(Math.min(...all)),y1=Math.ceil(Math.max(...all));
      return {x0:1,x1:30,y0,y1,xt:[5,10,15,20,25,30],xl:'Hz',yl:'µV²/Hz',yt:logTicks(y0,y1),yf:logFmt,bands:[[B.t1,B.t2,'--th'],[B.a1,B.a2,'--al']],series:[{pts:a,c:'--mute',w:1},{pts:b,c:'--ink',w:2.2}]}})];
  waUpd()}
function waUpd(){const d=waData();if(!d)return;$('#waN').textContent=d.j+1;const B=R.band,k10=Math.round(10/d.one.df);
  $('#waOut').innerHTML=`<div class="calc">${esc(d.f.name)} · kanal ${esc(d.f.ch[d.c])} · potongan ke-${d.j+1}: detik ${fmt(d.s0/d.fs,0)}–${fmt((d.s0+d.L)/d.fs,0)}  ${d.bad?'<b class="D">(ditolak di Poin 2)</b>':'<span class="c">(diterima)</span>'}
<span class="c">(3.4)</span> U = Σ w[n]² = ${fmt(d.U,2)}  (= 3L/8 = ${fmt(3*d.L/8,0)})      max |x − x̄| = ${fmt(d.mx,1)} µV
<span class="c">(3.5)</span> P̂(10 Hz) satu potongan = ${fmt(d.one.P[k10],3)} µV²/Hz      <span class="c">(3.6)</span> Welch rerata ${d.f.nKeep} potongan = <b>${fmt(d.avg.P[k10],3)} µV²/Hz</b>      rasio = ${fmt(d.one.P[k10]/d.avg.P[k10],2)}
<span class="c">(4.1)</span> daya alpha: potongan ini ${fmt(bandP(d.one,B.a1,B.a2),2)} µV²   Welch ${fmt(bandP(d.avg,B.a1,B.a2),2)} µV²      daya theta: ${fmt(bandP(d.one,B.t1,B.t2),2)} vs ${fmt(bandP(d.avg,B.t1,B.t2),2)} µV²
<span class="c">(3.7)</span> Parseval, 60 detik pertama kanal ini: varians = ${fmt(d.vr,2)} µV²   Σ P(f<sub>k</sub>)·Δf (Welch ${d.K60} potongan) = ${fmt(d.area,2)} µV²   rasio ${fmt(d.area/d.vr,3)}</div>`;
  waDraw.forEach(fn=>fn())}
$('#o3').addEventListener('change',e=>{if(e.target.id==='specSel')drawSpec();if(e.target.id==='waSel')waInit();if(e.target.id==='waCh')waUpd()});
$('#o3').addEventListener('input',e=>{if(e.target.id==='waSeg')waUpd()});

/* =====================================================================
   POIN 4 — FITUR
   ===================================================================== */
$('#run4').addEventListener('click',()=>{try{computeAll();msg('#msg4','Fitur, statistik, dan model dihitung ulang dengan batas pita baru.')}catch(e){msg('#msg4',esc(e.message),true)}});
const FKEYS=[['thRel','θ rel (%)',1],['alRel','α rel (%)',1],['thAbs','θ abs (µV²)',2],['alAbs','α abs (µV²)',2],['tar','θ/α',3],['faa','FAA',3],['paf','PAF (Hz)',2],['cog','CoG (Hz)',2]];
function renderP4(){
  if(!R){$('#o4').innerHTML=lock('Fitur dihitung dari spektrum. Jalankan Poin 2.','#p2-10','Ke Poin 2');return}
  const B=R.band,opts=R.subj.map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  $('#o4').innerHTML=`<p class="small mute" style="margin-top:0">Batas yang dipakai: theta [${fmt(B.t1,1)}, ${fmt(B.t2,1)}) · alpha [${fmt(B.a1,1)}, ${fmt(B.a2,1)}) · total [${fmt(B.o1,1)}, ${fmt(B.o2,1)}) Hz.</p>
   <h4>Hitungan lengkap untuk satu subjek</h4>
   <div class="ctl noprint"><label class="grow">Rekaman<select id="p4Sel">${opts}</select></label></div>
   <div id="p4Work"></div>
   <h4>Matriks fitur (${R.subj.length} subjek × 8 fitur)</h4>
   <div class="tbl-wrap"><table><thead><tr><th>Subjek</th><th>Kelompok</th>${FKEYS.map(f=>`<th class="n">${f[1]}</th>`).join('')}</tr></thead><tbody>
   ${R.subj.map(s=>`<tr><td>${esc(s.name)}</td><td class="${s.group==='Sehat'?'H':s.group==='Depresi'?'D':''}">${s.group}</td>${FKEYS.map(([k,,d])=>`<td class="n">${fmt(s[k],d)}</td>`).join('')}</tr>`).join('')}
   </tbody></table></div>
   <div class="row noprint" style="justify-content:flex-start"><button class="btn ghost" id="csv" type="button">Unduh matriks fitur (CSV)</button></div>
   <h4>Interpretasi</h4><p>Setiap baris kini satu subjek dan setiap kolom satu variabel dependen; inilah satu-satunya data yang masuk ke uji statistik (Poin 5) dan model (Poin 6). ${R.comp?(()=>{const pm=k=>[mean(R.H.map(s=>s[k]).filter(Number.isFinite)),mean(R.D.map(s=>s[k]).filter(Number.isFinite))];const a=pm('alRel'),t=pm('thRel'),f=pm('faa'),p=pm('paf');
     return `Rerata sehat → MDD: theta relatif ${fmt(t[0],1)}% → ${fmt(t[1],1)}%, alpha relatif ${fmt(a[0],1)}% → ${fmt(a[1],1)}%, FAA ${fmt(f[0],3)} → ${fmt(f[1],3)}, PAF ${fmt(p[0],2)} → ${fmt(p[1],2)} Hz. PAF tak terdefinisi pada ${R.subj.filter(s=>!Number.isFinite(s.paf)).length} subjek.`})():''}</p>`;
  drawWork()}
function drawWork(){const sel=$('#p4Sel');if(!sel)return;const s=R.subj[+sel.value],f=files.find(x=>x.name===s.name),B=R.band;if(!f)return;
  const S=f.S,df=S[0].df,ch=f.ch,o1=Math.max(0,ch.findIndex(c=>/^O1$/i.test(c))),bins=(a,b)=>{const o=[];for(let k=0;k<S[o1].P.length;k++){const fr=k*df;if(fr>=a&&fr<b)o.push(k)}return o};
  const tb=bins(B.t1,B.t2),ab=bins(B.a1,B.a2),ob=bins(B.o1,B.o2),P=S[o1].P,sum=L=>L.reduce((a,k)=>a+P[k],0);
  const rows=ch.map(c=>{const v=s.per[c.toUpperCase()];return {c,...v}});
  /* PAF: ulangi langkah featurize untuk ditampilkan */
  let post=ch.map((c,k)=>/^(O|P|PO)/i.test(c)?k:-1).filter(k=>k>=0);if(!post.length)post=ch.map((_,k)=>k);
  const ap=b=>mean(post.map(k=>S[k].P[b])),b0=Math.ceil(7/df),b1=Math.floor(13/df);let bi=-1,bv=-1,sw=0,sp=0;for(let b=b0;b<=b1;b++){const v=ap(b);if(v>bv){bv=v;bi=b}sw+=v;sp+=v*b*df}
  const pa=bi>b0&&bi<b1?ap(bi-1):NaN,pc=bi>b0&&bi<b1?ap(bi+1):NaN,den=pa-2*bv+pc,dl=den<0?0.5*(pa-pc)/den:0;
  const g=n=>s.per[n];
  $('#p4Work').innerHTML=`<div class="calc"><span class="c">(4.1) kanal ${esc(ch[o1])}, Δf = ${fmt(df,2)} Hz</span>
θ: f<sub>k</sub> = ${tb.map(k=>fmt(k*df,1)).join(', ')} Hz  →  Σ P = ${fmt(sum(tb),3)} µV²/Hz  × ${fmt(df,1)} = <b>${fmt(sum(tb)*df,3)} µV²</b>
α: f<sub>k</sub> = ${fmt(ab[0]*df,1)} … ${fmt(ab[ab.length-1]*df,1)} Hz (${ab.length} bin)  →  Σ P × Δf = <b>${fmt(sum(ab)*df,3)} µV²</b>
total: ${ob.length} bin [${fmt(B.o1,1)}, ${fmt(B.o2,1)})  →  <b>${fmt(sum(ob)*df,3)} µV²</b>
<span class="c">(4.2)</span> θ<sub>rel</sub> = 100 × ${fmt(sum(tb)*df,3)} / ${fmt(sum(ob)*df,3)} = <b>${fmt(100*sum(tb)/sum(ob),2)}%</b>      α<sub>rel</sub> = <b>${fmt(100*sum(ab)/sum(ob),2)}%</b></div>
  <div class="tbl-wrap" style="max-height:340px"><table class="small"><thead><tr><th>Kanal</th><th>Area</th><th class="n">θ (µV²)</th><th class="n">α (µV²)</th><th class="n">θ%</th><th class="n">α%</th></tr></thead><tbody>
  ${rows.map(r=>`<tr${r.r==='Fp'?' style="opacity:.55"':''}><td>${esc(r.c)}</td><td>${r.r==='Fp'?'Fp (dikecualikan)':({F:'frontal',C:'sentral',P:'parietal',O:'oksipital'})[r.r]||'–'}</td><td class="n">${fmt(r.th,2)}</td><td class="n">${fmt(r.al,2)}</td><td class="n">${fmt(r.thRel,1)}</td><td class="n">${fmt(r.alRel,1)}</td></tr>`).join('')}</tbody></table></div>
  <div class="calc"><span class="c">(4.3)</span> rata-rata ${rows.filter(r=>r.r!=='Fp').length} kanal: θ<sub>rel</sub> = <b>${fmt(s.thRel,2)}%</b>   α<sub>rel</sub> = <b>${fmt(s.alRel,2)}%</b>   θ<sub>abs</sub> = ${fmt(s.thAbs,3)} µV²   α<sub>abs</sub> = ${fmt(s.alAbs,3)} µV²
       area F/C/P/O θ%: ${['F','C','P','O'].map(r=>fmt(s['thRel_'+r],1)).join(' / ')}    α%: ${['F','C','P','O'].map(r=>fmt(s['alRel_'+r],1)).join(' / ')}
<span class="c">(4.4)</span> TAR = ${fmt(s.thAbs,3)} / ${fmt(s.alAbs,3)} = <b>${fmt(s.tar,3)}</b>      ln TAR = ${fmt(s.ltar,3)}
<span class="c">(4.5)</span> FAA = ln α<sub>F4</sub> − ln α<sub>F3</sub> = ln ${g('F4')?fmt(g('F4').al,3):'–'} − ln ${g('F3')?fmt(g('F3').al,3):'–'} = ${g('F4')?fmt(Math.log(g('F4').al),4):'–'} − ${g('F3')?fmt(Math.log(g('F3').al),4):'–'} = <b>${fmt(s.faa,4)}</b>   ${s.faa>0?'(alpha kanan > kiri)':'(alpha kiri ≥ kanan)'}
<span class="c">(4.6)</span> kanal posterior: ${post.map(k=>esc(ch[k])).join(', ')}; bin maksimum 7–13 Hz: k* = ${bi} (${fmt(bi*df,1)} Hz), P = ${fmt(bv,3)}
       ${Number.isFinite(s.paf)?`P<sub>k*−1</sub> = ${fmt(pa,3)}, P<sub>k*+1</sub> = ${fmt(pc,3)} → δ = ½·(${fmt(pa,3)} − ${fmt(pc,3)}) / (${fmt(pa,3)} − 2·${fmt(bv,3)} + ${fmt(pc,3)}) = ${fmt(dl,3)}
       PAF = (${bi} + ${fmt(dl,3)}) × ${fmt(df,1)} = <b>${fmt(s.paf,3)} Hz</b>`:'maksimum berada di tepi rentang → <b>PAF tidak terdefinisi</b>'}
<span class="c">(4.7)</span> CoG = Σ f·P / Σ P = ${fmt(sp,3)} / ${fmt(sw,3)} = <b>${fmt(s.cog,3)} Hz</b></div>`}
$('#o4').addEventListener('change',e=>{if(e.target.id==='p4Sel')drawWork()});
$('#o4').addEventListener('click',e=>{if(e.target.id!=='csv')return;const head=['file','kelompok',...FKEYS.map(f=>f[0]),'thRel_F','thRel_C','thRel_P','thRel_O','alRel_F','alRel_C','alRel_P','alRel_O','lf'];
  const rows=R.subj.map(s=>[s.name,s.group,...FKEYS.map(f=>s[f[0]]),...['F','C','P','O'].map(r=>s['thRel_'+r]),...['F','C','P','O'].map(r=>s['alRel_'+r]),s.lf].map(v=>typeof v==='number'?(Number.isFinite(v)?v.toPrecision(7):''):'"'+String(v).replace(/"/g,'""')+'"').join(','));
  const a=document.createElement('a');a.href=URL.createObjectURL(new Blob([head.join(',')+'\n'+rows.join('\n')],{type:'text/csv'}));a.download='fitur_eeg_alpha_theta.csv';a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1000)});

/* =====================================================================
   POIN 5 — PERBANDINGAN KELOMPOK
   ===================================================================== */
function tParts(s){const T=s.tr==='ln'?(v=>v.filter(x=>x>0).map(Math.log)):(v=>v);
  const a=T(R.H.map(x=>x[s.k]).filter(Number.isFinite)),b=T(R.D.map(x=>x[s.k]).filter(Number.isFinite));
  const na=a.length,nb=b.length,ma=mean(a),mb=mean(b),sa=sd(a),sb=sd(b),va=sa*sa/na,vb=sb*sb/nb,se=Math.sqrt(va+vb),sp=Math.sqrt(((na-1)*sa*sa+(nb-1)*sb*sb)/(na+nb-2)),tc=tinv(0.05,s.df);
  return {na,nb,ma,mb,sa,sb,va,vb,se,sp,tc}}
function mwParts(a,b){const n1=a.length,n2=b.length,n=n1+n2,v=[...a.map(x=>[x,0]),...b.map(x=>[x,1])].sort((x,y)=>x[0]-y[0]);let R1=0,tie=0;
  for(let i=0;i<n;){let j=i;while(j+1<n&&v[j+1][0]===v[i][0])j++;const r=(i+j)/2+1,t=j-i+1;tie+=t*t*t-t;for(let k=i;k<=j;k++)if(v[k][1]===0)R1+=r;i=j+1}
  const U=R1-n1*(n1+1)/2,mu=n1*n2/2,sg=Math.sqrt(n1*n2/12*((n+1)-tie/(n*(n-1))));return {n1,n2,n,R1,U,mu,sg,z:(Math.abs(U-mu)-0.5)/sg}}
const effTxt=s=>s.tr==='ln'?`×${fmt(Math.exp(s.diff),2)} [${fmt(Math.exp(s.lo),2)}; ${fmt(Math.exp(s.hi),2)}]`:`${s.diff>0?'+':''}${fmt(s.diff,s.dp+1)} [${fmt(s.lo,s.dp+1)}; ${fmt(s.hi,s.dp+1)}]`;
function fdrRows(){const m=R.stats.length,o=R.stats.map((s,i)=>[s.p,i]).sort((a,b)=>a[0]-b[0]);return o.map(([p,i],r)=>({s:R.stats[i],rank:r+1,raw:p*m/(r+1)}))}
/* CI untuk Cohen's d (aproksimasi normal, Hedges & Olkin) */
const dCI=(d,n1,n2)=>{const se=Math.sqrt((n1+n2)/(n1*n2)+d*d/(2*(n1+n2)));return [d-1.96*se,d+1.96*se]};
function featCalc(s){const t=tParts(s),ln=s.tr==='ln',d=s.dp+1,F=x=>fmt(x,ln?4:d+1),rows=fdrRows(),me=rows.find(r=>r.s===s),m=rows.length,mw=mwParts(R.H.map(x=>x[s.k]).filter(Number.isFinite),R.D.map(x=>x[s.k]).filter(Number.isFinite)),dc=dCI(s.d,t.na,t.nb);
  return `<div class="calc">${ln?'<span class="c">skala uji: y = ln x (4.8)</span>\n':''}<span class="c">(5.1)</span> sehat: n = ${t.na}, x̄ = ${F(t.ma)}, s = ${F(t.sa)}      MDD: n = ${t.nb}, x̄ = ${F(t.mb)}, s = ${F(t.sb)}
<span class="c">(5.2)</span> SE<sub>Δ</sub> = √(${F(t.sb)}²/${t.nb} + ${F(t.sa)}²/${t.na}) = √(${fmt(t.vb,6)} + ${fmt(t.va,6)}) = ${fmt(t.se,5)}
       t = (${F(t.mb)} − ${F(t.ma)}) / ${fmt(t.se,5)} = <b>${fmt(s.t,3)}</b>
<span class="c">(5.3)</span> ν = (${fmt(t.vb,6)} + ${fmt(t.va,6)})² / [${fmt(t.vb,6)}²/${t.nb-1} + ${fmt(t.va,6)}²/${t.na-1}] = <b>${fmt(s.df,2)}</b>
<span class="c">(5.4)</span> p = 2·[1 − F<sub>t,${fmt(s.df,1)}</sub>(${fmt(Math.abs(s.t),3)})] = <b>${fp(s.p)}</b>
       95% CI = ${fmt(s.diff,4)} ± ${fmt(t.tc,3)} × ${fmt(t.se,5)} = [${fmt(s.lo,4)}; ${fmt(s.hi,4)}]${ln?`  → rasio ×${fmt(Math.exp(s.diff),3)} [${fmt(Math.exp(s.lo),3)}; ${fmt(Math.exp(s.hi),3)}]`:''}
<span class="c">(5.5)</span> s<sub>p</sub> = √[(${t.na-1}·${F(t.sa)}² + ${t.nb-1}·${F(t.sb)}²)/${t.na+t.nb-2}] = ${fmt(t.sp,4)}      d = ${fmt(s.diff,4)} / ${fmt(t.sp,4)} = <b>${fmt(s.d,3)}</b> (${dWord(s.d)}), 95% CI ≈ [${fmt(dc[0],2)}; ${fmt(dc[1],2)}]
<span class="c">(5.6)</span> R<sub>H</sub> = ${fmt(mw.R1,1)}   U<sub>H</sub> = ${fmt(mw.R1,1)} − ${mw.n1*(mw.n1+1)/2} = ${fmt(mw.U,1)}   μ<sub>U</sub> = ${fmt(mw.mu,1)}   σ<sub>U</sub> = ${fmt(mw.sg,3)}
<span class="c">(5.7)</span> z = (|${fmt(mw.U,1)} − ${fmt(mw.mu,1)}| − 0,5) / ${fmt(mw.sg,3)} = ${fmt(mw.z,3)}   p<sub>MW</sub> = <b>${fp(s.mwp)}</b>   r<sub>rb</sub> = 1 − 2·${fmt(mw.U,1)}/${mw.n1*mw.n2} = <b>${fmt(s.rb,3)}</b>
<span class="c">(5.8)</span> peringkat p = ${me.rank} dari ${m}: ${m}·${fp(s.p)}/${me.rank} = ${fmt(Math.min(1,me.raw),3)} → q = <b>${fp(s.q)}</b></div>`}
function featConcl(s){const sig=s.q<0.05,ln=s.tr==='ln',ciZero=ln?(Math.exp(s.lo)<=1&&Math.exp(s.hi)>=1):(s.lo<=0&&s.hi>=0),t=tParts(s),dc=dCI(s.d,t.na,t.nb);
  return `<p class="small">${ln?`Rerata geometrik MDD ${Math.exp(s.diff)>=1?fmt(100*(Math.exp(s.diff)-1),0)+'% lebih tinggi':fmt(100*(1-Math.exp(s.diff)),0)+'% lebih rendah'} daripada sehat`:`Selisih MDD − sehat ${s.diff>0?'+':''}${fmt(s.diff,s.dp+1)} ${s.u}`}; CI ${ciZero?'memuat':'tidak memuat'} nilai nol-efek. d = ${fmt(s.d,2)} (${dWord(s.d)}); CI d [${fmt(dc[0],2)}; ${fmt(dc[1],2)}] ${dc[1]<0.8&&dc[0]>-0.8?'menyingkirkan efek besar (|d| ≥ 0,8)':'belum menyingkirkan efek besar'}. q = ${fp(s.q)} → ${sig?'<b class="D">bermakna</b>':'tidak bermakna'}; Mann–Whitney ${(s.qmw<0.05)===sig?'sepakat':'<b class="D">tidak sepakat</b>'} (q<sub>MW</sub> = ${fp(s.qmw)}).</p>`}
function renderP5(){
  if(!R){$('#o5').innerHTML=lock('Belum ada fitur. Jalankan Poin 2.','#p2-10','Ke Poin 2');return}
  if(!R.comp){$('#o5').innerHTML=lock('Perlu minimal 2 rekaman sehat dan 2 rekaman MDD berlabel.','#p1-10','Ke Poin 1');return}
  const nSig=R.stats.filter(s=>s.q<0.05).length,big=[...R.stats].sort((a,b)=>Math.abs(b.d)-Math.abs(a.d))[0];
  const regs=['thRel','alRel'].flatMap(key=>REG.map(([r,l])=>{const a=R.H.map(s=>s[key+'_'+r]).filter(Number.isFinite),b=R.D.map(s=>s[key+'_'+r]).filter(Number.isFinite),t=ttest(a,b);return {key,r,l,a,b,...t}}));
  const qr=bh(regs.map(x=>x.p));regs.forEach((x,i)=>x.q=qr[i]);const se=a=>a.length>1?sd(a)/Math.sqrt(a.length):0;
  const chq=R.chan.flatMap(c=>[c.th.q,c.al.q]),nch=chq.filter(q=>q<0.05).length,nchp=R.chan.flatMap(c=>[c.th.p,c.al.p]).filter(p=>p<0.05).length;
  $('#o5').innerHTML=`<h4>Ringkasan delapan fitur utama</h4>
   <div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n H">Sehat (n=${R.H.length})</th><th class="n D">MDD (n=${R.D.length})</th><th class="n">Efek [95% CI]</th><th class="n">t</th><th class="n">ν</th><th class="n">p</th><th class="n">q</th><th class="n">d</th><th class="n">p<sub>MW</sub></th><th class="n">r<sub>rb</sub></th></tr></thead><tbody>
   ${R.stats.map(s=>`<tr><td>${s.l}${s.u?` <span class="mute">(${s.u})</span>`:''}${s.tr==='ln'?' <span class="mute">ln</span>':''}</td><td class="n">${s.tr==='ln'?'GM '+fmt(s.gh,s.dp):fmt(s.mh,s.dp)+' ± '+fmt(s.sh,s.dp)}</td><td class="n">${s.tr==='ln'?'GM '+fmt(s.gd,s.dp):fmt(s.md,s.dp)+' ± '+fmt(s.sdd,s.dp)}</td><td class="n">${effTxt(s)}</td><td class="n">${fmt(s.t,2)}</td><td class="n">${fmt(s.df,1)}</td><td class="n">${fp(s.p)}</td><td class="n"><b>${fp(s.q)}</b></td><td class="n">${fmt(s.d,2)}</td><td class="n">${fp(s.mwp)}</td><td class="n">${fmt(s.rb,2)}</td></tr>`).join('')}
   </tbody></table></div>
   <p class="cap">Tabel 5.1. Rerata ± SD (skala asli) atau rerata geometrik (GM, fitur ln). Efek = selisih MDD − sehat, atau rasio GM untuk fitur ln. q = FDR atas ${R.stats.length} fitur.</p>
   <h4>Setiap fitur: sebaran individu dan hitungan</h4>
   <div class="fcards">${R.stats.map((s,i)=>`<div class="fcard"><div class="fhd"><h5>${s.l}</h5>${pill(s.q<0.05?'yes':'no',s.q<0.05?'q &lt; 0,05':'tidak bermakna')}</div>
    <div class="nums"><span>d <b>${fmt(s.d,2)}</b></span><span>p <b>${fp(s.p)}</b></span><span>q <b>${fp(s.q)}</b></span></div>
    <div class="fig" id="st${i}"><svg></svg></div>${featConcl(s)}
    <details class="more"><summary>Hitungan lengkap (5.1–5.8)</summary><div>${featCalc(s)}</div></details></div>`).join('')}</div>
   <h4>Koreksi FDR (5.8)</h4>
   <div class="scroll"><table class="small"><thead><tr><th class="n">Peringkat i</th><th>Fitur</th><th class="n">p<sub>(i)</sub></th><th class="n">m·p<sub>(i)</sub>/i</th><th class="n">q<sub>(i)</sub></th><th class="n">Bonferroni m·p</th></tr></thead><tbody>
   ${fdrRows().map(r=>`<tr><td class="n">${r.rank}</td><td>${r.s.l}</td><td class="n">${fp(r.s.p)}</td><td class="n">${fmt(Math.min(1,r.raw),3)}</td><td class="n"><b>${fp(r.s.q)}</b></td><td class="n">${fmt(Math.min(1,r.s.p*R.stats.length),3)}</td></tr>`).join('')}</tbody></table></div>
   <h4>Per area (8 uji, satu keluarga FDR)</h4>
   <div class="bars2">${['thRel','alRel'].map(key=>{const rows=regs.filter(x=>x.key===key),mx=Math.max(...rows.flatMap(x=>[mean(x.a)+se(x.a),mean(x.b)+se(x.b)]))*1.1||1;
     return `<div class="bgrp"><h5>${key==='thRel'?'Theta':'Alpha'} relatif (%)</h5>${rows.map(x=>`<div class="brow"><span>${x.l}<br><span class="small mute">d ${fmt(x.d,2)} · q ${fp(x.q)}</span></span><div class="bb"><div class="bar" style="width:${100*mean(x.a)/mx}%;background:var(--h)"><em>${fmt(mean(x.a),1)}</em></div><div class="bar" style="width:${100*mean(x.b)/mx}%;background:var(--d)"><em>${fmt(mean(x.b),1)}</em></div></div></div>`).join('')}</div>`}).join('')}</div>
   <div class="legend"><span><i class="sw" style="background:var(--h)"></i>Sehat</span><span><i class="sw" style="background:var(--d)"></i>MDD</span></div>
   <h4>Per kanal (38 uji, satu keluarga FDR)</h4>
   <div class="heads">${[['th','Theta relatif'],['al','Alpha relatif']].map(([kk,cap])=>{const get=n=>R.chan.find(c=>c.c===n);
     return `<div>${headSvg(n=>{const c=get(n);if(!c)return 'var(--paper)';const v=Math.max(-1,Math.min(1,(c[kk].d||0)/1));return `color-mix(in srgb,var(${v>0?'--d':'--h'}) ${Math.round(Math.abs(v)*80)}%,var(--paper))`},n=>{const c=get(n);return c?`d = ${fmt(c[kk].d,2)}, p = ${fp(c[kk].p)}, q = ${fp(c[kk].q)}`:'–'},cap+': warna = Cohen’s d')}</div>`}).join('')}</div>
   <div class="legend small"><span><i class="sw" style="background:var(--d)"></i>d &gt; 0 (MDD lebih tinggi)</span><span><i class="sw" style="background:var(--h)"></i>d &lt; 0 (MDD lebih rendah)</span><span>kepekatan ∝ |d|, jenuh pada |d| = 1</span></div>
   <details class="more"><summary>Tabel per kanal</summary><div><div class="scroll"><table class="small"><thead><tr><th>Kanal</th><th class="n">θ% H → D</th><th class="n">d</th><th class="n">p</th><th class="n">q</th><th class="n">α% H → D</th><th class="n">d</th><th class="n">p</th><th class="n">q</th></tr></thead><tbody>
   ${R.chan.map(c=>`<tr><td>${HNAME(c.c)}</td><td class="n">${fmt(c.thH,1)} → ${fmt(c.thD,1)}</td><td class="n">${fmt(c.th.d,2)}</td><td class="n">${fp(c.th.p)}</td><td class="n">${fp(c.th.q)}</td><td class="n">${fmt(c.alH,1)} → ${fmt(c.alD,1)}</td><td class="n">${fmt(c.al.d,2)}</td><td class="n">${fp(c.al.p)}</td><td class="n">${fp(c.al.q)}</td></tr>`).join('')}</tbody></table></div></div></details>
   <h4>Interpretasi</h4>
   <p>${nSig?`<b class="D">${nSig} dari ${R.stats.length} fitur berbeda bermakna</b> (q &lt; 0,05): ${R.stats.filter(s=>s.q<0.05).map(s=>s.l).join(', ')}.`:`<b>Tidak satu pun dari ${R.stats.length} fitur berbeda bermakna</b> antara ${R.H.length} subjek sehat dan ${R.D.length} subjek MDD (q terkecil ${fp(Math.min(...R.stats.map(s=>s.q)))}).`} Efek terbesar: ${big.l}, d = ${fmt(big.d,2)} (${dWord(big.d)}). Uji-t dan Mann–Whitney sepakat pada ${R.stats.filter(s=>(s.q<0.05)===(s.qmw<0.05)).length} dari ${R.stats.length} fitur. Per area: ${regs.filter(x=>x.q<0.05).length} dari 8 uji bermakna. Per kanal: ${nchp} dari ${chq.length} uji memiliki p &lt; 0,05 sebelum koreksi (harapan di bawah H<sub>0</sub>: ${fmt(0.05*chq.length,1)}), ${nch} setelah koreksi FDR.</p>`;
  R.stats.forEach((s,i)=>stripFig($('#st'+i+' svg'),s,R))}
/* simulator uji-t (statis di Poin 5) */
{const gauss=r=>{let u=0,v=0;while(!u)u=r();while(!v)v=r();return Math.sqrt(-2*Math.log(u))*Math.cos(2*Math.PI*v)};let rnd=mulberry32(2026);
 const draw=d=>{const C={H:d.a.map(v=>({v})),D:d.b.map(v=>({v})),U:[]};stripFig(freshSvg('smFig'),{k:'v'},C)};
 const one=(D,n)=>{const a=[],b=[];for(let i=0;i<n;i++){a.push(gauss(rnd));b.push(D+gauss(rnd))}return {a,b,t:ttest(a,b),mw:mannw(a,b)}};
 const lab=()=>{$('#smDv').textContent=fmt(+$('#smD').value,1);$('#smNv').textContent=$('#smN').value};
 const power=(D,n)=>{const nn=Math.sqrt(n/2);return ncdf(D*nn-1.959964)+ncdf(-D*nn-1.959964)};
 const run=()=>{lab();const D=+$('#smD').value,n=+$('#smN').value,r=one(D,n);draw(r);
   $('#smOut').innerHTML=`<div class="calc">δ sebenarnya = ${fmt(D,1)} SD, n = ${n} per kelompok
x̄<sub>H</sub> = ${fmt(mean(r.a),3)}   x̄<sub>D</sub> = ${fmt(mean(r.b),3)}
t = ${fmt(r.t.t,3)}, ν = ${fmt(r.t.df,1)}, p = <b>${fp(r.t.p)}</b>   p<sub>MW</sub> = ${fp(r.mw.p)}
d teramati = <b>${fmt(r.t.d,2)}</b>   95% CI selisih [${fmt(r.t.lo,2)}; ${fmt(r.t.hi,2)}]
daya teoretis (normal) = ${pct0(power(D,n))}   ${r.t.p<0.05?(D>0?'→ terdeteksi':'→ <b class="D">positif palsu</b>'):(D>0?'→ <b class="D">tidak terdeteksi (negatif palsu)</b>':'→ benar tidak bermakna')}</div>`};
 const rep=()=>{lab();const D=+$('#smD').value,n=+$('#smN').value;let k=0,ds=[];for(let i=0;i<1000;i++){const r=one(D,n);if(r.t.p<0.05)k++;ds.push(r.t.d)}ds.sort((x,y)=>x-y);
   $('#smOut').innerHTML=`<div class="calc">1.000 ulangan, δ = ${fmt(D,1)} SD, n = ${n} per kelompok
proporsi p &lt; 0,05 = <b>${pct1(k/1000)}</b>   ${D===0?'(galat tipe I, harapan 5%)':'(daya empiris; teoretis '+pct0(power(D,n))+')'}
d teramati: median ${fmt(ds[500],2)}, 95% sebaran [${fmt(ds[25],2)}; ${fmt(ds[975],2)}]</div>`};
 if($('#smD')){$('#smD').addEventListener('input',run);$('#smN').addEventListener('input',run);$('#smNew').addEventListener('click',run);$('#smRep').addEventListener('click',rep);run()}}

/* =====================================================================
   POIN 6 — UJI MODEL
   ===================================================================== */
function thAt(t){const lab=[...R.H,...R.D];let tp=0,tn=0,fp=0,fn=0;lab.forEach(s=>{const v=yOf(s),q=s.loo>=t;if(v&&q)tp++;else if(v)fn++;else if(q)fp++;else tn++});
  const sens=tp/((tp+fn)||1),spec=tn/((tn+fp)||1);return {tp,tn,fp,fn,sens,spec,acc:(tp+tn)/lab.length,bal:(sens+spec)/2,ppv:tp+fp?tp/(tp+fp):NaN,npv:tn+fn?tn/(tn+fn):NaN}}
function rocFig2(s,pts,auc,getMark){
  const draw=()=>{const W=s.clientWidth,H=s.clientHeight;if(W<60||H<60)return;const l=44,r=12,t=10,b=40,sz=Math.min(W-l-r,H-t-b),X=v=>l+sz*v,Y=v=>t+sz*(1-v);let o='';
    for(let v=0;v<=1.001;v+=.25)o+=`<line x1="${X(v)}" x2="${X(v)}" y1="${t}" y2="${t+sz}" stroke="var(--line)"/><line x1="${l}" x2="${l+sz}" y1="${Y(v)}" y2="${Y(v)}" stroke="var(--line)"/><text x="${X(v)}" y="${t+sz+16}" font-size="11" text-anchor="middle" fill="var(--mute)">${fmt(v,2)}</text><text x="${l-6}" y="${Y(v)+4}" font-size="11" text-anchor="end" fill="var(--mute)">${fmt(v,2)}</text>`;
    o+=`<line x1="${X(0)}" y1="${Y(0)}" x2="${X(1)}" y2="${Y(1)}" stroke="var(--mute)" stroke-dasharray="4 4"/><polyline points="${pts.map(p=>X(p[0]).toFixed(1)+','+Y(p[1]).toFixed(1)).join(' ')}" fill="none" stroke="var(--ink)" stroke-width="2"/>`;
    o+=`<text x="${X(.95)}" y="${Y(.06)}" text-anchor="end" font-size="13" fill="var(--ink)">AUC = ${fmt(auc,2)}</text><text x="${X(.5)}" y="${t+sz+34}" text-anchor="middle" font-size="12" fill="var(--mute)">1 − spesifisitas</text><text transform="translate(12 ${Y(.5)}) rotate(-90)" text-anchor="middle" font-size="12" fill="var(--mute)">sensitivitas</text>`;
    const mk=getMark&&getMark();if(mk)o+=`<circle cx="${X(mk[0])}" cy="${Y(mk[1])}" r="6" fill="var(--d)" stroke="var(--paper)" stroke-width="2"/>`;
    s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};const ro=new ResizeObserver(draw);ro.observe(s);return draw}
async function permTest2(lab,keys,obs,N,onp,stop){let ge=0,done=0;const r=mulberry32(12345),ys=lab.map(s=>s.group),bals=[];
  for(let t=0;t<N;t++){if(stop())break;const sh=ys.slice();for(let i=sh.length-1;i>0;i--){const j=Math.floor(r()*(i+1));[sh[i],sh[j]]=[sh[j],sh[i]]}
    const L2=lab.map((s,i)=>Object.assign(Object.create(s),{group:sh[i]}));const pl=nestedLOO(L2,keys);const m=metrics(L2.map(yOf),pl);bals.push(m.bal);
    if(m.bal>=obs-1e-12)ge++;done++;onp(done/N);await tick()}
  return {N:done,ge,p:(1+ge)/(1+done),bals}}
const permTxt=(r,mt)=>`<div class="calc"><span class="c">(6.13)</span> ${r.ge} dari ${r.N} pengacakan memberi BA ≥ ${pct1(mt.bal)} → p<sub>perm</sub> = (1 + ${r.ge}) / (1 + ${r.N}) = <b>${fmt(r.p,3)}</b>   galat Monte Carlo ≈ ±${fmt(Math.sqrt(r.p*(1-r.p)/r.N),3)}
BA di bawah H<sub>0</sub>: median ${pct1([...r.bals].sort((a,b)=>a-b)[r.bals.length>>1])}, 95% sebaran [${pct1([...r.bals].sort((a,b)=>a-b)[Math.floor(.025*r.bals.length)])}; ${pct1([...r.bals].sort((a,b)=>a-b)[Math.min(r.bals.length-1,Math.floor(.975*r.bals.length))])}]</div>`;
function renderP6(){
  if(!R){$('#o6').innerHTML=lock('Model dilatih dari fitur. Jalankan Poin 2.','#p2-10','Ke Poin 2');return}
  if(!R.M){$('#o6').innerHTML=lock('Perlu minimal 2 rekaman sehat dan 2 rekaman MDD berlabel.','#p1-10','Ke Poin 1');return}
  const M=R.M,mt=M.met,n=mt.n,base=Math.max(M.nH,M.nD)/n,lab=[...R.H,...R.D],{X,y,mu,sg}=mlData(lab,M.keys),tr=trainTrace(X,y,M.lam),LT=lamTable(lab,M.keys);
  const ptr=lab.map(s=>prob(M,s)),accTr=ptr.filter((p,i)=>(p>=.5)===!!y[i]).length/n,nm=k=>MLAB[k]||k,fits=n*(1+LAMS.length*(LT?LT.k:5));
  const coef=M.keys.map((k,j)=>[k,M.w[j]]).sort((a,b)=>Math.abs(b[1])-Math.abs(a[1])),cmx=Math.max(...coef.map(c=>Math.abs(c[1])))||1;
  const A=mt.auc,q1=A/(2-A),q2=2*A*A/(1+A),seA=Math.sqrt((A*(1-A)+(M.nD-1)*(q1-A*A)+(M.nH-1)*(q2-A*A))/(M.nD*M.nH)),z=1.959964,ph=mt.acc,wl=(ph+z*z/(2*n)),wr=z*Math.sqrt(ph*(1-ph)/n+z*z/(4*n*n)),wd=1+z*z/n;
  let g=0,tt=0;M.cv.y.forEach((v,i)=>{if(!v)return;M.cv.y.forEach((u,j)=>{if(u)return;if(M.cv.p[i]>M.cv.p[j])g++;else if(M.cv.p[i]===M.cv.p[j])tt++})});
  const opts=[...lab,...R.U].map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  const row=(l,v,c,f)=>`<tr><td>${l}</td><td class="n"><b>${v}</b></td><td class="n">${c||''}</td><td class="small mute">${f||''}</td></tr>`;
  $('#o6').innerHTML=`<div class="kv"><div><b>${n}</b><span>subjek (${M.nH} sehat, ${M.nD} MDD)</span></div><div><b>${M.keys.length}</b><span>fitur masuk model</span></div><div><b>${fmt(M.lam,1)}</b><span>λ* model akhir</span></div><div><b>${num(fits)}</b><span>kali model dilatih dalam LOO bersarang</span></div></div>
   <h4>6.2 Fitur dan parameter standardisasi (seluruh data)</h4>
   <details class="more"><summary>Tabel μ dan σ untuk ${M.keys.length} fitur</summary><div><div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n">μ</th><th class="n">σ</th></tr></thead><tbody>${M.keys.map((k,j)=>`<tr><td>${nm(k)}</td><td class="n">${fmt(mu[j],4)}</td><td class="n">${fmt(sg[j],4)}</td></tr>`).join('')}</tbody></table></div><p class="small mute">Dalam LOO bersarang, μ dan σ dihitung ulang tanpa subjek uji.</p></div></details>
   ${LT?`<h4>6.6 Pemilihan λ: CV ${LT.k}-lipat berstrata (ukuran lipatan ${LT.sizes.join(', ')})</h4>
   <div class="scroll"><table class="small"><thead><tr><th class="n">λ</th><th class="n">Σ log-loss uji</th><th class="n">per subjek</th><th class="n">akurasi CV</th><th></th></tr></thead><tbody>${LT.rows.map(r=>`<tr${r.lam===LT.best?' class="hl"':''}><td class="n">${fmt(r.lam,1)}</td><td class="n">${fmt(r.ll,3)}</td><td class="n">${fmt(r.mll,4)}</td><td class="n">${pct0(r.acc)}</td><td>${r.lam===LT.best?'← λ*':''}</td></tr>`).join('')}</tbody></table></div>
   <p class="small">Patokan: prediksi konstan 0,5 memberi ln 2 = ${fmt(Math.LN2,4)} per subjek; prediksi konstan proporsi kelas ${fmt(M.nD/n,3)} memberi ${fmt(-(M.nD/n*Math.log(M.nD/n)+M.nH/n*Math.log(M.nH/n)),4)}. ${LT.rows.find(r=>r.lam===LT.best).mll>=Math.LN2-0.01?'<b>Log-loss terbaik tidak lebih baik daripada prediksi konstan</b>: fitur tidak membawa informasi yang dapat digeneralisasi.':'Log-loss terbaik berada di bawah patokan.'}</p>`:''}
   <h4>6.5 Konvergensi Newton–Raphson (model akhir, λ = ${fmt(M.lam,1)})</h4>
   <div class="scroll"><table class="small"><thead><tr><th class="n">t</th><th class="n">−log L</th><th class="n">(λ/2)Σw²</th><th class="n">J(β)</th><th class="n">‖∇J‖</th><th class="n">max|Δβ|</th><th class="n">b</th></tr></thead><tbody>${tr.map(t=>`<tr><td class="n">${t.it}</td><td class="n">${fmt(t.L,5)}</td><td class="n">${fmt(t.pen,5)}</td><td class="n"><b>${fmt(t.tot,5)}</b></td><td class="n">${t.it?fe(t.gn,1):'–'}</td><td class="n">${t.it?fe(t.step,1):'–'}</td><td class="n">${fmt(t.b,4)}</td></tr>`).join('')}</tbody></table></div>
   <p class="small mute">J awal = n·ln 2 = ${fmt(n*Math.LN2,4)} (semua p̂ = 0,5). Konvergen dalam ${tr.length-1} iterasi.</p>
   <h4>6.3 Bobot model akhir dan rasio odds per 1 SD</h4>
   <div class="coef">${coef.map(([k,w])=>`<div class="crow"><span>${nm(k)}</span><div class="cbar"><i style="${w>=0?'left:50%':'right:50%'};width:${50*Math.abs(w)/cmx}%;background:var(${w>=0?'--d':'--h'})"></i></div><span class="n small">${w>0?'+':''}${fmt(w,3)} · OR ${fmt(Math.exp(w),2)}</span></div>`).join('')}</div>
   <p class="small">b = ${fmt(M.b,4)}. Bobot ke kanan (magenta) mendorong prediksi ke MDD. Karena fitur berkorelasi dan dipenalti, bobot tidak ditafsirkan sebagai efek kausal satu fitur.</p>
   <h4>6.7–6.10 Hasil LOO bersarang</h4>
   <div class="g2"><div>
    <table class="cm small"><thead><tr><th></th><th class="n">ŷ = sehat</th><th class="n">ŷ = MDD</th></tr></thead><tbody>
    <tr><th class="H">sehat (${M.nH})</th><td class="n ok">TN = ${mt.tn}</td><td class="n bad">FP = ${mt.fp}</td></tr>
    <tr><th class="D">MDD (${M.nD})</th><td class="n bad">FN = ${mt.fn}</td><td class="n ok">TP = ${mt.tp}</td></tr></tbody></table>
    <table class="small" style="margin-top:12px"><thead><tr><th>Metrik</th><th class="n">Nilai</th><th class="n">95% CI</th><th>Rumus</th></tr></thead><tbody>
    ${row('Akurasi',pct1(mt.acc),ci0(mt.accCI),`(${mt.tp}+${mt.tn})/${n}`)}${row('Sensitivitas',pct1(mt.sens),ci0(mt.sensCI),`${mt.tp}/${mt.tp+mt.fn}`)}${row('Spesifisitas',pct1(mt.spec),ci0(mt.specCI),`${mt.tn}/${mt.tn+mt.fp}`)}${row('Akurasi seimbang',pct1(mt.bal),'','(Sens+Spes)/2')}${row('PPV',pct1(mt.ppv),'',`${mt.tp}/${mt.tp+mt.fp}`)}${row('NPV',pct1(mt.npv),'',`${mt.tn}/${mt.tn+mt.fn}`)}${row('AUC',fmt(mt.auc,3),`${fmt(mt.aucCI[0],2)}–${fmt(mt.aucCI[1],2)}`,'(6.10)')}${row('Pembanding kelas mayoritas',pct1(base),'',`${Math.max(M.nH,M.nD)}/${n}`)}${row('Akurasi pada data latih sendiri',pct1(accTr),'','tanpa validasi')}
    </tbody></table></div>
    <div><div class="fig" id="roc" style="min-height:300px"><svg></svg></div>
    <label class="small mute noprint" style="display:grid;gap:4px">Ambang τ: p̂ ≥ <b id="thV">50</b>% → MDD<input type="range" id="thS" min="0" max="100" step="1" value="50"></label><div id="thOut"></div></div></div>
   <div class="calc"><span class="c">(6.10)</span> AUC = (${g} + ½·${tt}) / (${M.nD} × ${M.nH}) = ${fmt((g+tt/2)/(M.nD*M.nH),4)}
<span class="c">(6.11)</span> Wilson akurasi: p̂ = ${fmt(ph,4)}, n = ${n}: [${fmt(wl,4)} ± ${fmt(wr,4)}] / ${fmt(wd,4)} = [${fmt(mt.accCI[0],3)}; ${fmt(mt.accCI[1],3)}]
<span class="c">(6.12)</span> Hanley–McNeil: Q<sub>1</sub> = ${fmt(q1,4)}, Q<sub>2</sub> = ${fmt(q2,4)}, SE = ${fmt(seA,4)} → ${fmt(A,3)} ± 1,96·${fmt(seA,4)} = [${fmt(mt.aucCI[0],3)}; ${fmt(mt.aucCI[1],3)}]</div>
   <h4>Probabilitas LOO per subjek</h4>
   <div class="g2"><div class="fig sm box" id="looFig" style="min-height:240px"><svg></svg></div>
   <details class="more"><summary>Tabel p̂<sub>s</sub> untuk ${n} subjek</summary><div><div class="tbl-wrap" style="max-height:300px"><table class="small"><thead><tr><th>Subjek</th><th>y</th><th class="n">p̂ (LOO)</th><th>ŷ</th></tr></thead><tbody>${lab.map(s=>{const g2=s.loo>=.5?'MDD':'sehat',ok=(s.loo>=.5)===!!yOf(s);return `<tr><td>${esc(s.name)}</td><td class="${s.group==='Sehat'?'H':'D'}">${s.group==='Sehat'?'sehat':'MDD'}</td><td class="n">${fmt(s.loo,3)}</td><td>${g2} ${ok?'✓':'<b class="D">✗</b>'}</td></tr>`}).join('')}</tbody></table></div></div></details></div>
   <h4>Contoh hitungan prediksi satu subjek (6.2–6.3, model akhir)</h4>
   <div class="ctl noprint"><label class="grow">Rekaman<select id="mlSel">${opts}</select></label></div><div id="mlWork"></div>
   <h4>6.11 Uji permutasi</h4>
   <div class="row noprint" style="justify-content:flex-start;margin-top:0"><button class="btn ghost" id="perm">Jalankan uji permutasi (B = 100, ±1–2 menit)</button><span class="small" id="permst"></span></div>
   <div id="permres">${permRes?permTxt(permRes,mt):'<p class="small mute">Belum dijalankan. Nilai acuan pada pengaturan bawaan: p<sub>perm</sub> = 0,406.</p>'}</div>
   ${R.U.length?`<h4>Rekaman tanpa label (model akhir)</h4><div class="scroll"><table class="small"><thead><tr><th>File</th><th class="n">p̂ MDD</th></tr></thead><tbody>${R.U.map(s=>`<tr><td>${esc(s.name)}</td><td class="n">${fmt(s.p,3)}</td></tr>`).join('')}</tbody></table></div><p class="small mute">Bukan diagnosis; kinerja model harus dinilai dari LOO di atas.</p>`:''}
   <h4>Interpretasi</h4><p>${mt.accCI[0]>base&&mt.aucCI[0]>0.5?`Akurasi ${pct1(mt.acc)} [${ci0(mt.accCI)}] melampaui pembanding ${pct1(base)} dan CI AUC berada di atas 0,5: fitur membawa informasi klasifikasi. Periksa uji permutasi dan kemungkinan perancu (Poin 7.4).`:`Akurasi ${pct1(mt.acc)} [${ci0(mt.accCI)}] tidak melampaui pembanding kelas mayoritas ${pct1(base)}, dan CI AUC [${fmt(mt.aucCI[0],2)}; ${fmt(mt.aucCI[1],2)}] memuat 0,5: <b>kinerja setara peluang</b>. Akurasi pada data latih sendiri (${pct1(accTr)}) menunjukkan besarnya optimisme bila validasi diabaikan.`} ${permRes?`Uji permutasi: p = ${fmt(permRes.p,3)}.`:''}</p>`;
  const thDraw=rocFig2(freshSvg('roc'),roc(M.cv.y,M.cv.p),mt.auc,()=>{const m=thAt(+$('#thS').value/100);return [1-m.spec,m.sens]});thUpd();$('#thS').addEventListener('input',()=>{thUpd();thDraw()});
  stripFig($('#looFig svg'),{k:'loo'},{H:R.H,D:R.D,U:[]});drawML();
  const tok=permTok;
  $('#perm').addEventListener('click',async e=>{e.target.disabled=true;const st=$('#permst');
    const r=await permTest2(lab,M.keys,mt.bal,100,f=>{st.textContent=`Menghitung… ${Math.round(100*f)}%`},()=>tok!==permTok);
    if(tok!==permTok)return;permRes=r;st.textContent='';$('#permres').innerHTML=permTxt(r,mt);e.target.disabled=false;renderP7()})}
function thUpd(){const t=+$('#thS').value,m=thAt(t/100),pc=v=>Number.isFinite(v)?pct0(v):'–';$('#thV').textContent=t;
  $('#thOut').innerHTML=`<div class="calc">τ = ${fmt(t/100,2)}: TP ${m.tp} · FN ${m.fn} · TN ${m.tn} · FP ${m.fp}
Sens = ${pc(m.sens)}   Spes = ${pc(m.spec)}   BA = ${pc(m.bal)}   PPV = ${pc(m.ppv)}   NPV = ${pc(m.npv)}</div>`}
function drawML(){const sel=$('#mlSel');if(!sel||!R||!R.M)return;const M=R.M,all=[...R.H,...R.D,...R.U],s=all[+sel.value];
  const rows=M.keys.map((k,j)=>{const v=s[k],ok=Number.isFinite(v),x=ok?(v-M.mu[j])/M.sg[j]:0;return {k,v,ok,x,w:M.w[j],c:M.w[j]*x}});
  const z=M.b+rows.reduce((a,r)=>a+r.c,0),p=sigm(z);
  $('#mlWork').innerHTML=`<details class="more"><summary>Rincian z<sub>j</sub>, w<sub>j</sub>, dan w<sub>j</sub>z<sub>j</sub></summary><div><div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n">x</th><th class="n">z = (x − μ)/σ</th><th class="n">w</th><th class="n">w·z</th></tr></thead><tbody>
  ${rows.map(r=>`<tr><td>${MLAB[r.k]||r.k}</td><td class="n">${r.ok?fmt(r.v,3):'kosong → μ'}</td><td class="n">${fmt(r.x,3)}</td><td class="n">${fmt(r.w,3)}</td><td class="n" style="color:var(${r.c>=0?'--d':'--h'})">${r.c>=0?'+':''}${fmt(r.c,3)}</td></tr>`).join('')}</tbody></table></div></div></details>
  <div class="calc"><span class="c">(6.2)</span> η = b + Σ w<sub>j</sub>z<sub>j</sub> = ${fmt(M.b,3)} + (${fmt(z-M.b,3)}) = <b>${fmt(z,3)}</b>      p̂ = 1/(1 + e<sup>−η</sup>) = <b>${fmt(p,3)}</b>
<span class="c">(6.3)</span> odds = p̂/(1 − p̂) = ${fmt(p/(1-p),3)}      ${s.group==='Belum diketahui'?'tanpa label':`p̂ LOO (model tanpa subjek ini) = <b>${fmt(s.loo,3)}</b> → ${s.loo>=.5?'MDD':'sehat'}; label ${s.group==='Sehat'?'sehat':'MDD'}`}</div>`}
$('#o6').addEventListener('change',e=>{if(e.target.id==='mlSel')drawML()});

/* =====================================================================
   POIN 7 — KESIMPULAN
   ===================================================================== */
function five(){const st=R.stats,sig=st.filter(s=>s.q<0.05),mnq=Math.min(...st.map(s=>s.q)),big=[...st].sort((a,b)=>Math.abs(b.d)-Math.abs(a.d))[0],agree=st.filter(s=>(s.q<0.05)===(s.qmw<0.05)).length;
  const M=R.M,mt=M&&M.met,base=M?Math.max(M.nH,M.nD)/mt.n:NaN,ok=M&&mt.accCI[0]>base&&mt.aucCI[0]>0.5,rs=rejStats(),fixed=preKey.endsWith('|1'),lf=R.pre.lfT&&R.pre.lfT.p<0.01;
  const zero=big.lo<=0&&big.hi>=0,dc=dCI(big.d,R.H.length,R.D.length);
  return [['1. Ada beda kelompok?',`${sig.length} dari ${st.length} fitur dengan q &lt; 0,05; q terkecil ${fp(mnq)}.`,sig.length?pill('yes','Ya'):pill('no','Tidak'),'#p5-10','5.10'],
   ['2. Seberapa besar?',`|d| terbesar: ${big.l}, d = ${fmt(big.d,2)} [${fmt(dc[0],2)}; ${fmt(dc[1],2)}]${zero?'; CI selisih memuat nol':''}.`,Math.abs(big.d)>=0.5&&!zero?pill('yes','Sedang–besar'):pill('no','Kecil / tak pasti'),'#p5-10','5.10'],
   ['3. Kokoh?',`Uji-t dan Mann–Whitney sepakat pada ${agree}/${st.length} fitur; lihat juga 19 konfigurasi di 7.3.`,agree===st.length?pill('ok','Sepakat'):pill('yes','Ada yang tidak sepakat'),'#p7-3','7.3'],
   ['4. Klasifikasi individu?',M?`Akurasi ${pct1(mt.acc)} [${ci0(mt.accCI)}] vs pembanding ${pct1(base)}; AUC ${fmt(mt.auc,2)} [${fmt(mt.aucCI[0],2)}; ${fmt(mt.aucCI[1],2)}]; ${permRes?'p<sub>perm</sub> = '+fmt(permRes.p,3):'p<sub>perm</sub> belum dijalankan (acuan 0,406)'}.`:'Model belum dilatih.',ok&&(!permRes||permRes.p<0.05)?pill('yes','Di atas peluang'):pill('no','Setara peluang'),'#p6-12','6.12'],
   ['5. Bebas perancu teknis?',`Penolakan sehat ${pct1(mean(rs.h))} vs MDD ${pct1(mean(rs.d))}${rs.t?' (p '+fp(rs.t.p)+')':''}; derau pita sempit ${fixed?'diinterpolasi':'<b class="D">dibiarkan</b>'}; indeks LF ${lf?'<b class="D">berbeda kuat</b> (p '+fp(R.pre.lfT.p)+')':'tidak berbeda'}.`,!fixed?pill('yes','Tidak'):lf?pill('yes','Sebagian: LF &lt; 3 Hz'):pill('ok','Ya'),'#p7-4','7.4']]}
function renderP7(){
  if(!R||!R.comp){const t=lock('Bagian ini dihitung dari data yang dimuat. Muat data di Poin 1 dan jalankan Poin 2. Hasil acuan pada pengaturan bawaan tersedia di <a href="#p0-6">Ringkasan R.6</a>.','#p1-10','Ke Poin 1');$('#o7a').innerHTML=t;$('#o7b').innerHTML=t;
    $('#o7c').innerHTML=`<p class="kick">Rumusan acuan (pengaturan bawaan, 27 sehat + 29 MDD)</p><p class="big">${CONCL_DEF}</p>`;return}
  const sig=R.stats.filter(s=>s.q<0.05),M=R.M,mt=M&&M.met,base=M?Math.max(M.nH,M.nD)/mt.n:NaN,ok=M&&mt.accCI[0]>base&&mt.aucCI[0]>0.5,fixed=preKey.endsWith('|1'),thr=+preKey.split('|')[1],B=R.band;
  const def=preKey==='asli|100|1'&&B.t1===4&&B.t2===8&&B.a1===8&&B.a2===13&&B.o1===1&&B.o2===40;
  $('#o7a').innerHTML=`${def?'':'<p class="msg err">Pengaturan berbeda dari bawaan; kesimpulan di bawah berlaku untuk pengaturan yang sedang dipakai.</p>'}
   <div class="scroll"><table class="small"><thead><tr><th style="width:18%">Pertanyaan</th><th>Jawaban</th><th style="width:20%">Dasar</th></tr></thead><tbody>
   <tr><td><b>RQ1 · kelompok</b></td><td>${sig.length?`Ya, sebagian: ${sig.map(s=>s.l).join(', ')} berbeda bermakna (q &lt; 0,05).`:`<b>Tidak.</b> Tidak satu pun dari ${R.stats.length} fitur theta/alpha berbeda bermakna antara ${R.H.length} sehat dan ${R.D.length} MDD (q terkecil ${fp(Math.min(...R.stats.map(s=>s.q)))}); semua |d| ≤ ${fmt(Math.max(...R.stats.map(s=>Math.abs(s.d))),2)}.`} H<sub>0</sub> ${sig.length?'ditolak untuk fitur tersebut':'tidak ditolak untuk semua fitur'}.</td><td>Uji-t Welch + FDR (5.2–5.8), dikonfirmasi Mann–Whitney</td></tr>
   <tr><td><b>RQ2 · individu</b></td><td>${M?(ok&&(!permRes||permRes.p<0.05)?`Ya: akurasi ${pct1(mt.acc)} [${ci0(mt.accCI)}], AUC ${fmt(mt.auc,2)}.`:`<b>Tidak.</b> Akurasi ${pct1(mt.acc)} [${ci0(mt.accCI)}] terhadap pembanding ${pct1(base)}; AUC ${fmt(mt.auc,2)} [${fmt(mt.aucCI[0],2)}; ${fmt(mt.aucCI[1],2)}]${permRes?`; p<sub>perm</sub> = ${fmt(permRes.p,3)}`:''}.`):'–'}</td><td>LOO bersarang, CI Wilson/Hanley–McNeil, uji permutasi (6.7–6.11)</td></tr>
   </tbody></table></div>`;
  $('#o7b').innerHTML=`<div class="scroll"><table class="small"><thead><tr><th>Kriteria</th><th>Bukti dari data</th><th>Putusan</th><th>Rujukan</th></tr></thead><tbody>${five().map(r=>`<tr><td><b>${r[0]}</b></td><td>${r[1]}</td><td>${r[2]}</td><td><a href="${r[3]}">${r[4]}</a></td></tr>`).join('')}</tbody></table></div>`;
  const S=k=>R.stats.find(s=>s.k===k),faa=S('faa');
  $('#o7c').innerHTML=`<p class="kick">Rumusan kesimpulan (dari data yang dimuat)</p><p class="big">Pada ${R.H.length} subjek sehat dan ${R.D.length} pasien gangguan depresi mayor dari dataset Mumtaz (EEG istirahat mata tertutup, 19 kanal), setelah ${thr?'penolakan potongan berartefak':'tanpa penolakan artefak'}${fixed?' dan interpolasi derau pita sempit':''}, ${sig.length?`${sig.map(s=>s.l.toLowerCase()).join(', ')} berbeda bermakna (q &lt; 0,05), sedangkan fitur lain tidak`:`daya theta dan alpha (absolut dan relatif), rasio θ/α, asimetri alpha frontal, dan frekuensi alpha tidak berbeda bermakna antara kedua kelompok (semua q ≥ 0,05; |d| ≤ ${fmt(Math.max(...R.stats.map(s=>Math.abs(s.d))),2)})`}${M?`, dan model regresi logistik dengan validasi leave-one-out bersarang mencapai akurasi ${pct0(mt.acc)} (AUC ${fmt(mt.auc,2)}), ${ok?'di atas':'setara'} tingkat peluang`:''}.</p>
   <p>Kesimpulan ini kokoh terhadap pilihan referensi, ambang penolakan, rentang daya total, dan batas pita (7.3). Hasil sejalan dengan meta-analisis FAA (van der Vinne dkk., 2017; d<sub>FAA</sub> di sini ${fmt(faa.d,2)}, q = ${fp(faa.q)}) dan tidak mereplikasi akurasi tinggi yang dilaporkan dengan validasi tingkat potongan. “Temuan” theta dan akurasi di atas peluang hanya muncul bila derau instrumen dibiarkan atau bila informasi &lt; 3 Hz dimanfaatkan, keduanya berasal dari perbedaan teknis perekaman, bukan dari aktivitas otak. Dengan ±28 subjek per kelompok, efek kecil–sedang (|d| &lt; 0,5) tidak dapat disingkirkan.</p>`}

/* =====================================================================
   HITUNG ULANG SEMUA
   ===================================================================== */
function computeAll(){
  if(!processed())return;const B=bandsNow();if(!(B.t1<B.t2&&B.a1<B.a2&&B.o1<B.o2&&B.o1<=Math.min(B.t1,B.a1)&&B.o2>=Math.max(B.t2,B.a2)))throw Error('Periksa batas pita: awal harus lebih kecil dari akhir, dan rentang daya total harus mencakup theta dan alpha.');
  const subj=files.map(f=>featurize(f,B)),G=g=>subj.filter(s=>s.group===g),H=G('Sehat'),D=G('Depresi'),U=G('Belum diketahui'),comp=H.length>=2&&D.length>=2;
  let stats=[],chan=[],M=null;
  if(comp){
    stats=FEAT.map(([k,l,u,dp,tr])=>{const a=H.map(s=>s[k]).filter(Number.isFinite),b=D.map(s=>s[k]).filter(Number.isFinite);const T=tr==='ln'?(v=>v.filter(x=>x>0).map(Math.log)):(v=>v);
      const tt=ttest(T(a),T(b)),mw=mannw(a,b);return {k,l,u,dp,tr,mh:mean(a),sh:sd(a),md:mean(b),sdd:sd(b),gh:tr==='ln'?Math.exp(mean(T(a))):NaN,gd:tr==='ln'?Math.exp(mean(T(b))):NaN,...tt,mwp:mw.p,U:mw.U,rb:mw.rb}});
    const q=bh(stats.map(s=>s.p)),qm=bh(stats.map(s=>s.mwp));stats.forEach((s,i)=>{s.q=q[i];s.qmw=qm[i]});
    const common=[...new Set(subj.flatMap(s=>Object.keys(s.per)))].filter(c=>subj.every(s=>s.per[c]));
    chan=common.map(c=>({c,th:ttest(H.map(s=>s.per[c].thRel),D.map(s=>s.per[c].thRel)),al:ttest(H.map(s=>s.per[c].alRel),D.map(s=>s.per[c].alRel)),thH:mean(H.map(s=>s.per[c].thRel)),thD:mean(D.map(s=>s.per[c].thRel)),alH:mean(H.map(s=>s.per[c].alRel)),alD:mean(D.map(s=>s.per[c].alRel))}));
    const qc=bh(chan.flatMap(c=>[c.th.p,c.al.p]));chan.forEach((c,i)=>{c.th.q=qc[2*i];c.al.q=qc[2*i+1]});
    M=buildModel([...H,...D],B);U.forEach(s=>{s.p=prob(M,s)})}
  const lfT=comp?mannw(H.map(s=>s.lf),D.map(s=>s.lf)):null,lfM=comp?[mean(H.map(s=>s.lf).filter(Number.isFinite)),mean(D.map(s=>s.lf).filter(Number.isFinite))]:null;
  R={subj,H,D,U,stats,chan,comp,M,band:B,pre:{lfT,lfM}};permRes=null;permTok++;renderAll()}
function renderAll(){renderP1();renderP2();renderP3();renderP4();renderP5();renderP6();renderP7();updNav();showNames()}
showNames();route();renderAll();

}
</script>
</body>
</html>
