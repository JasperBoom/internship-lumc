# Internship LUMC projects project-367-page-dna-anne-fleur references
This folder holds third-party material that is kept verbatim: an overview
document of the experiment and two Perl scripts. The overview describes a
biopanning in mice with a phage display peptide library, the PCR and
sequencing of the phage DNA, the analysis steps still to do and the primers
of 23 samples. The Perl scripts translate reads of 21 nucleotides into
peptides and add up counts per peptide.

The overview document is titled Overview. Its section "Already carried out
steps" covers the biopanning, in which 21 tissues of interest were taken,
the phage DNA insert `(NNK)7 GGT GGA GGT` with K being G or T, the PCR with
barcoded primers and the paired-end sequencing of 23 libraries on an
Illumina NovaSeq6000: 21 tissues, an amplified library and a naive library.
Its section "Next steps" lists the steps that need to be included in the
script, from the quality control of the reads to a top 1000 list per sample.
The last page holds the table "Primers per sample".

## File Overview
File                                                                           | Purpose
------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------
[count-translations-sub-cys.pl](count-translations-sub-cys.pl)                 | Sum the counts per amino acid sequence<br>and sort them from high to low.
[dna-fa2aa-pattern-cys.pl](dna-fa2aa-pattern-cys.pl)                           | Translate the first 21 nucleotides of<br>FASTA reads that continue with GGTGGA.
[overview-and-action-points-2-new.docx](overview-and-action-points-2-new.docx) | Describe the phage display experiment,<br>the sequencing, the primers and the<br>analysis steps still to do.

## Requirements And Usage
Both Perl scripts start with `#!/usr/bin/perl`. `dna-fa2aa-pattern-cys.pl`
uses `strict` and `warnings`; `count-translations-sub-cys.pl` loads no
modules. The overview document is a Word document.

`count-translations-sub-cys.pl` takes an input file and an output file as
positional arguments:

```bash
perl count-translations-sub-cys.pl <input> <output>
```

In the input, every line that contains `>` is a header whose second field,
split on `_`, is a count. Every other line is an amino acid string. The
script adds the count of the preceding header to the total of that string
and writes each string with its total, separated by a tab, from the highest
to the lowest total. The comment at the top of the script shows the header
`>GCCGAAACTGTTGAAAGTTGT_34621_2AA_FWD` followed by the line `AETVESC`.

`dna-fa2aa-pattern-cys.pl` reads a FASTA file and is called like this:

```bash
perl dna-fa2aa-pattern-cys.pl -i <input> -o <output> -s <stop> -r
```

The options are:

- `-i`: the input file in FASTA format (required).
- `-o`: the output file (default `default.2aa`).
- `-s`: the stop codon character (default `-`).
- `-r`: also translate the reversed sequence.
- `-w`: suppress the errors about invalid codons.

The script keeps the sequence lines in which `GGTGGA` follows the first 21
nucleotides, translates those 21 nucleotides and writes the header with
`_2AA_FWD` appended, followed by the peptide. TAG is translated into Q and
TAA and TGA into the stop character. With `-r` the reversed string is
translated as well, under the header with `_2AA_REV` appended. The numbers
of matching and non-matching lines go to standard error. Without options the
script prints a usage text that starts with the warning
`#WARN:EDITED FOR GGTGGA AFTER BP21!`.

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).
- The header and the usage text of `dna-fa2aa-pattern-cys.pl` name M. van
  Galen, and the header gives May 2009 as the last edit. The text of
  `count-translations-sub-cys.pl` and of the overview document names no
  author or date.
- The pattern `GGTGGA` is the first part of the insert end `GGT GGA GGT` in
  the overview document and of the end sequence `GGTGGAGGT` in
  [sample-and-sequence-notes.md](../sample-and-sequence-notes.md). Like
  [process-peptides.py](../process-peptides.py), `dna-fa2aa-pattern-cys.pl`
  works on 21 nucleotides and translates TAG into Q.
- `dna-fa2aa-pattern-cys.pl` appends `_2AA_FWD` to its headers, the suffix
  that the example header in `count-translations-sub-cys.pl` carries.
- The overview says that the barcodes of the samples are in its primer
  table. Read as a reverse complement, the barcode in the reverse primer of
  sample 1 of that table is the barcode in the file name of
  [sample-024.sh](../scripts/sample-024.sh), and the other samples follow
  in order: sample 22 (AMP. L.) matches `sample-045.sh` and sample 23
  (NAIVE L.) matches `sample-046.sh` in [scripts/](../scripts/README.md).
  [combine-count-tables.rmd](../combine-count-tables.rmd) labels sample 45
  naive and sample 46 amplified, the opposite order.
- The overview plans to exclude peptides with a frequency count higher than
  15 when AL-NL, with AL the amplified and NL the naive library, and to make
  a top 1000 list per sample. It adds that the count is still to be
  determined and that the formula might change.
  [combine-count-tables.rmd](../combine-count-tables.rmd) removes the
  peptides with a normalised count above 2.34 in sample 45 and keeps the top
  10000 peptides per sample.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.