# Proof, counterexample—or still unknown?

This audit asks whether a bounded program-equivalence check should distinguish a proof from an exhausted solver budget. It uses the released JSON programs associated with Barnaby, Ding, Bastani and Dillig’s *Choose, Don’t Label* (PLDI 2026), rather than newly authored candidate programs.

All 1,434 distinct candidate–target pairs across the artifact’s 15 JSON tasks were retained, including 15 target self-comparisons. At the registered primary resource limit of 10,000, Z3 returned SAT for 1,056 pairs, UNSAT for 217 and UNKNOWN for 161 (11.23%). Applying the released checker’s Boolean return mapping under these substituted stress budgets would approve those 161 without an UNSAT proof. At resource limit 100,000, 153 of those cases yielded decoded inputs on which native jq produced different outputs; the remaining eight returned UNSAT. Neither result establishes behavior at the paper implementation’s default 120-second budget.

The proposed three-state application treats supported UNSAT as bounded equivalence, native-confirmed SAT as a concrete difference, and the rest as inconclusive. This is a review policy, not a demonstrated synthesis-accuracy improvement. Its refusal of UNKNOWN is true by construction. At the primary budget it displays 1,055 confirmed differences, 217 bounded equivalences and 162 inconclusive comparisons.

One additional pair has no symbolic candidate output. Although its formulas return SAT at all three budgets, the decoded native outputs match. That same pair accounts for all three unvalidated SAT witnesses; it is never labeled a confirmed difference. All 15 self-comparisons return UNSAT at the primary and higher budgets; two return UNKNOWN at the lowest budget.

Exposure is concentrated: 111 of the 161 primary UNKNOWN results occur in z3_llm_2. Four tasks contribute the remaining 50. These are candidate pairs from 15 released tasks, not 1,434 independent software projects or a representative population sample. No confidence interval, speedup or human-performance claim is made.

## A useful application

A verification review desk retains the three-valued verdict, exact resource limit, modeled input shape, program text and formula hash. A reviewer can examine actual saved counterexamples, record a note and export the case. It does not execute arbitrary submitted JSON or certify a production program. The saved native witness is concrete evidence for its particular input; an UNSAT result concerns the released bounded symbolic family only.

## Validation and provenance

The protocol and 81 input/source hashes were committed before collection at 56b4e60c901f17c9b1b83ea9fb9e6ec953d53bfe. Independent validation reconstructed all pairs, checked those hashes and directly replayed 7,636 native jq executions. It imports no collector/adapter code, but shares libjq and the released translator; it is not an independent symbolic interpreter or theorem proof. Scientific seal binds 1,513 first-result/provenance files.

The first Python 3.11 smoke import failed on source syntax; a separate Python 3.13 environment matched the artifact Dockerfile, leaving source unchanged. The first validation invocation omitted the collector’s fixed PYTHONHASHSEED=0 and failed on helper-definition ordering. The corrected validator invocation passed without rerunning collection or replacing its first outputs. Both failure logs remain available.

Main paper: https://www.cs.utexas.edu/~isil/socrates-pldi26.pdf . Extended appendices: https://arxiv.org/pdf/2604.08792v1 . Artifact: https://zenodo.org/records/19052770 (archive MD5 5f01ef3ddb477a4214db33a2dc4cb704). Only the JSON portion was executed; large image datasets, the full learner and the human study were not reproduced. See SOURCE_READING.md for exact reading coverage and PROTOCOL.md for registered decisions.
