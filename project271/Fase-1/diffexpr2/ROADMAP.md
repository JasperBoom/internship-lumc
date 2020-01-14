# Code improvements

## Milestone

- SASC will be preparing a [RangedSummarizedExperiment object](https://www.bioconductor.org/packages/devel/bioc/vignettes/SummarizedExperiment/inst/doc/SummarizedExperiment.html#anatomy-of-a-summarizedexperiment)
  - `metadata( se )$featureName` - what a feature represents ("gene", "exon", ...)
  - `metadata( se )$organism`
  - `metadata( se )$featureToUrlFun`
  - specification(s) of sample subsets, row formulae and contrasts of interest
  - mapping of samples/groups/desing-matrix-vars/contrasts/... to colors/shapes/linetypes
  
