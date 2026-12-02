# Internship LUMC
<img src="./img/internship-lumc.png"
     alt="Windmill and tulips beside a laptop showing isoform tracks"
     width="300">

This repository contains scripts, analyses, presentations, and supporting
documents created during my internship at the Sequencing Analysis Support Core
(SASC) of the Leiden University Medical Center (LUMC).

The internship ran from June 2019 to August 2021 and focused on the analysis
of sequencing data. During this period, I worked on shell scripts for the LUMC
HPC cluster, R Markdown analyses, Python utilities, presentations, small
investigations, helpers that wrap tools, and Docker images.

The files come from assignments I worked on. Each of 14 projects has its own
folder. The projects cover RNA-seq count tables and differential expression
with edgeR, the analysis of Nanopore long-read RNA sequencing data, data
downloads from the European Genome-phenome Archive, UMI processing, three
prime UTR motif searches, a peptide analysis, and a Canu region assembly. The
other files are presentations that I gave, small investigations of a single
tool or data set, and helpers that make it easy to run a tool.

This work reflects a learning-oriented process of applied bioinformatics,
from running tools on a compute cluster to analysing and presenting the
results. I keep the files as a record of that work and for future reference.

## Repository Overview
Folder                                      | Contents
------------------------------------------- | -----------------------------------------------------------------------------------------------------------------------------------
[projects/](projects/README.md)             | The files of 14 projects, one folder per project.
[presentations/](presentations/README.md)   | Six slide decks and one workbook, with speaker notes and<br>slide pictures.
[investigations/](investigations/README.md) | Three small investigations: a count table, HTSeq-count<br>validation and TALON validation.
[wrappers/](wrappers/README.md)             | Shell and Python helpers for running tools, such as BioWDL<br>sample sheets, GATK, Black, reference indexing and Slurm<br>commands.
[docker-images/](docker-images/README.md)   | Ten Dockerfiles for Krona, TALON and TranscriptClean.
[notes/](notes/README.md)                   | An R snippet for a false discovery rate and three<br>third-party reference documents.
[docs/](docs/README.md)                     | Notes on the HPC environment and a finder for the<br>presentations, R Markdown files and Python files.
[img/](img/README.md)                       | The illustration at the top of this README.

Each folder README lists its files and explains how to read them. The READMEs
describe what the files contain; they do not vouch for the results of the
analyses. Known problems and open questions are listed in
[TODO.md](TODO.md).

## Sources And Third-Party Material
The scripts keep the absolute HPC paths, Conda environments, and Slurm
settings of the original runs, so they document the work rather than run
unchanged elsewhere. [docs/HPC.md](docs/HPC.md) summarises them. Some projects
keep small input, count, and result tables next to their scripts. Large
sequencing data files, such as reads and alignments, are not part of the
repository.

Several folders hold third-party material that is kept as it was found:

- The `references/` folders in `notes/`, in
  `presentations/pacbio-ccs-demultiplexing/`, and in the projects 334, 365,
  367, and direct RNA basecalling.
- The adapted `config.yml` and `env.yml` of the Oxford Nanopore pipeline in
  project 334.
- The EGA run metadata `example.xml` in project 307.
- The images `pacbio.jpg`, `sqanti2.jpg`, and `nanopore-sequencing.gif` in
  the TALON WDL presentation, which appear to be third-party.
- The software that the Docker images install.

Third-party materials remain subject to their own terms; see
[LICENSE.md](LICENSE.md).

## Table Of Contents
- [CHANGELOG.md](CHANGELOG.md)
- [LICENSE.md](LICENSE.md)
- [TODO.md](TODO.md)
- docker-images/
  - [README.md](docker-images/README.md)
- docs/
  - [README.md](docs/README.md)
  - [HPC.md](docs/HPC.md)
- img/
  - [README.md](img/README.md)
- investigations/
  - [README.md](investigations/README.md)
- notes/
  - [README.md](notes/README.md)
  - [FDR-R-CODE.md](notes/FDR-R-CODE.md)
  - references/
    - [README.md](notes/references/README.md)
    - [CENTRIFUGE-DOWNLOAD.md](notes/references/CENTRIFUGE-DOWNLOAD.md)
    - [PICARD-METRICS.md](notes/references/PICARD-METRICS.md)
    - [STAR-PARAMETERS.md](notes/references/STAR-PARAMETERS.md)
- presentations/
  - [README.md](presentations/README.md)
  - flair-pipeline/
    - [README.md](presentations/flair-pipeline/README.md)
    - [SPEAKER-NOTES.md](presentations/flair-pipeline/SPEAKER-NOTES.md)
    - results/
      - [EXAMPLE-TRANSCRIPT-READ-COUNTS.md](presentations/flair-pipeline/results/EXAMPLE-TRANSCRIPT-READ-COUNTS.md)
      - [ISOFORM-STATISTICS.md](presentations/flair-pipeline/results/ISOFORM-STATISTICS.md)
      - [NOVEL-ISOFORMS.md](presentations/flair-pipeline/results/NOVEL-ISOFORMS.md)
  - pacbio-ccs-demultiplexing/
    - [README.md](presentations/pacbio-ccs-demultiplexing/README.md)
    - [SPEAKER-NOTES.md](presentations/pacbio-ccs-demultiplexing/SPEAKER-NOTES.md)
    - references/
      - [README.md](presentations/pacbio-ccs-demultiplexing/references/README.md)
      - [BAM-FORMAT-SPECIFICATION.md](presentations/pacbio-ccs-demultiplexing/references/BAM-FORMAT-SPECIFICATION.md)
  - talon-abundance-issue/
    - [README.md](presentations/talon-abundance-issue/README.md)
    - [SPEAKER-NOTES.md](presentations/talon-abundance-issue/SPEAKER-NOTES.md)
  - talon-wdl-pipeline/
    - [README.md](presentations/talon-wdl-pipeline/README.md)
  - talon-wdl-prelude-to-sofia/
    - [README.md](presentations/talon-wdl-prelude-to-sofia/README.md)
    - [SPEAKER-NOTES.md](presentations/talon-wdl-prelude-to-sofia/SPEAKER-NOTES.md)
