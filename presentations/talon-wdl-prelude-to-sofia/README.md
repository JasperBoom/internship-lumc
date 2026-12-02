# Internship LUMC presentations talon-wdl-prelude-to-sofia
This folder holds two versions of a talk titled "A technology-agnostic
long-read analysis pipeline for transcriptome discovery and quantification":
`talon-wdl-shorter.pptx` with 19 slides and `talon-wdl.pptx` with 23 slides.
The slides present a pipeline of Minimap2, TranscriptClean and TALON for
long-read RNA data. They show the pipeline flowchart, the TALON database, the
TALON categories, the TALON abundance file, the improvements of TALON version
5 and the challenges with the detection of novel transcripts.

The folder name refers to Sofia. The notes of slide 1 of the shorter deck say
that a talk from Sofia follows later, in which some of the results are based
on this pipeline. The notes of slides 16 and 18 mention the project with Sofia
and Sofia's dataset.

Both decks name Jasper Boom, Biomedical Data Sciences (SASC) and Leiden on the
title slide. The document properties record `Boom, J. (MOLEPI)` as creator of
both. `talon-wdl-shorter.pptx` was created on 2020-11-17 and last modified on
2020-11-18; `talon-wdl.pptx` was created and last modified on 2020-11-17. All
19 slides of the shorter deck have notes. In the longer deck, slides 1 to 19
have notes and slides 20 to 23 have none.

## File And Folder Overview
File                                             | Purpose
------------------------------------------------ | ---------------------------------------------------
[talon-wdl-shorter.pptx](talon-wdl-shorter.pptx) | Present the 19-slide version of the talk.
[talon-wdl.pptx](talon-wdl.pptx)                 | Present the 23-slide version of the talk.
[SPEAKER-NOTES.md](SPEAKER-NOTES.md)             | Hold the speaker notes of the 19-slide deck.
[images/](images/)                               | Keep the six pictures used on slides of both decks.

## Slide Overview
Shorter Deck | Longer Deck | Title
------------ | ----------- | ------------------------------------------------------------------------------------------------------
1            | 1           | A technology-agnostic long-read analysis<br>pipeline for transcriptome discovery and<br>quantification
2            | 2           | Pipeline flowchart
3 to 4       | 3 to 4      | Minimap2 & TranscriptClean
5            | 5           | TranscriptClean corrected SAM file
6 to 7       | 6 to 11     | TALON database
8 to 9       | 12 to 13    | TALON
10 to 13     | 14 to 17    | TALON categories
14           | 18          | TALON abundance file
15           | 19          | TALON improvements in version 5
16 to 18     | 20 to 22    | TALON challenges
19           | 23          | Thank you for your attention!

## Image Overview
Image                                                       | Description
----------------------------------------------------------- | -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
[igv-arrows.png](images/igv-arrows.png)                     | Shorter slide 17, longer slide 21. Show an IGV<br>view of chr7:22,817,843-22,818,217 with three<br>GTF tracks and red, green and black arrows.
[novelty-categories-a.png](images/novelty-categories-a.png) | Shorter slide 11, longer slide 15. Show the<br>transcript models of the Known and ISM<br>categories.
[novelty-categories-b.png](images/novelty-categories-b.png) | Shorter slide 12, longer slide 16. Show the<br>transcript models of the NIC and NNC<br>categories.
[novelty-categories-c.png](images/novelty-categories-c.png) | Shorter slide 13, longer slide 17. Show the<br>transcript models of the Genomic and<br>Antisense categories.
[novelty-categories.png](images/novelty-categories.png)     | Shorter slide 10, longer slide 14. Show the<br>annotated isoforms A and B of Gene 1 and<br>the novelty categories.
[talon-pipeline-no-qc.png](images/talon-pipeline-no-qc.png) | Shorter slides 2, 3, 6 and 8, longer slides<br>2, 3, 6 and 12. Show the flowchart from the<br>FASTQ file and the reference data through<br>Minimap2 to TALON and its database, with a<br>dashed TranscriptClean branch.

## Requirements And Usage
The folder holds no scripts. Open the decks with PowerPoint or a compatible
application and read [SPEAKER-NOTES.md](SPEAKER-NOTES.md) next to
`talon-wdl-shorter.pptx`. The slides name Minimap2, TranscriptClean and TALON,
and the notes of slide 1 call the pipeline the BioWDL TALON pipeline from
SASC.

## Notes
- `SPEAKER-NOTES.md` follows the shorter deck. The notes pages of the longer
  deck are not transcribed.
- Both decks also embed pictures that have no copy in `images/` but are
  byte-identical to files in
  [talon-wdl-pipeline/images/](../talon-wdl-pipeline/images/):
  `transcriptclean-igv.png` (slide 5 of both decks), `talon-database.png`
  (slide 7 of the shorter deck; slides 7, 8 and 10 of the longer deck),
  `talon-database-zoom-1.png` (slide 9 of the longer deck),
  `talon-database-zoom-2.png` (slide 11 of the longer deck) and
  `abundance-file.png` (slide 14 of the shorter deck; slide 18 of the longer
  deck).
- The notes of slide 17 of the shorter deck explain `igv-arrows.png`: the top
  track shows the default splice junction correction of TranscriptClean, the
  middle track a setting of 150 base pairs instead of the default of 5 and the
  bottom track the reference GTF.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.