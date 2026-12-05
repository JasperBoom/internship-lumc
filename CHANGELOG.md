# Internship LUMC CHANGELOG
## [Unreleased]
### Development build
#### Added
- Add an original cartoon illustration to the root README.
- Add READMEs for the projects, presentations, investigations, wrappers,
  Docker images and notes. Each lists its files with their purpose.
- Add documentation for the HPC environment, covering the Slurm settings,
  container images, Conda environments and path roots, and a finder for the
  presentations, R Markdown files and Python scripts.
- Add a TODO file with the open decisions, the duplicated files, the problems
  found while reviewing the scripts and the documents that disagree with the
  files they describe.
- Add Makefile helpers, a development environment file and a
  `.env` link to it.

#### Changed
- Reorganise the repository by purpose and sort the previously unsorted
  external project folders into the same layout. The main moves are:
  - The numbered project folders, `canu/`, `cupcake/`, `ega_download/`,
    `fastq_manipulation/`, `nanopore_basecalling/`, `pearson_correlation/`,
    `recreate_nanoplot_histogram/` and `umi_tools_header_prep/` to
    `projects/`.
  - `nanopore/flair/`, `nanopore/talon/` and `pacbio/` to `presentations/`.
  - `generate_count_table/`, `htseq_count_validation/` and the TALON
    validation to `investigations/`.
  - `biowdl_samplesheet/`, `gatk/`, `python/`, `reference_indexing/` and
    `slurm_commands/` to `wrappers/`.
  - `docker_images/` to `docker-images/`.
  - `text/` to `notes/`.
  - Third-party documentation and helper scripts to `references/` folders
    beside the files that use them.
- Name each project folder after its project number, topic and, where known,
  the collaborator, for example
  `projects/project-334-nanopore-isoforms-thomaidou/`.
- Rename all folders and files to lowercase words separated by hyphens, for
  example `FDR_R_code.md` to `FDR-R-CODE.md`. Keep conventional names such as
  `Dockerfile`, `README.md` and `LICENSE.md`.
- Remove 138 duplicate files that existed elsewhere in the repository. Seven
  presentation and spreadsheet copies differed only in embedded Office
  metadata, and one script copy only in comments.
- Replace the AGPL with a proprietary licence that excludes third-party
  material and provides a licensing contact.
- Put the one-line licence notice at the top of every shell script, Python
  script and Dockerfile, replacing the AGPL header where there was one.
  Rename the closing "Additional information" comment blocks to "Notes", and
  remove the empty ones.
- Add the licence footer to the Markdown and R Markdown files, standardise
  their headings and tables, and use British English throughout.
- Add module and function docstrings to the Python scripts, and format them
  with Black at 79 characters without changing their behaviour.
- Standardise file endings without changing commands, paths or settings.
- Replace the account details in the three European Genome-phenome Archive
  (EGA) download scripts of project 307 with placeholders.
- Reformat the Markdown speaker notes for four presentations and correct
  typos and wording.
- Reformat the FDR R code notes, the three FLAIR result summaries, the
  methods for projects 271 and 334, and the project 367 sample notes.
  - Translate the Dutch visualisation text in the project 367 notes into
    English.
  - Link the scripts named in the project 271 methods to the renamed files,
    and record the two scripts that were never stored.
- Move the centrifuge download notes into `notes/references/`, and rename the
  STAR and Picard notes to `STAR-PARAMETERS.md` and `PICARD-METRICS.md`.
- Point the three images of the PacBio BAM specification at the local copies
  in `references/images/`, and remove two empty image links.

#### Notes
- HPC paths, Conda environments, Slurm settings and the original script names
  in the shell wrappers still reflect the SASC environment in which the
  analyses were run. The analyses were not run or certified as part of this
  reorganisation.
- Third-party material and upstream configuration files are kept unchanged,
  apart from the image links listed above.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.