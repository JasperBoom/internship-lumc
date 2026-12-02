# Internship LUMC docs
This folder contains the documentation around the files of the Internship LUMC
repository. It explains how the shell scripts used the LUMC cluster, links to
the README of every other folder and holds a finder for the presentations, R
Markdown files and Python files, which are spread over many subfolders.

## Documentation Overview
- [HPC](HPC.md)
  - Slurm settings, GPU basecalling, Singularity images, Conda environments,
    path roots, share folders by project and script names.
- [Projects](../projects/README.md)
  - The files of 14 projects, one folder per project.
- [Presentations](../presentations/README.md)
  - Six slide decks and one workbook, with speaker notes and slide pictures.
- [Investigations](../investigations/README.md)
  - Three small investigations: a count table, HTSeq-count validation and
    TALON validation.
- [Wrappers](../wrappers/README.md)
  - Shell and Python helpers for running tools, such as BioWDL sample sheets,
    GATK, Black, reference indexing and Slurm commands.
- [Docker Images](../docker-images/README.md)
  - Ten Dockerfiles for Krona, TALON and TranscriptClean.
- [Notes](../notes/README.md)
  - An R snippet for a false discovery rate and three third-party reference
    documents.
- [Images](../img/README.md)
  - The illustration at the top of the repository README.
- [TODO](../TODO.md)
  - Duplicated files, problems in the scripts and documents, and open
    questions.

## File Finder
The presentations, R Markdown files and Python files sit in many subfolders.
These tables list them alphabetically with a short description. The link under
each file leads to the README that describes it in more detail. Several files
share a name, so the description tells them apart.

### Presentations
File                                                                                                                                                                                 | Slides  | Topic
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------- | -----------------------------------------------------------
[flair.pptx](../presentations/flair-pipeline/flair.pptx)<br>[flair-pipeline/](../presentations/flair-pipeline/README.md)                                                             | 10      | Introduction to FLAIR
[pacbio.pptx](../presentations/pacbio-ccs-demultiplexing/pacbio.pptx)<br>[pacbio-ccs-demultiplexing/](../presentations/pacbio-ccs-demultiplexing/README.md)                          | 21      | PacBio CCS generation and<br>demultiplexing
[presentation-abundance-file.xlsx](../presentations/talon-wdl-pipeline/presentation-abundance-file.xlsx)<br>[talon-wdl-pipeline/](../presentations/talon-wdl-pipeline/README.md)     | 1 sheet | Abundance table of slide 28 of the<br>29-slide deck
[talon-abundance-issue.pptx](../presentations/talon-abundance-issue/talon-abundance-issue.pptx)<br>[talon-abundance-issue/](../presentations/talon-abundance-issue/README.md)        | 13      | Validating TALON transcripts
[talon-wdl-shorter.pptx](../presentations/talon-wdl-prelude-to-sofia/talon-wdl-shorter.pptx)<br>[talon-wdl-prelude-to-sofia/](../presentations/talon-wdl-prelude-to-sofia/README.md) | 19      | Long-read analysis pipeline with<br>TALON, 19-slide version
[talon-wdl.pptx](../presentations/talon-wdl-pipeline/talon-wdl.pptx)<br>[talon-wdl-pipeline/](../presentations/talon-wdl-pipeline/README.md)                                         | 29      | Long-read analysis pipeline with<br>TALON
[talon-wdl.pptx](../presentations/talon-wdl-prelude-to-sofia/talon-wdl.pptx)<br>[talon-wdl-prelude-to-sofia/](../presentations/talon-wdl-prelude-to-sofia/README.md)                 | 23      | Long-read analysis pipeline with<br>TALON, 23-slide version

