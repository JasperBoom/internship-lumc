# Internship LUMC presentations
This folder holds six slide decks and one workbook from the internship at the
Sequencing Analysis Support Core (SASC) of the Leiden University Medical
Center (LUMC). The five subfolders cover four topics: an introduction to
FLAIR, the validation of TALON transcripts, the generation and demultiplexing
of PacBio CCS reads and a long-read analysis pipeline of Minimap2,
TranscriptClean and TALON. The pipeline is covered by a 29-slide deck in one
subfolder and by a 19-slide and a 23-slide deck in another.

Each subfolder README lists the slide titles of its deck and describes every
picture in its `images/` folder. Four subfolders also hold a
`speaker-notes.md` with the speaker notes of the slides.

## Presentation Overview
Deck                                                                                    | Slides  | Created<br>Modified      | Topic
--------------------------------------------------------------------------------------- | ------- | ------------------------ | --------------------------------------------------------------
[flair.pptx](flair-pipeline/flair.pptx)                                                 | 10      | 2020-11-17<br>2021-05-19 | Introduction to FLAIR
[pacbio.pptx](pacbio-ccs-demultiplexing/pacbio.pptx)                                    | 21      | 2020-02-03<br>2020-02-05 | PacBio CCS generation<br>and demultiplexing
[talon-abundance-issue.pptx](talon-abundance-issue/talon-abundance-issue.pptx)          | 13      | 2020-11-17<br>2021-02-17 | Validating TALON<br>transcripts
[talon-wdl.pptx](talon-wdl-pipeline/talon-wdl.pptx)                                     | 29      | 2019-08-29<br>2020-11-17 | Long-read analysis<br>pipeline with TALON
[presentation-abundance-file.xlsx](talon-wdl-pipeline/presentation-abundance-file.xlsx) | 1 sheet | 2019-09-02<br>2019-09-03 | Abundance table of<br>slide 28 of the<br>29-slide deck
[talon-wdl-shorter.pptx](talon-wdl-prelude-to-sofia/talon-wdl-shorter.pptx)             | 19      | 2020-11-17<br>2020-11-18 | Long-read analysis<br>pipeline with TALON,<br>19-slide version
[talon-wdl.pptx](talon-wdl-prelude-to-sofia/talon-wdl.pptx)                             | 23      | 2020-11-17<br>2020-11-17 | Long-read analysis<br>pipeline with TALON,<br>23-slide version

## Folder Overview
Folder                                                              | Purpose
------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------
[flair-pipeline/](flair-pipeline/README.md)                         | Hold the FLAIR deck, its speaker notes and<br>images, and a `results/` folder with three<br>Markdown files and four read lists.
[pacbio-ccs-demultiplexing/](pacbio-ccs-demultiplexing/README.md)   | Hold the PacBio deck, its speaker notes and<br>images, and a `references/` folder with a<br>third-party PacBio BAM specification.
[talon-abundance-issue/](talon-abundance-issue/README.md)           | Hold the deck on validating TALON<br>transcripts, its speaker notes and images.
[talon-wdl-pipeline/](talon-wdl-pipeline/README.md)                 | Hold the 29-slide TALON pipeline deck, the<br>abundance workbook and the images. The<br>folder has no speaker notes.
[talon-wdl-prelude-to-sofia/](talon-wdl-prelude-to-sofia/README.md) | Hold a shorter and a longer version of the<br>TALON pipeline deck, with speaker notes and<br>images.

## Requirements And Usage
The folder holds no scripts. Open the `.pptx` decks with PowerPoint or a
compatible application, `presentation-abundance-file.xlsx` with a spreadsheet
application and the `speaker-notes.md` files with a Markdown viewer.

## Notes
- Each `speaker-notes.md` sits next to its deck and follows the notes pages
  of its slides. The folder `talon-wdl-pipeline/` has none, although its deck
  has notes on slides 1 to 28. The notes in `talon-wdl-prelude-to-sofia/`
  follow the 19-slide deck. Where they differ from the notes pages, the
  differences are listed under Documentation Review in [TODO.md](../TODO.md).
- The dates in the Presentation Overview are the creation and last
  modification dates from the document properties of each file.
- The files `pacbio.jpg`, `sqanti2.jpg` and `nanopore-sequencing.gif` in
  [talon-wdl-pipeline/images/](talon-wdl-pipeline/images/) appear to be
  third-party images. The README of that folder lists the sources that the
  slides cite. The folder
  [pacbio-ccs-demultiplexing/references/](pacbio-ccs-demultiplexing/references/README.md)
  holds a third-party PacBio document. Third-party materials remain subject
  to their own terms; see [LICENSE.md](../LICENSE.md).
- Known problems in these talks are listed under Documentation Review (the
  read counts in `flair-pipeline/`) and Duplicated Files (the file
  `talon-diagram-b.png`) in [TODO.md](../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.