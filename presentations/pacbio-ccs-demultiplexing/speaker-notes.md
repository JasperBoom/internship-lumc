# PacBio CCS Demultiplexing Speaker Notes
These are the speaker notes for slides 1 to 18 of [pacbio.pptx](pacbio.pptx),
created on 3 February 2020 and last modified on 5 February 2020. Slides 19 to
21 are extra slides without notes. The talk explains the raw PacBio output
files of a viral large T antigen project by Jurriën Prins, and how to get from
subreads to CCS reads and demultiplex them into samples with LIMA. It ends with
early results from the BioWDL TALON pipeline.

## Slide 1
Good morning, my name is Jasper, and today I would like to give a short
presentation about some analysis work we have been doing within SASC on PacBio
data.
Specifically raw PacBio data. The data I will be showing is from a project
by Jurriën Prins regarding the viral large T antigen.
I will start by explaining the structure of the raw PacBio output files a bit.
And how to get from raw subreads to CCS reads and demultiplex them into
samples.

## Slide 2
The PacBio outputs two types of files. A subreads file and a scraps file.
The subreads file is used to get to the CCS reads which PacBio is known for,
and further downstream analysis.
The scraps file contains excised adapters and rejected subreads which did
not pass quality thresholds.
This image is a screenshot of one subread in the output subreads BAM file.
I received only subreads.bam files for this project, so I have not been able
to dive deeper into what is in the scraps.bam file.

## Slide 3
Every subread is assigned a header such as this. This header contains a
movie name starting with “m”, linking to the PacBio run.
It also contains the specific Zero Mode Waveguide hole number in which the
subread was generated.
And it contains the qStart and qEnd values. I will explain those values later.

## Slide 4
The hole number is also separately denoted with the zm tag.
This can be used to collect and group the subreads.

## Slide 5
The qStart and qEnd tags denote where this particular subread aligns in regards
to the total ZMW read.
Since the sequencing in PacBio is circular, you can track where/when this
subread was generated in the loop.
The longer the sequencing goes on, the higher these numbers will get,
depending on how many rotations the polymerase is able to make.

## Slide 6
Then there is the np tag which denotes the number of complete passes a
read was sequenced.
This will be 1 for all subreads, but will be a useful number when CCS
reads are generated. So you know how many complete passes a CCS read
is supported by.

## Slide 7
The dataset from Jurriën consists of 3 subread files. Each consisting of a
different number of samples and reads. The graph shows the read length
distribution for the March file.
This length distribution is similar in the other 2 files.
These files can be directly used as input for the tool CCS. You can set
some quality threshold, but I have run the default settings, except for the
read quality setting, which I set to 0.9.

## Slide 8
After generating CCS reads, the qStart and qEnd will be replaced by CCS,
to denote this is a ccs read.
You can now see the number of complete passes that this particular CCS read
has,
in this case it is 47.

## Slide 9
The CCS tool also outputs a report, in which it tells you how many CCS reads
were generated and how many of them passed into the final output file.
There are a number of reasons CCS reads can be rejected, the main one for this
dataset, is that no full insert pass could be retrieved.
This is a report for the March sample, which was sequenced on the RSII, the
quality of the reads from the Sequel, and the Sequel 2 will be much better.

## Slide 10
Here we see the number of reads after CCS generation. And the length
distribution of those CCS reads.
The different peaks in length suggest the presence of different transcripts.
With these CCS files, we can start demultiplexing the files into
separate samples.

## Slide 11
We can use LIMA for this demultiplexing. Besides the CCS files, LIMA also
requires the sample specific PacBio barcodes.
These barcodes are supplied as a simple FASTA file.
The barcodes will appear on both ends of the reads, on one side it will be
this barcode, on the other you will find the reverse complement.
PacBio also has asymmetric barcode sets, but those were not used here
obviously.

## Slide 12
This is an example of how those barcodes appear in the CCS file.
I have grepped on the barcode from sample 4 in this case. Most reads show
the barcode on both ends of the sequence.
You can also see here, that the second read is missing a barcode on the 3
prime.
This read could possibly be excluded when the dataset is demultiplexed.
The reverse complement conversion is done automatically by LIMA.

## Slide 13
These are the number of reads seen as output from LIMA.
As you can see, we were unable to recover any reads for sample 2.

## Slide 14
LIMA also outputs a report.
From which we can see that the reads from sample 2 did not pass certain
quality thresholds.
I could still play around with those settings, to see if I can recover
some reads.

I also have some early analysis results from our BIOWDL TALON pipeline
I can show.

## Slide 15
These are the known transcripts from the organism we are looking at.
The transcript in the top right is the Large T transcript.
Large T specific primers were used for the PCR of this experiment,
so we expect only those transcripts and variations of them.

## Slide 16
Like I said, we used our TALON pipeline to perform an early analysis.
TALON divides its hits into categories.
They can be Known transcripts, or partial matches to known transcripts.
They can be Novel in Catalog, which means they are similar to known transcripts
but have new mix of exons.
And Novel not in Catalog, which means they are similar but also
contain a new exon.
Genomic which misses splice donors or acceptors.
And lastly Antisense, which is oriented in the opposite direction.

## Slide 17
And these are the results. The top hit from TALON in all samples is
the expected Large T transcript. But we also see some novel type hits
closely related to the Large T transcript.

## Slide 18
Thank you for your attention!

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.