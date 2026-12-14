# AI-read layer, unproved (not part of the LLM-free pipeline). Builds the evidence batches the Haiku agents read.
# Paths are the ones used in the 10 Dec 2026 run: the repo at /home/user/lean-swedish-law, the source at /home/user/lexifina/sweden-law.
import csv, json, collections, os, re, glob
SL='/home/user/lexifina/sweden-law'
rows=list(csv.DictReader(open('/home/user/lean-swedish-law/results/faults.csv')))
src=json.load(open('srctext.json'))
laws={r['sfs']:r for r in csv.DictReader(open(f'{SL}/laws.csv'))}
amend=collections.defaultdict(list)
for r in csv.DictReader(open(f'{SL}/data/amendments.csv')): amend[r['law']].append(r)
red=list(csv.DictReader(open('/home/user/lean-swedish-law/results/redirects.csv')))
redby=collections.defaultdict(list)
for r in red: redby[r['old_act']].append(r)
def lawline(s):
    L=laws.get(s)
    if not L: return f"{s}: not in source catalogue"
    t=f"{s} {L['title']}: status={L['status']}"
    if L['repealed']: t+=f", repealed {L['repealed']} by {L['repealed_by'] or '?'}"
    if L['repealed_by'] and L['repealed_by'] in laws: t+=f" ({laws[L['repealed_by']]['title']}, {laws[L['repealed_by']]['status']})"
    return t
def mentions(act_sfs, cited):
    """paragraphs of act_sfs that mention cited sfs number"""
    L=laws.get(act_sfs)
    if not L or not L['path']: return []
    out=[]
    for f in sorted(glob.glob(f"{SL}/{L['path']}**/*.md",recursive=True)):
        t=open(f).read()
        for m in re.finditer(re.escape(cited),t):
            a=max(0,m.start()-500); out.append((f.replace(SL+'/',''),t[a:m.end()+300].replace('\n',' ')))
            break
        if len(out)>=3: break
    return out
by=collections.defaultdict(list)
for r in rows: by[r['src_act']].append(r)
acts=sorted(by, key=lambda a:-len(by[a]))
batches=[]; cap=16
for a in acts:
    for b in batches:
        if sum(len(by[x]) for x in b)+len(by[a])<=cap: b.append(a); break
    else: batches.append([a])
os.makedirs('batches2',exist_ok=True)
def trim(t,w):
    if not t: return None
    if len(t)<=3000: return t
    i=t.find(w.split()[0]) if w else -1
    i=max(0,i-1200) if i>=0 else 0
    return ("…" if i else "")+t[i:i+3000]+"…"
mcache={}
for n,b in enumerate(batches):
    with open(f'batches2/b{n:02d}.md','w') as f:
        f.write(f"# Batch b{n:02d}: {sum(len(by[a]) for a in b)} faults in {len(b)} citing acts\n\n")
        for a in b:
            s0=a.split(' ')[0] if a.split(' ')[0] in laws else a
            f.write(f"## Citing act {a}\n- register: {lawline(a)}\n\n")
            for r in by[a]:
                u,t=src[r['id']]
                d=r['dst_act']
                f.write(f"### fault {r['id']}\n- pipeline: result={r['result']} scope={r['scope']} context={r['context']} redirect_rule={r['redirect_rule'] or '-'} checks={r['checks'] or '-'}\n")
                f.write(f"- citing: {r['src_par']} ({r['src_path']}) of {a}\n- words: \"{r['words']}\"\n- cited: {r['dst_title']} {('part '+r['dst_par']) if r['dst_par'] else ''}\n- pipeline note: {r['note']}\n")
                f.write(f"- cited act register: {lawline(d)}\n")
                if r['result']=='inactive':
                    ups=[x for x in amend.get(d,[]) if 'upph' in x['scope']][:12]
                    f.write("- repeal entries in cited act's amendment register: "+("; ".join(f"SFS {x['amending_sfs']}: {x['scope']}" for x in ups) or "none found")+"\n")
                for x in redby.get(d,[]):
                    f.write(f"- redirects.csv: {json.dumps(x,ensure_ascii=False)[:400]}\n")
                L=laws.get(d)
                if L and L['repealed_by']:
                    k=(L['repealed_by'],d)
                    if k not in mcache: mcache[k]=mentions(*k)
                    for p,snip in mcache[k]:
                        f.write(f"- repealing act {L['repealed_by']} mentions {d} in {p}: «{snip}»\n")
                f.write(f"- source paragraph ({u}):\n\n```\n{trim(t,r['words']) or 'NOT FETCHED'}\n```\n\n")
print(len(batches))
