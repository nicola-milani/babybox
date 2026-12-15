import struct, base64, json, os, sys
N=sys.argv[1]; out=sys.argv[2]
def binario(path):
    tri=[]; pts=[]
    with open(path) as fh:
        for l in fh:
            l=l.strip()
            if l.startswith('vertex'):
                pts.append(tuple(map(float,l.split()[1:])))
                if len(pts)==3: tri.append(pts); pts=[]
    b=bytearray(80)+struct.pack('<I',len(tri))
    for t in tri:
        b+=struct.pack('<3f',0,0,0)
        for p in t: b+=struct.pack('<3f',*p)
        b+=b'\0\0'
    return base64.b64encode(bytes(b)).decode()
m={}
m['fondo']=binario(f'{N}/fondo-v0.stl'); m['scocca']=binario(f'{N}/scocca-v0.stl')
m['piatto']=binario(f'{N}/piatto-posto.stl'); m['camera']=binario(f'{N}/camera-posto.stl')
for d,pref in (('comp',''),('cavi','cavo_')):
    for f in sorted(os.listdir(f'{N}/{d}')):
        if f.endswith('.stl'): m[pref+f[:-4]]=binario(f'{N}/{d}/{f}')
json.dump(m,open(out,'w'))
print({k:len(v)//1024 for k,v in m.items()}, os.path.getsize(out)//1024,'KB')
