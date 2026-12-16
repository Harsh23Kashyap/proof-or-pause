# Equivalence certificates under a solver budget

Prospective bounded audit, 16 December 2026. No released benchmark program has been executed for this audit before the freeze. Primitive smoke checks used authored fixtures only.

## Question

When the released Socrates JSON equivalence machinery is given a finite solver budget, how often does a Boolean “anything other than sat is equivalent” rule approve an inconclusive comparison? Can a three-state review gate preserve proved bounded equivalence, distinguish concrete counterexamples and keep unresolved cases visible?

This is an artifact-level verification audit on released candidate programs. It is not a rerun of the full active-learning evaluation, a human study, a new theorem, or a claim that the paper's default120-second checker failed. Stress budgets below are deliberately different from that default.

## Frozen population

Use every JSON file that the artifact loader would select: files in jq_domain/benchmarks ending `_benchmark.json` with no `skip` in the filename. Fifteen tasks, stable filename order. Preserve every distinct raw hypothesis string, adding the supplied ground-truth string exactly as the released loader does if absent. Do not discard a program for parse, symbolic or native failure. Exact duplicate raw strings are collapsed before measurement, with counts saved. Within each task, order candidates by SHA256 of UTF-8 program text, then text. This includes ground-truth self-comparisons; report their contribution separately, not as evidence of discovery.

Use each task's released simp_input, symbolic-key and select-mode settings, constants universe and target program. These bound the modeled input family. Do not enlarge shapes, rewrite source operators, change string universes, synthesize new hypotheses or tune after outcomes. Zenodo19052770 archive MD5/size verified; extracted source and15 task files hashed before collection. Only symbolic JSON data are used; large image datasets are excluded. Source provenance, main25-page paper and extended appendices are recorded in SOURCE_READING.md.

## Execution

Use isolated Python3.13 matching the artifact Dockerfile and pinned source requirements. Original source files stay byte-identical. No LLM use, provider credential access, remote inference, API calls or human participation. One serial subprocess per task; source import paths are private copies of verified archive members. Native jq and Z3 execute locally.

For every candidate, construct the same bounded symbolic mismatch formula used by ActiveLearning.check_semantic_correctness: source symbolic input, hard constraints, candidate and target symbolic outputs, then get_wp. Save the SMT2 assertion file and hash, exact programs, symbolic-case counts and source shape metadata. Reinitialize symbolic input per candidate. Formula-generation exceptions and empty symbolic outputs are retained as unsupported; they must not receive a revised-gate proof label.

Check each formula with three fresh Z3 Solver objects, resource limits1000,10000,100000, in ascending fixed order, each with an additional5000ms wall timeout. Set smt/sat random seeds to35+taskIndex. Resource budgets are diagnostic work limits, not portable time measurements. Each check retains sat/unsat/unknown, reason_unknown, available solver statistics and elapsed seconds. No retry or later budget substitution. Higher-budget results are secondary evidence, not automatic ground truth. A solver timeout is unknown, not an error-free proof.

The source-style rule maps sat→False and every other verdict→True, matching the observed return path under these substituted budgets. The revised gate maps supported unsat→bounded_equivalent, sat with a validated native witness→different_with_witness, and unknown/unsupported/failed-witness→inconclusive. Never describe a bounded proof as equivalence on arbitrary JSON shapes.

For sat, decode the model using released JQ.get_new_input_wp, then execute the translated candidate and target through native libjq. Preserve successful JSONnull distinctly from an execution error and an empty stream. The released evaluator uses the first output; compare first outputs with the artifact's ordered JSON representation. Save actual input, translated queries, first outputs, stream counts and errors. Native mismatch confirms this concrete input only. A failed/matching witness remains unvalidated, not a fabricated counterexample. This check is independent of symbolic execution but shares the released DSL translator/parser; it is not a second independent interpreter.

Also execute both programs on the released original_input as a separately labeled concrete example. It may lie outside the bounded symbolic input family; a mismatch does not by itself refute the bounded proof or the theorem. No mutation or search based on observed outcomes.

## Registered outcomes

Primary: at resource limit10000, count and fraction of attempted candidate/target pairs returning unknown, hence receiving source-style Boolean approval without an unsat proof, and count refused by the revised gate. Report full task denominator, unsupported cases and failures. This refusal is by construction; it measures exposure to unproven approvals, not an independently established correctness or synthesis gain.

Secondary: supported sat/unsat/unknown per budget, native-confirmed versus unvalidated sat witnesses, and primary-unknown cases whose resource100000 check has a native-confirmed mismatch. Count self-comparisons separately. Report every task and all retained cases. No population confidence interval, statistical significance, human accuracy, runtime speedup or universal soundness claim. The experiment can find no exposed approvals; retain that result without tuning the budget.

## Stops and validation

Parent enforces1200seconds per task,10800seconds total and at least4GiB disk headroom. Child flushes each completed candidate record; preserve partial output on timeout or failure. No resume/overwrite/restart of first-results. Continue other frozen tasks after a task failure while total budget permits; mark aggregate scientific completion false if any task/candidate is missing or failed. No analysis of partial outcomes before collection reaches terminal state.

Independent validation imports no collector/adapter code. It checks prospective hashes, reconstructs population/order, recomputes all classification/count arithmetic and directly re-executes every saved native query/input with libjq, checking source translation provenance separately. It distinguishes raw solver claims from native-confirmed witnesses and from unbounded semantics. Seal first raw outputs, first summary and independent receipt before building the review website. Public interface must show shape limits, unsupported results and inconclusive status, with source-bound case export; no synthetic “success” results.
