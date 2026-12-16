"""Use the released bounded symbolic model and preserve native jq errors."""
from pathlib import Path
import os,sys,json,random
R=Path(__file__).resolve().parents[1]
for name in ['OPENAI_API_KEY','OPENAI_BASE_URL','AZURE_OPENAI_API_KEY']:os.environ.pop(name,None)
sys.path.insert(0,str(R/'upstream'))
import jq
from z3 import Solver,sat,unsat,unknown
from jq_domain.jq import JQ
from jq_domain.jq_benchmarks import JQBenchmark
from jq_domain.jq_interpreter import translate_to_query

def initialize(benchmark,seed):
    domain=JQ('gt',None)
    domain.rng=random.Random(seed)
    domain.curr_jq_benchmark=benchmark
    interp=domain.interp
    interp.str_constants_space=benchmark.get_str_constants_space()
    return domain,interp

def formula_for(domain,interp,benchmark,program):
    shape,keys,select=benchmark.get_simp_input()
    inp=interp.get_symbolic_input(simp_input=shape,is_symbolic_key=keys,is_select_mode=select)
    candidate=interp.parse(program);target=interp.parse(benchmark.gt_prog)
    q1=interp.symbolic_eval(candidate,inp);q2=interp.symbolic_eval(target,inp)
    formula=interp.get_wp(q1,q2,candidate)
    return candidate,target,formula,list(interp.get_hard_constraints(None)),{'candidate_cases':len(q1.cases),'target_cases':len(q2.cases)}

def native(expr,inp):
    query=translate_to_query(expr)
    try:
        stream=jq.compile(query).input_value(inp).all()
        if not stream:return {'state':'empty_stream','query':query}
        return {'state':'ok','query':query,'first':stream[0],'stream_count':len(stream)}
    except Exception as error:
        return {'state':'error','query':query,'error':f'{type(error).__name__}: {error}'}

def native_equal(a,b):
    if a['state']!='ok' or b['state']!='ok':return None
    return json.dumps(a['first'],sort_keys=False,separators=(',',':'))==json.dumps(b['first'],sort_keys=False,separators=(',',':'))
