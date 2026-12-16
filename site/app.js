'use strict';
const $=id=>document.getElementById(id);
const labels={bounded_equivalent:'Bounded equivalence',different_with_witness:'Concrete difference',inconclusive:'Inconclusive — keep reviewing'};
let data,visible=[],selected,cap=1;
const key=r=>`${r.task_index}:${r.candidate_id}`;
const json=x=>JSON.stringify(x,null,2);
function element(tag,text){const e=document.createElement(tag);e.textContent=text;return e;}
function noteKey(){return `proof-or-pause:${key(selected)}`;}
function render(){
 if(!selected){$('caseDetail').hidden=true;return;}$('caseDetail').hidden=false;
 const r=selected,c=r.checks[cap];
 $('identity').textContent=`${r.task} / comparison ${r.ordinal+1}${r.target_text_equal?' / target self-comparison':''}`;
 $('candidate').textContent=r.candidate;$('target').textContent=r.target;
 $('verdict').textContent=labels[c.revised_gate];
 $('explanation').textContent=`Solver: ${c.verdict.toUpperCase()}. ${c.reason_unknown||''} `+(c.revised_gate==='bounded_equivalent'?'No mismatch in the modeled input family. This is not equivalence for arbitrary JSON.':c.revised_gate==='different_with_witness'?'The decoded input produces different first outputs in native jq.':'No certificate of equivalence or confirmed difference is supplied by this check.');
 document.querySelectorAll('[data-cap]').forEach(b=>b.setAttribute('aria-pressed',Number(b.dataset.cap)===cap));
 const w=$('witness');w.replaceChildren();
 if(c.witness){w.append(element('h3',c.witness.native_equal===false?'Saved native counterexample':'Decoded input — native outputs match; not a counterexample'),element('pre',json(c.witness.input)));const pair=element('div','');pair.className='pair';for(const role of ['candidate','target']){const pane=element('div','');pane.append(element('h3',`${role} first output`),element('pre',json({state:c.witness[role].state,first:c.witness[role].first,stream_count:c.witness[role].stream_count,error:c.witness[role].error})));pair.append(pane);}w.append(pair);
 }else{w.append(element('p','No native counterexample is attached to this result.'));}
 $('shape').textContent=json({modeled_input:r.shape,symbolic_output_cases:r.symbolic_coverage,supported:r.symbolic_supported});
 $('formula').textContent=`Formula SHA256: ${r.formula_sha256}. Source record: task-${String(r.task_index).padStart(2,'0')}/records.jsonl, candidate ${r.candidate_id}.`;
 try{$('note').value=localStorage.getItem(noteKey())||'';$('noteStatus').textContent='';}catch{$('note').value='';$('noteStatus').textContent='Browser storage unavailable. Use the download to retain your note.';}
}
function filter(){
 const task=$('task').value,type=$('filter').value,q=$('search').value.toLowerCase();
 visible=data.cases.filter(r=>(!task||r.task===task)&&(!q||`${r.candidate} ${r.target}`.toLowerCase().includes(q))&&(!type||(type==='unknown'?r.checks[1].verdict==='unknown':type==='unsupported'?!r.symbolic_supported:r.target_text_equal)));
 $('cases').replaceChildren(...visible.map(r=>{const o=element('option',`${r.task.replace('_llm_',' · ')} / ${r.ordinal+1} · ${r.checks[1].verdict.toUpperCase()}`);o.value=key(r);return o;}));
 if(!visible.some(r=>selected&&key(r)===key(selected)))selected=visible[0];
 if(selected)$('cases').value=key(selected);$('count').textContent=`${visible.length} of ${data.cases.length} comparisons${visible.length?'':' — change a filter to show cases'}`;render();
}
function example(){if(!data)return;$('task').value='';$('filter').value='';$('search').value='';selected=data.cases.find(r=>r.candidate_id==='49956194032b747ed851aaa610f708ebbc66d1663395e3f7f9d830aa3cc3ea77');cap=1;filter();$('desk').scrollIntoView({behavior:matchMedia('(prefers-reduced-motion: reduce)').matches?'instant':'smooth'});$('cases').focus({preventScroll:true});}
$('example').addEventListener('click',example);
for(const id of ['task','filter'])$(id).addEventListener('change',filter);$('search').addEventListener('input',filter);
$('cases').addEventListener('change',()=>{selected=visible.find(r=>key(r)===$('cases').value);render();});
document.querySelectorAll('[data-cap]').forEach(b=>b.addEventListener('click',()=>{cap=Number(b.dataset.cap);render();}));
$('note').addEventListener('input',()=>{try{localStorage.setItem(noteKey(),$('note').value);$('noteStatus').textContent='Note saved in this browser.';}catch{$('noteStatus').textContent='Storage unavailable; download this note before leaving.';}});
$('export').addEventListener('click',()=>{if(!selected)return;const body={application:'Proof or Pause',scope:'Saved bounded audit evidence; no new computation or certification',case:selected,selected_resource_limit:selected.checks[cap].resource_limit,review_note:$('note').value,exported_at:new Date().toISOString()};const url=URL.createObjectURL(new Blob([json(body)+'\n'],{type:'application/json'}));const a=element('a','');a.href=url;a.download=`verification-${selected.task}-${selected.candidate_id.slice(0,12)}.json`;document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1000);});
async function load(){try{const response=await fetch('cases.json');if(!response.ok)throw Error(`HTTP ${response.status}`);data=await response.json();if(data.cases.length!==1434)throw Error('Incomplete saved-case collection');for(const t of data.summary.tasks){const o=element('option',t.task);o.value=t.task;$('task').append(o);const row=element('div','');row.className='barrow';const track=element('div','');track.className='track';const bar=element('div','');bar.className='fill';bar.style.width=`${t.unknown/111*100}%`;track.append(bar);row.append(element('span',t.task.split('_llm')[0]),track,element('span',String(t.unknown)));$('taskChart').append(row);}$('loading').hidden=true;$('tools').hidden=false;selected=data.cases.find(r=>r.candidate_id==='49956194032b747ed851aaa610f708ebbc66d1663395e3f7f9d830aa3cc3ea77');filter();}catch(error){$('loading').replaceChildren(element('p',`Saved evidence could not be loaded (${error.message}).`));const retry=element('button','Retry loading');retry.addEventListener('click',load);$('loading').append(retry);}}
load();
const motion=document.querySelector('.signal');new IntersectionObserver(entries=>{motion.querySelector('.pulse').style.animationPlayState=entries[0].isIntersecting?'running':'paused';}).observe(motion);
