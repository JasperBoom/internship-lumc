# Internship LUMC projects
This folder holds the files of 14 projects from the internship at the
Sequencing Analysis Support Core (SASC) of the Leiden University Medical
Center (LUMC). Twelve folders carry a project number, from 271 to 369, and two
are named after their topic: a Canu region assembly and a direct RNA
basecalling run. Most folder names also end in a name. The files do not say
what these names stand for.

Each folder README lists the files of its project, how to read the scripts and
what the files leave open.

## Project Overview
Folder                                                                                                                  | Contents
----------------------------------------------------------------------------------------------------------------------- | -----------------------------------------------------------------------------------------------
[project-271-ribosome-vered/](project-271-ribosome-vered/README.md)                                                     | Three prime UTR motif<br>searches, read counts<br>and distal to proximal<br>ratios
[project-307-rnaseq-karoly/](project-307-rnaseq-karoly/README.md)                                                       | Scripts and notes for<br>downloading data from<br>the EGA
[project-328-count-tables/](project-328-count-tables/README.md)                                                         | An R Markdown file<br>that joins samples from<br>two count tables
[project-334-nanopore-isoforms-thomaidou/](project-334-nanopore-isoforms-thomaidou/README.md)                           | Nanopore isoform<br>analysis with minimap2,<br>TALON, SQANTI3, CupCake<br>and FLAIR
[project-335-hrd-expression-correlation/](project-335-hrd-expression-correlation/README.md)                             | Pearson correlation of<br>gene expression and<br>an HRD score
[project-340-rnaseq-arens-floor/](project-340-rnaseq-arens-floor/README.md)                                             | A FASTQ header rewriting<br>script and its Slurm<br>wrapper
[project-342-drosophila-time-course/](project-342-drosophila-time-course/README.md)                                     | edgeR time-course models<br>in five R Markdown files
[project-357-glycorna-vered/](project-357-glycorna-vered/README.md)                                                     | An R Markdown file that<br>joins count tables with<br>annotation and<br>calculates FPKM and CPM
[project-365-nanopore-adenovirus-selas/](project-365-nanopore-adenovirus-selas/README.md)                               | Guppy basecalling, QC,<br>filtering, FLAIR,<br>IsoQuant and StringTie<br>for Nanopore reads
[project-367-page-dna-anne-fleur/](project-367-page-dna-anne-fleur/README.md)                                           | Peptide extraction from<br>FASTQ reads and R<br>Markdown count plots
[project-368-umi-differential-expression-anish-kanhai/](project-368-umi-differential-expression-anish-kanhai/README.md) | Download and UMI header<br>scripts, and a<br>differential expression<br>analysis
[project-369-count-annotation/](project-369-count-annotation/README.md)                                                 | Two R Markdown files:<br>count table annotation<br>and edgeR filtering
[project-canu-region-assembly-karoly/](project-canu-region-assembly-karoly/README.md)                                   | Slurm scripts for a Canu<br>region assembly
[project-direct-rna-basecalling-raquel/](project-direct-rna-basecalling-raquel/README.md)                               | Two Guppy basecalling<br>scripts for direct<br>RNA reads

## Notes
- The scripts keep the absolute HPC paths, Conda environments and Slurm
  settings they had when they were run, so they are a record of the work
  rather than commands that run in place. See [hpc.md](../docs/hpc.md).
- The folders do not hold the sequencing read sets, alignments or reference
  genomes that the scripts process. The largest data files are derived count
  and ratio tables in projects 271 and 368.
- The `references/` folders of projects 334, 365, 367 and direct RNA
  basecalling hold third-party material. Third-party materials remain subject
  to their own terms; see [LICENSE.md](../LICENSE.md).
- Known problems in the scripts are listed under Script Review in
  [TODO.md](../TODO.md), and the questions that the files do not answer under
  Open Questions.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.