### R Markdown Files
File                                                                                                                                                                                                                                                                      | Purpose
------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------
[3-motif-prep.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/featurecount-aataaa-ccytcy-cwggyc/3-motif-prep.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                                        | Join the ten featureCounts tables by motif<br>and write the raw counts table (step 14).
[3-motif-prep.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/featurecount-aataaa-ccytcy-cwggyc-redo/3-motif-prep.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                                   | Join the ten featureCounts tables by motif<br>and write the raw counts table (step 14<br>redo).
[annotate-raw-counts.rmd](../projects/project-369-count-annotation/annotate-raw-counts/annotate-raw-counts.rmd)<br>[Project 369](../projects/project-369-count-annotation/README.md)                                                                                      | Join two count tables with a gene<br>annotation and write each one with all<br>genes and with protein-coding genes only.
[check-fold-change-manually.rmd](../projects/project-369-count-annotation/check-fold-change-manually/check-fold-change-manually.rmd)<br>[Project 369](../projects/project-369-count-annotation/README.md)                                                                 | Build an `edgeR` `DGEList` from a count table,<br>call `filterByExpr` and subset with `keep`,<br>which is never assigned.
[check-utr-lengths.rmd](../projects/project-271-ribosome-vered/manual-motif-finding/check-utr-lengths.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/manual-motif-finding/README.md)                                                                        | Compare the three prime UTR lengths in the<br>`.tbl` file with two other length tables.
[combine-annotation-and-counts.rmd](../projects/project-357-glycorna-vered/combine-annotation-and-counts.rmd)<br>[Project 357](../projects/project-357-glycorna-vered/README.md)                                                                                          | Join three HTSeq count tables with gene<br>annotation, then write raw counts, FPKM and<br>CPM tables.
[combine-count-tables.rmd](../projects/project-328-count-tables/combine-count-tables/combine-count-tables.rmd)<br>[Project 328](../projects/project-328-count-tables/README.md)                                                                                           | Combine the correctly counted samples of<br>two count tables into one CSV file.
[combine-count-tables.rmd](../projects/project-367-page-dna-anne-fleur/combine-count-tables.rmd)<br>[Project 367](../projects/project-367-page-dna-anne-fleur/README.md)                                                                                                  | Normalise, filter and combine the<br>per-sample peptide counts.
[combine-motif-counts.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/combine-motif-counts.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                                                          | Join the per-sample tables of step 15 and<br>the numbers of motifs into one table (step<br>16).
[create-frequency-plot.rmd](../projects/project-367-page-dna-anne-fleur/create-frequency-plot.rmd)<br>[Project 367](../projects/project-367-page-dna-anne-fleur/README.md)                                                                                                | Plot the frequency of peptide counts for<br>three sample groups.
[create-heatmaps.rmd](../projects/project-367-page-dna-anne-fleur/create-heatmaps.rmd)<br>[Project 367](../projects/project-367-page-dna-anne-fleur/README.md)                                                                                                            | Plot heatmaps of peptide counts for three<br>sample groups.
[filter-gtf.rmd](../projects/project-334-nanopore-isoforms-thomaidou/filter-abundance-file/filter-gtf.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                                                | Filter the TALON abundance file on read<br>counts per sample group.
[generate-count-table.rmd](../investigations/generate-count-table/generate-count-table.rmd)<br>[Investigations](../investigations/README.md)                                                                                                                              | Select samples by `F_ID`, add five BRCA1 and<br>HRDetect annotation rows and write a CSV<br>file.
[get-minimum-transcript-lengths.rmd](../projects/project-334-nanopore-isoforms-thomaidou/get-minimum-transcript-lengths/get-minimum-transcript-lengths.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                               | Find the shortest transcript per biotype in<br>the Ensembl 102 annotation.
[gprofiler.rmd](../projects/project-334-nanopore-isoforms-thomaidou/gprofiler/gprofiler.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                                                              | Run the gprofiler2 functions gconvert, gost<br>and gostplot on a list of five genes.
[gviz-package.rmd](../projects/project-334-nanopore-isoforms-thomaidou/gviz-package/gviz-package.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                                                     | Plot the TALON transcripts on chrM with<br>Gviz as an annotation track.
[novel-flair-isoforms.rmd](../projects/project-334-nanopore-isoforms-thomaidou/isolate-flair-novels/novel-flair-isoforms.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                             | Join the novel FLAIR isoforms with the<br>FLAIR read counts.
[number-to-genomic-position.rmd](../projects/project-334-nanopore-isoforms-thomaidou/ensembldb/number-to-genomic-position.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                            | Convert transcript positions to genomic<br>positions with ensembldb.
[number-to-genomic-position.rmd](../projects/project-334-nanopore-isoforms-thomaidou/genomic-features/number-to-genomic-position.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                     | Convert transcript positions to genomic<br>positions with GenomicFeatures.
[number-to-genomic-position.rmd](../projects/project-334-nanopore-isoforms-thomaidou/number-to-genomic-position/number-to-genomic-position.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                           | Convert transcript positions to genomic<br>positions with transcript starts from a<br>GTF.
[project-335-pearson.rmd](../projects/project-335-hrd-expression-correlation/project-335-pearson.rmd)<br>[Project 335](../projects/project-335-hrd-expression-correlation/README.md)                                                                                      | Calculate the Pearson correlation between<br>FPKM expression and HRD score for every<br>gene.
[recreate-nanoplot-histogram.rmd](../projects/project-334-nanopore-isoforms-thomaidou/recreate-nanoplot-histogram/recreate-nanoplot-histogram.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                        | Plot read-length densities of the cytokines<br>and control samples.
[run-dge-analysis-app.rmd](../projects/project-368-umi-differential-expression-anish-kanhai/dge/run-dge-analysis-app.rmd)<br>[Project 368](../projects/project-368-umi-differential-expression-anish-kanhai/README.md)                                                    | Start the `dgeAnalysis` app, add CPM and fold<br>change to DE tables and calculate FPKM.
[sqanti-abundance.rmd](../projects/project-334-nanopore-isoforms-thomaidou/sqanti-abundance/sqanti-abundance.rmd)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                                                         | Join SQANTI3 classification tables with<br>CupCake read counts.
[talon-validation.rmd](../investigations/talon-validation/talon-validation.rmd)<br>[Investigations](../investigations/README.md)                                                                                                                                          | Join the SQANTI2 tables by `isoform`, sort by<br>`count_fl` and write a CSV file.
[time-course-edger-default.rmd](../projects/project-342-drosophila-time-course/time-course/time-course-edger-default.rmd)<br>[Project 342](../projects/project-342-drosophila-time-course/README.md)                                                                      | Fit an edgeR time-course model to the<br>`modencodefly` counts, without F-tests.
[time-course-min-dox-treated.rmd](../projects/project-342-drosophila-time-course/time-course/time-course-min-dox-treated.rmd)<br>[Project 342](../projects/project-342-drosophila-time-course/README.md)                                                                  | Fit a time-course model with F-tests for<br>the `min_DOX` samples of `HEM-pIND-NRAS-Q61R`.
[time-course-min-dox-wt.rmd](../projects/project-342-drosophila-time-course/time-course/time-course-min-dox-wt.rmd)<br>[Project 342](../projects/project-342-drosophila-time-course/README.md)                                                                            | Fit a time-course model with F-tests for<br>the `min_DOX` samples of `HEM-pIND-NRAS-wt`.
[time-course-plus-dox-treated.rmd](../projects/project-342-drosophila-time-course/time-course/time-course-plus-dox-treated.rmd)<br>[Project 342](../projects/project-342-drosophila-time-course/README.md)                                                                | Fit a time-course model with F-tests for<br>the `plus_DOX` samples of `HEM-pIND-NRAS-Q61R`.
[time-course-plus-dox-wt.rmd](../projects/project-342-drosophila-time-course/time-course/time-course-plus-dox-wt.rmd)<br>[Project 342](../projects/project-342-drosophila-time-course/README.md)                                                                          | Fit a time-course model with F-tests for<br>the `plus_DOX` samples of `HEM-pIND-NRAS-wt`.
[transform-ratio-table.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/transform-ratio-table.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                                                        | Join the ratio, motif number and read<br>tables with the annotation and fold changes<br>(step 20).
[transform-ratio-table.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/featurecount-3-motifs-normalized/transform-ratio-table.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                       | Join the ratio, motif number and read<br>tables with the annotation, without a<br>filter.
[transform-ratio-table.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/featurecount-3-motifs-normalized-total-read-count/transform-ratio-table.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)      | Filter the ratio table with the ids file,<br>add the annotation and split it by biotype.
[transform-ratio-table.rmd](../projects/project-271-ribosome-vered/coverage-three-prime-utr/featurecount-3-motifs-normalized-total-read-count-redo/transform-ratio-table.rmd)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md) | Filter the ratio table with the ids file,<br>add the annotation and split it by biotype<br>(redo).

### Python Files
File                                                                                                                                                                                                                          | Purpose
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------
[calculate-abundance.py](../projects/project-334-nanopore-isoforms-thomaidou/cupcake/calculate-abundance.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                  | Count reads per isoform in CupCake collapse<br>results.
[calculate-abundance.py](../projects/project-334-nanopore-isoforms-thomaidou/sqanti-abundance/calculate-abundance.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                         | Count the reads per isoform in a CupCake<br>group file and write the counts to a CSV<br>file.
[calculate-ratios.py](../projects/project-271-ribosome-vered/coverage-three-prime-utr/calculate-ratios.py)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                        | Normalise the counts of ten samples and<br>calculate the distal to proximal ratios<br>(step 18).
[check-count-pairs.py](../projects/project-271-ribosome-vered/coverage-three-prime-utr/check-count-pairs.py)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                      | List the transcripts with distal and<br>proximal reads in at least three Ctrl<br>samples (step 19).
[check-motifs.py](../projects/project-271-ribosome-vered/manual-motif-finding/genomic-approach/check-motifs.py)<br>[Project 271](../projects/project-271-ribosome-vered/manual-motif-finding/README.md)                       | Convert five motifs into regular<br>expressions and print them with the FASTA<br>headers.
[check-motifs.py](../projects/project-271-ribosome-vered/manual-motif-finding/transcriptomic-approach/check-motifs.py)<br>[Project 271](../projects/project-271-ribosome-vered/manual-motif-finding/README.md)                | Search the three prime UTRs of transcripts<br>for AATAAA, CCYTCY and CWGGYC and print GTF<br>lines.
[combine-groups.py](../projects/project-271-ribosome-vered/coverage-three-prime-utr/combine-groups.py)<br>[Project 271](../projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)                            | Add up the motif counts per transcript and<br>motif group for ten samples (step 15).
[dna-to-protein.py](../projects/project-334-nanopore-isoforms-thomaidou/dna-to-protein/dna-to-protein.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                     | Translate transcript sequences into<br>proteins, starting at predefined start<br>sites.
[filter-gtf.py](../projects/project-334-nanopore-isoforms-thomaidou/filter-abundance-file/filter-gtf.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                                      | Filter a GTF file on a list of transcript<br>IDs.
[fix-headers.py](../projects/project-340-rnaseq-arens-floor/umi-tools-header-prep/fix-headers.py)<br>[Project 340](../projects/project-340-rnaseq-arens-floor/README.md)                                                      | Rewrite the headers of a gzip-compressed<br>FASTQ file and write an uncompressed file.
[fix-sample-names.py](../projects/project-335-hrd-expression-correlation/fix-sample-names.py)<br>[Project 335](../projects/project-335-hrd-expression-correlation/README.md)                                                  | Correct the sample names in an HRD score<br>table using the names in a count table.
[generate-gtf.py](../projects/project-271-ribosome-vered/manual-motif-finding/genomic-approach/generate-gtf.py)<br>[Project 271](../projects/project-271-ribosome-vered/manual-motif-finding/README.md)                       | Rewrite the lines of a GTF file in one of<br>two steps (`-o` or `-t`) and print the result.
[generate-gtf.py](../projects/project-271-ribosome-vered/manual-motif-finding/transcriptomic-approach/generate-gtf.py)<br>[Project 271](../projects/project-271-ribosome-vered/manual-motif-finding/README.md)                | Rewrite transcript names in a GTF file (`-o`)<br>or list sequence lengths in a FASTA file<br>(`-t`).
[generate-three-prime-utr-gtf.py](../projects/project-271-ribosome-vered/generate-three-prime-utr-gtf/generate-three-prime-utr-gtf.py)<br>[Project 271](../projects/project-271-ribosome-vered/README.md)                     | Create the three prime UTR GTF file from a<br>FASTA file and a length table.
[generate.py](../wrappers/biowdl-samplesheet/generate.py)<br>[Wrappers](../wrappers/README.md)                                                                                                                                | Generate a BioWDL samplesheet from an<br>md5sum listing of FASTQ files.
[gtf-to-transcripts.py](../projects/project-334-nanopore-isoforms-thomaidou/genomic-features/gtf-to-transcripts.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                           | Transform a GTF file into a transcript<br>annotation table.
[isolate-flair-novels.py](../projects/project-334-nanopore-isoforms-thomaidou/isolate-flair-novels/isolate-flair-novels.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                   | Print the transcript and gene ID<br>combinations of a FLAIR GTF file.
[number-to-genomic-position.py](../projects/project-334-nanopore-isoforms-thomaidou/number-to-genomic-position/number-to-genomic-position.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md) | Extract transcript identifiers and genomic<br>positions from a GTF annotation file and<br>write them to a CSV file.
[prep-de.py](../projects/project-365-nanopore-adenovirus-selas/references/prep-de.py)<br>[Project 365, third-party](../projects/project-365-nanopore-adenovirus-selas/references/README.md)                                   | Write gene and transcript count matrices<br>from the output of `stringtie -e`.
[process-peptides.py](../projects/project-367-page-dna-anne-fleur/process-peptides.py)<br>[Project 367](../projects/project-367-page-dna-anne-fleur/README.md)                                                                | Extract and translate the 21-nucleotide<br>peptide area of FASTQ reads.
[process-xml.py](../projects/project-307-rnaseq-karoly/ega-download/process-xml.py)<br>[Project 307](../projects/project-307-rnaseq-karoly/README.md)                                                                         | Print the unencrypted checksum and file<br>name of every `FILE` element in a directory<br>of XML files.
[validate-cupcake.py](../projects/project-334-nanopore-isoforms-thomaidou/validate-cupcake/validate-cupcake.py)<br>[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)                               | Print the lines of a FASTA headers file to<br>the screen.

The file `prep-de.py` is third-party material in a `references/` folder.
Third-party materials remain subject to their own terms; see
[LICENSE.md](../LICENSE.md).

## Environment And Paths
The files are a record of the work, not an installable application. The
folders do not hold the sequencing read sets, alignments or reference genomes
that the scripts process, nor the Conda environments they used. The largest
data files are derived count and ratio tables in projects 271 and 368.

The scripts keep the absolute paths, Conda environments and Slurm settings
they had when they were run, such as the SASC share under `/exports/sasc/` and
a home directory. Check the paths, the Slurm resource requests, the log files
and the output locations before submitting a job, and do not run a script
unchanged merely to check its syntax. [HPC.md](HPC.md) lists these settings.
Its Script Names section explains why some calls between scripts do not match
the file names in the repository.

## Development Commands
Run these commands from the repository root:
```bash
make help
make black
make list-containers
make list-images
make list-volumes
make list-networks
make clean-pycache
```

The root [Makefile](../Makefile) includes the shared
[Makefile.common](../Makefile.common). The tracked [.env](../.env) symlink
points to [.env-dev](../.env-dev), which contains the formatter image
settings.

The `black` target requires Apptainer and access to the configured container
image. It formats the Python files with a 79-character line length and the
shared `py38` formatting target; that setting is not a declaration of runtime
compatibility. The [pyproject.toml](../pyproject.toml) leaves the third-party
files in the `references/` folders as they are. The `list-*` targets require
Docker, and `clean-pycache` removes every `__pycache__` folder.

These commands do not execute the analysis pipelines. Running the pipelines
requires their project-specific data and software.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.