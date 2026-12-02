# Internship LUMC presentations talon-wdl-pipeline
This folder holds a deck of 29 slides titled "A technology-agnostic long-read
analysis pipeline for transcriptome discovery and quantification [TALON]" and
a workbook with the abundance table of slide 28. The slides compare PacBio
(SMRT) and Oxford Nanopore sequencing and their error rates, show the pipeline
flowchart of Minimap2, TranscriptClean and TALON with added QC steps for FASTQ
files, read alignments and the TALON output, describe the TALON database and
its description categories and end with an example abundance file.

The title slide names Jasper Boom, Leon Mei, Biomedical Data Sciences
MolEpi-SASC and Leiden. The document properties of `talon-wdl.pptx` record
`Jasper Boom` as creator, 2019-08-29 as creation date and 2020-11-17 as last
modification date. The notes pages of slides 1 to 28 hold text; the notes page
of slide 29 is empty. The folder holds no `SPEAKER-NOTES.md`.

`presentation-abundance-file.xlsx` has one sheet, "Sheet1", with a header row
and 14 data rows (columns `gene_ID` to `RNA_137_ONT`). Its document properties
record `Boom, J. (MOLEPI)` as creator, 2019-09-02 as creation date and
2019-09-03 as last modification date. Its rows match the table in
`images/abundance-file.png`, which slide 28 shows.

## File And Folder Overview
File                                                                 | Purpose
-------------------------------------------------------------------- | ---------------------------------------------------------------------------
[talon-wdl.pptx](talon-wdl.pptx)                                     | Present the 29-slide talk on the TALON<br>pipeline.
[presentation-abundance-file.xlsx](presentation-abundance-file.xlsx) | Keep the abundance table of slide 28 as<br>a workbook (one sheet, 14 rows).
[images/](images/)                                                   | Keep 22 images; 18 match pictures<br>embedded in the deck.

## Slide Overview
Slide    | Title
-------- | --------------------------------------------------------------------------------------------------------------
1        | A technology-agnostic long-read analysis<br>pipeline for transcriptome discovery and<br>quantification [TALON]
2        | Pacific Biosciences (SMRT) sequencing
3        | Oxford Nanopore sequencing
4        | Sequencing error rates
5        | Pipeline flowchart
6 to 8   | Add long-read FASTQ QC steps
9 to 10  | Minimap2 & TranscriptClean
11       | TranscriptClean corrected SAM file
12 to 13 | Add long-read alignment QC step
14 to 19 | TALON database
20 to 21 | TALON
22 to 25 | TALON description categories
26 to 27 | Add post TALON QC step
28       | TALON abundance file
29       | Thank you for your attention!

