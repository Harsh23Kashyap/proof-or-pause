# Proof or Pause

A bounded verification review desk based on the released Socrates JSON program corpus. [Website](https://harsh23kashyap.github.io/proof-or-pause/) · [Findings](FINDINGS.md) · [Frozen protocol](PROTOCOL.md).

At the registered primary stress budget, 161 of 1,434 comparisons returned UNKNOWN; 153 subsequently yielded native-confirmed mismatches at the higher registered budget. The application preserves proof, counterexample and inconclusive states. This is not a reproduction of the default 120-second checker or full active learner, and refusing UNKNOWN is a policy rather than an independently established synthesis gain.

## Check saved evidence and serve the application

Use Python 3.12+ and Node.js:

```sh
python3 scripts/check_saved.py
node --check site/app.js
python3 -m http.server 8000 --directory site
```

The check verifies immutable saved files and all case projections, without rerunning solver collection. Pages publishes only four explicit runtime files. The 7.4 MB saved-case JSON is fetched locally by the static application; no external inference or analytics service is used.

## Reproduce the scientific audit separately

Acquire `socrates-artifact.zip` from https://zenodo.org/records/19052770 . Verify size 8435747 and MD5 5f01ef3ddb477a4214db33a2dc4cb704. Extract its code to `upstream/` preserving the paths listed in STUDY_FREEZE.json; the image datasets are unnecessary. This repository redistributes only the 15 released JSON task files needed to inspect the population, with artifact attribution and CC-BY-4.0 metadata. A separate code license was not identified in that archive; obtain the remaining source from its authors’ artifact, rather than assuming a code license here.

Create a Python 3.13 environment, install the versions in `qa/installed-requirements-python313.txt`, and inspect `study/collect.py` before running. Collection deliberately refuses an existing `first-results` directory: use a separate fresh experimental checkout/output, preserving these first receipts. Run `PYTHONHASHSEED=0 .venv313/bin/python study/collect.py`; then, in that separate checkout with no validation receipt, `PYTHONHASHSEED=0 .venv313/bin/python study/validate.py`. Consult the source for the exact entry point and limits. Source files, runtime libraries, resource limits and bounded semantics matter; resource-limited solver behavior is not promised identical across machines. Original private freeze commit is recorded in FINDINGS.md; its Git object is not part of this curated public history.

## Sources and limits

Celeste Barnaby, Danny Ding, Osbert Bastani and Işıl Dillig, *Choose, Don’t Label: Multiple-Choice Query Synthesis for Program Disambiguation*, PLDI 2026, DOI 10.1145/3808279. [Paper](https://www.cs.utexas.edu/~isil/socrates-pldi26.pdf), [extended appendices](https://arxiv.org/pdf/2604.08792v1), [artifact](https://zenodo.org/records/19052770), DOI 10.5281/zenodo.19052770. Original work and data remain attributed to their authors. Study and review application by Harsh Kashyap.

The independent checker shares native jq and the released translator. One unsupported symbolic pair has matching decoded outputs and stays inconclusive. Fifteen target self-comparisons are retained. No full-learner, human-study, image-domain or unrestricted program-equivalence claim is made. See qa/native-review.json for manual accessibility/performance gaps. No personal correspondence is included.