- projects/
  - [README.md](projects/README.md)
  - project-271-ribosome-vered/
    - [README.md](projects/project-271-ribosome-vered/README.md)
    - [MATERIAL-AND-METHODS.md](projects/project-271-ribosome-vered/MATERIAL-AND-METHODS.md)
    - coverage-three-prime-utr/
      - [README.md](projects/project-271-ribosome-vered/coverage-three-prime-utr/README.md)
    - manual-motif-finding/
      - [README.md](projects/project-271-ribosome-vered/manual-motif-finding/README.md)
  - project-307-rnaseq-karoly/
    - [README.md](projects/project-307-rnaseq-karoly/README.md)
  - project-328-count-tables/
    - [README.md](projects/project-328-count-tables/README.md)
  - project-334-nanopore-isoforms-thomaidou/
    - [README.md](projects/project-334-nanopore-isoforms-thomaidou/README.md)
    - pipeline-nanopore-ref-isoforms/
      - [README.md](projects/project-334-nanopore-isoforms-thomaidou/pipeline-nanopore-ref-isoforms/README.md)
    - psmb9-and-hlac/
      - [README.md](projects/project-334-nanopore-isoforms-thomaidou/psmb9-and-hlac/README.md)
    - references/
      - [README.md](projects/project-334-nanopore-isoforms-thomaidou/references/README.md)
      - [ISOSEQ-PIPELINE-DOCUMENTATION.md](projects/project-334-nanopore-isoforms-thomaidou/references/ISOSEQ-PIPELINE-DOCUMENTATION.md)
      - [PAPER-SUMMARY.md](projects/project-334-nanopore-isoforms-thomaidou/references/PAPER-SUMMARY.md)
      - [TRANSCRIPTCLEAN-DOCUMENTATION.md](projects/project-334-nanopore-isoforms-thomaidou/references/TRANSCRIPTCLEAN-DOCUMENTATION.md)
    - text-for-paper/
      - [METHODS-TEXT.md](projects/project-334-nanopore-isoforms-thomaidou/text-for-paper/METHODS-TEXT.md)
  - project-335-hrd-expression-correlation/
    - [README.md](projects/project-335-hrd-expression-correlation/README.md)
  - project-340-rnaseq-arens-floor/
    - [README.md](projects/project-340-rnaseq-arens-floor/README.md)
  - project-342-drosophila-time-course/
    - [README.md](projects/project-342-drosophila-time-course/README.md)
  - project-357-glycorna-vered/
    - [README.md](projects/project-357-glycorna-vered/README.md)
  - project-365-nanopore-adenovirus-selas/
    - [README.md](projects/project-365-nanopore-adenovirus-selas/README.md)
    - flair/
      - [README.md](projects/project-365-nanopore-adenovirus-selas/flair/README.md)
    - qc/
      - [README.md](projects/project-365-nanopore-adenovirus-selas/qc/README.md)
    - references/
      - [README.md](projects/project-365-nanopore-adenovirus-selas/references/README.md)
    - stringtie/
      - [README.md](projects/project-365-nanopore-adenovirus-selas/stringtie/README.md)
  - project-367-page-dna-anne-fleur/
    - [README.md](projects/project-367-page-dna-anne-fleur/README.md)
    - [SAMPLE-AND-SEQUENCE-NOTES.md](projects/project-367-page-dna-anne-fleur/SAMPLE-AND-SEQUENCE-NOTES.md)
    - references/
      - [README.md](projects/project-367-page-dna-anne-fleur/references/README.md)
    - scripts/
      - [README.md](projects/project-367-page-dna-anne-fleur/scripts/README.md)
  - project-368-umi-differential-expression-anish-kanhai/
    - [README.md](projects/project-368-umi-differential-expression-anish-kanhai/README.md)
  - project-369-count-annotation/
    - [README.md](projects/project-369-count-annotation/README.md)
  - project-canu-region-assembly-karoly/
    - [README.md](projects/project-canu-region-assembly-karoly/README.md)
  - project-direct-rna-basecalling-raquel/
    - [README.md](projects/project-direct-rna-basecalling-raquel/README.md)
    - references/
      - [README.md](projects/project-direct-rna-basecalling-raquel/references/README.md)
      - [GUPPY-DOCUMENTATION.md](projects/project-direct-rna-basecalling-raquel/references/GUPPY-DOCUMENTATION.md)
- wrappers/
  - [README.md](wrappers/README.md)

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.