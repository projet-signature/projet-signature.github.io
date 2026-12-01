#!/usr/bin/env python3
"""Calcule le tracé « SigNature » écrit à la main (une seule ligne, comme une signature) pour la forme d'onde de l'accueil.
Outil de développement : python3 _atelier/signature.py  →  _atelier/signature.json (lu par build.py).
Police à un trait : Hershey « scripts » (pip install Hershey-Fonts). Le point du i et la barre du t sont posés à part."""
import json
from pathlib import Path
from HersheyFonts import HersheyFonts
import math
W,H=1152,180
f=HersheyFonts(); f.load_default_font('scripts'); f.normalize_rendering(100)
S=[[(x,-y) for x,y in s] for s in f.strokes_for_text('SigNature')]
dot=S[1]; bar=S[10]; main=[s for i,s in enumerate(S) if i not in (1,10)]
# trait continu : raccords arrondis entre les traits (le stylo ne se lève pas)
def bez(a,b,depth):
    dx=b[0]-a[0]; c1=(a[0]+dx*0.35+4,a[1]+depth); c2=(b[0]-dx*0.35-4,b[1]+depth)
    return [((1-t)**3*a[0]+3*(1-t)**2*t*c1[0]+3*(1-t)*t*t*c2[0]+t**3*b[0],
             (1-t)**3*a[1]+3*(1-t)**2*t*c1[1]+3*(1-t)*t*t*c2[1]+t**3*b[1]) for t in [i/14 for i in range(1,14)]]
pts=list(main[0])
for s in main[1:]:
    a=pts[-1]; b=s[0]; dist=abs(b[0]-a[0])+abs(b[1]-a[1])
    if dist>12:
        pts+=bez(a,b,22 if b[0]-a[0]>25 else 10)
    pts+=s
sc=1.45; tw=391*sc; x0=(W-tw)/2; top=(H-100*sc)/2
T=lambda p:(x0+p[0]*sc, top+(p[1]+100)*sc)
pts=[T(p) for p in pts]; dotp=[T(p) for p in dot]; barp=[T(p) for p in bar]
# lissage Catmull-Rom (densification)
def cr(P,n=6):
    out=[]
    for i in range(len(P)-1):
        p0=P[max(i-1,0)];p1=P[i];p2=P[i+1];p3=P[min(i+2,len(P)-1)]
        for k in range(n):
            t=k/n;t2=t*t;t3=t2*t
            out.append(tuple(0.5*((2*p1[j])+(-p0[j]+p2[j])*t+(2*p0[j]-5*p1[j]+4*p2[j]-p3[j])*t2+(-p0[j]+3*p1[j]-3*p2[j]+p3[j])*t3) for j in (0,1)))
    out.append(P[-1]); return out

# dédoublonner les points identiques consécutifs
P=[pts[0]]
for p in pts[1:]:
    if abs(p[0]-P[-1][0])+abs(p[1]-P[-1][1])>0.3: P.append(p)
sig=cr(P,4)
# ondes d'entrée et de sortie, qui rejoignent le début et la fin de la signature
def wave(xa,xb,ya,yb,ph,k=7,A=26,into=True):
    out=[];n=int(abs(xb-xa)/3)
    for i in range(n+1):
        x=xa+(xb-xa)*i/n; u=i/n
        env=(1-u) if into else u          # l'onde s'éteint en arrivant au stylo
        base=H/2 + (ya-H/2)*(u if into else 1) if into else yb+(H/2-yb)*u
        y=base + A*math.sin(x/W*math.pi*k+ph)*math.sin(math.pi*min(u,1-u)*0+math.pi/2)*(env if into else (1-env*0))*(1 if into else u)
        out.append((x,y))
    return out
L=wave(0,sig[0][0],sig[0][1],None,0.6,into=True)
R=wave(sig[-1][0],W,None,sig[-1][1],1.3,into=False)
allp=L+sig+R
d='M'+' L'.join(f'{x:.1f} {y:.1f}' for x,y in allp)
dd='M'+' L'.join(f'{x:.1f} {y:.1f}' for x,y in dotp+[ (dotp[0][0]+1.5,dotp[0][1]) ])

data = {
    "d": d,
    "bar": f"M{barp[0][0]:.1f} {barp[0][1]+2:.1f} Q{(barp[0][0]+barp[-1][0])/2:.1f} {barp[0][1]-3:.1f} {barp[-1][0]+4:.1f} {barp[-1][1]-1:.1f}",
    "dot": [round(dotp[0][0], 1), round(dotp[0][1], 1)],
    "pts": [[round(x, 1), round(y, 1)] for x, y in allp[::2]],
}
Path(__file__).with_name("signature.json").write_text(json.dumps(data))
print("signature.json :", len(data["pts"]), "points")
