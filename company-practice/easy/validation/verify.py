import sqlite3,json,re,datetime
from pathlib import Path
spec=json.loads(Path(__file__).with_name('fixtures.json').read_text())
def extract(part,v): return int(str(v)[:4] if part=='YEAR' else str(v)[5:7]) if v is not None else None
def diff(x,y,u): return (datetime.date.fromisoformat(x[:10])-datetime.date.fromisoformat(y[:10])).days
def trunc(x,u): return x[:7]+'-01'
def safe(x,y): return None if not y else x/y
def rg(v,p): return 0 if v is None else bool(re.search(p,v))
def adapt(q):
 q=re.sub(r'EXTRACT\((YEAR|MONTH) FROM ([\w.]+)\)',r"extract_part('\1',\2)",q)
 q=re.sub(r',\s*(DAY|MONTH)\)',r", '\1')",q)
 q=re.sub(r"(?<![A-Za-z0-9_])r'([^']*)'",r"'\1'",q)
 return q.replace(' AS INT64',' AS INTEGER').replace(' AS STRING',' AS TEXT')
def canon(rows):
 return sorted([tuple(round(v,7) if isinstance(v,float) else v for v in row) for row in rows],key=repr)
def validate():
 errs=[]
 for k,x in spec.items():
  try:
   db=sqlite3.connect(':memory:')
   db.create_function('extract_part',2,extract)
   db.create_function('DATE_DIFF',3,diff)
   db.create_function('DATE_TRUNC',2,trunc)
   db.create_function('SAFE_DIVIDE',2,safe)
   db.create_function('REGEXP_CONTAINS',2,rg)
   db.create_function('CONCAT',-1,lambda *a: ''.join(map(str,a)))
   for t in x['tables']:
    c=','.join(f'"{n}" '+{'i':'INTEGER','n':'REAL','s':'TEXT','d':'TEXT','ts':'TEXT'}[ty] for n,ty in t['cols'])
    db.execute(f'CREATE TABLE "{t["name"]}" ({c})')
    db.executemany(f'INSERT INTO "{t["name"]}" VALUES ('+','.join('?'*len(t['cols']))+')',t['rows'])
   cur=db.execute(adapt(x['sql']))
   cols=[c[0] for c in cur.description]
   out=cur.fetchall()
   if cols!=x['header'] or canon(out)!=canon(x['expected']) or ('ORDER BY' in x['sql'] and out!=[tuple(row) for row in x['expected']]):
    errs.append([k,cols,out,x['expected']])
  except Exception as e: errs.append([k,str(e)])
 print(f'Passed {len(spec)-len(errs)} of {len(spec)}')
 for err in errs: print(err)
 if errs: raise SystemExit(1)
if __name__=='__main__': validate()

