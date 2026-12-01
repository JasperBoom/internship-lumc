# Project 334 Methods Text
This is a draft of the methods section for the project 334 paper. It follows
the order of the analysis: sequencing, alignment and statistics. The open
questions in the draft are marked and still need an answer.

## Long RNA Sequencing
Open question: should Flip fill in this part?

I do not know what Flip used for the basecalling, either Guppy or possibly
the cloud service from Nanopore (Metrichor).

## Alignments And P-Site Detection
The nanopore PASSED FASTQ files were processed using the SASC BioWDL pipeline
[TALON-WDL](https://github.com/biowdl/TALON-WDL) on the develop branch at
commit 1164fab8699856feca1903af9df53993310d0b99.

This pipeline uses [minimap2](https://github.com/lh3/minimap2) version 2.17
for the alignment of the reads to reference genome GRCh38. The minimap2
settings for noisy nanopore direct RNA-seq were used as recommended by the
developer.

The alignments are polished using
[TranscriptClean](https://github.com/mortazavilab/TranscriptClean) version
2.0.2. Splice junctions were corrected according to known splice junctions
that were extracted from the GENCODE annotation GTF version 33. Known variants
were preserved based on
[00-common_all.vcf.gz](https://ftp.ncbi.nih.gov/snp/organisms/human_9606/VCF/00-common_all.vcf.gz).
TranscriptClean was run with default settings.

The final identification of known and novel transcripts was done with the
platform-agnostic tool [TALON](https://github.com/mortazavilab/TALON) at
version 4.4.2. Known and novel transcripts were based on the GENCODE
annotation GTF version 33. TALON was run with default settings.

## Statistical Analyses
I performed a filter of the TALON abundance file, where we checked the
cytokines group and the control group. If a transcript had a sum of less than
3 in a group, it was removed. If the remaining transcripts have counts in at
least 2 of the 3 samples per group, they were kept. This generated a list of
transcripts.

The most recent discussion about filtering was that we would use a cutoff of
10 reads. I would calculate the average counts for the two groups and check
whether they were below 10. Both filters are in
[filter-gtf.rmd](../filter-abundance-file/filter-gtf.rmd).

I also have a script which translates the P-site start positions of the
filtered transcripts into proteins. It is
[dna-to-protein.py](../dna-to-protein/dna-to-protein.py).

Open question: how much of this should I describe?

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.