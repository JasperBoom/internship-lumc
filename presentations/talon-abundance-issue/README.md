# Internship LUMC presentations talon-abundance-issue
This folder holds a deck of 13 slides titled "Validating TALON transcripts".
The slides describe six Nanopore samples and the filters that reduce 578992
TALON transcripts to 12800, then follow one monoexonic novel transcript
(TALONT000499153) in front of the insulin gene (ENSG00000254647, INS). TALON
reports an abundance above 100 reads for it in almost all samples, but no read
matches the transcript from start to end. The slides go on to the TALON
arguments `--5p` and `--3p`, the alternative tools SQANTI3 (with CupCake) and
the Nanopore ref isoforms pipeline, the validation steps by Sofia and the
current state.

The title slide names Jasper Boom, Biomedical Data Sciences (SASC) and Leiden.
The document properties of `talon-abundance-issue.pptx` record
`Boom, J. (MOLEPI)` as creator, 2020-11-17 as creation date and 2021-02-17 as
last modification date. Slides 1 to 12 have notes; the closing slide 13 has
none.

## File And Folder Overview
File                                                     | Purpose
-------------------------------------------------------- | -------------------------------------------------------------
[talon-abundance-issue.pptx](talon-abundance-issue.pptx) | Present the 13-slide talk on validating<br>TALON transcripts.
[speaker-notes.md](speaker-notes.md)                     | Hold the speaker notes of slides 1 to 12.
[images/](images/)                                       | Keep the eight screenshots used on slides 3<br>to 9 and 11.

## Slide Overview
Slide   | Title
------- | ------------------------------------
1       | Validating TALON transcripts
2       | Nanopore data
3 to 4  | Interesting transcript
5 to 6  | Transcript and abundance in question
7       | Abundance still in question
8       | Discussions with TALON devs
9 to 10 | Alternatives to TALON
11      | Validation steps by Sofia
12      | Current state
13      | Thank you for your attention!

## Image Overview
Image                                                             | Description
----------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------
[abundance-question.png](images/abundance-question.png)           | Slides 5 and 7. Show an IGV view of the reads<br>assigned to the novel transcript in one<br>sample, above the INS-IGF2 and INS tracks.
[arguments-talon.png](images/arguments-talon.png)                 | Slide 8. Show the TALON help text for the<br>`--5p` and `--3p` options (defaults 500 and<br>300 bp).
[cupcake-behaviour.png](images/cupcake-behaviour.png)             | Slide 9. Show an IGV view of reads above the<br>RPS21, PB.2331.1 and PB.2331.4 tracks, with<br>red arrows.
[high-expression-insulin.png](images/high-expression-insulin.png) | Slide 4. Show IGV coverage and reads at the<br>annotated insulin gene above the INS-IGF2<br>and INS transcript tracks.
[interesting-transcript.png](images/interesting-transcript.png)   | Slide 3. Show IGV gene-model tracks of INS-IGF2<br>and INS transcripts with a single-exon<br>transcript.
[primer-test-transcript.png](images/primer-test-transcript.png)   | Slide 11. Show an IGV view of INS-IGF2 tracks<br>with two short blocks and an arrow labelled<br>PRIMERS between them.
[transcript-end.png](images/transcript-end.png)                   | Slide 6. Show an IGV close-up of read end<br>positions above the INS-IGF2 track; the slide<br>labels it END.
[transcript-start.png](images/transcript-start.png)               | Slide 6. Show an IGV close-up of read start<br>positions above the INS-IGF2 track; the slide<br>labels it START.

## Requirements And Usage
The folder holds no scripts. Open `talon-abundance-issue.pptx` with PowerPoint
or a compatible application and read [speaker-notes.md](speaker-notes.md) next
to it. The slides name TALON with its `--5p` and `--3p` arguments, the SQANTI3
pipeline with CupCake, the Nanopore `pipeline-nanopore-ref-isoforms` Snakemake
pipeline (minimap2 and StringTie) and qPCR and Sanger sequencing as laboratory
steps. Seven of the eight images in `images/` show IGV views; the eighth shows
TALON help text.

## Notes
- The introduction of `speaker-notes.md` names project 334 as the project with
  this transcript; see
  [project-334-nanopore-isoforms-thomaidou/](../../projects/project-334-nanopore-isoforms-thomaidou/README.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.