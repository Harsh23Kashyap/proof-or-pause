# Işıl Dillig — Socrates source review

Identity checked16December2026 on the official UT Austin faculty profile and personal homepage. Both identify Işıl (Isil) Dillig as Professor and Department Chair, leading UToPiA. No surname/full-name match occurs in the supplied294 contacted records or current190-entry campaign register. No current opening or advising commitment inferred. No Gmail or contact action.

## Reading coverage

Celeste Barnaby, Danny Ding, Osbert Bastani and Işıl Dillig, **Choose, Don’t Label: Multiple-Choice Query Synthesis for Program Disambiguation**, PLDI2026, DOI10.1145/3808279. Faculty-linked final paper25pages/1386layoutlines read to EOF, including all seven tables. All seven main figures visually reviewed in three rendered sheets; some tables reviewed through extracted text rather than full-size page rendering. The separate arXiv2604.08792v1 extended document has36pages/1957layoutlines. Its appended material, lines1370–1957/pages26–36, was read through EOF, covering branch-and-bound, user-error examples and proofs. Figures8–10 visually reviewed in an additional sheet. The repeated first25pages of the arXiv copy were not separately read line-for-line. Proofs read, not mechanically checked.

A query partitions a finite hypothesis space using one satisfiable precondition and mutually exclusive, covering Hoare-style postconditions. The objective minimizes the worst surviving class plus a complexity cost. The decomposed precondition/postcondition objective is explicitly not the joint optimum. Proofs assume complete distinguishing predicates in the stated universe, valid query construction with at least two options, a ground-truth program in the finite hypothesis space, and correct user answers. They do not establish robustness to mistaken answers, bounded solver timeouts or mistranslated prose.

Implementation samples a subset of hypotheses, conditionally invokes branch-and-bound and bounds symbolic unrolling. Its guarantees are limited to that modeled input shape/unrolling. The source explicitly says natural-language translation is unverified. Its perfect157-task accuracy combines controlled oracle answers with manual semantic verification; it is not a guarantee that human answers are always correct. The18-person study reports88.5%MC versus64.1%I/O accuracy, a24.4percentage-point difference (about38%relative), not a38-point gain. Mean response times48.2vs55.9seconds do not establish a significant speed advantage in every domain. Image domains were slightly slower forMC. All source measurements remain author results, not ours.

## Artifact acquisition and scope

Zenodo record19052770, DOI10.5281/zenodo.19052770, metadata licenseCC-BY4.0. Archive socrates-artifact.zip8435747bytes, suppliedMD5verified. Its total expanded size665399003bytes exceeded the initial150MiB extraction guard; extraction stopped before writing source. After inventory, selected67files/26944653bytes, excluding all image_edit_datasets members; path/symlink checks passed. The large image data remain only in the verified archive, not extracted. No experiment or paper-wide reproduction is claimed from that subset. No separate codeLICENSE file appears in the archive inventory; public redistribution is a separate curation decision.

README, Dockerfile, requirements, run_experiment.sh, benchmark.py, all772lines of active_learners/Socrates.py, ActiveLearning.py, interpreter.py and domain.py read. Relevant JSON loader/setup, grammar/parser, native jq evaluation, symbolic-input creation, weakest-precondition interface, constraints and concrete answer checking read in ranges recorded in READING_PROGRESS.json. Most symbolic helper internals and the rest of the artifact are not claimed fully reviewed.

Source observations requiring careful interpretation:

- constants.NUM_EXAMPLES is1, whereas the paper describes two initial examples.
- Socrates.run shuffles hypotheses then selects syntactically diverse programs with TF-IDF from at most the first1000, rather than simply uniformly sampling as summarized in the paper.
- The practical separator objective uses printed atom lengths, has bounded solver calls and a greedy fallback; this differs from a blanket minimum-number-of-atoms guarantee.
- ActiveLearning.check_semantic_correctness returnsFalse for sat andTrue otherwise. Thus an actual unknown verdict would be classified as success. No benchmark unknown or false result has yet been observed; this is a code-path observation.
- JQ concrete evaluation uses native libjq, while symbolic reasoning uses a bounded modeled input. The source wrapper conflates null/errors in its None return; a witness audit must preserve actual native execution success and distinguish legitimate JSONnull from an exception.
- Concrete answer pruning evaluates one generated input. This should not be described as an independently established universal Hoare-triple proof.

## Feasibility history

An isolated Python3.11 dependency installation completed, but the primitive import failed on nested-quote f-string syntax. This is consistent with using the wrong Python version: the artifact Dockerfile specifies3.13. A separate .venv313 environment is being installed to match it; original source remains unchanged. No API key is needed for default artifact experiments. Technical runner removes provider credentials from its process environment and performs only authored primitive JSON checks. No paid or remote inference is requested.

## Proposed next experiment, not frozen

Audit equivalence decisions on the actual released JSON benchmark hypotheses, retaining sat/unsat/unknown and bounded-shape provenance. Compare the source-style Boolean interpretation with a three-state certificate gate under prespecified solver budgets. Re-execute satisfiable witnesses with native libjq, preserving null/error distinctions; unresolved cases stay inconclusive. This is a verification-status and review-workflow extension, not a new active-learning theorem or a human usability result. Candidate selection, budgets, metrics and stops still need a prospective freeze before any scientific benchmark execution.
