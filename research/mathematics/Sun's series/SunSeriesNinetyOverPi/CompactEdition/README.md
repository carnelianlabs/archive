# A proof of Sun's conjectural series for 90/π

|  RN  |   ENTRY                                                                    |
| :--: |   -----                                                                    |
|  01  |   Copyright 2026 Yerem Park. All rights reserved.                          |
|  02  |   Released under Apache 2.0 license as described in the file LICENSE.      |
|  03  |   Compact Edition, Version 1.0.0, 2026-12-06                               |
|  04  |   https://doi.org/10.5281/zenodo.24869159                                  |
|  ㅤ  |                                                                            |
|  05  |   All main results are formally verified.                                  |
|  06  |   The accompanying manuscript will be deposited separately.                |
|  07  |   Both the manuscript and code are under continuous revision.              |

ㅤ
 ## [1] Metadata
|  RN  |   ENTRY                                  |  VALUE                                                                                                                                                   |
| :--: |  :-----:                                 |  -----                                                                                                                                                   |
|  01  |   Author                                 |  Yerem Park                                                                                                                                              |
|  02  |   Affiliation                            |  Carnelian Labs                                                                                                                                          |
|  03  |   Nationality                            |  Republic of Korea                                                                                                                                       |
|  ㅤ  |                                          |                                                                                                                                                          |
|  04  |   R&D System                             |  Telos v1.4.160                                                                                                                                          |
|  06  |   Lead Model                             |  Mythos 5.2                                                                                                                                              |
|  07  |   Lean                                   |  v4.36.0                                                                                                                                                 |
|  08  |   Mathlib                                |  v4.36.0                                                                                                                                                 |
|  09  |   Minimum Storage                        |  433 MiB (Lean and Mathlib required separately)                                                                                                          |
|  10  |   Minimum RAM                            |  16 GiB (peak 12 GiB)                                                                                                                                    |
|  11  |   Build Time                             |  5 minutes (4 Cores)                                                                                                                                     |
|  ㅤ  |                                          |                                                                                                                                                          |
|  12  |   SHA256                                 |  8D5F9FAF6C173983511C12A2F7BF446B4676618990730ADADECCA960035019AB                                                                                        |
|  13  |   Filename                               |  SunSeriesNinetyOverPi.lean                                                                                                                              |
|  14  |   Lines of code                          |  9,459                                                                                                                                                   |
|  15  |   Definitions                            |  139                                                                                                                                                     |
|  16  |   Lemmas                                 |  510                                                                                                                                                     |
|  17  |   Theorems                               |  18                                                                                                                                                      |

ㅤ
 ## [2] Files
|  RN  |   CATEGORY                               |  STATEMENT                                                                                                                                               |
| :--: |  :--------:                              |  ---------                                                                                                                                               |
|  01  |   README.md                              |  Compact Edition 1                                                                                                                                       |
|  02  |   LICENSE                                |  Apache 2.0                                                                                                                                              |
|  03  |   SunSeriesNinetyOverPi.lean             |  Version 1.0.0                                                                                                                                           |
|  ㅤ  |                                          |                                                                                                                                                          |
|  04  |   lake-manifest.json                     |  Mathlib v4.36.0 and its eight dependencies, each at a fixed revision                                                                                    |
|  05  |   lakefile.toml                          |  Lake configuration of the package                                                                                                                       |
|  06  |   lean-toolchain                         |  Lean v4.36.0                                                                                                                                            |

ㅤ
 ## [3] Verification
|  RN  |   ENTRY                                  |  VALUE                                                                                                                                                   |
| :--: |  :-----:                                 |  -----                                                                                                                                                   |
|  01  |   First Compile                          |  2026-11-30 23:42:08                                                                                                                                     |
|  02  |   Timezone                               |  Asia/Seoul (UTC+09:00)                                                                                                                                  |
|  ㅤ  |                                          |                                                                                                                                                          |
|  03  |   Axioms                                 |  propext, Classical.choice, Quot.sound                                                                                                                   |
|  04  |   Native Axioms                          |  none                                                                                                                                                    |
|  05  |   sorryAx                                |  none                                                                                                                                                    |
|  ㅤ  |                                          |                                                                                                                                                          |
|  06  |   Main theorem                           |  ∑ (357 n + 103) C(2n,n) F_n(−324) / 2160^n = 90/π                                                                                                       |
|  ㅤ  |                                          |  Sun.series_5_1, hasSum_sunSeries_ninety_div_pi_explicit                                                                                                 |
|  07  |   Source                                 |  Z.-W. Sun, Some new series for 1/π motivated by congruences,                                                                                            |
|  ㅤ  |                                          |  Colloq. Math. 173 (2023), 89–109; arXiv:2009.04379v4                                                                                                    |
|  ㅤ  |                                          |  https://doi.org/10.4064/cm9017-2-2023                                                                                                                   |

ㅤ
 ## [4] Structure of the proof
|  RN  |  CATEGORY                                |  STATEMENT                                                                                                                                               |
| :--: |  :--------:                              |  ---------                                                                                                                                               |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
|  XX  |   null                                   |  Embargoed until 2026-12-31                                                                                                                              |
