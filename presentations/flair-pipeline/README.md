# Internship LUMC presentations flair-pipeline
This folder holds a deck of 10 slides that introduces FLAIR (Full-Length
Alternative Isoform analysis of RNA). The slides list the six FLAIR modules,
show example output of the collapse and quantify steps, compare the
`--stringent` parameter (all supporting reads must be full length) with the
default setting and report 942 novel isoforms that are all single exon.

The title slide names Jasper Boom, Biomedical Data Sciences (SASC) and Leiden.
The document properties of `flair.pptx` record `Boom, J. (MOLEPI)` as creator,
2020-11-17 as creation date and 2021-05-19 as last modification date. All ten
slides have notes. The notes of slide 1 say that issues with the TALON
pipeline have no short-term solution, which is why FLAIR is being tested.

## File And Folder Overview
File                                 | Purpose
------------------------------------ | ----------------------------------------------------
[flair.pptx](flair.pptx)             | Present the FLAIR introduction (10 slides).
[speaker-notes.md](speaker-notes.md) | Hold the speaker notes of all ten slides.
[images/](images/)                   | Keep the four pictures used on slides 4, 5, 6 and 8.
[results/](results/)                 | Keep three Markdown summaries and four read lists.

## Slide Overview
Slide  | Title
------ | --------------------------------------------------------------------------
1      | Introduction to FLAIR (Full-Length<br>Alternative Isoform analysis of RNA)
2      | FLAIR Modules
3      | Pipeline Flowchart
4      | FLAIR Collapse - GTF File
5      | FLAIR Collapse - Read Mapping
6      | FLAIR Quantify - Count Table
7 to 8 | Interesting Parameter: "--stringent"
9      | Novel isoforms
10     | Thank you for your attention!

## Results Overview
File                                                                           | Purpose
------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------
[example-transcript-read-counts.md](results/example-transcript-read-counts.md) | Compare default and stringent read counts<br>of two example transcripts.
[isoform-statistics.md](results/isoform-statistics.md)                         | Compare isoform totals and read assignments<br>per sample for the stringent and default<br>settings.
[novel-isoforms.md](results/novel-isoforms.md)                                 | Describe the most abundant novel isoforms<br>and one unusual read assignment.

## Read List Overview
File                                                                                                                                                                                                         | Purpose
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -----------------------------------------------------------------------------------
[enst00000196061-ensg00000083444-regular.txt](results/enst00000196061-ensg00000083444-regular.txt)<br>[enst00000196061-ensg00000083444-stringent.txt](results/enst00000196061-ensg00000083444-stringent.txt) | List read identifiers for<br>ENST00000196061_ENSG00000083444<br>with both settings.
[enst00000216237-ensg00000100395-regular.txt](results/enst00000216237-ensg00000100395-regular.txt)<br>[enst00000216237-ensg00000100395-stringent.txt](results/enst00000216237-ensg00000100395-stringent.txt) | List read identifiers for<br>ENST00000216237_ENSG00000100395<br>with both settings.

## Image Overview
Image                                                               | Description
------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------
[collapse-gtf.png](images/collapse-gtf.png)                         | Slide 4. Show lines of the FLAIR collapse<br>GTF file with transcript and exon records.
[collapse-read-map.png](images/collapse-read-map.png)               | Slide 5. Show isoform names, each followed by<br>a comma-separated list of read identifiers.
[igv-stringent-vs-default.png](images/igv-stringent-vs-default.png) | Slide 8. Show an IGV view of the reads of one<br>sample above the stringent (top) and default<br>(bottom) collapse tracks.
[quantify-table.png](images/quantify-table.png)                     | Slide 6. Show the count table with one column<br>per sample (six samples).

## Requirements And Usage
The folder holds no scripts. Open `flair.pptx` with PowerPoint or a compatible
application and read [speaker-notes.md](speaker-notes.md) next to it. The
slides name FLAIR and its minimap2 wrapper, mention TranscriptClean from the
TALON pipeline as a counterpart of the CORRECT module and show a
`bedtools intersect` command on slide 9 that compares `flair_isoforms.gtf`
with `Homo_sapiens.GRCh38.102.gtf`.

## Notes
- The read lists use `regular` for the default setting, as stated in
  `example-transcript-read-counts.md`.
- Slide 7 and `isoform-statistics.md` give the same read assignment numbers
  for the first two samples under swapped labels (MON3618 and MON3619). The
  files do not record which labelling is correct.
- The flowchart on slide 3 has no copy in `images/`.
- The speaker notes and `results/isoform-statistics.md` name project 334 as
  the source of the six samples; see
  [project-334-nanopore-isoforms-thomaidou/](../../projects/project-334-nanopore-isoforms-thomaidou/README.md).
- Known problems with the read counts and read lists in `results/` are listed
  under Documentation Review in [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.