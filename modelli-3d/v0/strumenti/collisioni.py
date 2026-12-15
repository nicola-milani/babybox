import itertools, subprocess, os, sys, re
from concurrent.futures import ThreadPoolExecutor
N=sys.argv[1]; V='/Users/nicola/boxaudiobimbo/modelli-3d/v0'
stampati={
 'fondo':f'import("{N}/fondo-v0.stl");',
 'scocca':f'import("{N}/scocca-v0.stl");',
 'piatto':f'translate([0,28,95]) import("{N}/piatto-nfc-v0.stl");',
 'camera':f'translate([0, -(130/2 - 2.4) + 19 + 1, 36]) rotate([90, 0, 0]) translate([0, 0, -13]) import("{V}/stl/camera-altoparlante-v0.stl");',
}
comp={os.path.splitext(f)[0]:f'import("{N}/comp/{f}");' for f in os.listdir(f'{N}/comp') if f.endswith('.stl')}
def vol(path):
    v=0.0; pts=[]
    with open(path) as fh:
        for l in fh:
            l=l.strip()
            if l.startswith('vertex'):
                pts.append(tuple(map(float,l.split()[1:])))
                if len(pts)==3:
                    (a,b,c)=pts; v+=(a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0]))/6; pts=[]
    return abs(v)
def prova(coppia):
    (na,a),(nb,b)=coppia
    scad=f'{N}/x_{na}_{nb}.scad'; out=f'{N}/x_{na}_{nb}.stl'
    open(scad,'w').write(f'intersection(){{ {a} {b} }}\n')
    r=subprocess.run(['openscad','--backend=manifold','-o',out,scad],capture_output=True,text=True)
    if 'empty' in r.stderr.lower() or not os.path.exists(out): return (na,nb,0.0)
    v=vol(out); os.remove(out); os.remove(scad); return (na,nb,v)
coppie=[((a,comp[a]),(s,stampati[s])) for a in comp for s in stampati]+[((a,comp[a]),(b,comp[b])) for a,b in itertools.combinations(sorted(comp),2)]
with ThreadPoolExecutor(8) as ex:
    for na,nb,v in sorted(ex.map(prova,coppie),key=lambda t:-t[2]):
        if v>0.01: print(f'{v:9.2f} mm3  {na} x {nb}')
print('fatto', len(coppie), 'coppie')
