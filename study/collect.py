"""Collect the prospective bounded equivalence audit once; retain raw solver states."""
from pathlib import Path
import hashlib,json,os,shutil,subprocess,sys,time,traceback
R=Path(__file__).resolve().parents[1]

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def child(index):
    from adapter import initialize,formula_for,native,native_equal,JQBenchmark,Solver,sat,unsat
    from z3 import set_param
    inputs=json.loads((R/'INPUTS.json').read_text());task=inputs['tasks'][index]
    folder=R/'first-results'/f'task-{index:02}';(folder/'formulas').mkdir()
    seed=35+index;set_param('smt.random_seed',seed);set_param('sat.random_seed',seed)
    benchmark=JQBenchmark.read_from_benchmark_json(str(R/task['file']))
    domain,interp=initialize(benchmark,seed)
    with (folder/'records.jsonl').open('x') as output:
        for ordinal,program in enumerate(task['programs']):
            record={'task':task['id'],'task_index':index,'ordinal':ordinal,'candidate_id':program['id'],'candidate':program['text'],'target':benchmark.gt_prog,'target_text_equal':program['target_text_equal'],'state':'starting','checks':[]}
            try:
                candidate,target,formula,hard,coverage=formula_for(domain,interp,benchmark,program['text'])
                record['symbolic_coverage']=coverage
                supported=coverage['candidate_cases']>0 and coverage['target_cases']>0
                record['symbolic_supported']=supported
                base=Solver();base.add(*hard,formula)
                formula_file=folder/'formulas'/(program['id']+'.smt2');formula_file.write_text(base.to_smt2())
                record['formula_file']=str(formula_file.relative_to(R));record['formula_sha256']=sha(formula_file)
                record['original_example']={'input':benchmark.original_input,'candidate':native(candidate,benchmark.original_input),'target':native(target,benchmark.original_input)}
                record['original_example']['equal']=native_equal(record['original_example']['candidate'],record['original_example']['target'])
                for limit in inputs['resource_limits']:
                    solver=Solver();solver.set(timeout=inputs['wall_timeout_ms'],rlimit=limit,random_seed=seed);solver.add(*hard,formula)
                    before=time.perf_counter();verdict=solver.check();seconds=time.perf_counter()-before
                    check={'resource_limit':limit,'verdict':str(verdict),'seconds':seconds,'reason_unknown':solver.reason_unknown() if str(verdict)=='unknown' else None,'statistics':{k:v for k,v in solver.statistics()},'source_style_approved':verdict!=sat,'revised_gate':'bounded_equivalent' if supported and verdict==unsat else 'inconclusive'}
                    if verdict==sat:
                        try:
                            _,inp=domain.get_new_input_wp(solver.model());a=native(candidate,inp);b=native(target,inp);equal=native_equal(a,b)
                            check['witness']={'input':inp,'candidate':a,'target':b,'native_equal':equal,'scope':'Concrete source-decoded input; native jq shares released translator, separate from symbolic evaluation'}
                            if equal is False:check['revised_gate']='different_with_witness'
                        except Exception as error:check['witness_error']=f'{type(error).__name__}: {error}'
                    record['checks'].append(check)
                record['state']='checked'
            except Exception as error:
                record.update(state='failed',error=f'{type(error).__name__}: {error}');traceback.print_exc()
            output.write(json.dumps(record,separators=(',',':'))+'\n');output.flush()
            (folder/'progress.json').write_text(json.dumps({'attempted':ordinal+1,'planned':len(task['programs'])})+'\n')
    (folder/'done.json').write_text(json.dumps({'state':'complete','attempted':len(task['programs'])})+'\n')

