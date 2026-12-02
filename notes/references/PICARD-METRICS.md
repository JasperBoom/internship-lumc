# RnaSeqMetrics:
## PF_ALIGNED_BASES:
The total number of aligned PF bases. Non-primary alignments are not counted.
Bases in aligned reads that do not correspond to reference
(e.g. soft clips, insertions) are not counted.

# HsMetrics:
## PF_UQ_BASES_ALIGNED:
The number of bases in the PF_UQ_READS_ALIGNED reads. Accounts
for clipping and gaps.

## PF_UQ_READS_ALIGNED:
The number of PF_UNIQUE_READS that aligned to the reference genome
with a mapping score > 0.

## PF_UNIQUE_READS:
The number of PF reads that are not marked as duplicates.

#CollectInsertSizeMetrics:
* https://www.biostars.org/p/266695/
`Soft-clipping ignored`
