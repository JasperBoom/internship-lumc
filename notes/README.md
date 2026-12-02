# Internship LUMC notes
This directory holds loose notes from the internship at the Sequencing
Analysis Support Core (SASC) of the Leiden University Medical Center (LUMC).
It contains one note, an R snippet that calculates a false discovery rate
(FDR) for the features of an edgeR differential expression result, and the
subfolder `references/` with three third-party reference documents.

## File Overview
File                                | Purpose
----------------------------------- | --------------------------------------------------------------------------------------
[FDR-R-CODE.md](FDR-R-CODE.md)      | Calculate an FDR for every feature of an edgeR<br>differential expression result in R.
[references/](references/README.md) | Hold three third-party reference documents on<br>Centrifuge, Picard and STAR.

## Requirements And Usage
`FDR-R-CODE.md` is a snippet in a fenced `r` block, not a script. It expects
the edgeR result object `res` and the R packages `data.table` (for `setDT`)
and `dplyr` (for `rename`). The code converts `topTags(res, n = Inf)` to a
data frame, keeps the feature names and p-values, ranks the p-values and adds
an FDR for every row. It ends by printing the data frame, which has the
columns `Feature`, `PValue`, `Rank` and `FDR`.

## Notes
- The comments in the snippet describe the critical-value form of the
  Benjamini-Hochberg procedure. The code computes the adjusted p-value
  instead: the p-value multiplied by the number of tests and divided by its
  rank. Unlike `p.adjust(method = "BH")`, it applies no cumulative minimum
  and does not cap the values at 1. The note itself says this.
- `references/` holds third-party material. Third-party materials remain
  subject to their own terms; see [LICENSE.md](../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.