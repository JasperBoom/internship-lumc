# TALON Abundance Issue Speaker Notes
These are the speaker notes for slides 1 to 12 of
[talon-abundance-issue.pptx](talon-abundance-issue.pptx), last modified on 17
February 2021. The closing slide 13 has no notes. The talk describes how the
validation of novel transcripts from the BioWDL TALON pipeline revealed a
transcript with a surprisingly high abundance in project 334, and which other
tools were tried on the same data.

## Slide 1
Good morning everyone.
I have a short presentation for you today.
I would like to discuss an issue we have run into during a currently
running project.
We had a presentation from Sofia about this project last November.

After first submission of the research paper, we got feedback about extra
validation of our identified novel transcripts.
During this validation we ran into this issue.

## Slide 2
First a bit of background.
The RNA data we used is from Nanopore DirectRNA sequencing.
We have 6 human samples.
We ran these samples through our BioWDL TALON pipeline.
This involves mapping, read correction and identification of novel genes
and transcripts.

Because we already knew that TALON could produce quite some noisy results,
both due to high sensitivity and the quality of the Nanopore data,
we did some filtering.

We filter the identified transcripts on a minimum length of at
least 30 base pairs.

We separated the samples into two groups.
Cytokines and Control.
And based on the average abundance within the two groups per transcript,
we remove transcripts below an abundance of 10 reads.

Lastly, we filtered out transcripts with an ISM category.

## Slide 3
This left us with a list of transcripts which were analysed by Sofia.
She came back to us with a particularly interesting transcript which is
located in front of this insulin gene.
This transcript had an abundance of at least 100 reads in almost every sample.

## Slide 4
This transcript was found among a highly expressed annotated gene.
So we had to isolate the actual reads assigned to the transcript first.

## Slide 5
Which gave us a rather disappointing image.
The BAM file I have loaded into IGV now consists of all reads that were
assigned to the novel transcript in a single sample.
We noticed that no read in the BAM file matched the transcript start to end.
And we noticed that a lot of reads assigned didn’t actually cover the novel
transcript nicely.

Because of these findings we contacted the authors of the TALON tool.

## Slide 6
We were able to identify two reads responsible for the initial
generation of the transcript.
One read responsible for the start, which also resembled the transcript the
most.
And one read responsible for the exact end of the transcript.

## Slide 7
Now we were still wondering how the abundance could be relatively high.
A lot of the reads assigned to this novel transcript only match the end.
And actually extend far beyond, matching the annotated insulin gene,
but without correct splicing.

## Slide 8
Through discussion with the TALON developers they mentioned
the “5p” and “3p” arguments.
These can be set during the run of TALON.
They should put a maximum distance between the start and end of the
identified transcript, and the start and end of the reads.

But after closer inspection of the genomic coordinates of the reads we
can see those set thresholds are being exceeded in quite a lot of cases.

We reported these findings and the TALON devs are currently investigating them.

## Slide 9
Because the communication with the TALON developers was taking some time.
We decided to test two other tools with a similar function.

The first is SQANTI3.
I have mentioned this tool before because of TALON's link with SQANTI.

The most interesting test here was with CupCake.
This is a toolset that the developers of SQANTI3 provide.
It merges/collapses reads based on alignment and similarity.

The main focus of CupCake is on PacBio data, but we were hoping it would
also work with Nanopore.
But that is most likely not the case.
This was actually confirmed to us yesterday by Roberta.

For example:
We noticed that CupCake also merged shorter reads into large transcripts.
In this case reads displaying 2 or 3 exons were being added to a
6 exon transcript.
This was not a behaviour we were hoping to see here.

We couldn’t detect the same novel transcript with SQANTI.

## Slide 10
So we also tried a pipeline developed by Oxford Nanopore.

This is a snakemake pipeline that uses minimap2 for alignment,
and StringTie in long-read mode for transcript assembly.

We also couldn’t detect the novel transcript using this pipeline.

## Slide 11
During our discussions with the TALON devs and the running of the other tools.
Sofia performed validation of the transcripts in the lab.
These results were much better.

Specific primers were developed for the transcript.
And Sofia was able to detect the presence of the transcript through qPCR.

We tested the primers using the STAR aligner and found a nice match
within the detected transcript.

These primers are now being used for sequencing with Sanger.

## Slide 12
Discussions with the TALON devs are still ongoing.
Laboratory tests were promising.

Transcript exact start and end locations still uncertain but the
transcript does seem to exist.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.