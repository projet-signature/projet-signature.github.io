#!/usr/bin/env python3
"""Calcule le tracé « SigNature » écrit à la main, d'un seul trait, pour la forme d'onde de l'accueil.
Outil de développement : python3 _atelier/signature.py  →  _atelier/signature.json (lu par build.py).
Police à un trait : EMS Allure (Sheldon B. Michaels, d'après Allura de Rob Leuschke ; SIL Open Font License),
fichier _atelier/polices/EMSAllure.svg. Les lettres sont reliées par des raccords arrondis, le tout lissé (Chaikin) ;
le point du i et la barre du t restent à part, comme dans une vraie signature."""
import re, math, json, html
from pathlib import Path
import re,sys,html
def load(fn):
    t=open(fn).read()
    fu=float(re.search(r'units-per-em="([\d.]+)"',t).group(1))
    asc=float((re.search(r'ascent="(-?[\d.]+)"',t) or re.search(r'cap-height="(-?[\d.]+)"',t)).group(1))
    dflt=float(re.search(r'horiz-adv-x="([\d.]+)"',t).group(1))
    G={}
    for m in re.finditer(r'<glyph([^>]*)/?>',t):
        a=m.group(1)
        u=re.search(r'unicode="([^"]*)"',a)
        if not u: continue
        u=html.unescape(u.group(1))
        d=re.search(r'\sd="([^"]*)"',a); adv=re.search(r'horiz-adv-x="([\d.]+)"',a)
        G[u]=(d.group(1) if d else '', float(adv.group(1)) if adv else dflt)
    return G,fu,asc
W,H=1152,180
HERE=Path(__file__).parent
G,fu,asc=load(HERE/'polices'/'EMSAllure.svg')
def subpaths(d):
    out=[];cur=None
    for cmd,nums in re.findall(r'([ML])\s*([-\d.\s]+)',d):
        v=[float(n) for n in nums.split()]
        ps=[(v[i],-v[i+1]) for i in range(0,len(v),2)]
        if cmd=='M': cur=list(ps); out.append(cur)
        else: cur.extend(ps)
    return out
main=[];extra=[];x=0
for ch in 'SigNature':
    d,adv=G[ch]
    for k,sp in enumerate(subpaths(d)):
        sp=[(px+x,py) for px,py in sp]
        L=sum(math.dist(sp[i],sp[i+1]) for i in range(len(sp)-1))
        (extra if (k>0 and L<260) else main).append(sp)
    x+=adv
def bez(a,b,depth):
    dx=b[0]-a[0]; c1=(a[0]+dx*0.35,a[1]+depth); c2=(b[0]-dx*0.35,b[1]+depth)
    return [((1-t)**3*a[0]+3*(1-t)**2*t*c1[0]+3*(1-t)*t*t*c2[0]+t**3*b[0],(1-t)**3*a[1]+3*(1-t)**2*t*c1[1]+3*(1-t)*t*t*c2[1]+t**3*b[1]) for t in [i/16 for i in range(1,16)]]
pts=list(main[0])
for sp in main[1:]:
    a=pts[-1];b=sp[0]
    if math.dist(a,b)>25: pts+=bez(a,b,60)
    pts+=sp
def chaikin(P,it=2):
    for _ in range(it):
        Q=[P[0]]
        for i in range(len(P)-1):
            p,q=P[i],P[i+1]
            Q+= [(0.75*p[0]+0.25*q[0],0.75*p[1]+0.25*q[1]),(0.25*p[0]+0.75*q[0],0.25*p[1]+0.75*q[1])]
        Q.append(P[-1]); P=Q
    return P
pts=chaikin(pts,3); extra=[chaikin(e,2) for e in extra]
xs=[p[0] for p in pts]; ys=[p[1] for p in pts]
minx,maxx,miny,maxy=min(xs),max(xs),min(ys),max(ys)
sc=150/(maxy-miny); tw=(maxx-minx)*sc
if tw>640: sc=640/(maxx-minx); tw=640
x0=(W-tw)/2; y0=(H-(maxy-miny)*sc)/2
T=lambda p:(x0+(p[0]-minx)*sc, y0+(p[1]-miny)*sc)
sig=[T(p) for p in pts]; ex=[[T(p) for p in e] for e in extra]
def wave(xa,xb,y_end,into,ph):
    n=int(abs(xb-xa)/3);out=[]
    for i in range(n+1):
        u=i/n; x=xa+(xb-xa)*u
        if into: base=H/2+(y_end-H/2)*u**2; amp=24*(1-u)
        else: base=y_end+(H/2-y_end)*(1-(1-u)**2); amp=24*u
        out.append((x, base+amp*math.sin(x/W*math.pi*7+ph)))
    return out
allp=wave(0,sig[0][0],sig[0][1],True,0.6)+sig+wave(sig[-1][0],W,sig[-1][1],False,1.3)
fmt=lambda P:'M'+' L'.join(f'{x:.1f} {y:.1f}' for x,y in P)
data={'d':fmt(allp),'extra':[fmt(e) for e in ex],'pts':[[round(x,1),round(y,1)] for x,y in allp[::2]],
      'font':'EMS Allure (Sheldon B. Michaels, SIL Open Font License)'}
(HERE/'signature.json').write_text(json.dumps(data))
print('signature.json :', len(data['pts']), 'points')
