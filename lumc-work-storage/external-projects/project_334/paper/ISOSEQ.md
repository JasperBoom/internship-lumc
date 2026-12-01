# IsoSeq pipeline
## Refine:
After processing subread bam files using `ccs` and `lima` step 3 is using
`refine`.

```
Your data now contains full-length reads, but still needs to be refined by:
    * Trimming of poly(A) tails
    * Rapid concatemer identification and removal

Input: The input file for refine is one demultiplexed CCS file with full-length
reads and the primer fasta file:
    * <movie.primer--pair>.fl.bam or <movie.primer--pair>.fl.consensusreadset.xml
    * primers.fasta

Output: The following output files of refine contain full-length
non-concatemer reads:
    * <movie>.flnc.bam
    * <movie>.flnc.transcriptset.xml

Actual command to refine:
    * isoseq refine movieX.NEB_5p--NEB_Clontech_3p.fl.bam primers.fasta movieX.flnc.bam

If your sample has poly(A) tails, use --require-polya. This filters for FL reads
that have a poly(A) tail with at least 20 base pairs (--min-polya-length)
and removes identified tail:
    * isoseq refine movieX.NEB_5p--NEB_Clontech_3p.fl.bam movieX.flnc.bam --require-polya
```

The programming/tool that is linked to for the trimming of poly(A) tails is
called `trim_isoseq_polyA`.
https://github.com/PacificBiosciences/trim_isoseq_polyA

This is a program to trim the polyA tails of DNA sequences in a Fasta
format, using HMM.

It is primarily developed to process the "isoseq_flnc.fasta" file of
PacBio Iso-Seq classify output, with the HMM model been trained with that data.
However, with an -G option, it will process any fasta file.

The page doesn't have a extensive description. But looking at the text it seems
there is just a focus on a actual poly A tail. So no focus has been put on the
CA nucleotide pair that acts as a marker for the PAS sites.

HMM most likely refers to the Hidden Markov Model.
https://en.wikipedia.org/wiki/Hidden_Markov_model

The code seems to be in C++, so I can't comment on the implementation.
