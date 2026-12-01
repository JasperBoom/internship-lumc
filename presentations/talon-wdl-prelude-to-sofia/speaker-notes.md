# TALON WDL Prelude To Sofia Speaker Notes
These are the speaker notes for the 19 slides of
[talon-wdl-shorter.pptx](talon-wdl-shorter.pptx), last modified on 18 November
2020. The talk presents the BioWDL TALON pipeline for long-read RNA data as an
introduction to a talk by Sofia, whose results are based on this pipeline. The
folder also holds the longer 23-slide version,
[talon-wdl.pptx](talon-wdl.pptx).

## Slide 1
Good morning everyone. Today I will be presenting the BioWDL TALON
pipeline from SASC.
This pipeline is designed for RNAseq analysis of reads from either the PacBio
or Nanopore sequencer.
I have shown this pipeline in this meeting before, but we will have a talk
from Sofia later,
in which some of the results are based on this pipeline.

## Slide 2
This is the basic workflow of the TALON pipeline.
The three main tools are Minimap2, TranscriptClean and TALON.
We have been working on expanding this basic design.
For instance, I have been working on adding QC steps at different stages.

## Slide 3
The pipeline requires FastQ files as input.
Minimap2 is capable of processing FastA files as well,
but this will cause issues within TranscriptClean.

## Slide 4
Minimap2 is used to align the FastQ files. It can align both long and short
reads of DNA and RNA.
In our pipeline we align the reads to a reference genome.

TranscriptClean takes these alignments in a SAM file as input.
It is used to correct certain aspects of the aligned reads.
It can correct INDELs, mismatches and noncanonical splice junctions.
These corrections are based on what the reference genome indicates.

INDELs are modified to match the reference.
This is done for INDELs with a maximum length of 5 base pairs.
Mismatches are replaced with the reference base.
And local realignment is performed on noncanonical splice-junctions, so they
match the nearest high-confidence junctions.
This also has a threshold of 5 base pairs.

TranscriptClean can preserve known variants based on a VCF file.
The result is a cleaned and corrected SAM file.

It can be argued that this step in the pipeline might not be needed for
sequencing data from the PacBio.
Since the PacBio can output very accurate reads after performing
consensus calling.
That is why TranscriptClean is optional in our pipeline.

## Slide 5
This screenshot of IGV shows how TranscriptClean corrects the reads based
on the reference.
The bottom track is a SAM file from Minimap2.
The top track is a SAM file after TranscriptClean is done with correction.
As you can see, most mismatches & INDELs have been corrected.
Except for a few which are likely to be known variants or exceed the
thresholds.

## Slide 6
The TALON pipeline is centred around an SQLite database, which is initialised
at the start.
TALON uses a GTF annotation file to fill the database with information on known
genes, transcripts and exons.
The aligned reads are compared to this information.

I have an EER diagram of the database structure.

## Slide 7
As you can see, the database consists of quite a number of tables.
I will focus on two parts to outline the process a little.

The red section displayed here mostly revolves around positions on the
chromosome and the linking of that information.

The “edge” table describes exon and intron information.
Which link to a vertex and location ID, which are tied to a specific
position on the chromosome.
Reusability is key here.
Each exon is represented only once in these tables.
And can be reused by multiple transcripts.
This avoids having to store duplicate exons for all transcripts in
which an exon can be found.

- V1 = DONOR ID
- V2 = ACCEPTOR ID

The green section displayed here is used in the transcript and read comparison.

The “transcript” table was filled at the start with known transcripts.
The “observed” table is slowly filled with reads from the input SAM file.
When a read is designated as novel, it is added to the transcript table,
so that future reads that are compared can also be compared to this
novel transcript.
The “abundance” table will keep track of the read counts per transcript.
The “dataset” table keeps track of different datasets.
This makes the database reusable.
You can keep adding and comparing new datasets.

## Slide 8
The last part of the pipeline, the actual analysis tool “TALON”.

## Slide 9
TALON handles the comparison of the reads from a SAM file to known
transcripts in the database.
It does this comparison based on the splice junctions, start and
end points of exons.
All information on this will be put back into the database.

Every read and transcript is assigned a category.

## Slide 10
The categories are shown here.
I will go through them in pairs.

## Slide 11
The first category is the simplest one.
When a read fully matches a transcript model, it will be called
a Full Splice Match.
The second category describes reads that partially match a known
transcript model.
This can be a prefix or suffix Incomplete Splice Match, which refers to what
side of a transcript the read matches.

## Slide 12
These categories get in the more novel regions.
The Novel In Catalog category consists of known exons but the transcript
is a new combination.
The Novel Not in Catalog category also has start and end exons from a known
transcript, but also contains new exons.

## Slide 13
The last categories are Genomic and Antisense.
The Genomic category overlaps an existing gene but does not contain any splice
donors or acceptors.
The Antisense category overlaps an existing gene but is oriented in the
opposite direction.

One last category which is not shown in this image, is the intergenic category,
which has no overlap with any known gene.
We believe this is the truly novel category in TALON.

## Slide 14
This is an example of an abundance file.
This file can be generated with a script from TALON.
It contains genes, transcripts, the description categories assigned and
read counts.

This table, and all other results produced by TALON are extracted from
the database.

## Slide 15
TALON has received updates since the last time I presented this pipeline.
Ruben added some Python packages to replace handwritten parsers in TALON.
The developer of TALON also added multiprocessing.
This has helped speeding up the TALON tool significantly.

Sadly, these improvements have not yet been implemented in TranscriptClean,
which is from the same developer.
Which means the current bottleneck is TranscriptClean.

## Slide 16
We ran into some challenges with TALON's way of detecting novel transcripts
in the project with Sofia.
The tool is extremely sensitive.
This means the list of the total number of transcripts is very long.
And will require some type of filtering to make sense.

We tried to achieve a shorter list using TranscriptClean.
Hoping to make the differences between the reference and the reads smaller.
This did not work however.

## Slide 17
We set the splice junction correction to a 150 base pairs instead of the
default of 5.
The top track shows transcripts with default splice junction correction.
The middle track shows the higher setting.
The bottom track shows the reference GTF.

The red transcripts stay in the results because their supporting reads
are not corrected.
This is because they contain canonical splice sites.

Extra information:
TranscriptClean will not merge splice sites if they were canonical
sites (intron of CA-TC, or GT-AG).

## Slide 18
Here you can see the influence on read and transcript counts.

The first table shows read counts after different steps.

The second table shows transcript counts after some filtering we tried
for Sofia’s dataset.

The first row shows the default output by TALON.
The second row shows how many unique transcripts are left if we filter out
transcripts that are not supported by 10 or more reads.

For the project with Sofia, we filtered even more strictly.
We took the average of 2 sample groups and applied the 10 read filter
on those averages.

This shows that a huge amount of transcripts are detected that are only
supported by a couple of reads.

## Slide 19
Thank you for listening.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.