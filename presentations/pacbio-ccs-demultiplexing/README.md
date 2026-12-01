# Internship LUMC presentations pacbio-ccs-demultiplexing
This folder holds a deck of 21 slides titled "PacBio Circular Consensus
Sequence generation & demultiplexing [CCS & LIMA]". The slides explain the raw
PacBio output files (subreads and scraps), the generation of circular
consensus sequence (CCS) reads, the demultiplexing of the CCS reads into four
samples with LIMA and early TALON results for large T transcripts. Slides 19
to 21 are titled "Extra".

The title slide names Jasper Boom, Biomedical Data Sciences MolEpi-SASC and
Leiden. The document properties of `pacbio.pptx` record `Boom, J. (MOLEPI)` as
creator, 2020-02-03 as creation date and 2020-02-05 as last modification date.
The notes pages of slides 1 to 17 hold text; those of slides 18 to 21 are
empty. The notes of slide 1 say that the data come from a project by Jurriën
Prins regarding the viral large T antigen.

## File And Folder Overview
File                                 | Purpose
------------------------------------ | -------------------------------------------------------------------------------
[pacbio.pptx](pacbio.pptx)           | Present the 21-slide talk on CCS generation and LIMA<br>demultiplexing.
[speaker-notes.md](speaker-notes.md) | Hold the speaker notes of slides 1 to 18.
[images/](images/)                   | Keep the twelve images used on slides 2 to 8, 10, 12,<br>15 to 17 and 19 to 21.
[references/](references/README.md)  | Keep a third-party PacBio BAM format document and<br>its images.

## Slide Overview
Slide    | Title
-------- | ------------------------------------------------------------------------------
1        | PacBio Circular Consensus Sequence<br>generation & demultiplexing [CCS & LIMA]
2        | Subreads & Scraps
3        | Subreads - Read header
4        | Subreads - Zero Mode Waveguide tag
5        | Subreads - queryStart & queryEnd tags
6        | Subreads - np tag
7        | Subreads - starting number of reads
8 to 9   | CCS
10       | CCS - number of reads
11       | LIMA - demultiplexing
12       | LIMA - barcodes
13       | LIMA - read counts
14       | LIMA
15       | Large T transcripts
16       | TALON categories
17       | TALON analysis
18       | Thank you for your attention!
19 to 21 | Extra

## Image Overview
Image                                                                           | Description
------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------
[barcode-overview.png](images/barcode-overview.png)                             | Slide 21. Show a LIMA barcode diagram with<br>orientation examples and a table of<br>library and lima terms.
[barcoding-schemes.png](images/barcoding-schemes.png)                           | Slide 20. Show four numbered diagrams of<br>barcoding schemes.
[ccs-barcodes-prins4.png](images/ccs-barcodes-prins4.png)                       | Slide 12. Show sequence text with the<br>barcode of sample Prins4_n4_2_1<br>highlighted at the read ends.
[ccs-sequence-length.png](images/ccs-sequence-length.png)                       | Slide 10. Show the length distribution of<br>the CCS reads as a line plot.
[ccs-workflow.png](images/ccs-workflow.png)                                     | Slide 19. Show the SMRTbell loop, subreads<br>and the HiFi consensus read.
[ccs.png](images/ccs.png)                                                       | Slide 8. Show a CCS BAM record, with a<br>read name ending in /ccs and its tags,<br>and the start of a second record.
[subreads-sequence-length-march.png](images/subreads-sequence-length-march.png) | Slide 7. Show the length distribution of<br>the March subreads as a line plot.
[subreads.png](images/subreads.png)                                             | Slides 2 to 6. Show a subread BAM record<br>with its read name and tags, and the start<br>of a second record.
[talon-diagram-b.png](images/talon-diagram-b.png)                               | Slide 16. Show panel b) of a TALON figure<br>with the categories Known, ISM, NIC,<br>NNC, Genomic and Antisense.
[talon-results-zoom.png](images/talon-results-zoom.png)                         | Slide 17. Show a close-up of the first six<br>rows of the TALON results table.
[talon-results.png](images/talon-results.png)                                   | Slide 17. Show a spreadsheet of a TALON<br>abundance table with Large_T,<br>agnoproteinVP231 and Large_T2 rows.
[viral-transcripts.png](images/viral-transcripts.png)                           | Slide 15. Show an IGV view of LC029411<br>with the LC029411_splicing.gtf<br>transcript track.

## Requirements And Usage
The folder holds no scripts. Open `pacbio.pptx` with PowerPoint or a compatible
application and read [speaker-notes.md](speaker-notes.md) next to it. The
slides name CCS, LIMA and the TALON pipeline. The notes of slide 7 say that
CCS ran with its default settings except for the read quality setting, which
was set to 0.9.

## Notes
- The notes page of slide 18 is empty in the deck, while `speaker-notes.md`
  has a "Slide 18" section that holds the closing words only.
- The file `talon-diagram-b.png` is byte-identical to the file of the same name
  in [talon-wdl-pipeline/images/](../talon-wdl-pipeline/images/). The
  duplicate is listed under Duplicated Files in [TODO.md](../../TODO.md).
- [references/](references/README.md) holds a third-party PacBio document.
  Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.