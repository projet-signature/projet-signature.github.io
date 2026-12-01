#!/usr/bin/env python3
"""Étape 2 : des branches du squelette à la signature de l'accueil (_atelier/signature.json).
- relie les branches en traits continus (CHAINS : numéros des branches, voir branches.json) ;
  DROP : branches retirées (hampe du a, petit morceau au croisement du g) ;
- lisse chaque trait, puis l'ajuste par des courbes de Bézier cubiques à tangentes continues (bezfit.py) ;
- raccroche chaque bout de trait sur le trait qu'il rejoint (pas de coupure aux jonctions) ;
- épaissit le trait comme à la plume : largeur selon la direction (bec incliné à 35°), irrégularité lente,
  affinement aux bouts libres, raccord progressif avec le signal ;
- signal de l'oscilloscope avant (7 oscillations) et après (9), fréquence qui bouge, amplitudes différentes.
Usage : python3 2_signature.py   (puis reconstruire le site)"""
import json, math, random, sys
from pathlib import Path
HERE=Path(__file__).parent
sys.path.insert(0,str(HERE))
from bezfit import fit, bez
B=json.load(open(HERE/'branches.json')); br=B['branches']
W,H=1152,180
DROP={10,31}                                 # hampe du a, petit morceau au croisement du g
CHAINS=[[30,0],[24,25],[27,28],[29,32,7],[2,8],[13],[15,26,14],[19],[3,5,9],[4,6],[17],[18],[20,22,21]]
used={i for c in CHAINS for i in c}|DROP
CHAINS+= [[i] for i in range(len(br)) if i not in used]
def chain(ids):
    P=list(br[ids[0]])
    if len(ids)>1:
        nxt=br[ids[1]]
        ends=[nxt[0],nxt[-1]]
        if min(math.dist(P[0],e) for e in ends)<min(math.dist(P[-1],e) for e in ends): P=P[::-1]
    def heading(A,B): return math.atan2(B[1]-A[1],B[0]-A[0])
    for i in ids[1:]:
        q=br[i]
        d0,d1=math.dist(P[-1],q[0]),math.dist(P[-1],q[-1])
        if abs(d0-d1)<25 and len(P)>12 and len(q)>12:      # boucle : les deux bouts sont au même endroit
            hin=heading(P[-12],P[-1])
            def turn(qq): return abs((heading(qq[0],qq[11])-hin+math.pi)%(2*math.pi)-math.pi)
            if turn(q[::-1])<turn(q): q=q[::-1]
        elif d1<d0: q=q[::-1]
        P+=q[1:]
    return P
def resample(P,step=5.0):
    out=[P[0]];acc=0.0
    for i in range(len(P)-1):
        a,b=P[i],P[i+1];L=math.dist(a,b)
        if L==0: continue
        t=(step-acc)/L
        while t<=1:
            out.append((a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t)); t+=step/L
        acc=(acc+L)%step
    if out[-1]!=tuple(P[-1]): out.append(tuple(P[-1]))
    return out
def gauss(P,sigma):
    if len(P)<5: return P
    r=int(sigma*3); w=[math.exp(-(k*k)/(2*sigma*sigma)) for k in range(-r,r+1)]
    out=[]
    for i in range(len(P)):
        sx=sy=sw=0.0
        for k in range(-r,r+1):
            j=min(max(i+k,0),len(P)-1); sx+=P[j][0]*w[k+r]; sy+=P[j][1]*w[k+r]; sw+=w[k+r]
        out.append((sx/sw,sy/sw))
    out[0]=P[0]; out[-1]=P[-1]; return out
