# AI-read layer, unproved (not part of the LLM-free pipeline). Builds the evidence batches the Haiku agents read.
# Paths are the ones used in the 10 Dec 2026 run: the repo at /home/user/lean-swedish-law, the source at /home/user/lexifina/sweden-law.
import csv, json, re, urllib.request, concurrent.futures as cf
B="https://raw.githubusercontent.com/lexifina/sweden-law/773972bb09/"
rows=list(csv.DictReader(open('/home/user/lean-swedish-law/results/faults.csv')))
def paths(r):
    d=r['source_url'].split('/773972bb09/')[1]
    p=r['src_par']
    if ':' in p: k,n=p.split(':',1); pre=f"kap-{k.replace(' ','')}/"
    else: n=p; pre=""
    out=[]
    for v in (n.replace(' ',''), n.replace(' ','-'), n.replace(' ','_'), n):
        out.append(d+pre+v+".md")
    if ':' in p:
        k=p.split(':')[0]
        for v in (k.replace(' ','-'),k): out.append(d+f"kap-{v}/"+n.replace(' ','')+".md")
    return list(dict.fromkeys(out))
def get(r):
    for q in paths(r):
        try:
            t=urllib.request.urlopen(B+q,timeout=30).read().decode()
            return r['id'],B+q,t
        except Exception: pass
    return r['id'],None,None
res={}
with cf.ThreadPoolExecutor(16) as ex:
    for i,u,t in ex.map(get,rows): res[i]=(u,t)
json.dump(res,open('srctext.json','w'),ensure_ascii=False)
miss=[r for r in rows if not res[r['id']][0]]
print(len(rows),'missing',len(miss))
for r in miss[:20]: print(r['src_act'],r['src_par'],r['source_url'])
