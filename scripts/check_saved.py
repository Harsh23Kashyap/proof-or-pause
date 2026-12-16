from pathlib import Path
import json,hashlib,collections
R=Path(__file__).resolve().parents[1]
for name,expected in json.loads((R/'SCIENTIFIC_SEAL.json').read_text())['files'].items():
 assert hashlib.sha256((R/name).read_bytes()).hexdigest()==expected,name
freeze=json.loads((R/'STUDY_FREEZE.json').read_text())['files']
missing=[]
for name,digest in freeze.items():
 if (R/name).exists():assert hashlib.sha256((R/name).read_bytes()).hexdigest()==digest,name
 else:
  assert name.startswith('upstream/'),name
  missing.append(name)
assert len(missing)==52
raw=[json.loads(l) for f in sorted((R/'first-results').glob('task-*/records.jsonl')) for l in f.open()]
site=json.loads((R/'site/cases.json').read_text());assert len(raw)==len(site['cases'])==1434
for r,s in zip(raw,site['cases']):
 for key in r:
  if key in s:assert r[key]==s[key],(r['task'],key)
 task=json.loads((R/'INPUTS.json').read_text())['tasks'][r['task_index']]
 source=json.loads((R/task['file']).read_text())
 assert s['shape']=={k:source[k] for k in ['simp_input', 'simp_input_select_mode', 'simp_input_symbolic_keys', 'constants_list'] if k in source}
for i,b in enumerate([1000,10000,100000]):
 assert site['summary']['budgets'][str(b)]==dict(collections.Counter(r['checks'][i]['revised_gate'] for r in raw))
for t in site['summary']['tasks']:
 rows=[r for r in raw if r['task']==t['task']]
 assert t['pairs']==len(rows)
 assert t['unknown']==sum(r['checks'][1]['verdict']=='unknown' for r in rows)
 assert t['later_counterexample']==sum(r['checks'][1]['verdict']=='unknown' and r['checks'][2]['revised_gate']=='different_with_witness' for r in rows)
assert json.loads((R/'qa/independent-validation.json').read_text())['passed']
print('1513 sealed files and every projected case checked; saved evidence only, no solver rerun.')