SIG=3.4
SIGC={(2,8):10.0,(29,32,7):4.5}      # lissage plus fort : diagonale du N, boucle du g
strokes=[]; BEZ=[]
ERR={(2,8):10.0}
for c in CHAINS:
    sg=SIGC.get(tuple(c),SIG)
    P=gauss(gauss(resample(chain(c)),sg),sg*0.6)
    if False and c==[2,8]:      # (inflexion en S essayée puis retirée)
        a,b=P[0],P[-1]; dx,dy=b[0]-a[0],b[1]-a[1]; L=math.hypot(dx,dy); nx,ny=-dy/L,dx/L
        acc=[0.0]
        for i in range(1,len(P)): acc.append(acc[-1]+math.dist(P[i],P[i-1]))
        P=[(p[0]+nx*16*math.sin(2*math.pi*u/acc[-1])*math.sin(math.pi*u/acc[-1]),
            p[1]+ny*16*math.sin(2*math.pi*u/acc[-1])*math.sin(math.pi*u/acc[-1])) for p,u in zip(P,acc)]
    segs=fit(P,ERR.get(tuple(c),7.0))          # tolérance en pixels de la photo
    Q=[segs[0][0]]
    for sgm in segs:
        L=math.dist(sgm[0],sgm[3]); k=max(4,int(L/2.5))
        Q+=[bez(sgm,j/k) for j in range(1,k+1)]
    strokes.append(Q); BEZ.append(segs)
