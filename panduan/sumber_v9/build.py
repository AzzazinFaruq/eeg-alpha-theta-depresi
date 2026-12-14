#!/usr/bin/env python3
"""Rakit index.html versi 9 dari bagian-bagian di folder ini + mesin hitung v7 (tidak diubah, kecuali parseEDF menambah 'meta')."""
import json, math, re, statistics as st, sys, os
D = os.path.dirname(os.path.abspath(__file__))
P = lambda f: os.path.join(D, f)
v7 = open(P('v7.html'), encoding='utf-8').read().split('\n')
TITLE = 'Perbandingan Aktivitas Gelombang Alpha dan Theta pada Sinyal Electroencephalography (EEG) antara Pasien Depresi dan Manusia Sehat'

# ---------- mesin hitung (v7 baris 378–658: util, parsing, DSP, statistik, model, gambar) + 986–1007 (mlData … lamTable)
engine = '\n'.join(v7[377:658])
assert engine.startswith('const $=') and 'function stripFig' in engine
ml = '\n'.join(v7[985:1007])
assert ml.startswith('function mlData') and 'function lamTable' in ml
old = "  return {name,fs,ch:idx.map(i=>cleanCh(lab[i])),data,dur:nr*dur};"
assert engine.count(old) == 1
engine = engine.replace(old, """  /* meta: angka header untuk ditampilkan di Poin 1 (field identitas pasien tidak dibaca) */
  const pre=F(136,80),i0=idx[0];
  return {name,fs,ch:idx.map(i=>cleanCh(lab[i])),data,dur:nr*dur,meta:{ns,nr,dur,hb,nMain,rec,bps,size:buf.byteLength,pmin:pmin[i0],pmax:pmax[i0],dmin:dmin[i0],dmax:dmax[i0],d0:bps===2?dv.getInt16(offs[i0]*2,true):NaN,pre:pre[i0],drop:lab.filter((_,i)=>!idx.includes(i)).map(s=>s.trim())}};""")

# ---------- format angka Indonesia
def f(x, d=2):
    if x is None or (isinstance(x, float) and not math.isfinite(x)): return '–'
    s = f"{x:,.{d}f}"
    return s.replace(',', '#').replace('.', ',').replace('#', '.')
def fp(p): return '&lt; 0,001' if p < 0.001 else f(p, 3)

# ---------- tabel hasil acuan R.6 (pengaturan bawaan)
dj = json.load(open(P('default.json')))
FEAT = [('thRel','Theta relatif (%)',1,''),('alRel','Alpha relatif (%)',1,''),('thAbs','Theta absolut (µV²)',2,'ln'),('alAbs','Alpha absolut (µV²)',2,'ln'),('tar','Rasio θ/α',2,'ln'),('faa','FAA',3,''),('paf','PAF (Hz)',2,''),('cog','CoG alpha (Hz)',2,'')]
DEF = []
for k, l, dp, tr in FEAT:
    s = dj['st'][k]
    H = [x[k] for x in dj['subj'] if x['group']=='Sehat' and x[k] is not None and math.isfinite(x[k])]
    Dd = [x[k] for x in dj['subj'] if x['group']=='Depresi' and x[k] is not None and math.isfinite(x[k])]
    if tr == 'ln':
        h = 'GM ' + f(math.exp(st.mean(map(math.log, H))), dp); d = 'GM ' + f(math.exp(st.mean(map(math.log, Dd))), dp)
        eff = f"×{f(math.exp(s['diff']),2)} [{f(math.exp(s['lo']),2)}; {f(math.exp(s['hi']),2)}]"
    else:
        h = f(st.mean(H), dp) + ' ± ' + f(st.stdev(H), dp); d = f(st.mean(Dd), dp) + ' ± ' + f(st.stdev(Dd), dp)
        eff = f"{'+' if s['diff']>0 else ''}{f(s['diff'],dp+1)} [{f(s['lo'],dp+1)}; {f(s['hi'],dp+1)}]"
    DEF.append([l, h, d, eff, f(s['d'], 2), fp(s['p']), fp(s['q'])])

