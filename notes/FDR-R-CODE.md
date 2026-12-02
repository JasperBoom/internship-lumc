# Benjamini-Hochberg FDR In R
This snippet calculates a false discovery rate (FDR) for every feature of an
edgeR differential expression result. It expects the result object `res` and
the packages `data.table` (for `setDT`) and `dplyr` (for `rename`).

The comments describe the critical-value form of the Benjamini-Hochberg
procedure. The code computes the adjusted p-value instead: the p-value
multiplied by the number of tests and divided by its rank. Unlike
`p.adjust(method = "BH")`, it does not apply a cumulative minimum or cap the
values at 1. The snippet follows:
```r
# Put the individual p-values in ascending order.
# Assign ranks to the p-values. For example, the smallest has a rank of 1,
# the second smallest has a rank of 2.
# Calculate each individual p-value’s Benjamini-Hochberg critical value, using
# the formula (i/m)Q, where:
# i = the individual p-value’s rank,
# m = total number of tests,
# Q = the false discovery rate (a percentage, chosen by you).
# Compare your original p-values to the critical B-H from Step 3; find the
# largest p value that is smaller than the critical value.

individual_pvalues <- as.data.frame(topTags(res, n = Inf))
individual_pvalues <- setDT(individual_pvalues, keep.rownames = TRUE)[]
individual_pvalues <- individual_pvalues %>%
  rename(Feature = rn)
individual_pvalues <- as.data.frame(individual_pvalues[,c("Feature", "PValue")])

individual_pvalues$Rank <- rank(individual_pvalues$PValue)

for (row in 1:nrow(individual_pvalues)) {
  check_pvalue <- individual_pvalues$PValue[row]
  check_rank <- individual_pvalues$Rank[row]
  check_total_tests <- as.numeric(nrow(individual_pvalues))
  individual_pvalues$FDR[row] <- check_pvalue*(check_total_tests/check_rank)
}

individual_pvalues
```

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.