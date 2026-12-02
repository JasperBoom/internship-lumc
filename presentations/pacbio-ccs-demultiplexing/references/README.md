# Internship LUMC presentations pacbio-ccs-demultiplexing references
This folder holds `BAM-FORMAT-SPECIFICATION.md`, the PacBio BAM format
specification, and the three images that it links. The document is third-party
material. It is titled "BAM format specification for PacBio:" and describes
version 3.0.4 of the specification, whose BAM files carry the tag `pb:3.0.4`
in the `@HD` header.

The text covers the 0-based coordinate conventions, the terms query and
aligned query (qStart, qEnd, aStart and aEnd, with qStart and qEnd stored in
the `qs` and `qe` tags), the read name (QNAME) convention for subreads and CCS
reads, the CIGAR conventions, the BAM file name and sorting conventions, base
quality values, the subread local context (`cx` bit mask) and barcode analysis
(`bc` and `bq` tags).

## File And Folder Overview
File                                                       | Purpose
---------------------------------------------------------- | ------------------------------------------------
[BAM-FORMAT-SPECIFICATION.md](BAM-FORMAT-SPECIFICATION.md) | Document the PacBio BAM format<br>(third-party).
[images/](images/)                                         | Keep the three images that the document links.

## Image Overview
Image                                         | Description
--------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------
[context-flags.png](images/context-flags.png) | Show the enum LocalContextFlags with the<br>six flag values of the subread cx tag, from<br>ADAPTER_BEFORE=1 to REVERSE_PASS=32.
[file-naming.png](images/file-naming.png)     | Show a table of BAM file name templates for<br>zmws, subreads, scraps, ccs, aligned subreads<br>and aligned ccs files.
[q-coordinates.png](images/q-coordinates.png) | Show a diagram of qStart, qEnd, aStart, aEnd,<br>tStart and tEnd on the ZMW read, the query<br>and the reference.

## Requirements And Usage
Open `BAM-FORMAT-SPECIFICATION.md` in a Markdown viewer; it loads the three
images from `images/`. Nothing in this folder runs.

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).
- The document ends with a list of three sources: two pages of
  pacbiofileformats.readthedocs.io (BAM and Primer) and an article on
  genengnews.com.
- Eight sections of the document have a heading but no text: file-level
  headers, per-read tags, per-read-base tags, scrap reads, examples for
  subreads, the mapper contract, soft-clipping and kinetics pulse features.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.