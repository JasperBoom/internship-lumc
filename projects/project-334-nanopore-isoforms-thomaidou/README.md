# Internship LUMC projects project-334-nanopore-isoforms-thomaidou
This folder holds the scripts, R Markdown notebooks and small data files of
project 334, an analysis of Nanopore long-read RNA sequencing data of six
samples (KOE4641 to KOE4644, MON3618 and MON3619). The files cover the
alignment with minimap2, the identification of transcripts with TALON, the
quality control with SQANTI3, read counts per isoform from CupCake, novel
isoforms from FLAIR, the filtering of the TALON abundance file and the
translation of transcripts into proteins.

The folder name carries the topic `nanopore-isoforms` and the name Thomaidou,
which also appears in the HPC project folder
`/exports/sasc/project-334-Thomaidou/`. The files do not describe the
research question. [methods-text.md](text-for-paper/methods-text.md) is a
draft of the methods text with open questions marked. The slides in
[flair-pipeline](../../presentations/flair-pipeline/README.md) introduce FLAIR
and use the six samples of this project.

## Folder Overview
Folder                                                                      | Purpose And Files
--------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
[cupcake/](cupcake/)                                                        | Count reads per isoform in CupCake collapse<br>results.<br>[calculate-abundance.py](cupcake/calculate-abundance.py)<br>[run-cupcake-all-abundance.sh](cupcake/run-cupcake-all-abundance.sh)<br>[run-python.sh](cupcake/run-python.sh)
[dna-to-protein/](dna-to-protein/)                                          | Get transcript sequences with gffread and<br>translate them from predefined start sites.<br>[dna-to-protein.py](dna-to-protein/dna-to-protein.py)<br>[gffread.sh](dna-to-protein/gffread.sh)<br>[run-python.sh](dna-to-protein/run-python.sh)
[ensembldb/](ensembldb/)                                                    | Convert transcript positions to genomic<br>positions with ensembldb.<br>[number-to-genomic-position.rmd](ensembldb/number-to-genomic-position.rmd)
[fastq-manipulation/](fastq-manipulation/)                                  | Convert FASTA files to single-line FASTA<br>and to FASTQ with fake quality lines.<br>[multi-line-to-single-line.sh](fastq-manipulation/multi-line-to-single-line.sh)<br>[fake-quality-lines.sh](fastq-manipulation/fake-quality-lines.sh)
[filter-abundance-file/](filter-abundance-file/)                            | Filter the TALON abundance file on read<br>counts and a GTF on the kept transcripts.<br>[filter-gtf.rmd](filter-abundance-file/filter-gtf.rmd)<br>[filter-gtf.py](filter-abundance-file/filter-gtf.py)<br>[filter-gtf-py.sh](filter-abundance-file/filter-gtf-py.sh)
[genomic-features/](genomic-features/)                                      | Convert transcript positions to genomic<br>positions with GenomicFeatures.<br>[gtf-to-transcripts.py](genomic-features/gtf-to-transcripts.py)<br>[run-python.sh](genomic-features/run-python.sh)<br>[number-to-genomic-position.rmd](genomic-features/number-to-genomic-position.rmd)
[get-minimum-transcript-lengths/](get-minimum-transcript-lengths/)          | Find the shortest transcript per biotype in<br>the Ensembl 102 annotation.<br>[get-minimum-transcript-lengths.rmd](get-minimum-transcript-lengths/get-minimum-transcript-lengths.rmd)
[gprofiler/](gprofiler/)                                                    | Run the gprofiler2 functions gconvert, gost<br>and gostplot on a list of five genes.<br>[gprofiler.rmd](gprofiler/gprofiler.rmd)
[gviz-package/](gviz-package/)                                              | Plot the TALON transcripts on chrM with Gviz<br>as an annotation track.<br>[gviz-package.rmd](gviz-package/gviz-package.rmd)
[isolate-flair-novels/](isolate-flair-novels/)                              | List the novel isoforms of a FLAIR GTF and<br>join them with the FLAIR read counts.<br>[isolate-flair-novels.py](isolate-flair-novels/isolate-flair-novels.py)<br>[isolate-flair-novels.sh](isolate-flair-novels/isolate-flair-novels.sh)<br>[novel-flair-isoforms.rmd](isolate-flair-novels/novel-flair-isoforms.rmd)<br>[novel-isoforms.tsv](isolate-flair-novels/novel-isoforms.tsv)<br>[novel-isoforms-with-counts.csv](isolate-flair-novels/novel-isoforms-with-counts.csv)
[number-to-genomic-position/](number-to-genomic-position/)                  | Convert transcript positions to genomic<br>positions with transcript starts from a GTF.<br>[number-to-genomic-position.py](number-to-genomic-position/number-to-genomic-position.py)<br>[run-python.sh](number-to-genomic-position/run-python.sh)<br>[number-to-genomic-position.rmd](number-to-genomic-position/number-to-genomic-position.rmd)
[pipeline-nanopore-ref-isoforms/](pipeline-nanopore-ref-isoforms/README.md) | Run the Oxford Nanopore reference isoforms<br>pipeline for KOE4641 (two third-party files).<br>[config.yml](pipeline-nanopore-ref-isoforms/config.yml)<br>[env.yml](pipeline-nanopore-ref-isoforms/env.yml)<br>[run-pipeline.sh](pipeline-nanopore-ref-isoforms/run-pipeline.sh)
[psmb9-and-hlac/](psmb9-and-hlac/README.md)                                 | Extract the sequences of two novel TALON<br>transcripts, PSMB9 and HLA-C, with gffread.<br>11 files, listed in the folder README.<br>[psmb9-and-hlac.sh](psmb9-and-hlac/psmb9-and-hlac.sh)
[recreate-nanoplot-histogram/](recreate-nanoplot-histogram/)                | Plot read-length densities of the cytokines<br>and control samples.<br>[recreate-nanoplot-histogram.rmd](recreate-nanoplot-histogram/recreate-nanoplot-histogram.rmd)<br>[example-plot-1.png](recreate-nanoplot-histogram/example-plot-1.png)<br>[example-plot-2.png](recreate-nanoplot-histogram/example-plot-2.png)
[references/](references/README.md)                                         | Keep three documents, treated as<br>third-party material, on TranscriptClean,<br>TALON, IsoSeq and 3'-end structures.<br>[isoseq-pipeline-documentation.md](references/isoseq-pipeline-documentation.md)<br>[paper-summary.md](references/paper-summary.md)<br>[transcriptclean-documentation.md](references/transcriptclean-documentation.md)
[run-minimap/](run-minimap/)                                                | Align the KOE4641 reads with minimap2 and<br>process the alignment with samtools.<br>[run-minimap2.sh](run-minimap/run-minimap2.sh)
[run-sqanti/](run-sqanti/)                                                  | Run SQANTI3 quality control on the<br>collapsed GFF of KOE4641.<br>[run-sqanti.sh](run-sqanti/run-sqanti.sh)
[run-talon/](run-talon/)                                                    | Run TALON in four steps as templates:<br>database, run, abundance file and GTF file.<br>[create-database.sh](run-talon/create-database.sh)<br>[run-talon.sh](run-talon/run-talon.sh)<br>[get-abundance-file.sh](run-talon/get-abundance-file.sh)<br>[get-gtf-file.sh](run-talon/get-gtf-file.sh)
[sqanti-abundance/](sqanti-abundance/)                                      | Join SQANTI3 classification tables with<br>CupCake read counts.<br>[calculate-abundance.py](sqanti-abundance/calculate-abundance.py)<br>[run-python.sh](sqanti-abundance/run-python.sh)<br>[sqanti-abundance.rmd](sqanti-abundance/sqanti-abundance.rmd)
[text-for-paper/](text-for-paper/)                                          | Draft the methods section of the paper, with<br>the open questions marked.<br>[methods-text.md](text-for-paper/methods-text.md)
[validate-cupcake/](validate-cupcake/)                                      | Extract the reads of three isoforms from<br>the MON3619 alignment into SAM and BAM<br>files.<br>[create-sam-file.sh](validate-cupcake/create-sam-file.sh)<br>[sam-to-bam.sh](validate-cupcake/sam-to-bam.sh)<br>[validate-cupcake.py](validate-cupcake/validate-cupcake.py)

