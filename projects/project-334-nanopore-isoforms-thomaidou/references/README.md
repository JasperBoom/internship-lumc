# Internship LUMC projects project-334-nanopore-isoforms-thomaidou references
This folder holds three Markdown documents of project 334. They are treated as
third-party material, although `isoseq-pipeline-documentation.md` also holds
remarks of the author. The files do not state where they come from, and no
script or notebook refers to them.

`transcriptclean-documentation.md` starts with two TranscriptClean options,
the maximum indel size and the maximum distance to an annotated splice
junction (5 bp by default for both). It goes on with two TALON options, the
minimum alignment coverage and identity, and with the usage text of
`talon_filter_transcripts` in two sections marked v4.4.2 and v5.0.
`isoseq-pipeline-documentation.md` describes the IsoSeq `refine` step, which
follows `ccs` and `lima`, and the tool `trim_isoseq_polyA`. `paper-summary.md`
starts with the title of a paper, "Widespread Influence of 3'-End Structures
on Mammalian mRNA Processing and Stability", and continues with bullet points
under the headings Introduction and Results.

## File Overview
File                                                                 | Purpose
-------------------------------------------------------------------- | ----------------------------------------------------------------------------------------
[isoseq-pipeline-documentation.md](isoseq-pipeline-documentation.md) | Describe the IsoSeq `refine` step and the<br>tool `trim_isoseq_polyA`.
[paper-summary.md](paper-summary.md)                                 | Summarise a paper on 3'-end structures of<br>mammalian mRNAs in bullet points.
[transcriptclean-documentation.md](transcriptclean-documentation.md) | Describe TranscriptClean and TALON options<br>and the `talon_filter_transcripts` filter.

## Requirements And Usage
The folder holds text only and no scripts. Any Markdown viewer opens the
files.

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).
- The files carry no copyright or licence notice and no notice of this
  repository. They name no authors and give no address for the document
  itself.
- `isoseq-pipeline-documentation.md` contains the addresses of the
  `trim_isoseq_polyA` repository on GitHub and of a Wikipedia article on
  Hidden Markov models. It also holds remarks in the first person, for
  example about the code of `trim_isoseq_polyA`. Only the usage text of
  `isoseq refine` is set apart, in a code fence. The file does not mark which
  of the other parts are quoted and which are remarks of the author.
- The usage text of `talon_filter_transcripts` in the v4.4.2 section of
  `transcriptclean-documentation.md` ends in the middle of a sentence.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.