# FLAIR Pipeline Speaker Notes
These are the speaker notes for the ten slides of [flair.pptx](flair.pptx),
last modified on 19 May 2021. The talk introduces FLAIR, a pipeline for
identifying and quantifying isoforms from long-read RNA data, as an alternative
to TALON. The examples come from the six Nanopore samples of project 334.

## Slide 1
Hello everyone.
Today I would like to introduce a pipeline for the identification and
quantification of long read RNA data.

In previous presentations of mine, I have discussed and shown a pipeline
called TALON.

However, we have run into several issues with this TALON pipeline for which we
do not see a solution in the short term.

That is why we are now testing this pipeline called FLAIR.

## Slide 2
The FLAIR pipeline consists of 6 modules.
Right now I have only used and tested the first 4.

The first module is a Python script that uses minimap2 for alignment.
It automatically sets recommended minimap2 parameters.

The second module performs splice site correction.
This is done based on either an annotation file or can be done with short read
splicing data.

The third module is responsible for identifying isoforms.
It will do this based on the reads and their alignment.
It is possible to provide an annotation file, which is used to identify known
transcripts afterwards, based on similarities.

The fourth module quantifies the number of reads which support each
identified isoform.

The fifth module is for differential isoform expression,
differential gene expression and
differential isoform usage analysis between samples.

And the last module is for calling alternative splicing events from
the identified isoforms.

## Slide 3
This is a nice overview from the FLAIR GitHub repository depicting the
different modules.

So from alignment
to splice junction correction with either annotation or short-read data
to identifying the isoforms, in the case of multiple samples specific
conditions can be taken into account
to counting the reads per isoform.

## Slide 4
I wanted to showcase a few output files from the last two modules.

This first one is a GTF file produced by the collapse module.
This file contains all identified isoforms.
The naming is based on the annotation file I provide.
The gene id and transcript id are either from the Ensembl annotation in
this case.
Or the gene id can be an alignment location if the isoform doesn’t overlap a
known gene.
The transcript id can be a read header if it doesn’t match a known transcript.

## Slide 5
A second interesting file from the collapse step is this read mapping file.

The contents of this example isn’t really important if you can’t read it well.
But this file shows all reads which were assigned to an isoform, which means I
can retrieve them from the alignment or fastq files.

## Slide 6
This is the main output file from the quantify step.

This shows me the identified isoforms and the number of reads which
support it per sample.

## Slide 7
Now I wanted to focus a bit on a specific parameter in the collapse module.
This parameter is called stringent and has this description.

“specify if all supporting reads need to be full-length (80% coverage and
spanning 25 bp of the first and last exons)”

One thing to note here is that, although it says “all supporting reads”, I
dug into some of the tool's issues and discovered
that this is a minimum of 3 reads. So at least 3 reads need to be full-length.
I found this to be the case in my results as well.

In my opinion a bit unfortunate because we would like to also be able to only
use the full-length reads.

I have contacted the developers for the possibilities here.

The two tables I am showing here are a small comparison between the
default collapse setting and collapse with the stringent parameter.

As you can see, the stringent parameter has a clear effect on how many
isoforms are accepted and pass this filter.
A lot of isoforms are filtered that lack this full-length read support.

We see a different trend in the total number of reads being assigned.
My speculation here is that because we have a much lower number of identified
isoforms overall, there are less isoforms overlapping.

Which means it is clearer for FLAIR to assign a read to an isoform.
I have also put this question up to the devs for clarification.

My overall feeling is that, when using nanopore data, that specifying the
stringent option is probably the best way to go.

## Slide 8
This is an IGV screenshot of one example transcript.

The reads I am showing here are from one sample. I have 6 in total.
The top track here is the GTF file from the stringent parameter.
The bottom track is the default settings for collapse.

The difference in quantification here is that this named transcript has a count
of 20 with the stringent option and a count of 9 with the default option.

Excluding the two reads matching this smaller transcript to the right the read
numbers match nicely.

This is both an indication that using the stringent option gives a nicer and
cleaner result and that it is a shame that I can’t specify just the full-length
reads.

Because you can see these very small reads right here, at the bottom. For
quantification, those reads are also being counted. Which I would say give a
somewhat heavy weight to the support for this isoform.

But overall the results are showing what the tool is promising. And are making
more sense than some of the issues we encountered with the TALON pipeline.

## Slide 9
Lastly I wanted to discuss the novel isoforms identified by FLAIR.

To find truly novel isoforms in the FLAIR results I intersected the FLAIR
isoforms with the annotation I used.
This gave me a list of 942 isoforms that did not overlap anything in the
annotation.

Surprisingly these were just single exon isoforms.

I’d like to share my IGV session with you and possibly discuss these results.

## Slide 10
That’s it, thank you for the attention!

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.