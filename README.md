# UPR Public Data and Code Subset

Generated: 2026-05-25

This repository contains the public-cleared subset for the shared Wenyang Hao UPR survey work used by:

- `paper-2026-03` - Estimating Mode Choice In Decentralized Shared Mobility, Travel Behaviour and Society. https://doi.org/10.1016/j.tbs.2026.101287
- `paper-2026-14` - User-organized pre-pooled ride-hailing: exploring a new mode, Transportation Research Part D. https://doi.org/10.1016/j.trd.2026.105422

## Public-Cleared Assets

- `data/used_with_createRequest 2.csv`: Wenyang Hao confirmed on 2026-05-25 that this data file can be published.
- `code/UPR-Mixed logit code with Stata.do`: author-supplied Stata mixed-logit code.
- `code/data organize for mixed_logit.ipynb`: author-supplied preprocessing notebook, copied with notebook outputs cleared.
- `code/First round comments-TRD.ipynb`: author-supplied revision-analysis notebook, copied with notebook outputs cleared.
- `code/README.md`: code notes copied from the private package.

## Private Assets Not In This Subset

The full survey tables remain private because Wenyang noted they include survey questions not used in the TBS or TR Part D papers and may support future research:

- `data/df_long table_all_test.csv`
- `data/df_long_all0506.csv`

Other survey-derived or support files in the private preservation package, including the Stata `.dta` model input and `gender-major.csv`, are not included in this public subset unless separately cleared.

## Release Boundary

This repository is intentionally separate from the private preservation repository. Do not publish `private_raw_vault/`, `deidentified_private/`, or the private package `data/` directory wholesale.

## License Status

Public visibility was cleared by Wenyang Hao on 2026-05-25. No explicit reuse license has been selected yet, so do not assume open reuse rights beyond public access. See `LICENSE_STATUS.md`.