# ---------- tabel sensitivitas 7.3
sc = {r['id']: r for r in json.load(open(P('scen_D.json'))) + json.load(open(P('scen_ABCEIFGHJKLMNOPQRS.json')))}
perm = {}
for line in open(P('scen_perm.txt'), encoding='utf-8'):
    m = re.match(r'^(\w) .* perm ([\d.]+)', line)
    if m: perm[m.group(1)] = float(m.group(2))
perm['D'] = 41/101
NAMES = {'D':'Bawaan: LE, θ = 100 µV, derau diinterpolasi, total 1–40 Hz, θ 4–8, α 8–13',
 'A':'Penolakan mati + derau dibiarkan','B':'Derau pita sempit dibiarkan','C':'Penolakan amplitudo mati','E':'Referensi CAR',
 'I':'Ambang 50 µV','F':'Ambang 75 µV','G':'Ambang 150 µV',
 'H':'Daya total 2–40 Hz','J':'Daya total 1–30 Hz','K':'Daya total 1–45 Hz',
 'L':'Alpha 8–12 Hz','M':'Theta 4–7,5; alpha 7,5–12,5 Hz','N':'Theta 4–7 Hz','O':'Theta 3,5–7,5 Hz','P':'Alpha bawah 8–10 Hz','Q':'Alpha atas 10–13 Hz',
 'R':'Kontrol: “alpha” diganti 15–30 Hz (beta)','S':'Kontrol: “theta” diganti 1–4 Hz (delta)'}
GROUPS = [('Bawaan','D'),('Pembersihan sinyal','ABCEIFG'),('Rentang daya total','HJK'),('Batas pita theta/alpha','LMNOPQ'),('Kontrol: pita di luar theta–alpha','RS')]
SENS = []
for g, ids in GROUPS:
    for i in ids:
        r = sc[i]
        SENS.append({'g':g,'id':i,'nm':NAMES[i],'thH':r['thH'],'thD':r['thD'],'qth':r['qth'],'alH':r['alH'],'alD':r['alD'],'qal':r['qal'],'qfaa':r['qfaa'],'minq':r['minq'],'acc':r['acc'],'ci':r['ci'],'auc':r['auc'],'lam':r['lam'],'perm':perm.get(i)})
assert len(SENS) == 19
CONCL_DEF = ('Pada 27 subjek sehat dan 29 pasien gangguan depresi mayor dari dataset Mumtaz (EEG istirahat mata tertutup, 19 kanal), setelah penolakan potongan berartefak dan interpolasi derau pita sempit, daya theta dan alpha (absolut dan relatif), rasio θ/α, asimetri alpha frontal, dan frekuensi alpha tidak berbeda bermakna antara kedua kelompok (semua q ≥ 0,26; |d| ≤ 0,48), dan model regresi logistik dengan validasi leave-one-out bersarang mencapai akurasi 46% (AUC 0,47; p permutasi 0,41), setara tingkat peluang.')

# ---------- rumus: \frac{a}{b} → pecahan bertumpuk; \left/\right/\begin dibuang
def arg(s, i):
    assert s[i] == '{', s[i-20:i+20]
    dep, j = 0, i
    while True:
        c = s[j]
        if c == '\\' and s[j+1] in '{}': j += 2; continue
        if c == '{': dep += 1
        elif c == '}':
            dep -= 1
            if dep == 0: return s[i+1:j], j+1
        j += 1
def conv(s):
    out, i = '', 0
    while True:
        k = s.find('\\frac{', i)
        if k < 0: return out + s[i:]
        a, j = arg(s, k+5); b, j = arg(s, j)
        out += s[i:k] + f'<span class="fr"><span>{conv(a)}</span><span>{conv(b)}</span></span>'; i = j
def eqs(html):
    html = conv(html)
    html = html.replace('\\left', '').replace('\\right', '').replace('\\begin', '').replace('\\{', '{').replace('\\}', '}')
    assert '\\' not in re.sub(r'<code>.*?</code>', '', html, flags=re.S).replace('\\d','').replace('\\s',''), re.findall(r'.{30}\\.{30}', html)[:3]
    return html