# raccrocher chaque bout de trait sur le trait qu'il rejoint : le lissage a pu déplacer le point de jonction
for k in range(len(strokes)):
    for end in (0,-1):
        p=strokes[k][end]; best=None
        for j2,o in enumerate(strokes):
            if j2==k: continue
            for q in o:
                d=math.dist(p,q)
                if d<28 and (best is None or d<best[0]): best=(d,q)
        if best and best[0]>0.3:
            q=best[1]; n=min(30,len(strokes[k])//3)
            for jj in range(n):     # glissement progressif, pour ne pas créer d'angle
                idx=jj if end==0 else -1-jj; f=0.5*(1+math.cos(math.pi*jj/n))
                x,y=strokes[k][idx]; strokes[k][idx]=(x+(q[0]-p[0])*f,y+(q[1]-p[1])*f)
allx=[x for p in strokes for x,y in p]; ally=[y for p in strokes for x,y in p]
minx,maxx,miny,maxy=min(allx),max(allx),min(ally),max(ally)
sc=(H-18)/(maxy-miny); tw=(maxx-minx)*sc; x0=(W-tw)/2; y0=9
T=lambda p:(x0+(p[0]-minx)*sc, y0+(p[1]-miny)*sc)
strokes=[[T(p) for p in s] for s in strokes]
# trait à la plume : largeur selon la direction (bec incliné) + irrégularité lente, continue
random.seed(7)
NIB=math.radians(35); WMIN,WMAX=1.2,4.0; LINE=1.6
def ribbon(P,soft_start=False,soft_end=False,join_start=False,join_end=False):
    n=len(P); ph=[random.uniform(0,6.28) for _ in range(3)]
    TOT=sum(math.dist(P[i],P[i-1]) for i in range(1,n))
    s=0.0; L=[];R=[]
    for i in range(n):
        a=P[max(i-1,0)]; b=P[min(i+1,n-1)]
        dx,dy=b[0]-a[0],b[1]-a[1]; d=math.hypot(dx,dy) or 1
        th=math.atan2(dy,dx)
        if i: s+=math.dist(P[i],P[i-1])
        irr=1+0.16*math.sin(s/14+ph[0])+0.06*math.sin(s/6.5+ph[1])
        w=(WMIN+(WMAX-WMIN)*abs(math.sin(th-NIB)))*irr
        ts=1 if (soft_start or join_start) else min(1,(i+1)/4); te=1 if (soft_end or join_end) else min(1,(n-i)/4)
        w*=0.45+0.55*min(ts,te)
        if soft_start and s<60: f=s/60; w=LINE+(w-LINE)*f*f*(3-2*f)          # rejoint l'onde à sa largeur, en douceur
        if soft_end and TOT-s<60: f=(TOT-s)/60; w=LINE+(w-LINE)*f*f*(3-2*f)
        nx,ny=-dy/d,dx/d
        L.append((P[i][0]+nx*w/2,P[i][1]+ny*w/2)); R.append((P[i][0]-nx*w/2,P[i][1]-ny*w/2))
    poly=L+R[::-1]
    return 'M'+' L'.join(f'{x:.2f} {y:.2f}' for x,y in poly)+'Z'
ends=[(pt,k,e) for k,p in enumerate(strokes) for pt,e in ((p[0],0),(p[-1],-1))]
(start,ks,es)=min(ends,key=lambda t:t[0][0]); (end,ke,ee)=max(ends,key=lambda t:t[0][0])
def touches(k,pt):   # ce bout rejoint-il un autre trait ? (alors pas d'affinement : pas de coupure)
    return any(math.dist(pt,q)<3.0 for j,o in enumerate(strokes) if j!=k for q in o[::2])
ink=[ribbon(p,soft_start=(k==ks and es==0) or (k==ke and ee==0),soft_end=(k==ks and es==-1) or (k==ke and ee==-1),
            join_start=touches(k,p[0]),join_end=touches(k,p[-1])) for k,p in enumerate(strokes)]
def tangent(k,e):   # pente du trait à ce bout, orientée vers l'extérieur
    p=strokes[k]; a,b=(p[6],p[0]) if e==0 else (p[-7],p[-1])
    dx=b[0]-a[0] or 1e-6; return max(-1.5,min(1.5,(b[1]-a[1])/dx))
slope_in=tangent(ks,es); slope_out=tangent(ke,ee)
random.seed(11); _nz=[random.uniform(-1,1) for _ in range(400)]
def NOISE(x):     # bruit lissé (interpolation en cosinus), pas de 5 px
    i=int(x/11); f=x/11-i; f=(1-math.cos(math.pi*f))/2
    return 3.0*(_nz[i%400]*(1-f)+_nz[(i+1)%400]*f)
def wave(xa,xb,y_end,into,ph,slope,ncyc,seed):
    """Signal : ncyc grandes oscillations, fréquence qui bouge (phase déformée), amplitude différente à chaque oscillation."""
    rnd=random.Random(seed); amps=[rnd.uniform(12,34) for _ in range(ncyc+2)]
    n=max(2,int(abs(xb-xa)/1.5));out=[]
    for i in range(n+1):
        u=i/n; x=xa+(xb-xa)*u
        g=u+0.32*(math.sin(2*math.pi*u+ph)-math.sin(ph))/(2*math.pi)+0.12*math.sin(4*math.pi*u)/(4*math.pi)   # la fréquence accélère et ralentit (±40 %)
        c=ncyc*g; c0=int(min(max(c,0),ncyc)); f=c-c0; f=(1-math.cos(math.pi*f))/2
        A=amps[c0]*(1-f)+amps[c0+1]*f
        pen=(1-u) if into else u                                       # distance relative au stylo
        env=min(1,pen/0.18); env=env*env*(3-2*env)
        if into: base=H/2+(y_end-H/2)*u**3
        else: base=y_end+(H/2-y_end)*(1-(1-u)**3)
        y=base+env*(A*math.sin(2*math.pi*c)+1.6*math.sin(x*0.23+ph)+0.6*NOISE(x))
        dist=(xb-x) if into else (x-xa)
        m=min(1,dist/70); m=m*m*(3-2*m)
        yt=y_end+slope*((x-xb) if into else (x-xa))
        out.append((x,(1-m)*yt+m*y))
    return out
win=wave(0,start[0],start[1],True,0.9,slope_in,7,3); wout=wave(end[0],W,end[1],False,2.1,slope_out,9,5)
fmt=lambda P:'M'+' L'.join(f'{x:.1f} {y:.1f}' for x,y in P)
dot=T(B['dots'][0])
# lignes médianes des traits, dans l'ordre d'écriture (de gauche à droite), pour l'animation et le logo
order=[]
for k,p in enumerate(strokes):
    q=p if p[0][0]<=p[-1][0] else p[::-1]
    if k==ks: q=p if es==0 else p[::-1]          # la queue du S part de l'onde d'entrée
    order.append((min(x for x,y in q),q))
order.sort(key=lambda t:t[0])
data={'d':fmt(win)+' '+fmt(wout),'win':fmt(win),'wout':fmt(wout),'center':[fmt(q) for _,q in order],
      'pen':{'start':[round(start[0],1),round(start[1],1)],'end':[round(end[0],1),round(end[1],1)],'slope_in':round(slope_in,3),'slope_out':round(slope_out,3)},'ink':ink,'circles':[[round(dot[0],1),round(dot[1],1),3.0]],
      'pts':[[round(x,1),round(y,1)] for x,y in win[::2]+[q for s in strokes for q in s[::2]]+wout[::2]],
      'source':'signature manuscrite de Gilbert Nouno (photo vectorisée : ligne médiane du trait, lissée, épaissie à la plume)'}
(HERE.parent/'signature.json').write_text(json.dumps(data))
print('signature.json écrit')
