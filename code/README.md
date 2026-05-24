# Code

This directory contains user-supplied local code files for the TRD UPR paper.
The files were copied from `UPR_Part D_Data and Code/Code` on 2026-05-24.

## Files

- `UPR-Mixed logit code with Stata.do`: Stata mixed-logit estimation and
  counterfactual analysis script.
- `data organize for mixed_logit.ipynb`: Jupyter preprocessing notebook for
  mixed-logit data organization.
- `First round comments-TRD.ipynb`: Jupyter notebook used for revision/comment
  response analysis outputs.

## Dependencies

The paper reports mixed logit estimation in Stata 18 using 500 Halton draws. The
notebooks use Python with pandas and plotting libraries, and include hard-coded
local source paths from the original author environment that may need updating
before rerun.

## Access Boundary

Wenyang Hao confirmed on 2026-05-25 that all code can be public. The notebooks
were copied with saved outputs cleared. They may still contain hard-coded local
paths or references to private input files; those references are provenance and
do not imply permission to publish private survey files.
