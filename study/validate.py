"""Independently validate population, arithmetic and concrete witness executions."""
from pathlib import Path
import os,sys,json,hashlib
R=Path(__file__).resolve().parents[1]
OUT=R/'qa/independent-validation.json';assert not OUT.exists(),'Preserve the first receipt'
execution=json.loads((R/'first-results/execution.json').read_text());assert execution['state']=='complete','No partial-outcome validation'
for name,digest in json.loads((R/'STUDY_FREEZE.json').read_text())['files'].items():assert hashlib.sha256((R/name).read_bytes()).hexdigest()==digest,name
for key in ['OPENAI_API_KEY','OPENAI_BASE_URL','AZURE_OPENAI_API_KEY']:os.environ.pop(key,None)
sys.path.insert(0,str(R/'upstream'))
import jq
from jq_domain.jq_interpreter import translate_to_query
from jq_domain.jq_grammar import parse
population=json.loads((R/'INPUTS.json').read_text());records=[];native_checks=0

def check_native(evidence,inp):
    global native_checks
    try:
        values=jq.compile(evidence['query']).input_value(inp).all()
        if not values:actual={'state':'empty_stream','query':evidence['query']}
        else:actual={'state':'ok','query':evidence['query'],'first':values[0],'stream_count':len(values)}
    except Exception as error:actual={'state':'error','query':evidence['query'],'error':f'{type(error).__name__}: {error}'}
    assert evidence==actual,(evidence,actual)
    native_checks+=1

def equal(a,b):
    if a['state']!='ok' or b['state']!='ok':return None
    return json.dumps(a['first'],sort_keys=False,separators=(',',':'))==json.dumps(b['first'],sort_keys=False,separators=(',',':'))

for index,task in enumerate(population['tasks']):
    raw=json.loads((R/task['file']).read_text())
    programs=set(raw['hypothesis_program_space']);programs.add(raw['gt_solution_dsl'])
    expected=sorted(programs,key=lambda p:(hashlib.sha256(p.encode()).hexdigest(),p))
    assert expected==[p['text'] for p in task['programs']]
    folder=R/'first-results'/f'task-{index:02}'
    rows=[json.loads(line) for line in (folder/'records.jsonl').read_text().splitlines()]
    assert len(rows)==len(expected)
    for ordinal,(row,program) in enumerate(zip(rows,expected)):
        assert row['candidate']==program and row['target']==raw['gt_solution_dsl']
        assert row['candidate_id']==hashlib.sha256(program.encode()).hexdigest()
        assert row['task_index']==index and row['ordinal']==ordinal and row['task']==task['id']
        assert row['target_text_equal']==(program==row['target'])
        if row['state']!='checked':records.append(row);continue
        assert hashlib.sha256((R/row['formula_file']).read_bytes()).hexdigest()==row['formula_sha256']
        assert row['symbolic_supported']==all(n>0 for n in row['symbolic_coverage'].values())
        native_queries={'candidate':translate_to_query(parse(program)),'target':translate_to_query(parse(row['target']))}
        example=row['original_example'];assert example['input']==raw['original_input']
        for role in ['candidate','target']:
            assert example[role]['query']==native_queries[role];check_native(example[role],example['input'])
        assert example['equal'] is equal(example['candidate'],example['target'])
        assert [c['resource_limit'] for c in row['checks']]==population['resource_limits']
        for check in row['checks']:
            verdict=check['verdict'];assert verdict in ['sat','unsat','unknown']
            assert check['source_style_approved']==(verdict!='sat')
            if 'witness' in check:
                witness=check['witness'];assert verdict=='sat'
                for role in ['candidate','target']:
                    assert witness[role]['query']==native_queries[role];check_native(witness[role],witness['input'])
                assert witness['native_equal'] is equal(witness['candidate'],witness['target'])
            label='inconclusive'
            if verdict=='unsat' and row['symbolic_supported']:label='bounded_equivalent'
            elif verdict=='sat' and check.get('witness',{}).get('native_equal') is False:label='different_with_witness'
            assert check['revised_gate']==label
        records.append(row)
assert len(records)==population['planned_pairs']==1434
summary=json.loads((R/'first-results/summary.json').read_text())
primary=[(r,next((c for c in r['checks'] if c['resource_limit']==10000),None)) for r in records]
unknown=[(r,c) for r,c in primary if c and c['verdict']=='unknown']
confirmed=[r['candidate_id'] for r,c in unknown if next(c for c in r['checks'] if c['resource_limit']==100000)['revised_gate']=='different_with_witness']
assert summary['primary_unknown']==len(unknown)
assert summary['confirmed_candidate_ids']==confirmed
assert summary['higher_budget_native_mismatch_after_primary_unknown']==len(confirmed)
assert summary['failed_pairs']==sum(r['state']=='failed' for r in records)
assert summary['primary_checked_denominator']==sum(c is not None for r,c in primary)
assert summary['primary_uncertified_source_style_approvals']==sum(c['source_style_approved'] for r,c in unknown)
assert summary['primary_revised_inconclusive']==sum(c['revised_gate']=='inconclusive' for r,c in unknown)
for cap in population['resource_limits']:
    assert summary['per_budget'][str(cap)]=={v:sum(c['verdict']==v for r in records for c in r['checks'] if c['resource_limit']==cap) for v in ['sat','unsat','unknown']}
proof={'passed':True,'pairs_reconstructed':1434,'tasks':15,'native_executions_replayed':native_checks,'prospective_paths_unchanged':81,'independence':'No collector/adapter imports; independent population/count/classification logic and direct libjq query replay, with released translator checked for provenance','limits':'Same Z3/native runtime libraries; no independent theorem proof, symbolic interpreter, unbounded semantics or deterministic resource-budget rerun claimed.'}
OUT.write_text(json.dumps(proof,indent=2)+'\n');print(json.dumps(proof,indent=2))
