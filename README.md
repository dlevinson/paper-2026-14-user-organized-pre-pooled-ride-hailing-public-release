# UPR Public Data and Code Subset

## Contribution

These paired papers introduce and analyze User-organized Pre-pooled Ride-hailing (UPR), a decentralized form of shared mobility coordinated within trust-based communities. The Transportation Research Part D paper explains how travel conditions, community trust, privacy, and environmental attitudes shape UPR adoption, while the Travel Behaviour and Society paper contributes a bagging-enhanced heterogeneous ensemble method for predicting mode choice and identifying important adoption factors.

Generated: 2026-05-25

This repository contains the public-cleared subset for the shared Wenyang Hao UPR survey work used by:

- `paper-2026-03` - Estimating mode choice in decentralized shared mobility: A bagging-enhanced heterogeneous ensemble method. Travel Behaviour and Society 44 (2026), 101287. https://doi.org/10.1016/j.tbs.2026.101287 The shared survey subset applies to this paper. The code in this repository is for the companion TRD paper.
- `paper-2026-14` - User-organized pre-pooled ride-hailing: exploring a new mode, Transportation Research Part D. https://doi.org/10.1016/j.trd.2026.105422

## Papers

- [`paper/Estimating_Mode_Choice_Decentralized_Shared_Mobility_TBS_2026.pdf`](paper/Estimating_Mode_Choice_Decentralized_Shared_Mobility_TBS_2026.pdf)
- [`paper/User_Organized_Pre_Pooled_Ride_Hailing_TRD_2026.pdf`](paper/User_Organized_Pre_Pooled_Ride_Hailing_TRD_2026.pdf)

Both are author-deposited copies. Their publication terms remain separate from the repository's code and data license boundaries.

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

Public visibility was cleared by Wenyang Hao on 2026-05-25. Author-created code is released under the MIT License. No broader reuse license has been selected for the public data file, so do not assume data reuse rights beyond public access. See `LICENSE.md` and `LICENSE_STATUS.md`.