engine = engine.replace('s.innerHTML=o};', "s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=o};").replace("s.innerHTML=`<defs><clipPath", "s.setAttribute('viewBox',`0 0 ${W} ${H}`);s.innerHTML=`<defs><clipPath")
sections = '\n'.join(eqs(open(P(f's{i}.html'), encoding='utf-8').read()) for i in range(8))

css = open(P('css.css'), encoding='utf-8').read()
ui = open(P('ui.js'), encoding='utf-8').read()
NAV = [('p0','★','Ringkasan &amp; alur','Penelitian, desain, alur',None),('p1','1','Dataset',None,1),('p2','2','Pembersihan sinyal',None,2),('p3','3','Spektrum',None,3),('p4','4','Fitur',None,4),('p5','5','Perbandingan',None,5),('p6','6','Uji model',None,6),('p7','7','Kesimpulan','Semua anggota',None)]
def nav(i):
    id_, n, t, sub, o = NAV[i]
    tt = re.sub('&amp;', '&', t)
    small = f'<small data-owner="{o}">Anggota {o}</small>' if o else f'<small>{sub}</small>'
    b = '<span class="bdg" id="bFiles"></span>' if id_ == 'p1' else '<span></span>'
    lbl = (f'Poin {n} · ' if n.isdigit() else '') + tt
    return f'<a href="#{id_}" data-t="{lbl}"><span class="n">{n}</span><span>{t}{small}</span>{b}</a>'
side = f'''<aside class="side" id="side" aria-label="Navigasi">
 <div class="brand"><svg viewBox="0 0 240 24" preserveAspectRatio="none" aria-hidden="true"><path d="M0 12 {' '.join(f'L{x} {12-8*math.sin(x/240*2*math.pi*(3 if x<120 else 6))*(1 if x<120 else .6):.1f}' for x in range(2,241,2))}" fill="none" stroke="var(--h)" stroke-width="1.6"/></svg><b>EEG alpha &amp; theta: MDD vs sehat</b><span>Dataset Mumtaz (2016) · 27 + 29 subjek</span></div>
 <div class="grp">Ringkasan</div><nav>{nav(0)}</nav>
 <div class="grp">Poin 1–6 · satu poin per anggota</div><nav>{''.join(nav(i) for i in range(1,7))}</nav>
 <div class="grp">Sintesis</div><nav>{nav(7)}</nav>
 <div class="sfoot"><button id="theme" type="button">Tema: otomatis</button><button id="easyBtn" type="button">Bantuan pemula: tampil</button><span>Semua perhitungan berjalan lokal di browser; data tidak dikirim ke mana pun. Alat penelitian dan pembelajaran, bukan alat diagnosis.</span></div>
</aside>'''
html = f'''<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>{TITLE}</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans:ital,wght@0,400;0,500;0,600;1,400&family=IBM+Plex+Serif:wght@500;600&display=swap" rel="stylesheet">
<style>
{css}
</style>
</head>
<body>
<div class="app">
<main class="main" id="main">
<div class="mbar"><button class="hamb" id="hamb" type="button" aria-label="Buka menu" aria-controls="side" aria-expanded="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M4 7h16M4 12h16M4 17h16"/></svg></button><b id="mtitle"></b></div>
{sections}
</main>
<div class="scrim" id="scrim"></div>
{side}
</div>
<script>
{{
const TITLE={json.dumps(TITLE, ensure_ascii=False)};
{engine}
{ml}
/* ---------- hasil acuan pengaturan bawaan dan analisis sensitivitas (dihitung dengan mesin hitung ini pada 27 + 29 rekaman) ---------- */
const DEF={json.dumps(DEF, ensure_ascii=False)};
const SENS={json.dumps(SENS, ensure_ascii=False)};
const CONCL_DEF={json.dumps(CONCL_DEF, ensure_ascii=False)};
{ui}
}}
</script>
</body>
</html>
'''
out = sys.argv[1] if len(sys.argv) > 1 else P('index.html')
open(out, 'w', encoding='utf-8').write(html)
print(out, len(html), 'karakter;', html.count('class="eq"'), 'rumus')