## Image Overview
Image                                                                                             | Description
------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------
[abundance-file.png](images/abundance-file.png)                                                   | Slide 28. Show the 14 rows of the<br>abundance table that the workbook<br>also holds.
[baseline-known-ism.png](images/baseline-known-ism.png)                                           | Slide 23. Show Gene 1, isoforms 1<br>and 2 and the Known and ISM<br>models.
[baseline.png](images/baseline.png)                                                               | Slides 24 and 25. Show Gene 1 with<br>isoforms 1 and 2 only.
[genomic-antisense.png](images/genomic-antisense.png)                                             | Slide 25. Show the Genomic and<br>Antisense transcript models.
[histogram-read-length.png](images/histogram-read-length.png)                                     | Slide 7. Show a NanoPlot histogram<br>of read length vs number of reads<br>with an N50 line.
[igv-arrows.png](images/igv-arrows.png)                                                           | Show an IGV view of<br>chr7:22,817,843-22,818,217 with<br>red, green and black arrows.
[nanopore-sequencing.gif](images/nanopore-sequencing.gif)                                         | Slide 3. Show an animation of DNA<br>moving through a nanopore, with a<br>signal trace. Appears to be a<br>third-party image.
[nic-nnc.png](images/nic-nnc.png)                                                                 | Slide 24. Show the NIC and NNC<br>transcript models.
[pacbio.jpg](images/pacbio.jpg)                                                                   | Slide 2. Show a two-panel figure:<br>a zero-mode waveguide (A) and<br>nucleotide incorporation pulses<br>(B). Appears to be a third-party<br>image.
[percent-identity-vs-aligned-read-length.png](images/percent-identity-vs-aligned-read-length.png) | Slide 13. Show a joint plot of<br>aligned read length vs identity<br>percentage.
[sqanti2-b.png](images/sqanti2-b.png)                                                             | Slide 27. Show a boxplot of<br>transcript length by category<br>(panel B).
[sqanti2-e.png](images/sqanti2-e.png)                                                             | Slide 27. Show stacked bars of the<br>share of mono- and multi-exon<br>transcripts of novel (n=636) and<br>annotated (n=15,469) genes<br>(panel E).
[sqanti2.jpg](images/sqanti2.jpg)                                                                 | Show a six-panel figure, panels A<br>to F. Appears to be a third-party<br>image.
[talon-database-zoom-1.png](images/talon-database-zoom-1.png)                                     | Slide 17. Show a crop of the<br>diagram with the location,<br>vertex, edge and edge_type<br>tables.
[talon-database-zoom-2.png](images/talon-database-zoom-2.png)                                     | Slide 19. Show a crop of the<br>diagram with the transcripts,<br>transcript_annotations,<br>abundance, dataset and observed<br>tables.
[talon-database.png](images/talon-database.png)                                                   | Slides 15, 16 and 18. Show a<br>diagram of the 14 tables of the<br>TALON database.
[talon-diagram-a.png](images/talon-diagram-a.png)                                                 | Show panel a) of a TALON figure:<br>workflow from PacBio and ONT reads<br>through Minimap2, TranscriptClean<br>and TALON to the outputs.
[talon-diagram-b.png](images/talon-diagram-b.png)                                                 | Slide 22. Show panel b) of a TALON<br>figure with the categories Known,<br>ISM, NIC, NNC, Genomic and<br>Antisense.
[talon-diagram.png](images/talon-diagram.png)                                                     | Show panels a) and b) of a TALON<br>figure in one picture.
[talon-flowchart.png](images/talon-flowchart.png)                                                 | Slides 5, 6, 9, 12, 20 and 26.<br>Show the pipeline flowchart from<br>FASTQ file to TALON database,<br>with three QC note boxes.
[transcriptclean-igv.png](images/transcriptclean-igv.png)                                         | Slide 11. Show an IGV comparison<br>of the TranscriptClean output<br>(top) and the Minimap2 output<br>(bottom).
[weighted-histogram-read-length.png](images/weighted-histogram-read-length.png)                   | Slide 8. Show a NanoPlot histogram<br>of read length vs number of bases<br>with an N50 line.

## Requirements And Usage
The folder holds no scripts. Open `talon-wdl.pptx` with PowerPoint or a
compatible application and `presentation-abundance-file.xlsx` with a
spreadsheet application. The slides name Minimap2, TranscriptClean, TALON,
NanoPlot with PacBio SMRTlink as counterpart (slides 7, 8 and 13), IGV
(slide 11) and SQANTI (slide 27). The notes of slide 14 say that the pipeline
is centred around a SQLite database.

## Notes
- The files `pacbio.jpg`, `sqanti2.jpg` and `nanopore-sequencing.gif` appear
  to be third-party images. Third-party materials remain subject to their own
  terms; see [LICENSE.md](../../LICENSE.md).
- Slide 2 cites Eid J et al. (Science, 2009), slides 3 and 4 give addresses
  on nanoporetech.com (slide 4 also on pacb.com), slides 22 to 25 cite
  Wyman D et al. (bioRxiv, 2019) and slide 27 cites Tardaguila M et al.
  (Genome Research, 2018). The notes of slide 27 say that its images were
  collected from a paper that describes the SQANTI pipeline.
- Slides 5, 6, 9, 12, 14, 20 and 26 say "Generated with draw.io". The picture
  on slide 14 has no copy in `images/`.
- No picture embedded in `talon-wdl.pptx` is byte-identical to
  `igv-arrows.png`, `sqanti2.jpg`, `talon-diagram-a.png` or
  `talon-diagram.png`.
- `talon-flowchart.png` lacks the last 8 bytes of the PNG end chunk and its
  `mxGraphModel` text chunk fails the CRC check. The image data are complete.
  The deck embeds the identical file.
- The decks in
  [talon-wdl-prelude-to-sofia/](../talon-wdl-prelude-to-sofia/README.md)
  embed byte-identical copies of `transcriptclean-igv.png`,
  `talon-database.png`, `talon-database-zoom-1.png`,
  `talon-database-zoom-2.png` and `abundance-file.png`.
- The file `talon-diagram-b.png` is byte-identical to the file of the same name
  in [pacbio-ccs-demultiplexing/images/](../pacbio-ccs-demultiplexing/images/).
  The duplicate is listed under Duplicated Files in [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.