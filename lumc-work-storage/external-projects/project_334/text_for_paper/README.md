# Long RNA sequencing
Part that should be filled in by Flip?

I don't known what Flip used for the basecalling,
either Guppy or possibly the cloud service from Nanopore (Metrichor).

# Alignments and P-site detection
The nanopore PASSED fastq files were processed using the
SASC BioWDL pipeline TALON-WDL(https://github.com/biowdl/TALON-WDL) on
the develop branch at commit 1164fab8699856feca1903af9df53993310d0b99.

This pipeline uses minimap2(https://github.com/lh3/minimap2) version 2.17
for the alignment of the reads to reference genome GRCh38.
Minimap2 settings for noisy nanopore direct rna-seq were used as recommended
by the developer.

The alignments are polished using  
TranscriptClean(https://github.com/mortazavilab/TranscriptClean)
version 2.0.2.
Splice junctions were corrected according to known splice junctions that
were extracted from the gencode annotation GTF version 33.
Known variants were preserved based
on https://ftp.ncbi.nih.gov/snp/organisms/human_9606/VCF/00-common_all.vcf.gz.
TranscriptClean was run with default settings.

The final identification of known and novel transcripts was done with the
platform agnostic tool TALON(https://github.com/mortazavilab/TALON) at
version 4.4.2.
Known and novel transcripts were based on the gencode annotation GTF
version 33.
TALON was run with default settings.

# Statistical analyses
I performed a filter of the TALON abundance file. Where we checked the
cytokines group and the control group.
If a transcript had a sum in a group of < 3 it was removed.
If the remaining transcripts have counts in at least 2 of the 3 samples per
group it was kept.
This generated a list of transcripts.
But the most recent discussion about filtering was that we would use a
cutoff of 10 reads.
Where I would calculate the average counts for the two groups and see
if they were < 10.

I also have a script which translated the P-site start positions for the
filtered transcripts into proteins.

How much of this should I describe?
