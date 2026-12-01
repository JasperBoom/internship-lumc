# Internship LUMC notes references
This directory holds three reference documents on Centrifuge, Picard and
STAR. They are kept verbatim and carry no notice of this repository, because
they are treated as third-party material. Their authors and sources are not
recorded. Third-party materials remain subject to their own terms; see
[LICENSE.md](../../LICENSE.md).

## File Overview
File                                             | Purpose
------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------
[centrifuge-download.md](centrifuge-download.md) | List the Centrifuge database types and the<br>`Domain` and `Assembly` options for RefSeq and<br>GenBank.
[picard-metrics.md](picard-metrics.md)           | Define four Picard metrics from `RnaSeqMetrics`<br>and `HsMetrics`; give a Biostars link for<br>`CollectInsertSizeMetrics`.
[star-parameters.md](star-parameters.md)         | Describe four STAR parameters that filter<br>alignments by score and matched bases; a copy<br>of a chat message follows.

## Requirements And Usage
The documents are plain Markdown and need no tools or data. The only links to
outside sources are one Biostars link in `picard-metrics.md` and two links in
`star-parameters.md`, a STAR GitHub issue and a Google Groups thread.

## Notes
- `star-parameters.md` has two parts. The first gives the descriptions of four
  STAR parameters, the two links and a one-line suggestion to set 0.66 to 0
  and check the average mapped read length. The second, under the heading
  `Mattermost:`, is a copy of a chat message written in the first person
  about reads that STAR reports as too short. The file records neither who
  wrote the message or when, nor where the parameter descriptions came from.
- No file records where the documents were copied from or when.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.