def parent():
    freeze=json.loads((R/'STUDY_FREEZE.json').read_text())
    for name,digest in freeze['files'].items():assert sha(R/name)==digest,name
    assert shutil.disk_usage(R).free>=4*1024**3
    out=R/'first-results';out.mkdir(exist_ok=False)
    population=json.loads((R/'INPUTS.json').read_text());started=time.time()
    execution={'state':'running','started':started,'planned_tasks':15,'planned_pairs':population['planned_pairs'],'tasks':[]}
    def save():(out/'execution.json').write_text(json.dumps(execution,indent=2)+'\n')
    save()
    for index,task in enumerate(population['tasks']):
        remaining=10800-(time.time()-started)
        if remaining<=0 or shutil.disk_usage(R).free<4*1024**3:
            execution['stop_reason']='Registered time or disk bound';break
        folder=out/f'task-{index:02}';folder.mkdir()
        entry={'task':task['id'],'index':index,'state':'running','planned_pairs':len(task['programs'])};execution['tasks'].append(entry);save()
        env=dict(os.environ,PYTHONHASHSEED='0',OMP_NUM_THREADS='1',OPENBLAS_NUM_THREADS='1',MKL_NUM_THREADS='1')
        for name in ['OPENAI_API_KEY','OPENAI_BASE_URL','AZURE_OPENAI_API_KEY']:env.pop(name,None)
        before=time.time()
        try:
            with (folder/'stdout.log').open('x') as stdout,(folder/'stderr.log').open('x') as stderr:
                result=subprocess.run([sys.executable,str(Path(__file__).resolve()),'--child',str(index)],cwd=R,env=env,stdout=stdout,stderr=stderr,timeout=min(1200,remaining))
            entry['returncode']=result.returncode
            entry['state']='complete' if result.returncode==0 and (folder/'done.json').exists() else 'failed'
        except subprocess.TimeoutExpired:entry['state']='timeout'
        entry['seconds']=time.time()-before;save();print(index,entry['state'],flush=True)
    execution.update(state='complete' if len(execution['tasks'])==15 and all(t['state']=='complete' for t in execution['tasks']) else 'partial',ended=time.time())
    save()
    # Outcome aggregation starts only after every collection task is terminal.
    records=[json.loads(line) for f in sorted(out.glob('task-*/records.jsonl')) for line in f.read_text().splitlines()]
    primary=[(r,next((c for c in r['checks'] if c['resource_limit']==10000),None)) for r in records]
    unknown=[(r,c) for r,c in primary if c and c['verdict']=='unknown']
    confirmed_later=[]
    for r,c in unknown:
        final=next(c for c in r['checks'] if c['resource_limit']==100000)
        if final['revised_gate']=='different_with_witness':confirmed_later.append(r['candidate_id'])
    summary={'collection_state':execution['state'],'planned_pairs':population['planned_pairs'],'attempted_pairs':len(records),'failed_pairs':sum(r['state']=='failed' for r in records),'scientific_execution_complete':execution['state']=='complete' and len(records)==population['planned_pairs'] and all(r['state']=='checked' for r in records),'primary_unknown':len(unknown),'primary_checked_denominator':sum(c is not None for r,c in primary),'primary_uncertified_source_style_approvals':sum(c['source_style_approved'] for r,c in unknown),'primary_revised_inconclusive':sum(c['revised_gate']=='inconclusive' for r,c in unknown),'higher_budget_native_mismatch_after_primary_unknown':len(confirmed_later),'confirmed_candidate_ids':confirmed_later,'self_comparisons':sum(r['target_text_equal'] for r in records),'per_budget':{str(limit):{v:sum(c['verdict']==v for r in records for c in r['checks'] if c['resource_limit']==limit) for v in ['sat','unsat','unknown']} for limit in population['resource_limits']},'scope':'Released bounded-shape JSON hypotheses under substituted solver stress budgets; not the full learner/paper run, human usability or universal equivalence.'}
    (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n');print(json.dumps(summary,indent=2),flush=True)

if __name__=='__main__':
    if len(sys.argv)>1:child(int(sys.argv[2]))
    else:parent()
