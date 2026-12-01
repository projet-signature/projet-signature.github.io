# Ajustement de courbes de Bézier cubiques (algorithme de Philip J. Schneider, Graphics Gems, 1990).
# Les points de raccord partagent leur tangente : la courbe est lisse (continuité G1).
import math
def _sub(a,b): return (a[0]-b[0],a[1]-b[1])
def _add(a,b): return (a[0]+b[0],a[1]+b[1])
def _mul(a,s): return (a[0]*s,a[1]*s)
def _dot(a,b): return a[0]*b[0]+a[1]*b[1]
def _norm(a):
    l=math.hypot(*a) or 1e-9; return (a[0]/l,a[1]/l)
def bez(c,t):
    mt=1-t
    return (mt**3*c[0][0]+3*mt*mt*t*c[1][0]+3*mt*t*t*c[2][0]+t**3*c[3][0],
            mt**3*c[0][1]+3*mt*mt*t*c[1][1]+3*mt*t*t*c[2][1]+t**3*c[3][1])
def _q(c,t):   # dérivée première
    mt=1-t
    return (3*mt*mt*(c[1][0]-c[0][0])+6*mt*t*(c[2][0]-c[1][0])+3*t*t*(c[3][0]-c[2][0]),
            3*mt*mt*(c[1][1]-c[0][1])+6*mt*t*(c[2][1]-c[1][1])+3*t*t*(c[3][1]-c[2][1]))
def _qq(c,t):
    mt=1-t
    return (6*mt*(c[2][0]-2*c[1][0]+c[0][0])+6*t*(c[3][0]-2*c[2][0]+c[1][0]),
            6*mt*(c[2][1]-2*c[1][1]+c[0][1])+6*t*(c[3][1]-2*c[2][1]+c[1][1]))
def _param(P):
    u=[0.0]
    for i in range(1,len(P)): u.append(u[-1]+math.dist(P[i],P[i-1]))
    return [v/u[-1] for v in u] if u[-1] else u
def _gen(P,u,t1,t2):
    A=[(_mul(t1,3*(1-x)**2*x),_mul(t2,3*(1-x)*x*x)) for x in u]
    C=[[0,0],[0,0]]; X=[0,0]
    p0,p3=P[0],P[-1]
    for i,x in enumerate(u):
        C[0][0]+=_dot(A[i][0],A[i][0]); C[0][1]+=_dot(A[i][0],A[i][1]); C[1][1]+=_dot(A[i][1],A[i][1])
        tmp=_sub(P[i],bez((p0,p0,p3,p3),x))
        X[0]+=_dot(A[i][0],tmp); X[1]+=_dot(A[i][1],tmp)
    C[1][0]=C[0][1]
    det=C[0][0]*C[1][1]-C[1][0]*C[0][1]
    a1=(X[0]*C[1][1]-X[1]*C[0][1])/det if det else 0
    a2=(C[0][0]*X[1]-C[1][0]*X[0])/det if det else 0
    seg=math.dist(p0,p3); eps=1e-6*seg
    if a1<eps or a2<eps: a1=a2=seg/3
    return (p0,_add(p0,_mul(t1,a1)),_add(p3,_mul(t2,a2)),p3)
def _err(P,c,u):
    m=0;k=len(P)//2
    for i,x in enumerate(u):
        d=math.dist(bez(c,x),P[i])**2
        if d>m: m,k=d,i
    return m,k
def _reparam(c,P,u):
    out=[]
    for p,x in zip(P,u):
        d=_sub(bez(c,x),p); q1=_q(c,x); q2=_qq(c,x)
        num=_dot(d,q1); den=_dot(q1,q1)+_dot(d,q2)
        out.append(min(1,max(0,x-num/den)) if den else x)
    return out
def _fit(P,t1,t2,err,out):
    if len(P)==2:
        d=math.dist(P[0],P[1])/3; out.append((P[0],_add(P[0],_mul(t1,d)),_add(P[1],_mul(t2,d)),P[1])); return
    u=_param(P); c=_gen(P,u,t1,t2); e,k=_err(P,c,u)
    if e<err: out.append(c); return
    if e<err*4:
        for _ in range(20):
            u=_reparam(c,P,u); c=_gen(P,u,t1,t2); e,k=_err(P,c,u)
            if e<err: out.append(c); return
    k=max(1,min(len(P)-2,k))
    tc=_norm(_sub(P[k-1],P[k+1]))
    _fit(P[:k+1],t1,tc,err,out); _fit(P[k:],_mul(tc,-1),t2,err,out)
def fit(P,err_px):
    """Liste de segments cubiques (p0,c1,c2,p3) qui suit P à err_px près, avec tangentes continues."""
    out=[]
    if len(P)<2: return out
    n=min(4,len(P)-1)
    t1=_norm(_sub(P[n],P[0])); t2=_norm(_sub(P[-1-n],P[-1]))
    _fit(P,t1,t2,err_px**2,out); return out