## Sample Overview
Group     | Samples
--------- | -------------------------
Cytokines | KOE4641, KOE4642, MON3618
Control   | KOE4643, KOE4644, MON3619

`filter-gtf.rmd` and `recreate-nanoplot-histogram.rmd` name the two groups and
their samples, and the column names of `novel-isoforms-with-counts.csv` give
the same grouping. The CupCake scripts and `sqanti-abundance.rmd` also use
`MON3619_CHR11` and `MON3619_CHR11_Filtered`, which the files do not
describe.

## Order Of The Work
The steps follow the input and output names in the scripts where those match.
The order is partly inferred. Step 4 reads `KOE4641.collapsed.gff`, a CupCake
collapse output, although the CupCake scripts of step 5 only count the
results, and the FLAIR step shares no file name with the other steps. The
files do not record when each step ran. The commands that produce the CupCake
collapse results and the FLAIR commands are not in the folder.

1. Reads. The scripts work with PASS reads, such as `KOE4641_PASS.fastq`,
   and the draft methods text starts from nanopore PASSED FASTQ files. The
   reads are not in the folder. The draft methods text leaves the sequencing
   section, with the basecalling, as an open question for Flip and says that
   the author does not know whether Guppy or possibly Metrichor was used.
   [recreate-nanoplot-histogram/](recreate-nanoplot-histogram/) plots the
   read-length densities of the six samples from NanoPlot data tables. The
   two PNG files show the plots of the cytokines and the control samples.
