#!/usr/bin/env python3
"""Étape 1 : de la photo de la signature à la ligne médiane du trait.
Isole le trait (teinte vert-bleu), referme les traits doublés du crayon, calcule le squelette,
coupe les petites barbes, et enregistre les morceaux de trait (branches) dans branches.json.
Dépendances : opencv-python, scikit-image, skan.  Usage : python3 1_squelette.py"""
from pathlib import Path
import cv2, numpy as np, math, json
HERE=Path(__file__).parent
from skimage.morphology import skeletonize
from skan import Skeleton, summarize
im=cv2.imread(str(HERE/'photo.jpg'))
hsv=cv2.cvtColor(im,cv2.COLOR_BGR2HSV); h,s,v=cv2.split(hsv)
raw=((s>60)&(h>70)&(h<100)).astype(np.uint8)
m=cv2.morphologyEx(raw,cv2.MORPH_CLOSE,cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(25,25)))
m=cv2.morphologyEx(m,cv2.MORPH_OPEN,cv2.getStructuringElement(cv2.MORPH_ELLIPSE,(7,7)))
n,lab,st,cen=cv2.connectedComponentsWithStats(m)
big=[i for i in range(1,n) if st[i,4]>3000]
dots=[cen[i] for i in range(1,n) if 300<st[i,4]<=3000 and 500<cen[i][1]<620 and 550<cen[i][0]<750]
main=np.isin(lab,big)
def branches(mask):
    sk=skeletonize(mask); S=Skeleton(sk); df=summarize(S,separator='_')
    out=[]
    for i,row in df.iterrows():
        pts=S.path_coordinates(i)  # (row,col)
        L=row['branch_distance']; typ=row['branch_type']  # 1 = bout-jonction
        out.append((typ,L,[(float(c),float(r)) for r,c in pts]))
    return out
B=branches(main)
# couper les barbes : branches courtes qui finissent en bout libre
B=[b for b in B if not (b[0]==1 and b[1]<45)]
# une 2e passe après élagage (les jonctions disparues fusionnent)
mask2=np.zeros(main.shape,np.uint8)
for _,_,p in B:
    for a,b2 in zip(p,p[1:]): cv2.line(mask2,(int(a[0]),int(a[1])),(int(b2[0]),int(b2[1])),1,3)
B=branches(mask2.astype(bool)); B=[b for b in B if not (b[0]==1 and b[1]<45)]
print('branches',len(B),'points du i',dots)
json.dump({'branches':[p for _,_,p in B],'dots':[list(map(float,d)) for d in dots],'size':list(im.shape[:2])},open(HERE/'branches.json','w'))
