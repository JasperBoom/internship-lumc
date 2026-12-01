# Project 367 Sample And Sequence Notes
These notes describe the samples of project 367, the sequences that surround
the NNK area of the reads, a small test set, the further filtering steps and
the two plots to make.

## Samples
- 21 samples of 21 different tissues
- 1 sample of the amplified library
- 1 sample of the naive library

## Interesting Sequences
- Reads start with: `CCTTTAGTGGTACCTTTCTATTCTCACTCT`
  - Reverse complement: `AGAGTGAGAATAGAAAGGTACCACTAAAGG`
- Reads end with: `GGTGGAGGT`
  - Reverse complement: `ACCTCCACC`
- The interesting area is 7 times: `NNK NNK NNK NNK NNK NNK NNK`
  - This interesting area is between the sequences above.

## Read Counts Of Sample 24
Reads                                | Count
------------------------------------ | -------
Total                                | 1020244
With the start sequence              | 679087
With the end sequence                | 724115
With both the start and end sequence | 667527

## Details Of The NNK Area
- All Ks should be either "G" or "T".
- The length of this area is 21 nucleotides.
- This area should be translated into proteins (amino acids).
- TAG should be a glutamine.

## Test Set
The eleven reads of this test set are in
[small-test-set.fastq](small-test-set.fastq). The peptides that pass the
checks are in [small-test-set.peptides.txt](small-test-set.peptides.txt) and
their counts are in
[small-test-set.peptides.counts.tsv](small-test-set.peptides.counts.tsv).

Test | Sequence               | Peptide Or Note
---- | ---------------------- | --------------------------------------
01   | AAGTCTCATCCTCCGCTGCTG  | KSHPPLL
02   |                        | Missing CCTTTAGTGGTACCTTTCTATTCTCACTCT
03   | GTGCTTGCTCAGTCGGTGCCT  | VLAQSVP
04   | GAGCCGTTGCGGACGTTTCGG  | EPLRTFR
05   | GAGCCATTGCGGACGTTTCGG  | Has an A on position 6
06   |                        | Missing GGTGGAGGT
07   | GGTGCTTGCTCAGTCGGTGCCT | Is longer than 21 nucleotides
08   | GNGCCGTTGCGGACGTTTCGG  | Contains an N
09   | GAGCCGTTGCGGACGTTTCGG  | EPLRTFR
10   | TGCTTGCTCAGTCGGTGCCT   | Is shorter than 21 nucleotides
11   | CATCAGGGGGCTTGGTCTTCG  | HQGAWSS

## Further Filtering
- Check which peptides have a count above 2.34 in sample 45.
- Remove those peptides from all other samples.
- Keep track of how many peptides are removed with this method.
- Calculate the percentages of removed peptides per sample.
- Select the top 10000 peptides per sample, sorted from high to low.
- Combine all samples into one table and include all peptides.

## Visualisation
- First plot: a dot plot of a number of samples, in 3 groups: samples 24 to
  30, samples 31 to 37 and samples 38 to 44.
  - Group the peptides by their count. If peptides A, D and F have a count of
    10, you get a group: `Count 10 == 3`.
  - Peptides B and C then have a count of 100, so: `Count 100 == 2`.
  - Peptide E has a count of 1000: `Count 1000 == 1`.
  - Make these groups per sample and then plot them.
  - On the x-axis I put the 3, 2 and 1. On the y-axis I put the counts, so
    from 0 to 1000 in this case.
- Second plot: a visualisation of the differences between the samples. In
  this plot, weight must be given to the counts of the peptides.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.