2. Alignment. [run-minimap/](run-minimap/) aligns the reads of KOE4641 to
   `Homo_sapiens.GRCh38.dna.primary_assembly.fa` with minimap2 2.17 and then
   converts, sorts and indexes the alignment with samtools 1.11. Both tools
   run in Singularity containers. The draft methods text names the SASC
   BioWDL pipeline TALON-WDL for the alignment, the TranscriptClean 2.0.2
   correction and the TALON 4.4.2 run. That pipeline is not in the folder.
3. TALON. [run-talon/](run-talon/) holds four Slurm templates with the
   placeholder `sample_name`. They create the database from
   `gencode.v33.annotation.gtf`, run TALON, write the abundance file and
   write the GTF file of the observed transcripts.
4. SQANTI3. [run-sqanti/](run-sqanti/) runs `sqanti3_qc.py` on
   `KOE4641.collapsed.gff` with the annotation `Homo_sapiens.GRCh38.102.gtf`
   and the genome `Homo_sapiens.GRCh38.dna.primary_assembly.fa`, with
   minimap2 as the aligner.
5. CupCake. [cupcake/](cupcake/) counts the reads per isoform in the CupCake
   collapse results of the six samples.
   [sqanti-abundance/](sqanti-abundance/) holds a second version of the
   counting script and joins the SQANTI3 classification tables with the
   counts. [validate-cupcake/](validate-cupcake/) cuts the reads of three
   isoforms out of the MON3619 alignment into SAM and BAM files. The notes
   in `sam-to-bam.sh` list the three as the isoforms with the highest
   abundance: PB.2331.1, PB.1553.1 and PB.3258.1. The docstring of
   `validate-cupcake.py` says that it is meant for checking the CupCake
   merging, but the script only prints the lines of a FASTA headers file.
6. FLAIR novel isoforms. [isolate-flair-novels/](isolate-flair-novels/)
   lists the isoforms in the FLAIR file `novel.gtf` and joins them with the
   FLAIR counts of the six samples. `novel-isoforms.tsv` lists 942 isoforms,
   the same number of novel isoforms that the slides in
   [flair-pipeline](../../presentations/flair-pipeline/README.md) report.
7. Filtering. [filter-abundance-file/](filter-abundance-file/) filters the
   TALON abundance file in two workflows. The first keeps the transcripts
   with an ID that starts with `TALON`, a group sum of at least 3 and counts
   in at least 2 of the 3 samples of the cytokines or the control group. The
   second keeps transcripts of at least 30 bp with a group average of at
   least 10 reads in the cytokines or the control group and removes those
   with the novelty category ISM. `filter-gtf.py` filters a GTF on the
   transcript IDs of a CSV file.
8. Protein translation. [dna-to-protein/](dna-to-protein/) extracts the
   transcript sequences of `TALON_Transcript_Filtered.gtf` with gffread, and
   `dna-to-protein.py` translates them from predefined start sites, once for
   a control table and once for a cytokines table.
   [number-to-genomic-position/](number-to-genomic-position/),
   [genomic-features/](genomic-features/) and [ensembldb/](ensembldb/) are
   three variants of one job: they convert the P-site positions of
   Supplementary Tables 2 and 5, given as a transcript ID and a position,
   into genomic positions. For Table 5, the first two read
   `read_threshold_10_talon.sorted.gtf`, a name that matches the 10-read
   workflow of the filtering step. The `ensembldb/` notebook handles Table 2
   only, and its notes say that it cannot be used for TALON IDs.

The files do not show where the folders `fastq-manipulation/`,
`get-minimum-transcript-lengths/`, `gprofiler/`, `gviz-package/`,
`psmb9-and-hlac/` (two novel TALON transcripts) and `references/` belong in
this order. The scripts in `fastq-manipulation/` work on the data folder
`src/21_centrifuge_virome_h+v+c_sars_cov_2/data` in the HPC project folder,
which no other script in the project uses.

