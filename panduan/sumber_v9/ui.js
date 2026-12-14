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
