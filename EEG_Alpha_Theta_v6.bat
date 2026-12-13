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
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:wght@400;500;600&family=IBM+Plex+Serif:wght@500;600&display=swap" rel="stylesheet">
<style>
/* Versi 7 — PIPELINE: analisis dibagi menjadi langkah berurutan. Tiap langkah: apa yang dilakukan, pengibaratan,
   hasil pada data, dan tombol penjelasan (cara kerja · rumus · cara membaca · kesimpulan). Mesin hitung sama dengan versi 6. */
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
.sumc{border:1px solid var(--line);border-radius:12px;background:var(--paper);padding:20px 22px;max-width:760px}
.rinci{margin-top:18px}.rinci>summary{display:inline-flex;align-items:center;min-height:44px;padding:0 18px;border:1px solid var(--line);border-radius:8px;cursor:pointer;font-weight:500;list-style:none}.rinci>summary::-webkit-details-marker{display:none}.rinci>summary::before{content:'▸';margin-right:8px}.rinci[open]>summary::before{content:'▾'}.rinci>summary:focus-visible{outline:3px solid var(--h);outline-offset:2px}.rinci[open]>summary{margin-bottom:14px}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
@media(max-width:600px){table{font-size:13px}.stack thead{display:none}.stack tr{display:grid;padding-block:10px}.stack td{display:flow-root;border:0;padding:3px 0;padding-inline-start:8em;text-align:start}.stack td::before{content:attr(data-l);float:inline-start;width:7.5em;margin-inline-start:-8em;white-space:normal;color:var(--mute)}.stack td:empty{display:none}}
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
.flow{display:grid;grid-template-columns:repeat(6,minmax(0,1fr));gap:0;margin:22px 0;counter-reset:s}
@media(max-width:900px){.flow{grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}}
.st{position:relative;padding:16px 16px 16px 0;border-top:3px solid var(--ink)}
.st b{display:block;font-size:16px;margin-bottom:4px}.st span{font-size:14px;color:var(--mute);display:block;padding-right:6px}
.st::before{counter-increment:s;content:counter(s);position:absolute;top:-15px;left:0;width:26px;height:26px;border-radius:50%;background:var(--ink);color:var(--bg);font-size:13px;display:grid;place-items:center;font-weight:600}
.st{padding-top:22px}
.cols{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px 40px}@media(max-width:800px){.cols{grid-template-columns:minmax(0,1fr)}}
.eq{background:var(--paper);border:1px solid var(--line);border-left:3px solid var(--ink);padding:10px 14px;border-radius:6px;font-family:"IBM Plex Serif",serif;font-size:17px;margin:10px 0;overflow-x:auto}
.bands{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:10px;margin:16px 0}
@media(max-width:760px){.bands{grid-template-columns:repeat(2,minmax(0,1fr))}}
.bd{border:1px solid var(--line);border-radius:10px;padding:12px;background:var(--paper)}
.bd b{display:block;font-family:"IBM Plex Serif",serif;font-size:19px}.bd i{font-style:normal;font-size:14px;color:var(--mute)}
.bd svg{width:100%;height:34px;display:block;margin:6px 0}
.bd.hl-t{background:var(--th)}.bd.hl-a{background:var(--al)}
.note{border-left:3px solid var(--d);padding:8px 14px;background:color-mix(in srgb,var(--d) 6%,transparent);border-radius:0 8px 8px 0;margin:14px 0;max-width:78ch}
.refs li{margin:6px 0;font-size:15px}
/* ---------- Komponen pipeline ---------- */
.tab{padding:clamp(24px,3.6vw,52px) max(4.5vw,16px)}.tab>.wrap{max-width:1120px;margin:0 auto}
.kick{font-size:13px;letter-spacing:.1em;text-transform:uppercase;color:var(--mute);font-weight:600;margin:0 0 6px}
.lead{font-size:18px;color:var(--mute);max-width:68ch;margin:0 0 6px}
.ibarat{border-left:4px solid var(--h);background:color-mix(in srgb,var(--h) 7%,var(--paper));padding:12px 18px;border-radius:0 10px 10px 0;margin:18px 0;max-width:820px}
.ibarat>b:first-child{display:block;font-size:12px;letter-spacing:.08em;text-transform:uppercase;color:var(--h);margin-bottom:2px}
.ibarat p{margin:0}
.blk{border:1px solid var(--line);border-radius:12px;padding:18px 20px;background:var(--paper);margin:18px 0}
.blk>h3:first-child{margin-top:0}
.ex{margin:14px 0 2px}.exb{display:flex;flex-wrap:wrap;gap:8px}
.chip{min-height:38px;padding:0 14px;border:1px solid var(--line);border-radius:20px;background:var(--bg);color:var(--ink);cursor:pointer;font:500 14px "IBM Plex Sans",system-ui,sans-serif;display:inline-flex;align-items:center;gap:6px}
.chip:hover{border-color:var(--ink)}.chip[aria-expanded=true]{background:var(--ink);color:var(--bg);border-color:var(--ink)}
.chip:focus-visible{outline:3px solid var(--h);outline-offset:2px}
.exc{margin-top:10px;border:1px solid var(--line);border-left:4px solid var(--ink);border-radius:8px;padding:12px 18px;background:var(--bg);font-size:15px}
.exc>:first-child{margin-top:0}.exc>:last-child{margin-bottom:0}.exc p{max-width:80ch}.exc h4{margin:14px 0 4px;font-size:15px}
.exc ol,.exc ul{padding-left:22px;margin:6px 0}.exc li{margin:4px 0}
.mlstep{border-top:1px solid var(--line);padding:14px 0 4px}.mlstep h4{display:flex;gap:10px;align-items:center;margin:0 0 6px}.mln{display:inline-grid;place-items:center;width:26px;height:26px;border-radius:50%;background:var(--ink);color:var(--bg);font:600 13px/1 system-ui;flex:none}
.calc{font:14px/1.75 ui-monospace,"IBM Plex Mono",monospace;background:var(--paper);border:1px solid var(--line);border-radius:6px;padding:8px 12px;margin:6px 0;overflow-x:auto;white-space:pre}
.fcard:has(.exc:not([hidden])){grid-column:1/-1}
.calc .c{color:var(--mute)}
.eq{display:block}
.pill{display:inline-block;padding:2px 10px;border-radius:20px;font-size:13px;font-weight:600;white-space:nowrap}
.pill.no{background:var(--grid);color:var(--mute)}.pill.yes{background:color-mix(in srgb,var(--d) 16%,transparent);color:var(--d)}.pill.ok{background:color-mix(in srgb,var(--h) 16%,transparent);color:var(--h)}
.fcards{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}@media(max-width:860px){.fcards{grid-template-columns:minmax(0,1fr)}}
.fcard{border:1px solid var(--line);border-radius:12px;padding:16px;background:var(--paper)}
.fcard h4{margin:0;font-size:17px;font-family:"IBM Plex Serif",serif}.fcard .fig{min-height:190px}
.fhd{display:flex;justify-content:space-between;align-items:flex-start;gap:10px}
.nums{display:flex;flex-wrap:wrap;gap:4px 16px;font-size:14px;margin:6px 0 0}.nums b{font-variant-numeric:tabular-nums}
.navb{display:flex;justify-content:space-between;gap:10px;margin-top:34px;flex-wrap:wrap}
.locked{border:1px dashed var(--line);border-radius:12px;padding:28px;text-align:center;color:var(--mute);margin-top:18px}
.pipe{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));gap:8px;margin:22px 0}@media(max-width:900px){.pipe{grid-template-columns:repeat(2,minmax(0,1fr))}}
.pipe a{display:block;text-decoration:none;border:1px solid var(--line);border-radius:10px;padding:12px;background:var(--paper);position:relative}
.pipe a:hover{border-color:var(--ink)}.pipe b{display:block;font-size:15px;line-height:1.25;margin:4px 0}.pipe span{font-size:13px;color:var(--mute);display:block;line-height:1.35}
.pipe i{font-style:normal;display:inline-grid;place-items:center;width:24px;height:24px;border-radius:50%;background:var(--ink);color:var(--bg);font-size:12px;font-weight:600}
.side nav a .n{flex:none;width:24px;height:24px;border-radius:50%;border:1.5px solid currentColor;display:grid;place-items:center;font-size:12px;font-weight:600}
.side nav a.done .n{background:var(--h);border-color:var(--h);color:#fff}
.side nav a.done:not([aria-current]) {color:var(--ink)}
.side nav a.lock{opacity:.55}
.tbl-wrap{max-height:420px;overflow:auto;border:1px solid var(--line);border-radius:10px;background:var(--paper)}
.tbl-wrap thead th{position:sticky;top:0;background:var(--paper);z-index:1}
.ctl{display:flex;flex-wrap:wrap;gap:10px 16px;align-items:end;margin:10px 0}
.ctl label{font-size:14px;color:var(--mute);display:grid;gap:4px}
.ctl input{min-height:44px;padding:0 10px;border:1px solid var(--line);border-radius:8px;background:var(--bg);color:var(--ink);width:120px}
.ctl select{min-height:44px}
.flow2{display:flex;flex-wrap:wrap;align-items:center;gap:8px;margin:10px 0;font-size:15px}.flow2 span{border:1px solid var(--line);border-radius:8px;padding:6px 10px;background:var(--bg)}.flow2 em{font-style:normal;color:var(--mute)}
.big{font-family:"IBM Plex Serif",serif;font-size:clamp(20px,2.4vw,26px);line-height:1.3;max-width:46ch;margin:4px 0 12px}
.kv{display:grid;grid-template-columns:repeat(auto-fit,minmax(170px,1fr));gap:10px;margin:10px 0}
.kv div{border:1px solid var(--line);border-radius:10px;padding:10px 12px;background:var(--bg)}.kv b{display:block;font-size:22px;font-variant-numeric:tabular-nums}.kv>div>span{font-size:13px;color:var(--mute)}
tr.hl td{background:color-mix(in srgb,var(--h) 10%,transparent)}
.wbars{display:grid;grid-template-columns:repeat(10,minmax(0,1fr));gap:2px;align-items:end;height:90px;margin:8px 0 2px}.wbars i{display:block;background:var(--al);border:1px solid color-mix(in srgb,var(--h) 50%,transparent);border-bottom:0}
</style>
<script>new MutationObserver(()=>{for(const c of document.querySelectorAll('.stack td:not([data-l])')){let i=0,p=c;while(p=p.previousElementSibling)i+=p.colSpan;c.dataset.l=c.closest('table').rows[0].cells[i]?.textContent||''}}).observe(document,{childList:true,subtree:true})</script>
</head>
<body>
<div class="app">
<main class="main">
<div class="mbar"><button class="hamb" id="hamb" type="button" aria-label="Buka menu langkah" aria-controls="side" aria-expanded="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg></button><b id="mtitle">Mulai</b></div>

<!-- ===================== LANGKAH 0 ===================== -->
<section class="tab" id="l0"><div class="wrap">
<p class="kick">Pipeline analisis · Langkah 0</p>
<h1 style="font-size:clamp(24px,2.8vw,34px);max-width:40ch">Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat</h1>
<p class="lead">Apakah gelombang alpha dan theta otak berbeda antara orang depresi dan orang sehat? Halaman ini menjawab pertanyaan itu langkah demi langkah memakai rekaman EEG asli dari dataset Mumtaz: 27 orang sehat dan 29 pasien depresi mayor (MDD), mata tertutup. Setiap langkah menjelaskan apa yang dilakukan, perumpamaannya, rumusnya, dan cara membaca hasilnya.</p>
<div class="ibarat"><b>Gambaran besarnya</b><p>Bayangkan dua kelas sekolah, kelas A (sehat) dan kelas B (depresi). Kita ingin tahu apakah <b>tinggi badan</b> siswanya berbeda. Caranya: ukur setiap siswa (satu angka per orang), hitung rata-rata tiap kelas, lalu cek apakah selisih rata-ratanya lebih besar daripada wajarnya perbedaan antar-siswa. Di sini “tinggi badan” diganti <b>kekuatan gelombang alpha dan theta</b> dari rekaman otak setiap orang.</p></div>
<h2 style="font-size:24px;margin-top:28px">Tujuh langkah</h2>
<div class="pipe">
 <a href="#l1"><i>1</i><b>Muat data</b><span>Baca rekaman EDF, kenali sehat/depresi dari nama file</span></a>
 <a href="#l2"><i>2</i><b>Bersihkan sinyal</b><span>Buang potongan kotor &amp; dengung alat</span></a>
 <a href="#l3"><i>3</i><b>Spektrum</b><span>Pecah sinyal menjadi frekuensi penyusunnya</span></a>
 <a href="#l4"><i>4</i><b>Fitur</b><span>Ringkas tiap orang jadi beberapa angka</span></a>
 <a href="#l5"><i>5</i><b>Bandingkan kelompok</b><span>Uji statistik sehat vs depresi</span></a>
 <a href="#l6"><i>6</i><b>Uji model</b><span>Bisakah satu orang ditebak kelompoknya?</span></a>
 <a href="#l7"><i>7</i><b>Kesimpulan</b><span>Jawaban akhir dan keterbatasan</span></a>
</div>
<div class="cols">
<div>
<h3>Apa itu EEG?</h3>
<p>EEG (elektroensefalografi) merekam listrik sangat kecil (sepersejuta volt, µV) di kulit kepala, yang berasal dari jutaan sel saraf otak yang aktif bersamaan. Elektroda dipasang di 19 titik baku (sistem 10–20): huruf menunjukkan area (F = dahi, C = tengah, P = ubun-ubun belakang, O = belakang kepala, T = samping), angka ganjil = kiri, genap = kanan.</p>
<div class="ibarat"><b>Pengibaratan</b><p>EEG seperti mikrofon yang menempel di kepala dan merekam “dengungan” listrik otak. Dengungan itu campuran banyak nada: ada yang lambat, ada yang cepat.</p></div>
</div>
<div>
<h3>Alpha dan theta</h3>
<p><b>Alpha (8–13 Hz)</b> paling kuat saat orang terjaga, santai, dan mata tertutup, terutama di belakang kepala. <b>Theta (4–8 Hz)</b> muncul saat mengantuk dan saat berkonsentrasi mengingat. Sebagian penelitian menduga pada depresi alpha lebih tinggi (otak “kurang aktif”), alpha kiri-kanan dahi tidak seimbang (FAA), dan theta dahi lebih tinggi. Penelitian lain tidak menemukannya; halaman ini mengujinya ulang.</p>
<p class="small mute">Hz (hertz) = berapa kali gelombang naik-turun dalam satu detik. 10 Hz = 10 kali per detik.</p>
</div>
</div>
<div class="bands" id="bands"></div>
<div class="blk">
<h3>Data yang dipakai dan asal label sehat/depresi</h3>
<p>Dataset <b>Mumtaz (2016)</b>, “MDD Patients and Healthy Controls EEG Data (New)”, figshare (doi:10.6084/m9.figshare.4244171.v2, CC BY 4.0). Rekaman 19 kanal, 256 sampel per detik, ±5 menit mata tertutup (file berakhiran <code>EC.edf</code>).</p>
<p><b>Siapa sehat dan siapa depresi tidak ditentukan oleh halaman ini.</b> Label berasal dari diagnosis klinis tim peneliti asli (Mumtaz dkk., 2017): pasien rawat jalan Hospital Universiti Sains Malaysia yang memenuhi kriteria DSM-IV untuk depresi mayor (obat dihentikan 2 minggu sebelum perekaman), dan kontrol sehat seusia yang diperiksa tidak memiliki gangguan psikiatri. Label itu tertulis di nama file: <code>H S…</code> = sehat, <code>MDD S…</code> = depresi. EEG kemudian diuji: apakah polanya ikut berbeda?</p>
</div>
<p class="note small" style="max-width:none">Alat penelitian dan pembelajaran, <b>bukan alat diagnosis</b>. Semua perhitungan berjalan di browser Anda; file tidak dikirim ke mana pun.</p>
<div class="navb"><span></span><a class="btn" href="#l1" style="display:inline-flex;align-items:center;text-decoration:none">Mulai: Langkah 1 →</a></div>
</div></section>

<!-- ===================== LANGKAH 1 ===================== -->
<section class="tab" id="l1"><div class="wrap">
<p class="kick">Langkah 1 dari 7</p>
<h2>Muat data</h2>
<p class="lead">Baca rekaman EEG setiap orang dan kenali kelompoknya (sehat atau depresi) dari nama file.</p>
<div class="ibarat"><b>Pengibaratan</b><p>Seperti mengumpulkan rekaman suara dari 58 orang ke satu meja, lalu menempel label “kelas A” atau “kelas B” di setiap rekaman sesuai daftar dari dokter. Bila ada rekaman yang ternyata salinan persis rekaman lain, salinannya disisihkan supaya satu orang tidak dihitung dua kali.</p></div>
<div class="drop" id="drop">
 <p><b>Seret file EDF dataset Mumtaz ke sini</b> (semua file <code>… EC.edf</code> sekaligus)</p><p class="mute small">atau</p>
 <div class="row"><label class="btn" for="inp" style="display:inline-flex;align-items:center" tabindex="0">Pilih file EDF…</label><input id="inp" type="file" multiple accept=".edf,.bdf,.csv" class="vh"><button class="btn ghost" id="clear" disabled>Hapus semua file</button></div>
 <div class="prog" id="prog1"><i></i></div>
 <div class="msg" id="msg1"></div>
</div>
<div id="l1out"></div>
<div class="navb"><a class="btn ghost" href="#l0" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 0</a><a class="btn" href="#l2" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Bersihkan sinyal →</a></div>
</div></section>

<!-- ===================== LANGKAH 2 ===================== -->
<section class="tab" id="l2"><div class="wrap">
<p class="kick">Langkah 2 dari 7</p>
<h2>Bersihkan sinyal</h2>
<p class="lead">Buang potongan rekaman yang rusak (kedip mata, gerak) dan hapus dengung alat yang nadanya tetap, supaya yang dianalisis benar-benar aktivitas otak.</p>
<div class="ibarat"><b>Pengibaratan</b><p>Seperti membersihkan rekaman suara sebelum dianalisis: bagian yang ada suara batuk atau mikrofon tersenggol dipotong, dan dengung kipas angin yang nadanya terus sama dihapus. Kalau tidak dibersihkan, suara batuk bisa disangka suara orangnya.</p></div>
<div class="blk">
<h3>Pengaturan pembersihan</h3>
<div class="ctl">
 <label>Referensi<select id="ref"><option value="asli">Sesuai rekaman (telinga)</option><option value="car">Rata-rata semua kanal (CAR)</option></select></label>
 <label>Buang potongan bila |amplitudo| &gt; (µV; 0 = mati)<input id="thr" type="number" step="10" min="0" value="100"></label>
 <label>Dengung alat (derau pita sempit)<select id="line"><option value="1">Deteksi &amp; hapus</option><option value="0">Biarkan (hanya ditandai)</option></select></label>
 <button class="btn" id="run2" disabled>Jalankan pembersihan</button>
</div>
<div class="prog" id="prog2"><i></i></div><div class="msg" id="msg2"></div>
<div id="l2ex"></div>
</div>
<div id="l2out"></div>
<div class="navb"><a class="btn ghost" href="#l1" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 1</a><a class="btn" href="#l3" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Spektrum →</a></div>
</div></section>

<!-- ===================== LANGKAH 3 ===================== -->
<section class="tab" id="l3"><div class="wrap">
<p class="kick">Langkah 3 dari 7</p>
<h2>Spektrum: memecah sinyal menjadi frekuensi</h2>
<p class="lead">Sinyal yang sudah bersih diubah dari “naik-turun terhadap waktu” menjadi “seberapa kuat setiap frekuensi”, sehingga theta dan alpha bisa diukur terpisah.</p>
<div class="ibarat"><b>Pengibaratan</b><p>Seperti prisma yang memecah cahaya putih menjadi pelangi, atau equalizer musik yang menunjukkan kuatnya nada rendah, sedang, dan tinggi. Supaya gambarnya tidak goyang, rekaman dipotret berkali-kali (potongan 2 detik) lalu hasilnya dirata-rata. Itulah metode Welch.</p></div>
<div id="l3out"></div>
<div class="navb"><a class="btn ghost" href="#l2" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 2</a><a class="btn" href="#l4" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Fitur →</a></div>
</div></section>

<!-- ===================== LANGKAH 4 ===================== -->
<section class="tab" id="l4"><div class="wrap">
<p class="kick">Langkah 4 dari 7</p>
<h2>Fitur: meringkas setiap orang menjadi beberapa angka</h2>
<p class="lead">Dari spektrum, dihitung delapan angka untuk setiap orang, misalnya “berapa persen aktivitas otaknya berupa theta”. Angka inilah yang nanti dibandingkan antar-kelompok.</p>
<div class="ibarat"><b>Pengibaratan</b><p>Dari pelangi tadi, kita ukur seberapa terang warna ungu (theta) dan hijau (alpha). Bisa diukur sebagai “berapa banyak” (daya absolut) atau “berapa bagian dari seluruh cahaya” (daya relatif, persen), seperti takaran gula dalam gram atau dalam persen dari adonan.</p></div>
<div class="blk">
<h3>Batas pita frekuensi</h3>
<div class="ctl">
 <label>Theta mulai (Hz)<input id="t1" type="number" step="0.5" value="4"></label>
 <label>Theta akhir (Hz)<input id="t2" type="number" step="0.5" value="8"></label>
 <label>Alpha mulai (Hz)<input id="a1" type="number" step="0.5" value="8"></label>
 <label>Alpha akhir (Hz)<input id="a2" type="number" step="0.5" value="13"></label>
 <label>Rentang daya total (Hz)<input id="tot" type="text" value="1-40"></label>
 <button class="btn" id="run4" disabled>Hitung ulang</button>
</div>
<div class="msg" id="msg4"></div>
<div id="l4ex"></div>
</div>
<div id="l4out"></div>
<div class="navb"><a class="btn ghost" href="#l3" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 3</a><a class="btn" href="#l5" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Bandingkan kelompok →</a></div>
</div></section>

<!-- ===================== LANGKAH 5 ===================== -->
<section class="tab" id="l5"><div class="wrap">
<p class="kick">Langkah 5 dari 7</p>
<h2>Bandingkan kelompok sehat dan depresi</h2>
<p class="lead">Untuk setiap fitur, angka 27 orang sehat dikumpulkan, angka 29 orang depresi dikumpulkan, lalu diuji: apakah selisih rata-ratanya nyata atau hanya kebetulan?</p>
<div class="ibarat"><b>Pengibaratan</b><p>Kembali ke dua kelas sekolah. Kelas A rata-rata tingginya 160 cm, kelas B 161 cm. Apakah kelas B lebih tinggi? Belum tentu: kalau tinggi siswa dalam satu kelas saja bisa beda 20 cm, selisih 1 cm tidak berarti apa-apa. Uji statistik membandingkan <b>selisih rata-rata</b> dengan <b>variasi antar-orang</b>.</p></div>
<div id="l5out"></div>
<div class="navb"><a class="btn ghost" href="#l4" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 4</a><a class="btn" href="#l6" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Uji model →</a></div>
</div></section>

<!-- ===================== LANGKAH 6 ===================== -->
<section class="tab" id="l6"><div class="wrap">
<p class="kick">Langkah 6 dari 7</p>
<h2>Uji model: bisakah satu orang ditebak kelompoknya?</h2>
<p class="lead">Langkah 5 menjawab “apakah rata-rata kelompok berbeda”. Langkah ini menjawab pertanyaan yang lebih sulit: dari EEG satu orang saja, bisakah ditebak dia sehat atau depresi?</p>
<div class="ibarat"><b>Pengibaratan</b>
<p>Bayangkan seorang murid belajar menebak apakah mangga sudah matang hanya dari beberapa <b>petunjuk</b>: warna, aroma, kekenyalan, berat. Di sini petunjuknya adalah 16 angka EEG tiap orang, dan “matang/belum” adalah depresi/sehat.</p>
<p><b>Cara belajarnya.</b> Awalnya murid tidak tahu apa-apa, jadi setiap mangga ia tebak “50:50”. Ia lalu melihat mangga satu per satu, menebak, dan mencocokkan dengan kunci jawaban. Setiap petunjuk punya <b>bobot</b> (seberapa ia percaya pada petunjuk itu). Petunjuk yang sering membantu tebakan benar dinaikkan bobotnya; yang menyesatkan diturunkan atau dibalik. Ini diulang sampai tebakannya tidak bisa lebih baik lagi.</p>
<p><b>Rem.</b> Murid yang terlalu rajin bisa menghafal hal kebetulan, misalnya “mangga matang selalu ada di keranjang kiri”. Itu benar untuk keranjang hari ini, tetapi salah besok. Karena itu ada “rem” yang menghukum kepercayaan berlebihan pada satu petunjuk. Seberapa kuat rem dipasang ditentukan lewat latihan soal.</p>
<p><b>Ujian jujur.</b> Satu mangga disembunyikan, murid belajar dari mangga sisanya, lalu menebak mangga yang disembunyikan. Diulang untuk setiap mangga. Nilai akhirnya dibandingkan dengan orang yang selalu menjawab “matang”: kalau tidak lebih baik, berarti petunjuknya memang tidak berguna untuk menebak.</p></div>
<div id="l6out"></div>
<div class="navb"><a class="btn ghost" href="#l5" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 5</a><a class="btn" href="#l7" style="display:inline-flex;align-items:center;text-decoration:none">Lanjut: Kesimpulan →</a></div>
</div></section>

<!-- ===================== LANGKAH 7 ===================== -->
<section class="tab" id="l7"><div class="wrap">
<p class="kick">Langkah 7 dari 7</p>
<h2>Kesimpulan</h2>
<p class="lead">Jawaban atas pertanyaan penelitian, disusun otomatis dari hasil langkah 1–6.</p>
<div id="l7out"></div>
<div class="navb"><a class="btn ghost" href="#l6" style="display:inline-flex;align-items:center;text-decoration:none">← Langkah 6</a><a class="btn ghost" href="#l0" style="display:inline-flex;align-items:center;text-decoration:none">Kembali ke awal</a></div>
</div></section>
</main>
<div class="scrim" id="scrim"></div>
<aside class="side" id="side" aria-label="Langkah pipeline">
 <div class="brand"><svg viewBox="0 0 200 26" preserveAspectRatio="none" aria-hidden="true"><path d="M0 13 L30 13 L36 6 L42 20 L48 4 L54 22 L60 13 L95 13 L101 9 L107 17 L113 13 L200 13" fill="none" stroke="var(--h)" stroke-width="1.6" vector-effect="non-scaling-stroke"/></svg><b>EEG · Alpha &amp; Theta</b><span>Pipeline sehat vs depresi</span></div>
 <nav>
  <div class="grp">Pipeline</div>
  <a href="#l0"><span class="n">0</span><span class="t">Mulai</span></a>
  <a href="#l1"><span class="n">1</span><span class="t">Muat data</span><span class="bdg" id="bFiles"></span></a>
  <a href="#l2"><span class="n">2</span><span class="t">Bersihkan sinyal</span></a>
  <a href="#l3"><span class="n">3</span><span class="t">Spektrum</span></a>
  <a href="#l4"><span class="n">4</span><span class="t">Fitur</span></a>
  <a href="#l5"><span class="n">5</span><span class="t">Bandingkan kelompok</span></a>
  <a href="#l6"><span class="n">6</span><span class="t">Uji model</span></a>
  <a href="#l7"><span class="n">7</span><span class="t">Kesimpulan</span></a>
 </nav>
 <div class="sfoot"><button id="theme" type="button">Tema: otomatis</button><span>Semua perhitungan berjalan lokal di browser; data tidak dikirim ke mana pun.</span></div>
</aside>
</div>
<script>
/* Navigasi langkah berbasis hash (#l0 … #l7). Grafik digambar ulang oleh ResizeObserver saat langkahnya terlihat. */
{const q=s=>document.querySelector(s),side=q('#side'),hb=q('#hamb'),scrim=q('#scrim');
 const menu=o=>{side.classList.toggle('open',o);scrim.classList.toggle('on',o);hb.setAttribute('aria-expanded',o);document.body.style.overflow=o&&innerWidth<=900?'hidden':''};
 hb.addEventListener('click',()=>menu(!side.classList.contains('open')));scrim.addEventListener('click',()=>menu(false));
 addEventListener('keydown',e=>{if(e.key==='Escape'&&side.classList.contains('open')){menu(false);hb.focus()}});
 const tabs=[...document.querySelectorAll('.tab')],links=[...document.querySelectorAll('.side nav a')];
 const show=()=>{let id=location.hash.slice(1);if(!tabs.some(t=>t.id===id))id='l0';
  tabs.forEach(t=>t.classList.toggle('on',t.id===id));
  links.forEach(a=>a.getAttribute('href')==='#'+id?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'));
  const a=links.find(a=>a.getAttribute('href')==='#'+id),t=a?a.querySelector('.t').textContent:'';
  document.title=(id==='l0'?'':'Langkah '+id.slice(1)+' · '+t+' · ')+'Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat';q('#mtitle').textContent=id==='l0'?'Mulai':'Langkah '+id.slice(1)+' · '+t;menu(false);
  window.scrollTo(0,0)};
 links.forEach(a=>a.addEventListener('click',()=>menu(false)));
 addEventListener('hashchange',show);show();addEventListener('load',()=>setTimeout(()=>scrollTo(0,0)));
 const T=['otomatis','terang','gelap'],V=['','light','dark'];let ti=Math.max(0,V.indexOf(localStorage.getItem('eegTheme')||''));
 const setT=()=>{V[ti]?document.documentElement.dataset.theme=V[ti]:delete document.documentElement.dataset.theme;q('#theme').textContent='Tema: '+T[ti];try{localStorage.setItem('eegTheme',V[ti])}catch(e){}};
 q('#theme').addEventListener('click',()=>{ti=(ti+1)%3;setT()});setT()}
</script>
<script>
{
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

/* =====================================================================
   TAMPILAN PIPELINE (versi 7). Mesin hitung di atas tidak diubah dari versi 6.
   ===================================================================== */
let files=[];      // satu objek per rekaman: {name,src,fs,ch,dur,hash,group,cond, setelah langkah 2: S,lines,bad,nSeg,nKeep,raw,pre}
let R=null;        // hasil langkah 4–6 (fitur, statistik, model)
let preKey=null;   // pengaturan pembersihan yang terakhir dijalankan
let permTok=0,permRes=null;
const tick=()=>new Promise(r=>setTimeout(r,0));
const pct0=v=>fmt(100*v,0)+'%',ci0=c=>`${fmt(100*c[0],0)}–${fmt(100*c[1],0)}%`;
const verdict=p=>p>=.6?['Depresi','--d']:p<=.4?['Sehat','--h']:['Tidak dapat dipastikan','--mute'];
const msg=(id,t,err)=>{const m=$(id);m.className='msg'+(err?' err':'');m.innerHTML=t};
const prog=(id,v)=>{const p=$(id);p.style.display=v==null?'none':'block';p.firstChild.style.width=(v||0)*100+'%'};
const keyOf=P=>P.ref+'|'+P.thr+'|'+P.line;
const processed=()=>files.length>0&&preKey!=null&&files.every(f=>f.S&&f.pre===preKey);
const cnt=g=>files.filter(f=>f.group===g).length;
const labeled=()=>cnt('Sehat')>=2&&cnt('Depresi')>=2;
const pill=(yes,t)=>`<span class="pill ${yes?'yes':'no'}">${t}</span>`;
const dWord=d=>{d=Math.abs(d);return !Number.isFinite(d)?'–':d<0.2?'sangat kecil':d<0.5?'kecil':d<0.8?'sedang':'besar'};
const lockHtml=(t,href,lbl)=>`<div class="locked">${t}<br><a class="btn ghost" href="${href}" style="display:inline-flex;align-items:center;text-decoration:none;margin-top:12px">${lbl}</a></div>`;

/* ---------- Tombol penjelasan: Cara kerja · Rumus · Cara membaca · Kesimpulan ---------- */
const EX={};let exN=0;
function ex(parts){const id='x'+(++exN);EX[id]=parts;
  return `<div class="ex" data-ex="${id}"><div class="exb">${parts.map((p,i)=>`<button type="button" class="chip" data-k="${i}" aria-expanded="false">${p[0]}</button>`).join('')}</div><div class="exc" hidden></div></div>`}
document.addEventListener('click',e=>{const b=e.target.closest('.ex .chip');if(!b)return;const box=b.closest('.ex'),c=box.querySelector('.exc'),P=EX[box.dataset.ex];if(!P)return;
  const k=+b.dataset.k,was=b.getAttribute('aria-expanded')==='true';box.querySelectorAll('.chip').forEach(x=>x.setAttribute('aria-expanded','false'));
  if(was){c.hidden=true;c.innerHTML='';return}b.setAttribute('aria-expanded','true');c.innerHTML=typeof P[k][1]==='function'?P[k][1]():P[k][1];c.hidden=false});

/* ---------- Status langkah di menu ---------- */
function updNav(){
  const done=[true,files.length>0&&labeled(),processed(),!!R,!!R,!!(R&&R.comp),!!(R&&R.M),!!(R&&R.comp)];
  document.querySelectorAll('.side nav a').forEach((a,i)=>{a.classList.toggle('done',!!done[i]&&i>0);a.querySelector('.n').textContent=done[i]&&i>0?'✓':i});
  $('#bFiles').textContent=files.length||'';$('#clear').disabled=!files.length;$('#run2').disabled=!files.length;$('#run4').disabled=!processed()}

/* ---------- Langkah 0: kartu pita frekuensi ---------- */
{const B=[['Delta','0,5–4 Hz','Tidur dalam. Ibarat dengkuran pelan.',2,''],['Theta','4–8 Hz','Mengantuk, konsentrasi mengingat. Ibarat bersenandung pelan.',6,'hl-t'],['Alpha','8–13 Hz','Terjaga santai, mata tertutup. Ibarat mesin yang “idle”.',10,'hl-a'],['Beta','13–30 Hz','Berpikir aktif, cemas, efek obat penenang.',20,''],['Gamma','> 30 Hz','Pemrosesan cepat; mudah tercampur listrik otot.',40,'']];
$('#bands').innerHTML=B.map(([n,r,t,f,c])=>{let d='';for(let i=0;i<=200;i++){d+=(i?'L':'M')+i+' '+(17-13*Math.sin(2*Math.PI*f*i/200/2.2)).toFixed(1)}
return `<div class="bd ${c}"><b>${n}</b><i>${r}</i><svg viewBox="0 0 200 34" preserveAspectRatio="none"><path d="${d}" fill="none" stroke="var(--ink)" stroke-width="1.2" vector-effect="non-scaling-stroke"/></svg><span class="small">${t}</span></div>`}).join('')}

/* =====================================================================
   LANGKAH 1 — Muat data
   ===================================================================== */
async function readFile(f){return /\.(edf|bdf|rec)$/i.test(f.name)?parseEDF(await f.arrayBuffer(),f.name):parseCSV(await f.text(),f.name)}
function invalidate(){R=null;preKey=null;permRes=null;files.forEach(f=>{delete f.S;delete f.pre})}
async function addFiles(list){
  list=list.filter(f=>/\.(edf|bdf|rec|csv|txt|tsv)$/i.test(f.name));if(!list.length){msg('#msg1','Tidak ada file EDF/CSV yang dikenali.',true);return}
  const errs=[];let i=0;prog('#prog1',0);msg('#msg1','Membaca '+list.length+' file…');
  for(const f of list){try{const o=await readFile(f);files=files.filter(x=>x.name!==f.name);
      files.push({name:f.name,src:f,fs:o.fs,ch:o.ch,dur:o.data[0].length/o.fs,hash:dataHash(o.data),group:guessGroup(f.name),cond:guessCond(f.name)})}
    catch(e){errs.push(esc(f.name)+': '+esc(e.message))}prog('#prog1',++i/list.length);await tick()}
  prog('#prog1',null);files.sort((a,b)=>a.name.localeCompare(b.name));invalidate();
  msg('#msg1',errs.length?'Gagal dibaca: '+errs.join('; '):`${list.length} file dibaca. Periksa tabel di bawah, lalu lanjut ke Langkah 2.`,errs.length);renderAll()}
$('#inp').addEventListener('change',e=>{const L=[...e.target.files];e.target.value='';addFiles(L)});
{const dz=$('#drop');['dragenter','dragover'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.add('on')}));
 ['dragleave','drop'].forEach(ev=>dz.addEventListener(ev,e=>{e.preventDefault();dz.classList.remove('on')}));
 dz.addEventListener('drop',e=>addFiles([...e.dataTransfer.files]))}
$('#clear').addEventListener('click',()=>{files=[];invalidate();msg('#msg1','');renderAll()});
$('#l1out').addEventListener('change',e=>{if(e.target.dataset.g!=null){files[+e.target.dataset.g].group=e.target.value;if(processed())computeAll();else renderAll()}});
$('#l1out').addEventListener('click',e=>{
  if(e.target.id==='dedup'){const seen=new Set(),n0=files.length;files=files.filter(f=>{if(seen.has(f.hash))return false;seen.add(f.hash);return true});msg('#msg1',`${n0-files.length} file duplikat disisihkan.`);if(processed())computeAll();else renderAll();return}
  if(e.target.id==='onlyEC'){files=files.filter(f=>f.cond==='Mata tertutup');if(processed())computeAll();else renderAll();return}
  const x=e.target.closest('[data-x]');if(x){files.splice(+x.dataset.x,1);if(processed())computeAll();else renderAll()}});
const dups=()=>{const seen={},d=[];files.forEach(f=>{if(seen[f.hash]!=null)d.push([files[seen[f.hash]].name,f.name]);else seen[f.hash]=f.name&&files.indexOf(f)});return d};

function renderL1(){
  const ex1=ex([
   ['Cara kerja',`<p>Setiap file EDF (European Data Format) berisi dua bagian: <b>kepala file</b> (nama kanal seperti <code>EEG Fp1-LE</code>, satuan, rentang nilai, jumlah sampel per detik) dan <b>isi rekaman</b> berupa bilangan bulat. Web membaca kepala file, mengubah bilangan bulat menjadi mikrovolt (µV), dan merapikan nama kanal (<code>EEG Fp1-LE</code> → <code>Fp1</code>).</p>
    <p><b>Kelompok dibaca dari nama file</b>: mengandung <code>MDD</code>/<code>depres</code>/<code>pasien</code> → Depresi; mengandung <code>H S1</code>, <code>sehat</code>, <code>healthy</code>, <code>kontrol</code> → Sehat; selain itu “Belum diketahui”. Label bisa diubah di tabel.</p>
    <p><b>Duplikat</b> dikenali dari sidik jari isi sinyal: bila dua file berisi sinyal yang persis sama, itu orang yang sama dan salah satunya harus disisihkan.</p>`],
   ['Rumus',`<p>Isi EDF disimpan sebagai bilangan bulat 16-bit <i>d</i> (−32.768 sampai 32.767). Kepala file memberi rentang digital [d<sub>min</sub>, d<sub>max</sub>] dan rentang fisik [p<sub>min</sub>, p<sub>max</sub>]. Nilai fisiknya:</p>
    <div class="calc">x = (d − d<sub>min</sub>) × (p<sub>max</sub> − p<sub>min</sub>) / (d<sub>max</sub> − d<sub>min</sub>) + p<sub>min</sub></div>
    <p class="small mute">Contoh angka karangan untuk ilustrasi: bila −32.768…32.767 dipetakan ke −3.200…3.200 µV, nilai digital 1.000 menjadi (1.000 + 32.768) × 6.400 / 65.535 − 3.200 ≈ 97,7 µV.</p>
    <p>Durasi rekaman = jumlah sampel ÷ frekuensi sampling (256 sampel/detik).</p>`],
   ['Cara membaca',`<ul><li><b>Kelompok</b>: label sehat/depresi hasil membaca nama file. Pastikan semua <code>H S…</code> = Sehat dan <code>MDD S…</code> = Depresi.</li><li><b>Kondisi</b>: “Mata tertutup” untuk file <code>EC</code>. Jangan dicampur dengan mata terbuka, karena alpha jauh lebih besar saat mata tertutup.</li><li><b>Durasi</b> dan <b>Fs</b> (sampel per detik): semua seharusnya ±5 menit dan 256 Hz.</li><li>Peringatan merah muncul bila ada file duplikat atau kondisi campuran.</li></ul>`],
   ['Kesimpulan',()=>files.length?`<p>${files.length} rekaman dibaca: <span class="H">${cnt('Sehat')} sehat</span>, <span class="D">${cnt('Depresi')} depresi</span>${cnt('Belum diketahui')?`, ${cnt('Belum diketahui')} belum diketahui`:''}. ${dups().length?`<b class="D">Masih ada ${dups().length} file duplikat</b>; sisihkan dulu supaya orang yang sama tidak dihitung dua kali.`:'Tidak ada duplikat.'} ${labeled()?'Data siap dibersihkan di Langkah 2.':'Minimal perlu 2 file sehat dan 2 file depresi.'}</p>`:'<p>Belum ada file. Seret semua file <code>… EC.edf</code> dari dataset Mumtaz ke kotak di atas.</p>']]);
  if(!files.length){$('#l1out').innerHTML=`<div class="blk"><h3>Penjelasan langkah ini</h3>${ex1}</div>`;return}
  const d=dups(),conds=new Set(files.map(f=>f.cond).filter(c=>c!=='–'));
  $('#l1out').innerHTML=`<div class="blk"><h3>Hasil langkah 1</h3>
   <div class="kv"><div><b>${files.length}</b><span>file dibaca</span></div><div><b class="H">${cnt('Sehat')}</b><span>sehat</span></div><div><b class="D">${cnt('Depresi')}</b><span>depresi</span></div><div><b>${cnt('Belum diketahui')}</b><span>belum diketahui</span></div><div><b${d.length?' class="D"':''}>${d.length}</b><span>duplikat</span></div></div>
   ${d.length?`<p class="msg err">Isi file identik: ${d.map(x=>esc(x[1])+' = '+esc(x[0])).join('; ')}. <button class="btn ghost" id="dedup" style="min-height:36px">Sisihkan duplikat</button></p>`:''}
   ${conds.size>1?`<p class="msg err">Kondisi rekaman bercampur (${[...conds].join(', ')}). <button class="btn ghost" id="onlyEC" style="min-height:36px">Pakai hanya mata tertutup</button></p>`:''}
   ${ex1}</div>
  <div class="tbl-wrap"><table class="stack"><thead><tr><th>File</th><th>Kelompok</th><th>Kondisi</th><th class="n">Durasi (detik)</th><th class="n">Fs (Hz)</th><th class="n">Kanal</th><th></th></tr></thead><tbody>
  ${files.map((f,i)=>`<tr><td>${esc(f.name)}</td><td><select data-g="${i}" aria-label="Kelompok ${esc(f.name)}">${['Sehat','Depresi','Belum diketahui'].map(g=>`<option${g===f.group?' selected':''}>${g}</option>`).join('')}</select></td><td class="small">${f.cond}</td><td class="n">${fmt(f.dur,0)}</td><td class="n">${fmt(f.fs,0)}</td><td class="n" title="${esc(f.ch.join(', '))}">${f.ch.length}</td><td><button class="btn ghost" style="min-height:36px;padding:0 10px" data-x="${i}" aria-label="Hapus ${esc(f.name)}">✕</button></td></tr>`).join('')}
  </tbody></table></div>`}

/* =====================================================================
   LANGKAH 2 — Bersihkan sinyal
   ===================================================================== */
async function processAll(){
  if(!files.length)return;const P=preSettings(),key=keyOf(P);$('#run2').disabled=true;let i=0;prog('#prog2',0);msg('#msg2',`Membersihkan ${files.length} rekaman… (±0,5 detik per file)`);
  try{for(const f of files){const o=await readFile(f.src);preprocess(o,P);
      Object.assign(f,{ch:o.ch,S:o.S,lines:o.lines,lineFix:o.lineFix,bad:o.bad,L:o.L,nSeg:o.nSeg,nKeep:o.nKeep,rejFail:o.rejFail,pre:key,
        raw:o.data.map(x=>Float32Array.from(x.subarray(0,Math.min(x.length,Math.round(60*o.fs)))))});prog('#prog2',++i/files.length);await tick()}
    preKey=key;prog('#prog2',null);computeAll();msg('#msg2','Selesai. Hasil pembersihan ada di bawah; spektrum dan fitur juga sudah dihitung.')}
  catch(e){prog('#prog2',null);msg('#msg2','Terjadi galat: '+esc(e.message),true)}
  $('#run2').disabled=false}
$('#run2').addEventListener('click',processAll);
['ref','thr','line'].forEach(id=>$('#'+id).addEventListener('change',()=>renderL2()));

function rejStats(){const g=n=>files.filter(f=>f.group===n&&f.nSeg).map(f=>1-f.nKeep/f.nSeg);const h=g('Sehat'),d=g('Depresi');return {h,d,t:h.length>1&&d.length>1?ttest(h,d):null}}
function renderL2(){
  const P=preSettings();
  $('#l2ex').innerHTML=ex([
   ['Cara kerja',`<ol><li><b>Referensi.</b> Tegangan EEG selalu diukur terhadap satu titik acuan. Dataset Mumtaz memakai kedua telinga. Pilihan “CAR” mengganti acuan menjadi rata-rata semua kanal.</li>
     <li><b>Potong-potong.</b> Rekaman dipotong menjadi potongan 2 detik (512 sampel) yang saling bertumpuk separuh (bergeser 1 detik). Rekaman 5 menit menghasilkan ±299 potongan.</li>
     <li><b>Buang potongan kotor.</b> Di tiap potongan, kemiringan lambat dibuang dulu, lalu dicari simpangan terbesar. Bila di kanal mana pun melebihi ambang (bawaan 100 µV), potongan itu dibuang dari semua kanal. EEG normal saat istirahat hanya 10–50 µV; kedip mata dan gerakan jauh di atas 100 µV.</li>
     <li><b>Hapus dengung alat.</b> Dicari puncak spektrum yang sangat tajam (lebar ≤ 0,4 Hz) dan sangat tinggi (≥ 8× sekitarnya). Gelombang otak tidak pernah setajam itu, jadi puncak seperti ini berasal dari alat. Puncaknya diratakan (interpolasi spektrum).</li></ol>`],
   ['Rumus',`<h4>Referensi rata-rata (CAR)</h4><div class="calc">x′<sub>c</sub>(n) = x<sub>c</sub>(n) − (1/C) · Σ<sub>j=1..C</sub> x<sub>j</sub>(n)   <span class="c">C = jumlah kanal</span></div>
     <h4>Membuang kemiringan dan menilai potongan</h4><div class="calc">x̃(n) = x(n) − (a + b·n)   <span class="c">a, b dari garis lurus terbaik (kuadrat terkecil)</span><br>potongan dibuang bila  max<sub>n</sub> |x̃(n)| &gt; ambang  pada kanal mana pun</div>
     <h4>Dengung alat (derau pita sempit)</h4><div class="calc">puncak di f₀ dianggap derau bila  P(f₀) ≥ 8 × median P(sekitar f₀ ± 0,5–2 Hz)  dan  lebar setengah-daya ≤ 0,4 Hz</div>
     <div class="calc">ln P(f) diganti garis lurus antara f₀ − 1,5 Hz dan f₀ + 1,5 Hz, untuk semua f dalam f₀ ± 1 Hz   <span class="c">(Leske &amp; Dalal, 2019)</span></div>`],
   ['Cara membaca',`<ul><li><b>Referensi</b>: biarkan “Sesuai rekaman”. CAR hanya untuk menguji apakah hasil berubah bila acuannya diganti.</li><li><b>Ambang µV</b>: makin kecil, makin banyak potongan dibuang. 0 = tidak ada yang dibuang.</li><li><b>Dengung alat</b>: “Deteksi &amp; hapus” adalah pilihan yang benar. “Biarkan” hanya untuk menunjukkan bahayanya: dengung 4,4–5,6 Hz pada 10 rekaman sehat akan terbaca sebagai “theta tinggi”.</li><li>Setiap kali pengaturan diubah, klik <b>Jalankan pembersihan</b> lagi; langkah 3–7 ikut dihitung ulang.</li></ul>`],
   ['Kesimpulan',()=>processed()?l2Concl():'<p>Pembersihan belum dijalankan. Klik <b>Jalankan pembersihan</b>.</p>']]);
  if(!files.length){$('#l2out').innerHTML=lockHtml('Belum ada data. Muat file EDF di Langkah 1 dulu.','#l1','← Ke Langkah 1');return}
  const stale=preKey!=null&&keyOf(P)!==preKey;
  if(!processed()){$('#l2out').innerHTML=`<div class="locked">${files.length} rekaman siap dibersihkan. Klik <b>Jalankan pembersihan</b> di atas.</div>`;return}
  const rs=rejStats(),ln=g=>files.filter(f=>f.group===g&&f.lines.length).length,fail=files.filter(f=>f.rejFail).length,tot=files.reduce((s,f)=>s+f.nSeg,0),keep=files.reduce((s,f)=>s+f.nKeep,0);
  const opts=files.map((f,i)=>`<option value="${i}">${esc(f.name)}${f.lines.length?' · ada dengung':''}${f.nKeep<f.nSeg?` · ${f.nSeg-f.nKeep} potongan dibuang`:''}</option>`).join('');
  const sel=Math.max(0,files.findIndex(f=>f.nKeep<f.nSeg));
  $('#l2out').innerHTML=(stale?`<p class="msg err">Pengaturan di atas sudah diubah tetapi belum dijalankan. Hasil di bawah masih memakai pengaturan lama.</p>`:'')+
  `<div class="blk"><h3>Hasil pembersihan</h3>
   <div class="kv"><div><b>${fmt(100*keep/tot,1)}%</b><span>potongan dipakai (${keep.toLocaleString('id-ID')} dari ${tot.toLocaleString('id-ID')})</span></div>
   <div><b><span class="H">${fmt(100*mean(rs.h),1)}%</span> · <span class="D">${fmt(100*mean(rs.d),1)}%</span></b><span>rata-rata dibuang: sehat · depresi${rs.t?` (p ${fp(rs.t.p)})`:''}</span></div>
   <div><b><span class="H">${ln('Sehat')}</span> · <span class="D">${ln('Depresi')}</span></b><span>file berdengung: sehat · depresi (${preKey.endsWith('|1')?'dihapus':'<b class="D">dibiarkan</b>'})</span></div>
   ${fail?`<div><b class="D">${fail}</b><span>file terlalu kotor (semua potongan dipakai)</span></div>`:''}</div>
   ${ex([['Cara membaca',`<ul><li><b>Potongan dipakai</b>: dari seluruh potongan 2 detik, berapa persen yang lolos dan dipakai menghitung spektrum.</li><li><b>Rata-rata dibuang</b> sehat vs depresi: bila sangat berbeda (p &lt; 0,05), kualitas rekaman kedua kelompok tidak setara dan bisa menjadi perancu.</li><li><b>File berdengung</b>: jumlah rekaman yang punya puncak tajam buatan alat.</li></ul>`],
        ['Rumus',()=>`<div class="calc">% dibuang per orang = 1 − (potongan dipakai ÷ potongan total)</div><p>Perbandingan sehat vs depresi memakai uji-t Welch (penjelasan lengkap di Langkah 5):</p><div class="calc">sehat: rata-rata ${fmt(100*mean(rs.h),2)}%, SD ${fmt(100*sd(rs.h),2)}%, n = ${rs.h.length}<br>depresi: rata-rata ${fmt(100*mean(rs.d),2)}%, SD ${fmt(100*sd(rs.d),2)}%, n = ${rs.d.length}<br>t = ${fmt(rs.t.t,3)}, df = ${fmt(rs.t.df,1)}, p = ${fp(rs.t.p)}</div>`],
        ['Kesimpulan',l2Concl]])}</div>
  <div class="blk"><h3>Lihat sinyal mentah</h3>
   <div class="ctl"><label>Rekaman<select id="rawSel">${opts}</select></label></div>
   <div class="fig raw" id="rawFig" style="height:${Math.max(300,(files[sel].ch.length)*20+40)}px"><svg></svg></div>
   <label class="small mute slide">Mulai detik ke-<b id="rawT">0</b><input type="range" min="0" max="50" value="0" step="1" id="rawRange" aria-label="Geser jendela sinyal"></label>
   ${ex([['Cara membaca',`<ul><li>Setiap baris satu kanal (elektroda); sumbu mendatar waktu (10 detik per layar), geser dengan penggeser.</li><li><b>Latar merah muda</b> = potongan yang dibuang karena simpangannya melebihi ambang (biasanya kedip mata di Fp1/Fp2 atau gerak).</li><li>Garis tegak merah di kanan menunjukkan skala 50 µV.</li><li>Ditampilkan 60 detik pertama tiap rekaman.</li></ul>`]])}</div>
  <div class="blk"><h3>Rincian per rekaman</h3>
   <div class="tbl-wrap"><table class="stack"><thead><tr><th>File</th><th>Kelompok</th><th class="n">Potongan dipakai</th><th>Dengung alat terdeteksi</th></tr></thead><tbody>
   ${files.map(f=>`<tr><td>${esc(f.name)}</td><td class="${f.group==='Sehat'?'H':f.group==='Depresi'?'D':''}">${f.group}</td><td class="n"${f.nKeep<0.5*f.nSeg?' style="color:var(--d)"':''}>${f.nKeep}/${f.nSeg} (${fmt(100*f.nKeep/f.nSeg,0)}%)${f.rejFail?' · terlalu kotor':''}</td><td class="small"${f.lines.length?' style="color:var(--d)"':''}>${f.lines.length?f.lines.map(l=>fmt(l.f,2)+' Hz ('+fmt(l.r,0)+'×)').join(', ')+(f.lineFix?' · dihapus':' · dibiarkan'):'–'}</td></tr>`).join('')}
   </tbody></table></div>
   ${ex([['Cara membaca',`<p><b>Potongan dipakai</b>: lolos/total. Merah bila kurang dari separuh lolos. <b>Dengung alat</b>: frekuensi puncak tajam dan berapa kali lipat tingginya dibanding sekitarnya (mis. “5,63 Hz (273×)”). Puncak di 2× dan 3× frekuensi yang sama adalah “harmonik” dari dengung yang sama, ciri khas sinyal buatan alat.</p>`]])}</div>`;
  $('#rawSel').value=sel;drawRaw()}
function drawRaw(){const i=+$('#rawSel').value,f=files[i],box=$('#rawFig');if(!f||!f.raw)return;box.style.height=Math.max(300,f.ch.length*20+40)+'px';
  const old=box.querySelector('svg'),sv=document.createElementNS('http://www.w3.org/2000/svg','svg');old.replaceWith(sv);
  const rg=$('#rawRange');rg.max=Math.max(0,Math.floor(f.raw[0].length/f.fs-10));rg.value=0;$('#rawT').textContent=0;let st=0;const redraw=rawFig(sv,f,()=>st);
  rg.oninput=()=>{st=+rg.value;$('#rawT').textContent=st;redraw()}}
$('#l2out').addEventListener('change',e=>{if(e.target.id==='rawSel')drawRaw()});
function l2Concl(){const rs=rejStats(),ln=g=>files.filter(f=>f.group===g&&f.lines.length).length,fixed=preKey&&preKey.endsWith('|1'),thr=+preKey.split('|')[1];
  return `<p>${thr>0?`Dengan ambang ${thr} µV, rata-rata <span class="H">${fmt(100*mean(rs.h),1)}%</span> potongan orang sehat dan <span class="D">${fmt(100*mean(rs.d),1)}%</span> potongan pasien depresi dibuang. ${rs.t&&rs.t.p<0.05?`<b class="D">Perbedaannya bermakna (p ${fp(rs.t.p)})</b>: kualitas rekaman kedua kelompok tidak setara, dan ini bisa memengaruhi perbandingan.`:`Perbedaannya tidak bermakna (p ${rs.t?fp(rs.t.p):'–'}), jadi kualitas rekaman kedua kelompok setara.`}`:'Penolakan potongan dimatikan, jadi semua potongan (termasuk yang berisi kedip dan gerak) ikut dihitung.'}</p>
   <p>Dengung alat ditemukan pada <span class="H">${ln('Sehat')} rekaman sehat</span> dan <span class="D">${ln('Depresi')} rekaman depresi</span>. ${fixed?'Semuanya sudah dihapus, sehingga tidak ikut terhitung sebagai gelombang otak.':`<b class="D">Dengung dibiarkan</b>: karena dengung 4,4–5,6 Hz menumpuk di kelompok sehat, “theta” kelompok sehat akan tampak lebih tinggi padahal berasal dari alat. Pilih “Deteksi &amp; hapus” untuk analisis yang benar.`}</p>`}

/* =====================================================================
   LANGKAH 3 — Spektrum
   ===================================================================== */
const grpSpec=L=>{if(!L.length)return null;const n=Math.min(...L.map(x=>x.spec.length));const out=[];for(let i=0;i<n;i++){const v=L.map(x=>Math.log10(x.spec[i][1]));out.push([L[0].spec[i][0],mean(v)])}return out};
const bandMean=(g,a,b)=>{const v=g.filter(p=>p[0]>=a&&p[0]<b).map(p=>p[1]);return mean(v)};
function renderL3(){
  if(!processed()||!R){$('#l3out').innerHTML=lockHtml('Spektrum dihitung setelah sinyal dibersihkan. Jalankan pembersihan di Langkah 2 dulu.','#l2','← Ke Langkah 2');return}
  const B=R.band,gh=grpSpec(R.H),gd=grpSpec(R.D),cmp=R.comp;
  const rat=(a,b)=>cmp?Math.pow(10,bandMean(gd,a,b)-bandMean(gh,a,b)):NaN;
  const P=R.pre,lfBad=P.lfT&&P.lfT.p<0.01;
  const opts=R.subj.map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  $('#l3out').innerHTML=`${cmp?`<div class="blk"><h3>Spektrum rata-rata kelompok</h3>
   <div class="fig psd" id="psd"><svg></svg></div>
   ${ex([['Cara kerja',`<ol><li>Setiap potongan 2 detik yang lolos pembersihan dikurangi rata-ratanya, lalu dikalikan <b>jendela Hann</b> (bentuk lonceng) supaya ujung-ujung potongan halus.</li><li>Potongan diubah dengan <b>FFT</b> (transformasi Fourier cepat) menjadi daftar kekuatan untuk frekuensi 0; 0,5; 1; … 128 Hz.</li><li>Hasil semua potongan <b>dirata-rata</b> (metode Welch), sehingga spektrumnya stabil.</li><li>Dilakukan untuk setiap kanal. Gambar ini merata-ratakan semua kanal, lalu semua orang dalam satu kelompok.</li></ol>`],
     ['Rumus',`<div class="calc">jendela Hann: w[n] = 0,5 − 0,5·cos(2πn/L),  n = 0 … L−1,  L = 512</div>
      <div class="calc">P(f<sub>k</sub>) = (1/K) · Σ<sub>potongan</sub> |X<sub>k</sub>|² / (f<sub>s</sub> · Σ<sub>n</sub> w[n]²) × 2   <span class="c">satuan µV²/Hz</span></div>
      <div class="calc">X<sub>k</sub> = Σ<sub>n</sub> w[n]·x[n]·e<sup>−i2πkn/L</sup>   <span class="c">(FFT)</span><br>resolusi Δf = f<sub>s</sub> / L = 256 / 512 = 0,5 Hz</div>
      <p class="small mute">K = jumlah potongan yang lolos. Hasil web identik dengan <code>scipy.signal.welch</code> (selisih &lt; 10⁻¹⁴).</p>`],
     ['Cara membaca',`<ul><li>Sumbu mendatar: frekuensi (Hz). Sumbu tegak: kekuatan (µV²/Hz) dalam <b>skala logaritma</b>: setiap garis bantu = 10 kali lipat.</li><li>Pita ungu = theta, pita hijau = alpha. Puncak di sekitar 10 Hz adalah ritme alpha khas mata tertutup.</li><li>Garis = rata-rata kelompok; bayangan tipis = ±1 galat baku (ketidakpastian rata-rata). Bila bayangan kedua kelompok saling menumpuk, bedanya kecil.</li></ul>`],
     ['Kesimpulan',()=>`<p>Dibanding kelompok sehat, rata-rata spektrum kelompok depresi di pita theta ${fmt(B.t1,1)}–${fmt(B.t2,1)} Hz <b>${fmt(rat(B.t1,B.t2),2)}×</b>, di pita alpha ${fmt(B.a1,1)}–${fmt(B.a2,1)} Hz <b>${fmt(rat(B.a1,B.a2),2)}×</b>, di beta 15–30 Hz <b>${fmt(rat(15,30),2)}×</b>, dan di 1–2 Hz <b>${fmt(rat(1,2),2)}×</b> (1× = sama).</p><p>Ini baru gambaran rata-rata. Apakah perbedaan di theta dan alpha <b>nyata atau kebetulan</b> diuji di Langkah 5. ${Math.abs(Math.log(rat(15,30)))>Math.log(1.3)?'Perbedaan terbesar justru berada di luar pita yang diteliti (beta), yang bisa berasal dari obat, ketegangan otot, atau alat.':''}</p>`]])}</div>`:''}
  ${lfBad?`<div class="blk" style="border-color:var(--d)"><h3>Peringatan: bentuk spektrum di bawah 3 Hz berbeda antarkelompok</h3>
   <p>Indeks log<sub>10</sub>[P(1 Hz)/P(3 Hz)]: <span class="H">sehat ${fmt(P.lfM[0],2)}</span> vs <span class="D">depresi ${fmt(P.lfM[1],2)}</span> (Mann–Whitney p ${fp(P.lfT.p)}).</p>
   ${ex([['Apa artinya?',`<p>Alat EEG punya filter yang membuang frekuensi sangat rendah. Bila filter itu disetel berbeda untuk dua kelompok, daya di 1–2 Hz ikut berbeda walaupun otaknya sama. Nilai negatif berarti daya 1 Hz ditekan (filter lebih ketat). Beda sebesar ini hampir pasti berasal dari <b>pengaturan alat yang berbeda</b>, bukan dari otak.</p>`],
     ['Apa yang harus dilakukan?',`<p>Sebutkan sebagai keterbatasan. Untuk menguji pengaruhnya, ubah “Rentang daya total” di Langkah 4 menjadi <code>2-40</code> lalu bandingkan hasilnya. Hati-hati: pengaturan yang dipilih setelah melihat data bersifat eksploratif.</p>`]])}</div>`:''}
  <div class="blk"><h3>Spektrum satu orang</h3>
   <div class="ctl"><label>Rekaman<select id="specSel">${opts}</select></label></div>
   <div class="fig spec" id="specFig"><svg></svg></div>
   <div class="legend small"><span><i class="sw" style="background:var(--ink)"></i>Orang ini</span>${cmp?'<span><i class="sw" style="background:var(--h)"></i>Rata-rata sehat</span><span><i class="sw" style="background:var(--d)"></i>Rata-rata depresi</span>':''}</div>
   ${ex([['Cara membaca',`<p>Garis hitam = spektrum orang yang dipilih; garis putus-putus = rata-rata kelompok. Bandingkan tinggi garis hitam di pita ungu (theta) dan hijau (alpha) dengan kedua garis putus-putus. Banyak orang berada di antara keduanya atau di luar keduanya; inilah sebabnya satu orang sulit ditebak kelompoknya.</p>`]])}</div>`;
  if(cmp)psdFig(R);drawSpec()}
function drawSpec(){const sel=$('#specSel');if(!sel||!R)return;const s=R.subj[+sel.value],box=$('#specFig'),old=box.querySelector('svg'),sv=document.createElementNS('http://www.w3.org/2000/svg','svg');old.replaceWith(sv);
  const L=[[s.spec.map(p=>[p[0],Math.log10(p[1])]),'--ink',2.2,'']];if(R.comp){L.push([grpSpec(R.H),'--h',1.6,'5 4'],[grpSpec(R.D),'--d',1.6,'5 4'])}lineFig(sv,L,R.band)}
$('#l3out').addEventListener('change',e=>{if(e.target.id==='specSel')drawSpec()});

/* =====================================================================
   LANGKAH 4 — Fitur
   ===================================================================== */
const FD={
 thRel:{apa:'Porsi gelombang theta dari seluruh aktivitas otak 1–40 Hz, dalam persen.',ib:'Persentase gula dalam adonan: bukan berapa gram, tetapi berapa bagian dari keseluruhan.',hip:'Sebagian studi menduga theta (terutama di dahi) lebih tinggi pada depresi.',r:'100 × daya theta ÷ daya total, dirata-rata 17 kanal (tanpa Fp1/Fp2).'},
 alRel:{apa:'Porsi gelombang alpha dari seluruh aktivitas otak 1–40 Hz, dalam persen.',ib:'Seberapa besar bagian “mesin idle” dari seluruh suara mesin.',hip:'Sebagian studi menduga alpha lebih tinggi pada depresi (otak kurang aktif).',r:'100 × daya alpha ÷ daya total, dirata-rata 17 kanal.'},
 thAbs:{apa:'Kekuatan gelombang theta dalam µV², rata-rata 17 kanal.',ib:'Takaran gula dalam gram. Dipengaruhi juga oleh hal di luar otak, seperti tebal tengkorak dan kontak elektroda.',hip:'Theta lebih tinggi pada depresi (sebagian studi).',r:'Σ P(f)·Δf untuk f di pita theta, dirata-rata 17 kanal. Diuji dalam skala ln.'},
 alAbs:{apa:'Kekuatan gelombang alpha dalam µV², rata-rata 17 kanal.',ib:'Volume suara “mesin idle” dalam desibel mentah.',hip:'Alpha lebih tinggi pada depresi (sebagian studi).',r:'Σ P(f)·Δf untuk f di pita alpha, dirata-rata 17 kanal. Diuji dalam skala ln.'},
 tar:{apa:'Berapa kali kekuatan theta dibanding alpha.',ib:'Perbandingan nada rendah dan nada sedang dalam satu lagu. Lebih dari 1 berarti theta lebih dominan.',hip:'Pergeseran ke frekuensi lambat dikaitkan dengan kantuk dan sebagian gangguan.',r:'rata-rata daya theta ÷ rata-rata daya alpha. Diuji dalam skala ln.'},
 faa:{apa:'Selisih alpha dahi kanan (F4) dan kiri (F3), dalam skala logaritma.',ib:'Membandingkan lampu istirahat kanan dan kiri: alpha tinggi berarti area itu sedang “istirahat”. Positif = kanan lebih istirahat dari kiri.',hip:'Model Davidson: pada depresi dahi kiri kurang aktif, sehingga FAA lebih rendah atau negatif.',r:'ln(alpha F4) − ln(alpha F3).'},
 paf:{apa:'Frekuensi tempat alpha paling kuat, di kanal belakang kepala (O/P).',ib:'Nada dasar seseorang saat bersiul santai.',hip:'Sebagian studi melaporkan alpha lebih lambat pada depresi.',r:'puncak 7–13 Hz, diperhalus interpolasi parabola.'},
 cog:{apa:'Frekuensi “titik berat” alpha pada 7–13 Hz.',ib:'Titik seimbang jungkat-jungkit yang dibebani kekuatan setiap frekuensi.',hip:'Sama dengan PAF, tetapi tetap ada walau puncaknya tidak jelas.',r:'Σ f·P(f) ÷ Σ P(f) pada 7–13 Hz.'}};
$('#run4').addEventListener('click',()=>{try{computeAll();msg('#msg4','Fitur, perbandingan, dan model sudah dihitung ulang dengan batas pita baru.')}catch(e){msg('#msg4',esc(e.message),true)}});
function renderL4(){
  $('#l4ex').innerHTML=ex([
   ['Cara kerja',`<p>Untuk setiap orang dan setiap kanal, kekuatan spektrum <b>dijumlahkan</b> di dalam pita theta, pita alpha, dan rentang total. Hasilnya dirata-rata ke 17 kanal (Fp1 dan Fp2 tidak dipakai karena tepat di atas mata dan paling terganggu kedipan). Dari sini dihitung delapan fitur. Batas pita bisa diubah; klik <b>Hitung ulang</b> dan langkah 5–7 ikut diperbarui.</p>`],
   ['Rumus',`<div class="calc">Daya pita [a, b) = Σ<sub>a ≤ f &lt; b</sub> P(f) × Δf   <span class="c">µV², Δf = 0,5 Hz</span><br>Daya relatif (%) = 100 × daya pita ÷ daya [1, 40)</div><p class="small mute">Batas “setengah terbuka” [a, b) membuat frekuensi 8 Hz hanya dihitung sekali (masuk alpha, tidak masuk theta).</p>`],
   ['Cara membaca',`<ul><li>Batas bawaan: theta 4–8 Hz, alpha 8–13 Hz, total 1–40 Hz. Penelitian lain kadang memakai alpha 8–12 Hz.</li><li>Mengubah batas pasti mengubah angka (lebih sedikit frekuensi yang dijumlahkan). Yang penting dilihat adalah apakah <b>kesimpulan</b> di Langkah 5 berubah.</li></ul>`]]);
  if(!processed()||!R){$('#l4out').innerHTML=lockHtml('Fitur dihitung dari spektrum. Jalankan pembersihan di Langkah 2 dulu.','#l2','← Ke Langkah 2');return}
  const opts=R.subj.map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  $('#l4out').innerHTML=`<div class="blk"><h3>Delapan fitur yang dihitung</h3><div class="fcards">${FEAT.map(([k,l,u])=>`<div class="fcard"><h4>${l}${u?` <span class="small mute">(${u})</span>`:''}</h4><p class="small" style="margin:6px 0">${FD[k].apa}</p><p class="small mute" style="margin:0"><b>Ibarat:</b> ${FD[k].ib}</p><div class="calc" style="margin-top:8px;white-space:normal">${FD[k].r}</div></div>`).join('')}</div></div>
  <div class="blk"><h3>Contoh hitungan untuk satu orang</h3><div class="ctl"><label>Rekaman<select id="wkSel">${opts}</select></label></div><div id="wk"></div></div>
  <div class="blk"><h3>Tabel fitur semua orang</h3>
   <div class="tbl-wrap"><table class="stack"><thead><tr><th>Orang</th><th>Kelompok</th><th class="n">θ rel %</th><th class="n">α rel %</th><th class="n">θ abs µV²</th><th class="n">α abs µV²</th><th class="n">θ/α</th><th class="n">FAA</th><th class="n">PAF Hz</th><th class="n">CoG Hz</th></tr></thead><tbody>
   ${R.subj.map(s=>`<tr><td>${esc(s.name)}</td><td class="${s.group==='Sehat'?'H':s.group==='Depresi'?'D':''}">${s.group}</td><td class="n">${fmt(s.thRel,1)}</td><td class="n">${fmt(s.alRel,1)}</td><td class="n">${fmt(s.thAbs,2)}</td><td class="n">${fmt(s.alAbs,2)}</td><td class="n">${fmt(s.tar,2)}</td><td class="n">${fmt(s.faa,3)}</td><td class="n">${fmt(s.paf,2)}</td><td class="n">${fmt(s.cog,2)}</td></tr>`).join('')}
   </tbody></table></div>
   ${ex([['Cara membaca',`<p>Satu baris = satu orang = delapan angka. Inilah “tinggi badan” yang nanti dibandingkan antar-kelas di Langkah 5. Perhatikan betapa lebarnya variasi antar-orang dalam satu kelompok, misalnya alpha relatif bisa dari belasan sampai lebih dari 60%.</p>`],
     ['Kesimpulan',()=>{const H=R.H,D=R.D;return `<p>Rata-rata kelompok: theta relatif <span class="H">${fmt(mean(H.map(s=>s.thRel)),1)}%</span> vs <span class="D">${fmt(mean(D.map(s=>s.thRel)),1)}%</span>; alpha relatif <span class="H">${fmt(mean(H.map(s=>s.alRel)),1)}%</span> vs <span class="D">${fmt(mean(D.map(s=>s.alRel)),1)}%</span>. Apakah perbedaan itu bermakna dijawab di Langkah 5.</p>`}]])}</div>`;
  drawWork()}
$('#l4out').addEventListener('change',e=>{if(e.target.id==='wkSel')drawWork()});
function drawWork(){const sel=$('#wkSel');if(!sel)return;const s=R.subj[+sel.value],f=files.find(x=>x.name===s.name),B=R.band;
  let k=f.ch.findIndex(c=>/^O1$/i.test(c));if(k<0)k=f.ch.findIndex(c=>region(c)!=='Fp');if(k<0)k=0;
  const S=f.S[k],df=S.df,bins=[];for(let i=0;i<S.P.length;i++){const fr=i*df;if(fr>=B.a1&&fr<B.a2)bins.push([fr,S.P[i]])}
  const sumP=bins.reduce((a,b)=>a+b[1],0),al=sumP*df,th=bandP(S,B.t1,B.t2),tot=bandP(S,B.o1,B.o2),mx=Math.max(...bins.map(b=>b[1]));
  const per=s.per,F3=per.F3,F4=per.F4,nCh=Object.values(per).filter(v=>v.r!=='Fp').length;
  $('#wk').innerHTML=`<p><b>${esc(s.name)}</b> (${s.group}). Contoh memakai kanal <b>${esc(f.ch[k])}</b>.</p>
  <h4>1. Daya alpha di kanal ${esc(f.ch[k])}</h4><p class="small mute" style="margin:0">Spektrum di setiap frekuensi alpha (µV²/Hz):</p>
  <div class="wbars" style="grid-template-columns:repeat(${bins.length},minmax(0,1fr))">${bins.map(b=>`<i style="height:${100*b[1]/mx}%" title="${fmt(b[0],1)} Hz: ${fmt(b[1],2)}"></i>`).join('')}</div>
  <div class="calc">${bins.map(b=>`P(${fmt(b[0],1)})=${fmt(b[1],2)}`).join(' + ')}<br>= ${fmt(sumP,2)} µV²/Hz  × Δf ${fmt(df,1)} Hz  = <b>${fmt(al,2)} µV²</b>   <span class="c">← daya alpha kanal ini</span></div>
  <h4>2. Daya theta dan daya total di kanal yang sama</h4>
  <div class="calc">daya theta [${fmt(B.t1,1)}, ${fmt(B.t2,1)}) = ${fmt(th,2)} µV²<br>daya total [${fmt(B.o1,0)}, ${fmt(B.o2,0)}) = ${fmt(tot,2)} µV²</div>
  <h4>3. Daya relatif kanal ini</h4>
  <div class="calc">alpha relatif = 100 × ${fmt(al,2)} ÷ ${fmt(tot,2)} = <b>${fmt(100*al/tot,1)}%</b><br>theta relatif = 100 × ${fmt(th,2)} ÷ ${fmt(tot,2)} = <b>${fmt(100*th/tot,1)}%</b></div>
  <h4>4. Rata-rata ${nCh} kanal → fitur orang ini</h4>
  <div class="calc">theta relatif = ${fmt(s.thRel,1)}%   alpha relatif = ${fmt(s.alRel,1)}%<br>theta absolut = ${fmt(s.thAbs,2)} µV²   alpha absolut = ${fmt(s.alAbs,2)} µV²<br>rasio θ/α = ${fmt(s.thAbs,2)} ÷ ${fmt(s.alAbs,2)} = ${fmt(s.tar,2)}</div>
  ${F3&&F4?`<h4>5. Asimetri alpha frontal (FAA)</h4><div class="calc">FAA = ln(alpha F4) − ln(alpha F3) = ln(${fmt(F4.al,2)}) − ln(${fmt(F3.al,2)}) = ${fmt(Math.log(F4.al),3)} − ${fmt(Math.log(F3.al),3)} = <b>${fmt(s.faa,3)}</b></div><p class="small mute">${s.faa>0?'Positif: alpha dahi kanan lebih besar dari kiri.':'Negatif: alpha dahi kiri lebih besar dari kanan (pola yang dihipotesiskan pada depresi).'}</p>`:''}
  <h4>6. Frekuensi alpha</h4><div class="calc">PAF (puncak 7–13 Hz kanal O/P, interpolasi parabola) = <b>${fmt(s.paf,2)} Hz</b><br>CoG = Σ f·P(f) ÷ Σ P(f) pada 7–13 Hz = <b>${fmt(s.cog,2)} Hz</b></div>
  <p class="small mute">Interpolasi parabola: bila bin puncak k punya tetangga α (kiri), β (puncak), γ (kanan), posisi puncak = (k + δ)·Δf dengan δ = ½·(α − γ)/(α − 2β + γ). Ini membuat PAF tidak terkunci di kelipatan 0,5 Hz.</p>`}

/* =====================================================================
   PERHITUNGAN langkah 4–6 (sama dengan analyze() versi 6)
   ===================================================================== */
function computeAll(){
  if(!processed())return;const B=bandsNow();if(!(B.t1<B.t2&&B.a1<B.a2&&B.o1<B.o2))throw Error('Periksa batas pita frekuensi.');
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

/* =====================================================================
   LANGKAH 5 — Bandingkan kelompok
   ===================================================================== */
function tParts(s){const T=s.tr==='ln'?(v=>v.filter(x=>x>0).map(Math.log)):(v=>v);
  const a=T(R.H.map(x=>x[s.k]).filter(Number.isFinite)),b=T(R.D.map(x=>x[s.k]).filter(Number.isFinite));
  const na=a.length,nb=b.length,ma=mean(a),mb=mean(b),sa=sd(a),sb=sd(b),va=sa*sa/na,vb=sb*sb/nb,se=Math.sqrt(va+vb),sp=Math.sqrt(((na-1)*sa*sa+(nb-1)*sb*sb)/(na+nb-2)),tc=tinv(0.05,s.df);
  return {na,nb,ma,mb,sa,sb,va,vb,se,sp,tc}}
const effTxt=s=>s.tr==='ln'?`×${fmt(Math.exp(s.diff),2)} [${fmt(Math.exp(s.lo),2)}–${fmt(Math.exp(s.hi),2)}]`:`${s.diff>0?'+':''}${fmt(s.diff,s.dp)} [${fmt(s.lo,s.dp)}; ${fmt(s.hi,s.dp)}]`;
function fdrRows(){const m=R.stats.length,o=R.stats.map((s,i)=>[s.p,i]).sort((a,b)=>a[0]-b[0]);return o.map(([p,i],r)=>({s:R.stats[i],rank:r+1,raw:p*m/(r+1)}))}
function featConcl(s){const t=tParts(s),sig=s.q<0.05,mwSig=s.qmw<0.05,ln=s.tr==='ln';
  const lvl=ln?`rerata geometrik <span class="H">sehat ${fmt(s.gh,s.dp)}</span> vs <span class="D">depresi ${fmt(s.gd,s.dp)}</span> ${s.u}`:`rata-rata <span class="H">sehat ${fmt(s.mh,s.dp)}</span> vs <span class="D">depresi ${fmt(s.md,s.dp)}</span> ${s.u}`;
  const dir=ln?(Math.exp(s.diff)>=1?`${fmt(100*(Math.exp(s.diff)-1),0)}% lebih tinggi`:`${fmt(100*(1-Math.exp(s.diff)),0)}% lebih rendah`):(s.diff>=0?`lebih tinggi ${fmt(Math.abs(s.diff),s.dp)}`:`lebih rendah ${fmt(Math.abs(s.diff),s.dp)}`);
  const ciZero=ln?(Math.exp(s.lo)<=1&&Math.exp(s.hi)>=1):(s.lo<=0&&s.hi>=0);
  return `<p><b>${s.l}:</b> ${lvl}. Kelompok depresi ${dir} ${ln?'':s.u+' '}dibanding kelompok sehat.</p>
  <ul><li><b>Seberapa besar?</b> Cohen's d = ${fmt(s.d,2)} (${dWord(s.d)}). Selisih ini ${Math.abs(s.d)<0.5?'kecil dibanding':'cukup besar dibanding'} variasi antar-orang dalam satu kelompok (SD ±${fmt(ln?t.sp:t.sp,ln?2:s.dp)}${ln?' dalam skala ln':' '+s.u}).</li>
  <li><b>Seberapa pasti?</b> 95% CI efek ${effTxt(s)}. ${ciZero?`Rentang ini memuat ${ln?'1 (tidak ada beda)':'0 (tidak ada beda)'}, jadi data belum bisa memastikan arah perbedaannya.`:'Rentang ini tidak memuat titik “tidak ada beda”.'}</li>
  <li><b>Nyata atau kebetulan?</b> p = ${fp(s.p)}; setelah koreksi banyak uji, q = ${fp(s.q)} ${sig?'&lt; 0,05 → <b class="D">berbeda bermakna</b>':'≥ 0,05 → <b>tidak berbeda bermakna</b>'}.</li>
  <li><b>Uji pembanding</b> Mann–Whitney (tanpa asumsi distribusi normal): p = ${fp(s.mwp)}, q = ${fp(s.qmw)} → ${sig===mwSig?'kesimpulannya <b>sepakat</b>':'kesimpulannya <b class="D">tidak sepakat</b>, jadi hasil ini rapuh'}.</li></ul>
  <p><b>Artinya:</b> ${sig?`pada data ini ${s.l.toLowerCase()} memang berbeda antara kelompok sehat dan depresi. Periksa juga apakah perbedaan ini bisa berasal dari artefak (Langkah 2–3).`:`pada data ini ${s.l.toLowerCase()} tidak bisa dipakai untuk membedakan kelompok sehat dan depresi. ${FD[s.k].hip} Hipotesis itu tidak didukung oleh data ini.`}</p>`}
function featCalc(s){const t=tParts(s),ln=s.tr==='ln',d=s.dp+1,F=x=>fmt(x,ln?3:d),rows=fdrRows(),me=rows.find(r=>r.s===s),m=rows.length;
  return `<p>Semua angka di bawah dihitung dari data yang sedang dimuat.</p>
  <h4>1. Kumpulan angka</h4><div class="calc">sehat: n = ${t.na} orang   depresi: n = ${t.nb} orang${ln?`<br><span class="c">fitur ini miring ke kanan, jadi diuji dalam skala ln (logaritma natural): setiap nilai x diganti ln(x)</span>`:''}</div>
  <h4>2. Rata-rata dan simpangan baku (SD)${ln?' dalam skala ln':''}</h4>
  <div class="calc">x̄ = Σx / n      SD = √[ Σ(x − x̄)² / (n − 1) ]<br>sehat:   x̄<sub>H</sub> = ${F(t.ma)}   SD<sub>H</sub> = ${F(t.sa)}<br>depresi: x̄<sub>D</sub> = ${F(t.mb)}   SD<sub>D</sub> = ${F(t.sb)}</div>
  <h4>3. Galat baku selisih (SE)</h4><div class="calc">SE = √(SD<sub>H</sub>²/n<sub>H</sub> + SD<sub>D</sub>²/n<sub>D</sub>) = √(${F(t.sa)}²/${t.na} + ${F(t.sb)}²/${t.nb}) = √(${fmt(t.va,5)} + ${fmt(t.vb,5)}) = ${fmt(t.se,4)}</div>
  <h4>4. Statistik t (Welch)</h4><div class="calc">t = (x̄<sub>D</sub> − x̄<sub>H</sub>) / SE = (${F(t.mb)} − ${F(t.ma)}) / ${fmt(t.se,4)} = <b>${fmt(s.t,3)}</b></div>
  <h4>5. Derajat bebas (Welch–Satterthwaite)</h4><div class="calc">df = (a + b)² / [a²/(n<sub>H</sub>−1) + b²/(n<sub>D</sub>−1)],  a = SD<sub>H</sub>²/n<sub>H</sub> = ${fmt(t.va,5)},  b = SD<sub>D</sub>²/n<sub>D</sub> = ${fmt(t.vb,5)}<br>df = <b>${fmt(s.df,1)}</b></div>
  <h4>6. Nilai p (dua sisi)</h4><div class="calc">p = peluang mendapat |t| ≥ ${fmt(Math.abs(s.t),3)} bila sebenarnya tidak ada beda (distribusi t, df ${fmt(s.df,1)}) = <b>${fp(s.p)}</b></div>
  <h4>7. Koreksi banyak uji (FDR Benjamini–Hochberg)</h4><div class="calc">${m} fitur diuji sekaligus. p fitur ini peringkat ke-${me.rank} dari ${m} (urut dari terkecil).<br>p × m / peringkat = ${fp(s.p)} × ${m} / ${me.rank} = ${fmt(Math.min(1,me.raw),3)}<br>q = nilai terkecil dari angka itu dan angka peringkat-peringkat di atasnya = <b>${fp(s.q)}</b></div>
  <h4>8. Besar efek (Cohen's d)</h4><div class="calc">SD gabungan = √{[(n<sub>H</sub>−1)SD<sub>H</sub>² + (n<sub>D</sub>−1)SD<sub>D</sub>²] / (n<sub>H</sub>+n<sub>D</sub>−2)} = ${fmt(t.sp,4)}<br>d = (x̄<sub>D</sub> − x̄<sub>H</sub>) / SD gabungan = ${fmt(s.diff,4)} / ${fmt(t.sp,4)} = <b>${fmt(s.d,2)}</b>   <span class="c">(${dWord(s.d)})</span></div>
  <h4>9. Rentang kepercayaan 95%</h4><div class="calc">selisih ± t<sub>0,975; df</sub> × SE = ${fmt(s.diff,4)} ± ${fmt(t.tc,3)} × ${fmt(t.se,4)} = [${fmt(s.lo,4)}; ${fmt(s.hi,4)}]${ln?`<br>kembali ke skala asli dengan e<sup>x</sup>: rasio depresi/sehat = ×${fmt(Math.exp(s.diff),2)} [${fmt(Math.exp(s.lo),2)}–${fmt(Math.exp(s.hi),2)}]`:''}</div>
  <h4>10. Uji pembanding Mann–Whitney</h4><div class="calc">semua ${t.na+t.nb} angka diurutkan dan diberi peringkat; U = jumlah peringkat sehat − n<sub>H</sub>(n<sub>H</sub>+1)/2 = ${fmt(s.U,1)}<br>bila tidak ada beda, U ≈ n<sub>H</sub>·n<sub>D</sub>/2 = ${fmt(t.na*t.nb/2,1)};  p = <b>${fp(s.mwp)}</b></div>`}
function featRead(s){const ln=s.tr==='ln';return `<ul><li><b>Grafik</b>: setiap titik = satu orang; garis tebal = rata-rata kelompok${R.U.length?'; belah ketupat = file tanpa label':''}. Bila awan titik kedua kelompok saling menumpuk, fitur ini tidak bisa membedakan orang, berapa pun selisih rata-ratanya.</li>
  <li><b>Sehat / Depresi</b>: rata-rata tiap kelompok${ln?' (di kartu ditampilkan rerata geometrik, yaitu rata-rata dalam skala ln yang dikembalikan ke skala asli; tidak terlalu terpengaruh beberapa nilai ekstrem)':''}.</li>
  <li><b>Efek</b>: ${ln?'rasio depresi ÷ sehat; ×1,00 berarti sama, ×1,20 berarti depresi 20% lebih tinggi':'selisih depresi − sehat'}, dengan 95% CI di dalam kurung. CI yang memuat ${ln?'×1':'0'} berarti tidak ada bukti beda.</li>
  <li><b>d</b> (Cohen's d): besar beda dalam satuan simpangan baku. 0,2 kecil, 0,5 sedang, 0,8 besar.</li>
  <li><b>q</b>: nilai p setelah koreksi banyak uji. <b>q &lt; 0,05 → berbeda bermakna</b>; q ≥ 0,05 → tidak ada bukti beda.</li></ul>`}
function renderL5(){
  if(!processed()||!R){$('#l5out').innerHTML=lockHtml('Belum ada fitur untuk dibandingkan. Jalankan pembersihan di Langkah 2 dulu.','#l2','← Ke Langkah 2');return}
  if(!R.comp){$('#l5out').innerHTML=lockHtml('Perlu minimal 2 rekaman sehat dan 2 rekaman depresi. Periksa label di Langkah 1.','#l1','← Ke Langkah 1');return}
  const nSig=R.stats.filter(s=>s.q<0.05).length;
  $('#l5out').innerHTML=`<div class="blk"><h3>Bagaimana perbandingan dilakukan</h3>
   <div class="flow2"><span>1 rekaman</span><em>→</em><span>1 angka per fitur</span><em>→</em><span><b class="H">${R.H.length}</b> angka sehat &amp; <b class="D">${R.D.length}</b> angka depresi</span><em>→</em><span>uji-t Welch → p</span><em>→</em><span>koreksi FDR → q</span><em>→</em><span>q &lt; 0,05?</span></div>
   ${ex([['Cara kerja',`<p>Web <b>tidak</b> mengadu satu rekaman sehat dengan satu rekaman depresi. Setiap rekaman sudah diringkas menjadi satu angka per fitur (Langkah 4). Angka semua orang sehat dikumpulkan menjadi satu kelompok, begitu juga angka orang depresi. Lalu ditanyakan: <b>apakah selisih rata-rata kedua kelompok lebih besar daripada yang wajar terjadi karena variasi antar-orang?</b></p><p>Alat utamanya <b>uji-t Welch</b> (tidak menganggap variasi kedua kelompok sama). Sebagai pembanding dipakai <b>Mann–Whitney</b> yang hanya memakai urutan (peringkat), sehingga tahan terhadap nilai ekstrem. Karena 8 fitur diuji sekaligus, nilai p dikoreksi menjadi <b>q</b> (FDR).</p>`],
     ['Rumus',`<div class="calc">t = (x̄<sub>D</sub> − x̄<sub>H</sub>) / √(SD<sub>H</sub>²/n<sub>H</sub> + SD<sub>D</sub>²/n<sub>D</sub>)<br>d = (x̄<sub>D</sub> − x̄<sub>H</sub>) / SD<sub>gabungan</sub><br>q<sub>(i)</sub> = min<sub>j ≥ i</sub> ( p<sub>(j)</sub> × m / j )   <span class="c">p diurutkan dari kecil ke besar, m = jumlah uji</span></div><p>Hitungan lengkap dengan angka data ada di tombol <b>Rumus &amp; hitungan</b> pada setiap kartu fitur di bawah.</p>`],
     ['Cara membaca',`<p>Satu angka penentu: <b>q</b>. Bila q &lt; 0,05, perbedaan dianggap nyata. Lalu lihat <b>d</b> untuk besarnya dan <b>CI</b> untuk kepastiannya. Ibaratnya: q menjawab “apakah kelas B memang lebih tinggi?”, d menjawab “lebih tinggi berapa, dibanding variasi dalam kelas?”, CI menjawab “kira-kira selisihnya antara berapa sampai berapa?”.</p>`],
     ['Kesimpulan',()=>`<p>${nSig?`<b class="D">${nSig} dari ${R.stats.length} fitur berbeda bermakna</b>: ${R.stats.filter(s=>s.q<0.05).map(s=>s.l).join(', ')}.`:`<b>Tidak ada satu pun dari ${R.stats.length} fitur yang berbeda bermakna</b> antara ${R.H.length} orang sehat dan ${R.D.length} pasien depresi (semua q ≥ 0,05).`} Ukuran efek terbesar: ${(()=>{const s=[...R.stats].sort((a,b)=>Math.abs(b.d)-Math.abs(a.d))[0];return `${s.l}, d = ${fmt(s.d,2)} (${dWord(s.d)})`})()}.</p>`]])}</div>
  <div class="blk"><h3>Ringkasan</h3>
   <div class="scroll"><table><thead><tr><th>Fitur</th><th class="n H">Sehat</th><th class="n D">Depresi</th><th class="n">Efek [95% CI]</th><th class="n">d</th><th class="n">q</th><th>Berbeda?</th></tr></thead><tbody>
   ${R.stats.map(s=>`<tr><td>${s.l}${s.u?` <span class="small mute">(${s.u})</span>`:''}</td><td class="n">${fmt(s.tr==='ln'?s.gh:s.mh,s.dp)}</td><td class="n">${fmt(s.tr==='ln'?s.gd:s.md,s.dp)}</td><td class="n">${effTxt(s)}</td><td class="n">${fmt(s.d,2)}</td><td class="n">${fp(s.q)}</td><td>${pill(s.q<0.05,s.q<0.05?'Ya':'Tidak')}</td></tr>`).join('')}
   </tbody></table></div>
   <p class="small mute">Untuk daya absolut dan rasio θ/α ditampilkan rerata geometrik dan efek berupa rasio (×). Rincian setiap baris ada di kartu fitur di bawah.</p></div>
  <h3>Setiap fitur</h3>
  <div class="fcards">${R.stats.map((s,i)=>`<div class="fcard"><div class="fhd"><h4>${s.l}${s.u?` <span class="small mute">(${s.u})</span>`:''}</h4>${pill(s.q<0.05,s.q<0.05?'Berbeda':'Tidak berbeda')}</div>
    <div class="nums"><span class="H">Sehat <b>${fmt(s.tr==='ln'?s.gh:s.mh,s.dp)}</b></span><span class="D">Depresi <b>${fmt(s.tr==='ln'?s.gd:s.md,s.dp)}</b></span><span>d <b>${fmt(s.d,2)}</b></span><span>q <b>${fp(s.q)}</b></span></div>
    <div class="fig" id="st${i}"><svg></svg></div>
    ${ex([['Apa ini?',`<p>${FD[s.k].apa}</p><p><b>Ibarat:</b> ${FD[s.k].ib}</p><p><b>Dugaan dari penelitian lain:</b> ${FD[s.k].hip}</p>`],['Cara membaca',()=>featRead(s)],['Rumus &amp; hitungan',()=>featCalc(s)],['Kesimpulan',()=>featConcl(s)]])}</div>`).join('')}</div>
  <div class="blk"><h3>Koreksi banyak uji (FDR)</h3>
   <div class="scroll"><table><thead><tr><th class="n">Peringkat</th><th>Fitur</th><th class="n">p</th><th class="n">p × ${R.stats.length} / peringkat</th><th class="n">q</th></tr></thead><tbody>
   ${fdrRows().map(r=>`<tr><td class="n">${r.rank}</td><td>${r.s.l}</td><td class="n">${fp(r.s.p)}</td><td class="n">${fmt(Math.min(1,r.raw),3)}</td><td class="n"><b>${fp(r.s.q)}</b></td></tr>`).join('')}</tbody></table></div>
   ${ex([['Mengapa perlu?',`<p>Bila kita menebak 8 soal sekaligus, peluang ada satu tebakan yang kebetulan “benar” jauh lebih besar daripada bila hanya menebak satu soal. Dengan batas p &lt; 0,05, dari 8 uji tanpa beda apa pun diharapkan ±0,4 temuan palsu; dari 38 uji per kanal, ±2 temuan palsu. Koreksi FDR (Benjamini–Hochberg) menjaga agar proporsi temuan palsu di antara yang dinyatakan bermakna paling banyak 5%.</p>`],
     ['Rumus',`<ol><li>Urutkan m nilai p dari terkecil: p<sub>(1)</sub> ≤ p<sub>(2)</sub> ≤ … ≤ p<sub>(m)</sub>.</li><li>Hitung p<sub>(i)</sub> × m / i untuk setiap peringkat i.</li><li>q<sub>(i)</sub> = nilai terkecil dari angka peringkat i dan semua peringkat di bawahnya (i, i+1, …, m), maksimum 1.</li><li>Bermakna bila q &lt; 0,05.</li></ol>`],
     ['Cara membaca',`<p>Kolom “p × m / peringkat” adalah hitungan langkah 2; kolom q adalah hasil akhirnya setelah langkah 3. Bila semua q ≥ 0,05, tidak ada fitur yang lolos koreksi.</p>`]])}</div>
  <div class="blk">${regionBars(R)}
   ${ex([['Cara membaca',`<p>Batang hijau-biru = rata-rata sehat, magenta = rata-rata depresi, untuk empat area kepala: frontal (dahi), sentral (tengah), parietal (ubun-ubun belakang), oksipital (belakang). p = uji-t per area, q = setelah koreksi atas 4 area. Alpha paling besar di oksipital karena mata tertutup.</p>`],
     ['Kesimpulan',()=>{const qs=[];['thRel','alRel'].forEach(key=>{const rows=['F','C','P','O'].map(r=>ttest(R.H.map(s=>s[key+'_'+r]),R.D.map(s=>s[key+'_'+r])).p);bh(rows).forEach((q,i)=>qs.push([key,['frontal','sentral','parietal','oksipital'][i],q]))});const sig=qs.filter(x=>x[2]<0.05);
       return `<p>${sig.length?`Area yang berbeda bermakna: ${sig.map(x=>(x[0]==='thRel'?'theta ':'alpha ')+x[1]+' (q '+fp(x[2])+')').join(', ')}.`:`Tidak ada area yang berbeda bermakna (q terkecil ${fp(Math.min(...qs.map(x=>x[2])))}).`} Jadi pola tidak berubah walau dilihat per bagian kepala.</p>`}]])}</div>
  <div class="blk"><h3>Per kanal (daya relatif %)</h3>
   <div class="scroll"><table class="heat"><thead><tr><th>Kanal</th><th style="text-align:center">Theta relatif</th><th style="text-align:center">Alpha relatif</th></tr></thead><tbody>${R.chan.map(c=>`<tr><td><b>${esc(c.c)}</b></td>${[[c.th,c.thH,c.thD],[c.al,c.alH,c.alD]].map(([t,a,b])=>{const v=Math.max(-1,Math.min(1,(t.d||0)/1.5));return `<td class="c" style="background:color-mix(in srgb,var(${v>0?'--d':'--h'}) ${Math.round(Math.abs(v)*45)}%,transparent)">${fmt(a,1)} → ${fmt(b,1)}<br><span class="small">d ${fmt(t.d,2)} · q ${fp(t.q)}</span></td>`}).join('')}</tr>`).join('')}</tbody></table></div>
   ${ex([['Cara membaca',`<p>Setiap sel: rata-rata sehat → rata-rata depresi. Warna magenta = lebih tinggi pada depresi, hijau-biru = lebih rendah; makin pekat, makin besar d. q dikoreksi atas ${2*R.chan.length} uji (${R.chan.length} kanal × 2 pita). Warna pekat tanpa q &lt; 0,05 tidak boleh disebut temuan.</p>`],
     ['Kesimpulan',()=>{const all=R.chan.flatMap(c=>[c.th.q,c.al.q]),mn=Math.min(...all),n=all.filter(q=>q<0.05).length;return `<p>${n?`${n} dari ${all.length} uji per kanal bermakna.`:`Tidak ada kanal yang berbeda bermakna; q terkecil dari ${all.length} uji = ${fp(mn)}.`}</p>`}]])}</div>`;
  R.stats.forEach((s,i)=>stripFig($('#st'+i+' svg'),s,R))}

/* =====================================================================
   LANGKAH 6a — Bagaimana model belajar (penjelasan rinci dengan angka data)
   ===================================================================== */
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

function mlBlock(M,lab){
  const {X,y,mu,sg}=mlData(lab,M.keys),n=lab.length,d=M.keys.length,tr=trainTrace(X,y,M.lam),last=tr[tr.length-1],LT=lamTable(lab,M.keys);
  const ptr=lab.map(s=>prob(M,s)),accTr=ptr.filter((p,i)=>(p>=.5)===!!y[i]).length/n,accLoo=M.met.acc,fits=n*(1+LAMS.length*(LT?LT.k:0));
  const nm=k=>MLAB[k]||k,opts=[...lab,...R.U].map((s,i)=>`<option value="${i}">${esc(s.name)} (${s.group})</option>`).join('');
  const sub=(no,t,body,parts)=>`<div class="mlstep"><h4><span class="mln">${no}</span>${t}</h4>${body}${parts?ex(parts):''}</div>`;
  return `<div class="blk"><h3>Bagaimana model belajar, langkah demi langkah</h3>
  <p class="small mute" style="margin-top:0">Semua angka di bawah dihitung dari ${n} rekaman berlabel yang sedang dimuat (${M.nH} sehat, ${M.nD} depresi). Jenis model: <b>regresi logistik dengan regularisasi L2</b>, sama dengan <code>LogisticRegression(penalty="l2")</code> di scikit-learn.</p>

  ${sub(1,'Bahan belajar: soal dan kunci jawaban',`<p>Setiap orang menjadi satu baris berisi <b>${d} angka</b> (fitur dari Langkah 4) dan satu <b>kunci jawaban</b> y: 1 = depresi, 0 = sehat. Jadi bahan belajarnya tabel ${n} baris × ${d} kolom ditambah satu kolom kunci.</p>`,
   [['Daftar fitur',`<p>Fitur yang masuk model (fitur yang kosong pada lebih dari 20% orang dibuang otomatis):</p><ol class="small">${M.keys.map(k=>`<li>${nm(k)}</li>`).join('')}</ol><p class="small mute">Daya absolut dan rasio θ/α dimasukkan dalam bentuk ln (logaritma) karena sebarannya miring; theta dan alpha relatif juga dimasukkan per area kepala (frontal, sentral, parietal, oksipital).</p>`],
    ['Kenapa tidak semua 19 kanal × 2 pita?',`<p>${n} orang terlalu sedikit untuk 38 fitur atau lebih. Makin banyak fitur dibanding jumlah orang, makin mudah model “menghafal” kebetulan. ${d} fitur yang diringkas per area adalah kompromi.</p>`]])}

  ${sub(2,'Menyamakan skala (standardisasi)',`<p>Fitur punya satuan yang sangat berbeda: PAF sekitar 10 Hz, FAA sekitar 0,1, alpha relatif puluhan persen. Setiap fitur diubah menjadi <b>berapa simpangan baku di atas atau di bawah rata-rata</b>:</p><div class="calc">x′ = (x − μ) / σ      μ = rata-rata fitur pada data latih, σ = simpangan bakunya</div><p>Setelah ini 0 berarti “rata-rata”, +1 berarti “1 SD di atas rata-rata”. Dengan begitu bobot antar-fitur bisa dibandingkan, dan rem pada langkah 5 berlaku adil untuk semua fitur.</p>`,
   [['Nilai μ dan σ',`<div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n">μ</th><th class="n">σ</th></tr></thead><tbody>${M.keys.map((k,j)=>`<tr><td>${nm(k)}</td><td class="n">${fmt(mu[j],3)}</td><td class="n">${fmt(sg[j],3)}</td></tr>`).join('')}</tbody></table></div><p class="small mute">Pada ujian (langkah 8), μ dan σ dihitung ulang dari data latih saja, tanpa orang yang sedang diuji.</p>`]])}

  ${sub(3,'Rumus tebakan',`<p>Model menjumlahkan semua fitur yang sudah distandardisasi, masing-masing dikali <b>bobot</b> w, ditambah konstanta b. Hasilnya, <b>skor z</b>, diubah menjadi peluang 0–100% dengan fungsi sigmoid:</p>
   <div class="calc">z = b + w₁·x′₁ + w₂·x′₂ + … + w<sub>${d}</sub>·x′<sub>${d}</sub><br>P(depresi) = 1 / (1 + e<sup>−z</sup>)</div>
   <div class="scroll"><table class="small"><thead><tr><th>z</th>${[-3,-2,-1,0,1,2,3].map(z=>`<th class="n">${z}</th>`).join('')}</tr></thead><tbody><tr><td>P(depresi)</td>${[-3,-2,-1,0,1,2,3].map(z=>`<td class="n">${fmt(100*sigm(z),0)}%</td>`).join('')}</tr></tbody></table></div>
   <p>Bobot positif berarti fitur itu, bila tinggi, mendorong tebakan ke “depresi”; bobot negatif mendorong ke “sehat”. Tebakan akhir: <b>depresi bila P ≥ 50%</b> (artinya z ≥ 0).</p>`,
   [['Kenapa sigmoid?',`<p>Penjumlahan biasa bisa menghasilkan angka berapa saja (−∞ sampai +∞), padahal peluang harus 0 sampai 1. Sigmoid “menekuk” skor menjadi kurva S: skor besar positif mendekati 100%, besar negatif mendekati 0%, dan 0 tepat 50%. Kebalikannya, z = ln[P/(1−P)], disebut <i>log-odds</i>; jadi setiap bobot w berarti “bila fitur naik 1 SD, odds depresi dikali e<sup>w</sup>”.</p>`]])}

  ${sub(4,'Mengukur seberapa salah (log-loss)',`<p>Supaya bisa belajar, model butuh angka “seberapa salah”. Untuk setiap orang dipakai <b>log-loss</b>:</p>
   <div class="calc">kesalahan orang i = −[ y<sub>i</sub>·ln p<sub>i</sub> + (1 − y<sub>i</sub>)·ln(1 − p<sub>i</sub>) ]</div>
   <div class="scroll"><table class="small"><thead><tr><th>Kenyataan</th><th class="n">Tebakan P(depresi)</th><th class="n">Kesalahan</th><th>Arti</th></tr></thead><tbody>
   <tr><td>Depresi</td><td class="n">90%</td><td class="n">${fmt(-Math.log(.9),3)}</td><td>benar dan yakin → hampir tanpa hukuman</td></tr>
   <tr><td>Depresi</td><td class="n">50%</td><td class="n">${fmt(-Math.log(.5),3)}</td><td>ragu-ragu</td></tr>
   <tr><td>Depresi</td><td class="n">10%</td><td class="n">${fmt(-Math.log(.1),3)}</td><td>salah dan yakin → hukuman besar</td></tr>
   <tr><td>Sehat</td><td class="n">10%</td><td class="n">${fmt(-Math.log(.9),3)}</td><td>benar dan yakin</td></tr></tbody></table></div>
   <p>Kesalahan semua ${n} orang dijumlahkan. Bila model selalu menjawab 50%, totalnya ${n} × ln 2 = <b>${fmt(n*Math.LN2,2)}</b>; inilah titik awal belajar.</p>`)}

  ${sub(5,'Rem supaya tidak menghafal (regularisasi L2)',`<p>Dengan ${d} fitur dan hanya ${n} orang, model bisa memberi bobot sangat besar pada pola kebetulan dan “hafal” data latih. Karena itu ditambahkan <b>denda</b> untuk bobot yang besar:</p>
   <div class="calc">yang diminimalkan = Σ<sub>i</sub> kesalahan<sub>i</sub>  +  (λ/2) · Σ<sub>j</sub> w<sub>j</sub>²      <span class="c">konstanta b tidak didenda</span></div>
   <p>λ (lambda) adalah kekuatan rem. λ kecil: model bebas, mudah menghafal. λ besar: semua bobot ditekan ke 0, model mendekati “selalu 50%”. Nilai λ tidak ditebak, tetapi dipilih lewat langkah 7.</p>`)}

  ${sub(6,'Mencari bobot terbaik (Newton–Raphson / IRLS)',`<p>Bobot dimulai dari nol semua (tebakan 50% untuk semua orang), lalu diperbaiki berulang kali. Setiap putaran: hitung ke arah mana kesalahan turun (gradien), seberapa melengkung permukaannya (Hessian), lalu lompat ke titik terendah perkiraan. Berhenti bila perubahan bobot sudah &lt; 10⁻⁷.</p>
   <div class="calc">p<sub>i</sub> = sigmoid(b + w·x′<sub>i</sub>)<br>gradien  g = Σ<sub>i</sub> (p<sub>i</sub> − y<sub>i</sub>)·x̃<sub>i</sub> + λ·w            <span class="c">x̃ = [1, x′], untuk b sekaligus w</span><br>Hessian  H = Σ<sub>i</sub> p<sub>i</sub>(1 − p<sub>i</sub>)·x̃<sub>i</sub>x̃<sub>i</sub>ᵀ + λ·I<br>[b, w] baru = [b, w] lama − H⁻¹·g          <span class="c">H⁻¹·g diselesaikan dengan eliminasi Gauss</span></div>
   <p>Untuk model akhir (λ = ${fmt(M.lam,1)}, semua ${n} orang), perhitungan selesai dalam <b>${tr.length-1} putaran</b>:</p>
   <div class="scroll"><table class="small"><thead><tr><th class="n">Putaran</th><th class="n">Log-loss</th><th class="n">+ denda</th><th class="n">= total</th><th class="n">Perubahan bobot terbesar</th><th class="n">b</th></tr></thead><tbody>${tr.map(t=>`<tr><td class="n">${t.it}</td><td class="n">${fmt(t.L,4)}</td><td class="n">${fmt(t.pen,4)}</td><td class="n"><b>${fmt(t.tot,4)}</b></td><td class="n">${t.it?t.step.toExponential(1).replace('.',','):'–'}</td><td class="n">${fmt(t.b,4)}</td></tr>`).join('')}</tbody></table></div>`,
   [['Kenapa cepat sekali?',`<p>Fungsi yang diminimalkan berbentuk “mangkuk” mulus tanpa lembah palsu (cembung), dan denda λ membuatnya makin bulat. Metode Newton memakai kelengkungan mangkuk itu, sehingga biasanya selesai dalam 4–7 putaran. Berbeda dengan jaringan saraf yang butuh ribuan putaran dan bisa tersangkut di lembah palsu.</p>`],
    ['Bobot akhir',()=>`<div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n">w</th><th class="n">e<sup>w</sup> (pengali odds per 1 SD)</th><th>Arah</th></tr></thead><tbody><tr><td>konstanta b</td><td class="n">${fmt(M.b,4)}</td><td></td><td class="small mute">skor dasar</td></tr>${M.keys.map((k,j)=>[k,M.w[j]]).sort((a,b)=>Math.abs(b[1])-Math.abs(a[1])).map(([k,w])=>`<tr><td>${nm(k)}</td><td class="n">${w>0?'+':''}${fmt(w,4)}</td><td class="n">×${fmt(Math.exp(w),2)}</td><td class="${w>0?'D':'H'}">${w>0?'→ depresi':'→ sehat'}</td></tr>`).join('')}</tbody></table></div>`]])}

  ${LT?sub(7,'Memilih kekuatan rem λ (validasi silang 5-lipat)',`<p>Dicoba ${LAMS.length} nilai λ: ${LAMS.map(l=>fmt(l,1)).join('; ')}. Untuk setiap λ, data dibagi menjadi ${LT.k} bagian (ukuran ${LT.sizes.join(', ')} orang; proporsi sehat/depresi dijaga sama). Model dilatih pada ${LT.k-1} bagian dan diuji pada 1 bagian sisanya, bergiliran ${LT.k} kali. λ yang <b>total log-loss ujiannya paling kecil</b> dipilih.</p>
   <div class="scroll"><table class="small"><thead><tr><th class="n">λ</th><th class="n">Total log-loss ujian</th><th class="n">Rata-rata per orang</th><th class="n">Akurasi ujian</th><th></th></tr></thead><tbody>${LT.rows.map(r=>`<tr${r.lam===LT.best?' style="font-weight:700"':''}><td class="n">${fmt(r.lam,1)}</td><td class="n">${fmt(r.ll,3)}</td><td class="n">${fmt(r.mll,3)}</td><td class="n">${pct0(r.acc)}</td><td>${r.lam===LT.best?'← dipilih':''}</td></tr>`).join('')}</tbody></table></div>
   <p class="small">Patokan: menebak 50% untuk semua orang memberi log-loss ln 2 = ${fmt(Math.LN2,3)} per orang. ${LT.rows.find(r=>r.lam===LT.best).mll>=Math.LN2-0.01?`<b>λ terbaik (${fmt(LT.rows.find(r=>r.lam===LT.best).mll,3)}) praktis sama dengan patokan itu</b>: dengan rem apa pun, tebakan model pada data baru tidak lebih baik daripada menjawab 50% untuk semua orang. Artinya fitur tidak membawa informasi yang bisa dipelajari.`:'λ terbaik memberi log-loss di bawah patokan, artinya fitur membawa sedikit informasi.'}</p>`):''}

  ${sub(8,'Ujian jujur: leave-one-out bersarang',`<p>Nilai model <b>tidak boleh</b> diukur pada orang yang dipakai untuk belajar. Prosedurnya, untuk setiap orang i (i = 1 … ${n}):</p>
   <ol><li>Sembunyikan orang i.</li><li>Dengan ${n-1} orang sisanya: hitung μ dan σ (langkah 2), pilih λ dengan validasi silang 5-lipat (langkah 7), latih bobot (langkah 6).</li><li>Tebak orang i dengan model itu → P(depresi)<sub>i</sub>.</li></ol>
   <p>Disebut “bersarang” karena pemilihan λ pun dilakukan tanpa orang i. Totalnya ${n} × (1 + ${LAMS.length} λ × ${LT?LT.k:5} lipatan) = <b>${fits.toLocaleString('id-ID')} kali</b> model dilatih.</p>
   <div class="kv"><div><b>${pct0(accTr)}</b><span>akurasi bila diuji pada data latihnya sendiri (menyontek)</span></div><div><b>${pct0(accLoo)}</b><span>akurasi ujian jujur (leave-one-out)</span></div></div>
   <p>${accTr-accLoo>0.1?`Selisih ${fmt(100*(accTr-accLoo),0)} poin persen inilah besarnya “hafalan”. Penelitian yang hanya melaporkan angka pertama akan tampak jauh lebih bagus daripada kenyataannya.`:'Selisih kedua angka kecil karena rem λ menekan bobot sehingga model tidak sempat menghafal.'}</p>`,
   [['Kesalahan umum: membocorkan data',`<p>Banyak penelitian EEG depresi melaporkan akurasi 90%+ karena rekaman satu orang dipotong menjadi ratusan potongan, lalu potongan acak dibagi ke data latih dan data uji. Potongan dari orang yang sama berada di kedua sisi, sehingga model belajar mengenali <b>orangnya</b> (bentuk kepala, posisi elektroda, alat), bukan <b>depresinya</b>. Di aplikasi ini satu orang = satu baris, dan orang yang diuji tidak pernah ada di data latih.</p>`]])}

  ${sub(9,'Contoh hitungan tebakan untuk satu orang',`<div class="ctl"><label>Rekaman<select id="mlSel">${opts}</select></label></div><div id="mlWork"></div>`)}
  </div>`}
function drawML(){const sel=$('#mlSel');if(!sel||!R||!R.M)return;const M=R.M,all=[...R.H,...R.D,...R.U],s=all[+sel.value];
  const rows=M.keys.map((k,j)=>{const v=s[k],ok=Number.isFinite(v),x=ok?(v-M.mu[j])/M.sg[j]:0;return {k,v,ok,x,w:M.w[j],c:M.w[j]*x}});
  const z=M.b+rows.reduce((a,r)=>a+r.c,0),p=sigm(z),top=[...rows].sort((a,b)=>Math.abs(b.c)-Math.abs(a.c)).slice(0,3);
  $('#mlWork').innerHTML=`<div class="scroll"><table class="small"><thead><tr><th>Fitur</th><th class="n">Nilai x</th><th class="n">x′ = (x − μ)/σ</th><th class="n">Bobot w</th><th class="n">Sumbangan w·x′</th></tr></thead><tbody>
  ${rows.map(r=>`<tr><td>${MLAB[r.k]||r.k}</td><td class="n">${r.ok?fmt(r.v,3):'kosong'}</td><td class="n">${fmt(r.x,2)}</td><td class="n">${fmt(r.w,3)}</td><td class="n" style="color:var(${r.c>=0?'--d':'--h'})">${r.c>=0?'+':''}${fmt(r.c,3)}</td></tr>`).join('')}</tbody></table></div>
  <div class="calc">z = b + Σ sumbangan = ${fmt(M.b,3)} + (${fmt(z-M.b,3)}) = <b>${fmt(z,3)}</b><br>P(depresi) = 1 / (1 + e<sup>−(${fmt(z,3)})</sup>) = <b>${fmt(100*p,1)}%</b>  → tebakan ${p>=.5?'Depresi':'Sehat'}</div>
  <p class="small">Sumbangan terbesar: ${top.map(r=>`${MLAB[r.k]||r.k} (${r.c>=0?'+':''}${fmt(r.c,2)})`).join(', ')}. ${s.group==='Belum diketahui'?'Rekaman ini tanpa label, jadi tebakan memakai model akhir.':`Ini model akhir yang <b>sudah pernah melihat</b> orang ini. Pada ujian jujur (model tanpa orang ini) peluangnya <b>${fmt(100*s.loo,1)}%</b> → ${s.loo>=.5?'Depresi':'Sehat'}; label sebenarnya <b>${s.group}</b>.`}</p>`}

/* =====================================================================
   LANGKAH 6 — Uji model
   ===================================================================== */
function renderL6(){
  if(!processed()||!R){$('#l6out').innerHTML=lockHtml('Model dilatih dari fitur. Jalankan pembersihan di Langkah 2 dulu.','#l2','← Ke Langkah 2');return}
  if(!R.M){$('#l6out').innerHTML=lockHtml('Perlu minimal 2 rekaman sehat dan 2 rekaman depresi berlabel.','#l1','← Ke Langkah 1');return}
  const M=R.M,mt=M.met,n=mt.n,base=Math.max(M.nH,M.nD)/n,ok=mt.accCI[0]>base&&mt.aucCI[0]>0.5;
  const coef=M.keys.map((k,j)=>[k,M.w[j]]).sort((a,b)=>Math.abs(b[1])-Math.abs(a[1])),cmx=Math.max(...coef.map(c=>Math.abs(c[1])))||1;
  const row=(l,v,c)=>`<tr><td>${l}</td><td class="n"><b>${v}</b></td><td class="n small mute">${c||''}</td></tr>`;
  const lab=[...R.H,...R.D];
  $('#l6out').innerHTML=mlBlock(M,lab)+`<div class="blk"><h3>Hasil ujian model</h3>
   <p class="big">${ok?`Model bisa menebak lebih baik dari kebetulan: akurasi ${pct0(mt.acc)}.`:`Model tidak lebih baik dari menebak: akurasi ${pct0(mt.acc)}, sedangkan selalu menebak kelompok terbanyak sudah ${pct0(base)}.`}</p>
   <div class="perf"><div>
    <table class="cm"><thead><tr><th></th><th class="n">Ditebak sehat</th><th class="n">Ditebak depresi</th></tr></thead><tbody>
    <tr><th class="H">Sebenarnya sehat (${M.nH})</th><td class="n ok">${mt.tn}<span class="small mute"> benar</span></td><td class="n bad">${mt.fp}<span class="small mute"> salah</span></td></tr>
    <tr><th class="D">Sebenarnya depresi (${M.nD})</th><td class="n bad">${mt.fn}<span class="small mute"> salah</span></td><td class="n ok">${mt.tp}<span class="small mute"> benar</span></td></tr></tbody></table>
    <table class="small" style="margin-top:14px"><thead><tr><th>Ukuran</th><th class="n">Nilai</th><th class="n">95% CI</th></tr></thead><tbody>
    ${row('Akurasi (semua tebakan benar)',pct0(mt.acc),ci0(mt.accCI))}${row('Sensitivitas (depresi tertebak)',pct0(mt.sens),ci0(mt.sensCI))}${row('Spesifisitas (sehat tertebak)',pct0(mt.spec),ci0(mt.specCI))}${row('Akurasi seimbang',pct0(mt.bal),'')}${row('AUC',fmt(mt.auc,2),`${fmt(mt.aucCI[0],2)}–${fmt(mt.aucCI[1],2)}`)}${row('Pembanding: tebak kelompok terbanyak',pct0(base),'')}
    </tbody></table></div>
    <div><h4 style="margin:0 0 6px;font-size:15px">Kurva ROC</h4><div class="fig" id="roc" style="min-height:300px"><svg></svg></div></div></div>
   ${ex([['Cara kerja',`<ol><li><b>Model</b>: regresi logistik, yaitu rumus yang menjumlahkan ${M.keys.length} fitur (dengan bobot) lalu mengubah hasilnya menjadi peluang 0–100% “depresi”.</li><li><b>Ujian jujur (leave-one-out bersarang)</b>: satu orang disembunyikan; model belajar dari ${n-1} orang lainnya (termasuk memilih tingkat “kehati-hatian” λ); lalu model menebak orang yang disembunyikan. Diulang untuk ke-${n} orang, sehingga setiap orang ditebak oleh model yang belum pernah melihatnya.</li><li>Tebakan ≥ 50% dihitung “depresi”. Tebakan dibandingkan dengan label sebenarnya.</li></ol>`],
     ['Rumus',()=>`<div class="calc">z = b + Σ w<sub>j</sub> · (x<sub>j</sub> − μ<sub>j</sub>)/σ<sub>j</sub>      P(depresi) = 1 / (1 + e<sup>−z</sup>)</div>
      <div class="calc">bobot dicari dengan meminimalkan  −Σ[y ln p + (1−y) ln(1−p)] + (λ/2) Σ w<sub>j</sub>²   <span class="c">λ terpilih = ${fmt(M.lam,1)}</span></div>
      <div class="calc">akurasi = (benar sehat + benar depresi) / n = (${mt.tn} + ${mt.tp}) / ${n} = <b>${pct0(mt.acc)}</b><br>sensitivitas = ${mt.tp} / (${mt.tp} + ${mt.fn}) = ${pct0(mt.sens)}      spesifisitas = ${mt.tn} / (${mt.tn} + ${mt.fp}) = ${pct0(mt.spec)}<br>akurasi seimbang = (${pct0(mt.sens)} + ${pct0(mt.spec)}) / 2 = ${pct0(mt.bal)}<br>pembanding = kelompok terbanyak / n = ${Math.max(M.nH,M.nD)} / ${n} = ${pct0(base)}</div>
      <div class="calc">AUC = (pasangan benar + ½ × pasangan seri) / (jumlah depresi × jumlah sehat)<br>${(()=>{let g=0,t=0;M.cv.y.forEach((v,i)=>{if(!v)return;M.cv.y.forEach((u,j)=>{if(u)return;if(M.cv.p[i]>M.cv.p[j])g++;else if(M.cv.p[i]===M.cv.p[j])t++})});return `= (${g} + ½ × ${t}) / (${M.nD} × ${M.nH}) = ${fmt((g+t/2)/(M.nD*M.nH),3)}`})()}   <span class="c">pasangan benar = pasien mendapat peluang lebih tinggi dari orang sehat</span></div>
      <div class="calc">Wilson: [p̂ + z²/2n ± z·√(p̂(1−p̂)/n + z²/4n²)] / (1 + z²/n),  z = 1,96,  p̂ = ${fmt(mt.acc,3)}, n = ${n}</div>
      <p class="small mute">95% CI akurasi memakai interval Wilson; CI AUC memakai rumus Hanley &amp; McNeil (1982).</p>`],
     ['Cara membaca',`<ul><li><b>Tabel 2×2</b>: baris = kenyataan, kolom = tebakan model. Angka di diagonal hijau = benar.</li><li><b>Akurasi</b> harus dibandingkan dengan <b>pembanding</b>: orang yang selalu menjawab “depresi” saja sudah benar ${pct0(base)}. Model berguna hanya bila batas bawah 95% CI akurasinya di atas angka itu.</li><li><b>AUC</b>: peluang seorang pasien acak mendapat skor lebih tinggi daripada orang sehat acak. 0,5 = menebak (garis putus-putus di ROC), 1 = sempurna.</li><li><b>Kurva ROC</b>: makin menjauh ke kiri-atas dari garis diagonal, makin baik.</li></ul>`],
     ['Kesimpulan',()=>`<p>Dari ${n} orang, model menebak benar ${mt.tn+mt.tp} (${pct0(mt.acc)}, 95% CI ${ci0(mt.accCI)}); AUC ${fmt(mt.auc,2)} (CI ${fmt(mt.aucCI[0],2)}–${fmt(mt.aucCI[1],2)}). ${ok?`Batas bawah CI akurasi di atas ${pct0(base)} dan CI AUC di atas 0,5, jadi pola EEG ini <b>membawa informasi</b> tentang kelompok. Pastikan dengan uji permutasi di bawah, dan ingat bahwa yang membedakan bisa juga artefak atau alat (Langkah 3).`:`CI akurasi masih memuat ${pct0(base)} dan CI AUC memuat 0,5, jadi <b>kinerjanya setara menebak</b>. Ini konsisten dengan Langkah 5: bila fitur tidak berbeda antar-kelompok, model apa pun sulit menebak individu.`}${permRes?` Uji permutasi: p = ${fmt(permRes.p,3)}.`:''}</p>`]])}</div>
  <div class="blk"><h3>Uji permutasi: apakah hasil ini kebetulan?</h3>
   <div class="row" style="justify-content:flex-start;margin-top:0"><button class="btn ghost" id="perm">Jalankan uji permutasi (100×, ±1 menit)</button><span class="small" id="permres">${permRes?permTxt(permRes,mt):''}</span></div>
   ${ex([['Cara kerja',`<p>Label sehat/depresi <b>diacak</b> seperti mengocok kartu, lalu seluruh ujian (termasuk leave-one-out) diulang. Dengan label acak, model tidak mungkin belajar apa pun yang nyata, jadi nilainya menunjukkan berapa yang bisa dicapai murni karena kebetulan. Diulang 100 kali.</p>`],
     ['Rumus',`<div class="calc">p = (1 + jumlah pengacakan dengan akurasi seimbang ≥ hasil asli) / (100 + 1)</div><p class="small mute">p terkecil yang mungkin dengan 100 pengacakan adalah 1/101 ≈ 0,0099 (Ojala &amp; Garriga, 2010).</p>`],
     ['Cara membaca',`<p>p &lt; 0,05: hasil asli jarang dicapai oleh label acak → model lebih baik dari kebetulan. p ≥ 0,05: label acak sering menyamai hasil asli → belum terbukti lebih baik dari kebetulan.</p>`]])}</div>
  <div class="blk"><h3>Bobot fitur dalam model</h3>
   <div class="coef">${coef.map(([k,w])=>`<div class="crow"><span>${MLAB[k]||k}</span><div class="cbar"><i style="${w>=0?'left:50%':'right:50%'};width:${50*Math.abs(w)/cmx}%;background:var(${w>=0?'--d':'--h'})"></i></div><span class="n small">${w>0?'+':''}${fmt(w,2)}</span></div>`).join('')}</div>
   ${ex([['Cara membaca',`<p>Batang ke kanan (magenta): nilai fitur yang lebih tinggi mendorong tebakan ke “depresi”. Ke kiri (hijau-biru): mendorong ke “sehat”. Panjang batang = besar pengaruh per 1 simpangan baku. Fitur saling berkaitan dan bobotnya “direm” (λ), jadi bobot <b>bukan</b> sebab-akibat satu fitur.</p>`]])}</div>
  <div class="blk"><h3>Tebakan untuk setiap orang</h3>
   <div class="tbl-wrap"><table class="stack"><thead><tr><th>Orang</th><th>Sebenarnya</th><th class="n">Peluang depresi</th><th>Tebakan</th></tr></thead><tbody>
   ${lab.map(s=>{const g=s.loo>=.5?'Depresi':'Sehat',okk=g===s.group;return `<tr><td>${esc(s.name)}</td><td class="${s.group==='Sehat'?'H':'D'}">${s.group}</td><td class="n">${fmt(100*s.loo,0)}%</td><td>${g} ${okk?'✓':'<b class="D">✗</b>'}</td></tr>`}).join('')}
   </tbody></table></div>
   ${ex([['Cara membaca',`<p>Peluang depresi berasal dari model yang dilatih <b>tanpa</b> orang tersebut, jadi ✓/✗ adalah nilai ujian yang jujur. Peluang yang banyak berkumpul di sekitar 50% menandakan model ragu.</p>`]])}</div>
  ${R.U.length?`<div class="blk"><h3>Rekaman tanpa label</h3><div class="scroll"><table><thead><tr><th>File</th><th class="n">Peluang depresi</th><th>Putusan</th></tr></thead><tbody>${R.U.map(s=>{const [v,c]=verdict(s.p);return `<tr><td>${esc(s.name)}</td><td class="n">${fmt(100*s.p,0)}%</td><td style="color:var(${c})"><b>${v}</b></td></tr>`}).join('')}</tbody></table></div>
   ${ex([['Cara membaca',`<p>≥ 60% → “Depresi”, ≤ 40% → “Sehat”, di antaranya “Tidak dapat dipastikan”. Model dilatih dari semua rekaman berlabel. ${ok?'':'<b>Karena kinerja model setara menebak, putusan ini tidak bisa diandalkan.</b>'} Ini klasifikasi pola sinyal untuk penelitian, bukan diagnosis.</p>`]])}</div>`:''}`;
  rocFig($('#roc svg'),roc(M.cv.y,M.cv.p),mt.auc);drawML();
  const tok=permTok;
  $('#perm').addEventListener('click',async e=>{e.target.disabled=true;const out=$('#permres');
    const r=await permTest(lab,M.keys,mt.bal,100,f=>{out.textContent=`Menghitung… ${Math.round(100*f)}%`},()=>tok!==permTok);
    if(tok!==permTok)return;permRes=r;out.innerHTML=permTxt(r,mt);e.target.disabled=false;renderL7()})}
$('#l6out').addEventListener('change',e=>{if(e.target.id==='mlSel')drawML()});
const permTxt=(r,mt)=>`${r.ge} dari ${r.N} pengacakan mencapai akurasi seimbang ≥ ${pct0(mt.bal)} → <b>p = ${fmt(r.p,3)}</b>${r.p<0.05?' (lebih baik dari kebetulan)':' (belum terbukti lebih baik dari kebetulan)'}`;

/* =====================================================================
   LANGKAH 7 — Kesimpulan
   ===================================================================== */
function renderL7(){
  if(!processed()||!R||!R.comp){$('#l7out').innerHTML=lockHtml('Kesimpulan disusun setelah langkah 1–6 selesai.','#l1','← Ke Langkah 1');return}
  const sig=R.stats.filter(s=>s.q<0.05),M=R.M,mt=M&&M.met,base=M?Math.max(M.nH,M.nD)/mt.n:NaN,ok=M&&mt.accCI[0]>base&&mt.aucCI[0]>0.5;
  const fixed=preKey.endsWith('|1'),thr=+preKey.split('|')[1],lnH=files.filter(f=>f.group==='Sehat'&&f.lines.length).length,lnD=files.filter(f=>f.group==='Depresi'&&f.lines.length).length,lf=R.pre.lfT&&R.pre.lfT.p<0.01;
  const B=R.band,S=k=>R.stats.find(s=>s.k===k);
  const answer=sig.length?`Ya, sebagian: ${sig.map(s=>s.l.toLowerCase()).join(', ')} berbeda bermakna antara kelompok sehat dan depresi.`:'Tidak. Pada data ini, gelombang alpha dan theta tidak berbeda bermakna antara orang depresi dan orang sehat.';
  const sentence=`Pada ${R.H.length} orang sehat dan ${R.D.length} pasien depresi mayor dari dataset Mumtaz, setelah rekaman dibersihkan${fixed?' dari artefak dan dengung alat':''}, ${sig.length?`${sig.map(s=>s.l.toLowerCase()).join(', ')} berbeda bermakna (q < 0,05), sedangkan fitur lain tidak`:`daya theta dan alpha, baik absolut, relatif, per area, asimetri frontal, maupun frekuensi alpha, tidak berbeda bermakna (semua q ≥ 0,05)`}${M?`; model yang menebak individu mencapai akurasi ${pct0(mt.acc)} (AUC ${fmt(mt.auc,2)}), ${ok?'lebih baik dari kebetulan':'setara menebak'}`:''}.`;
  $('#l7out').innerHTML=`<div class="blk"><p class="kick">Jawaban</p><p class="big">${answer}</p>
   <div class="kv"><div><b>${R.H.length} + ${R.D.length}</b><span>sehat + depresi dianalisis</span></div><div><b>${sig.length} / ${R.stats.length}</b><span>fitur berbeda bermakna</span></div>${M?`<div><b>${pct0(mt.acc)}</b><span>akurasi model (pembanding ${pct0(base)})</span></div><div><b>${fmt(mt.auc,2)}</b><span>AUC (0,5 = menebak)</span></div>`:''}${permRes?`<div><b>${fmt(permRes.p,3)}</b><span>p uji permutasi</span></div>`:''}</div></div>
  <div class="blk"><h3>Perjalanan dari data sampai jawaban</h3><ol>
   <li><b>Data</b> (Langkah 1): ${files.length} rekaman mata tertutup; label dari diagnosis klinis tim Mumtaz.</li>
   <li><b>Pembersihan</b> (Langkah 2): ${thr>0?`potongan dengan simpangan &gt; ${thr} µV dibuang`:'tanpa penolakan potongan'}; dengung alat ditemukan pada ${lnH} rekaman sehat dan ${lnD} rekaman depresi dan ${fixed?'dihapus':'<b class="D">dibiarkan</b>'}.</li>
   <li><b>Spektrum</b> (Langkah 3): metode Welch, potongan 2 detik, resolusi 0,5 Hz.${lf?' Ditemukan tanda pengaturan filter alat yang berbeda antarkelompok di bawah 3 Hz.':''}</li>
   <li><b>Fitur</b> (Langkah 4): theta ${fmt(B.t1,1)}–${fmt(B.t2,1)} Hz, alpha ${fmt(B.a1,1)}–${fmt(B.a2,1)} Hz, daya total ${fmt(B.o1,0)}–${fmt(B.o2,0)} Hz; delapan fitur per orang.</li>
   <li><b>Perbandingan</b> (Langkah 5): ${R.stats.map(s=>`${s.l.toLowerCase()} q ${fp(s.q)}`).join('; ')}.</li>
   ${M?`<li><b>Model</b> (Langkah 6): akurasi ${pct0(mt.acc)} (95% CI ${ci0(mt.accCI)}), AUC ${fmt(mt.auc,2)}${permRes?`, uji permutasi p = ${fmt(permRes.p,3)}`:''}.</li>`:''}</ol>
   ${ex([['Kalimat untuk presentasi',()=>`<p>“${sentence}”</p>`],
     ['Bagaimana menafsirkan',()=>`<ul><li>${sig.length?'Fitur yang bermakna perlu dicek: apakah tetap bermakna bila pengaturan pembersihan diubah (Langkah 2) dan batas pita diubah (Langkah 4)?':'“Tidak bermakna” bukan berarti terbukti sama persis. Artinya data ini tidak menunjukkan bukti beda; perbedaan kecil masih mungkin ada (lihat lebar CI di Langkah 5).'}</li><li>Hasil ini sejalan dengan meta-analisis van der Vinne dkk. (2017) yang menemukan asimetri alpha frontal praktis tidak berbeda (d = −0,007) pada 1.883 pasien dan 2.161 kontrol, dan tinjauan Newson &amp; Thiagarajan (2019) bahwa perubahan pita EEG pada depresi kecil dan tidak khas.</li>${!fixed?'<li><b class="D">Dengung alat dibiarkan</b>, jadi perbedaan theta yang muncul kemungkinan palsu. Ulangi dengan “Deteksi &amp; hapus”.</li>':''}${lf?'<li>Perbedaan bentuk spektrum di bawah 3 Hz menunjukkan alat atau pengaturan filter berbeda antarkelompok. Bila model atau fitur relatif berubah saat rentang total diganti 2–40 Hz, perbedaan itu kemungkinan berasal dari alat, bukan otak.</li>':''}</ul>`],
     ['Keterbatasan',`<ul><li>Sampel kecil (puluhan orang): hanya mampu mendeteksi perbedaan yang besar.</li><li>Faktor yang tidak dikendalikan: usia, jenis kelamin, obat, tingkat keparahan, kantuk, alat/sesi rekam.</li><li>Pembersihan tanpa ICA; artefak kecil (otot ringan) bisa lolos.</li><li>Satu dataset dari satu rumah sakit; perlu diulang pada data lain.</li><li>Ini alat penelitian, bukan alat diagnosis. Diagnosis depresi ditegakkan klinisi dengan wawancara dan kriteria baku.</li></ul>`]])}</div>
  <div class="blk"><h3>Simpan hasil</h3><div class="copy" style="margin-top:0"><button class="btn ghost" id="cp1">Salin tabel fitur per orang (CSV)</button><button class="btn ghost" id="cp2">Salin ringkasan statistik (CSV)</button></div><textarea id="ta" readonly aria-label="Hasil CSV"></textarea></div>
  <div class="blk"><h3>Referensi</h3><ul class="refs">
   <li>Mumtaz W, Xia L, Mohd Yasin MA, Azhar Ali SS, Malik AS (2017). A wavelet-based technique to predict treatment outcome for Major Depressive Disorder. <i>PLoS ONE</i> 12(2):e0171409. Data: doi:10.6084/m9.figshare.4244171.v2</li>
   <li>van der Vinne N, Vollebregt MA, van Putten MJAM, Arns M (2017). Frontal alpha asymmetry as a diagnostic marker in depression: fact or fiction? A meta-analysis. <i>NeuroImage: Clinical</i> 16:79–87.</li>
   <li>Newson JJ, Thiagarajan TC (2019). EEG frequency bands in psychiatric disorders: a review of resting state studies. <i>Frontiers in Human Neuroscience</i> 12:521.</li>
   <li>Leske S, Dalal SS (2019). Reducing power line noise in EEG and MEG data via spectrum interpolation. <i>NeuroImage</i> 189:763–776.</li>
   <li>Welch PD (1967). The use of fast Fourier transform for the estimation of power spectra. <i>IEEE Trans. Audio Electroacoust.</i> 15:70–73.</li>
   <li>Benjamini Y, Hochberg Y (1995). Controlling the false discovery rate. <i>J R Stat Soc B</i> 57:289–300.</li>
   <li>Davidson RJ (1992). Anterior cerebral asymmetry and the nature of emotion. <i>Brain and Cognition</i> 20:125–151.</li>
   <li>Ojala M, Garriga GC (2010). Permutation tests for studying classifier performance. <i>JMLR</i> 11:1833–1863.</li></ul></div>`;
  const det=s=>s.group==='Belum diketahui'?(Number.isFinite(s.p)?verdict(s.p)[0]+','+s.p.toFixed(3):','):(Number.isFinite(s.loo)?(s.loo>=.5?'Depresi':'Sehat')+','+s.loo.toFixed(3):',');
  const csv1=()=>['subjek,kelompok,theta_rel_pct,alpha_rel_pct,theta_abs_uV2,alpha_abs_uV2,rasio_theta_alpha,FAA,PAF_Hz,CoG_Hz,segmen_ditolak,tebakan,prob_depresi',...R.subj.map(s=>['"'+s.name+'"',s.group,s.thRel,s.alRel,s.thAbs,s.alAbs,s.tar,s.faa,s.paf,s.cog,s.rej].map((v,i)=>i<2?v:(+v).toFixed(4)).join(',')+','+det(s))].join('\n');
  const csv2=()=>['fitur,skala_uji,mean_sehat,sd_sehat,mean_depresi,sd_depresi,efek,ci_bawah,ci_atas,t,df,p,q_fdr,p_mannwhitney,cohens_d',...R.stats.map(s=>[s.l,s.tr||'asli',s.mh,s.sh,s.md,s.sdd,s.tr==='ln'?Math.exp(s.diff):s.diff,s.tr==='ln'?Math.exp(s.lo):s.lo,s.tr==='ln'?Math.exp(s.hi):s.hi,s.t,s.df,s.p,s.q,s.mwp,s.d].map((v,i)=>i>1?(+v).toPrecision(5):'"'+v+'"').join(','))].join('\n');
  const cp=async(txt,btn)=>{const ta=$('#ta'),t0=btn.textContent;ta.value=txt;try{await navigator.clipboard.writeText(txt);btn.textContent='Tersalin ✓';setTimeout(()=>btn.textContent=t0,1800)}catch(e){ta.style.display='block';ta.select()}};
  $('#cp1').addEventListener('click',e=>cp(csv1(),e.target));$('#cp2').addEventListener('click',e=>cp(csv2(),e.target))}

/* ---------- Gambar ulang semua langkah ---------- */
function renderAll(){renderL1();renderL2();renderL3();renderL4();renderL5();renderL6();renderL7();updNav()}
renderAll();

}
</script>
</body>
</html>