The slides in
[talon-abundance-issue](../../presentations/talon-abundance-issue/README.md)
place `pipeline-nanopore-ref-isoforms/` after the SQANTI3 and CupCake tests.
Slide 10 names the Nanopore ref isoforms pipeline, a Snakemake pipeline from
Oxford Nanopore that uses minimap2 and StringTie, and its notes say that the
novel transcript was not detected with it either. No other file in the
project refers to the output of the pipeline run in
`pipeline-nanopore-ref-isoforms/`.

## Requirements And Usage
The scripts need tools and data that are not in this repository:

- minimap2 2.17 and samtools 1.11 run as Singularity containers in
  `run-minimap2.sh`. The scripts in `run-talon/` call TALON by name.
  `run-sqanti.sh` and `run-cupcake-all-abundance.sh` call SQANTI3 and
  cDNA_Cupcake under `/exports/sasc/project-334-Thomaidou/src/34_sqanti3/`.
  `gffread.sh` uses gffread 0.11.8 and `run-pipeline.sh` uses Snakemake with
  Conda.
- Six of the eight Python scripts need Python 3 and pandas.
  `dna-to-protein.py` also needs Biopython and imports `Bio.Alphabet`, which
  Biopython 1.78 and later no longer include. `isolate-flair-novels.py` and
  `validate-cupcake.py` use the standard library only.
- Eight of the ten R Markdown notebooks load `data.table` and `tidyverse`.
  The other packages are `gdata` and `gprofiler2` in `gprofiler/`;
  `BiocManager`, `GenomicFeatures`, `rtracklayer` and `BSgenome` in
  `genomic-features/`;
  `ensembldb`, `AnnotationHub` and `EnsDb.Hsapiens.v86` in `ensembldb/`; and
  `Gviz`, `GenomicRanges`, `GenomicFeatures`, `ggplot2`, `ggpubr`, `dplyr`,
  `httr`, `rvest` and `xml2` in `gviz-package/`.
- The reads, alignments, TALON abundance files, genome FASTA files and the
  full annotation files are not in the folder. The scripts read them from
  `/exports/sasc/project-334-Thomaidou/`, from local `/home/jboom/` paths or,
  in several scripts and notebooks, by file name from the working directory.
  `gprofiler.rmd` also reads `T24_T4_vs_EV_shiny_analysis_deg.csv` and
  `Cancer_pathways_gene_signature.xlsx`, which are not in the folder either.

Eleven of the 21 shell scripts set Slurm options with `#SBATCH`. The other 10
have none, and nine of them use local `/home/jboom/` paths. The scripts keep
the absolute HPC paths, Conda environments and Slurm settings they had when
they were run, so they are a record of the work rather than commands that run
in place. See [hpc.md](../../docs/hpc.md).

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../LICENSE.md). The files `config.yml` and `env.yml` in
  [pipeline-nanopore-ref-isoforms/](pipeline-nanopore-ref-isoforms/README.md)
  are adapted from files of the Oxford Nanopore pipeline. The three files in
  [references/](references/README.md) are treated as third-party material.
- Known problems in these scripts are listed under Script Review in
  [TODO.md](../../TODO.md). Differences between the draft methods text and
  `filter-gtf.rmd` are listed there under Documentation Review.
- Some shell scripts call Python scripts by names with underscores, while the
  files here use hyphens. See Script Names in [hpc.md](../../docs/hpc.md).
- The scripts use different annotation releases. `run-talon/` and the draft
  methods text use GENCODE v33. `run-sqanti/` and
  `pipeline-nanopore-ref-isoforms/` use `Homo_sapiens.GRCh38.102.gtf`, and
  `get-minimum-transcript-lengths/` reads an Ensembl 102 table. The genomic
  position scripts use release 99: `number-to-genomic-position/` reads
  `Homo_sapiens.GRCh38.99.gtf` and `genomic-features/` reads
  `Homo_sapiens.GRCh38.99.with.chr.gtf`. `ensembldb/` uses
  `EnsDb.Hsapiens.v86`. The files do not explain the differences.
- All three notebooks that convert positions write
  `Supplementary_Table_2_psites_transcriptome.csv`. For Table 5,
  `number-to-genomic-position/` writes
  `Supplementary_Table_5_psites_nanopore.csv` and `genomic-features/` writes
  `Supplementary_Table_5_psites_transcriptome.csv`. The files do not say
  which variant gave the tables that were used.
- `create-sam-file.sh` in `validate-cupcake/` sets `readHeaders` and
  `filteredSam` three times, once per isoform. When the script runs as it
  is, only the last pair, for PB.3258.1, takes effect.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.