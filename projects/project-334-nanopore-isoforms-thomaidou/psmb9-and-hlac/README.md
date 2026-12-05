# Internship LUMC projects project-334-nanopore-isoforms-thomaidou psmb9-and-hlac
This folder looks at two transcripts that TALON labelled as novel:
`TALONT000709680` of the gene PSMB9 (chr6:32854192-32859585, plus strand,
five exons) and `TALONT000700063` of the gene HLA-C (chr6:31268749-31270422,
minus strand, four exons). Both transcripts carry `transcript_status "NOVEL"`
and `NIC_transcript "TRUE"`.

`psmb9-and-hlac.sh` runs `gffread` twice. The first call reads
`special-transcripts.gtf`, which holds the two transcripts with their exons,
and writes their sequences to a FASTA file that is not in the folder. The
second call reads `psmb9-and-hlac.gtf`, which holds one line for each of the
two novel regions, and writes their sequences to
`novel-regions-transcripts-arnaud.fa`. The file `transcripts.fa` holds four
sequences, the two transcripts and the two novel regions; the files do not say
how it was made. The comments in the script name one novel TALON exon per
transcript, at chr6:32854192-32856205 for PSMB9 and at chr6:31269966-31270422
for HLA-C. They also list the annotated exons that are used to calculate the
novel region of each exon and the subtractions that give the lengths. Two IGV
screenshots show the two loci.

`meeting-with-arnaud.gtf` holds seven novel TALON transcripts of six genes:
TAP1 (two transcripts), PSME2, IRF1, HLA-C, WARS1 and PSMB9. The script does
not read this file. All 11 lines of `special-transcripts.gtf` also occur in
it.

## File Overview
File                                                                       | Purpose
-------------------------------------------------------------------------- | -------------------------------------------------------------------------------------
[psmb9-and-hlac.sh](psmb9-and-hlac.sh)                                     | Run gffread twice, for the two transcripts<br>and for the two novel regions.
[special-transcripts.gtf](special-transcripts.gtf)                         | List the two transcripts and their exons<br>(11 lines) for the first gffread call.
[meeting-with-arnaud.gtf](meeting-with-arnaud.gtf)                         | List seven novel TALON transcripts of six<br>genes with their exons (60 lines).
[psmb9-and-hlac.gtf](psmb9-and-hlac.gtf)                                   | Define the two novel regions as transcript<br>lines for the second gffread call.
[psmb9-and-hlac.sorted.gtf](psmb9-and-hlac.sorted.gtf)                     | Hold the two lines of `psmb9-and-hlac.gtf`<br>in position order.
[transcripts.fa](transcripts.fa)                                           | Hold four sequences: the two transcripts<br>and the two novel regions.
[novel-regions-transcripts-arnaud.fa](novel-regions-transcripts-arnaud.fa) | Hold the two novel region sequences that<br>the second gffread call writes.
[psmb9.png](psmb9.png)                                                     | Show an IGV view around PSMB9<br>(chr6:32,850,696-32,863,078, 12 kb).
[hla-c.png](hla-c.png)                                                     | Show an IGV view around the novel HLA-C<br>exon (chr6:31,269,929-31,270,527, 597 bp).

## Index Overview
File                                                                                                                 | Purpose
-------------------------------------------------------------------------------------------------------------------- | --------------------------------------------
[homo-sapiens.grch38.dna.primary-assembly.modified.fa.fai](homo-sapiens.grch38.dna.primary-assembly.modified.fa.fai) | Index 194 sequences<br>of the genome FASTA.
[psmb9-and-hlac.sorted.gtf.idx](psmb9-and-hlac.sorted.gtf.idx)                                                       | Index the sorted GTF<br>file in binary form.

## Requirements And Usage
The script needs `gffread` and a genome FASTA, which it passes with `-g`.
Neither `gffread` nor the FASTA is in the folder. The FASTA is a GRCh38
primary assembly with `modified` in its name; the files do not say what was
modified. The folder holds only its index. The index lists 194 sequences with
a `chr` prefix, for example `chr6`, `chrMT` and `chrKI270728.1`, and
3,099,750,718 bases in total.

The script keeps the absolute paths it had when it was run, so it is a record
of the work rather than a command that runs in place. It calls its GTF and
FASTA files by names with underscores, where the folder uses hyphens. See
[HPC.md](../../../docs/HPC.md). The paths are local ones under `/home/jboom/`,
and the script has no Slurm settings.

## Notes
- The PSMB9 line of `psmb9-and-hlac.gtf` and `psmb9-and-hlac.sorted.gtf` has
  an extra TAB between `transcript_status "NOVEL";` and `transcript_name`, so
  the line has 10 TAB-separated fields instead of 9. In
  `novel-regions-transcripts-arnaud.fa` the PSMB9 header ends at
  `transcript_status=NOVEL`, while the HLA-C header lists all attributes.
- The comments in `psmb9-and-hlac.sh` subtract the start from the end, so the
  lengths they give are one less than the lengths of the FASTA records: 1808
  against 1809 nt for the PSMB9 region and 125 against 126 nt for the HLA-C
  region.
- The source column of `psmb9-and-hlac.gtf` and `psmb9-and-hlac.sorted.gtf`
  says `JASPER`. The other two GTF files use the sources `TALON`, `HAVANA`
  and `ENSEMBL`.
- `psmb9.png` shows tracks of all six samples (KOE4641 to KOE4644, MON3618
  and MON3619), a gene track with TAP1 and PSMB9, a GTF track and the GENCODE
  v33 annotation. `hla-c.png` shows tracks of four samples (KOE4641, KOE4643,
  MON3618 and MON3619) with the same kinds of annotation tracks.
- The file names `meeting-with-arnaud.gtf` and
  `novel-regions-transcripts-arnaud.fa` carry the name Arnaud. The files do
  not say what the meeting covered.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.