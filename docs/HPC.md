# Internship LUMC docs hpc
This file summarises how the shell scripts in this repository used the LUMC
HPC cluster. It is derived only from the scripts: their Slurm directives,
container calls, module commands and absolute paths. Nothing in it was checked
against the cluster itself.

The scripts keep the absolute HPC paths, Conda environments and Slurm settings
they had when they were run, so they are a record of the work rather than
commands that run in place.

## Slurm Settings
133 of the 183 shell scripts contain `#SBATCH` directives. Each of them sets a
job name, memory, CPU count, time limit, partition and `--export=ALL`, and
writes output and errors to separate `.log` and `.error` files. The table
lists the values used. Time limits are written as hours:minutes:seconds, so
`120:0:0` is 120 hours.

Option            | Values (Number Of Scripts)
----------------- | ------------------------------------------------------------------------------------------------------------------------
`--partition`     | `all,highmem` (126), `gpu` (6),<br>`all,highmem,short` (1)
`--time`          | `120:0:0` (102), `240:0:0` (19), `400:0:0` (10),<br>`5000:0:0` (1), `51000:0:0` (1)
`--mem`           | `30G` (37), `50G` (36), `40G` (17), `25G` (15),<br>`200G` (8), `400G` (8), `20G` (7), `10G` (3),<br>`1G` (1), `100G` (1)
`--cpus-per-task` | `6` (63), `1` (31), `4` (27), `5` (7),<br>`7` (2), `2` (1), `20` (1), `30` (1)
`--gres`          | `gpu:3` (6)

[run-sqanti.sh](../projects/project-334-nanopore-isoforms-thomaidou/run-sqanti/run-sqanti.sh)
asks for 5000 hours and
[run-cupcake-all-abundance.sh](../projects/project-334-nanopore-isoforms-thomaidou/cupcake/run-cupcake-all-abundance.sh)
for 51000 hours, far more than any other script.

The other 50 scripts contain no `#SBATCH` directives: 24 in project 367, 10 in
project 334, 9 in project 271, 3 in the EGA download folder of project 307, 3
in the wrappers and 1 in project 368. The one in project 368,
[fix-umi-headers.sh](../projects/project-368-umi-differential-expression-anish-kanhai/data/fix-umi-headers.sh),
passes its Slurm options to `sbatch --wrap` on the command line instead.

## GPU Basecalling
The six `basecalling-t*-gpu.sh` scripts in
[project 365](../projects/project-365-nanopore-adenovirus-selas/README.md) are
the only ones that use the `gpu` partition. Each requests `--gres=gpu:3`, runs
`module purge` and `module add library/cuda/11.2`, and calls the Guppy
installation in the project's `src/01_basecalling/ont-guppy/` folder.
[basecalling-t5-cpu.sh](../projects/project-365-nanopore-adenovirus-selas/basecalling/basecalling-t5-cpu.sh)
runs the same step on the CPU instead. It requests 30 CPUs on the
`all,highmem` partition and uses the `ont-guppy-cpu/` installation.

## Singularity Images
122 `singularity exec` calls in 95 scripts run tools from images on
`quay.io/biocontainers`. Every call uses `--containall --bind /exports`, which
isolates the container from the host environment and mounts the `/exports`
share. The calls start the Singularity binary by its absolute path under
`/share/software/singularity/`: version 3.7.0 in 83 calls and version 3.8.0 in
39 calls. The table lists the images by the number of calls that use them.

Image                           | Calls
------------------------------- | -----
`stringtie:2.1.7--h978d192_0`   | 24
`flair:1.5--3`                  | 17
`samtools:1.13--h8c37831_0`     | 12
`samtools:1.12--h9aed4be_1`     | 10
`samtools:1.11--h6270b1f_0`     | 8
`nanostat:1.5.0--py_0`          | 7
`pycoqc:2.5.2--py_0`            | 7
`fastqc:0.11.9--hdfd78af_1`     | 6
`nanofilt:2.8.0--py_0`          | 6
`nanoplot:1.38.0--pyhdfd78af_0` | 6
`nanoqc:0.9.4--py_0`            | 6
`hisat2:2.2.1--h1b792b2_3`      | 3
`bedtools:2.29.2--hc088bd4_0`   | 2
`canu:2.1.1--he1b5a44_0`        | 1
`gatk4:4.1.9.0--py39_0`         | 1
`isoquant:1.2.2--hdfd78af_0`    | 1
`minimap2:2.17--hed695b0_3`     | 1
`nanocomp:1.15.0--pyhdfd78af_0` | 1
`picard:2.25.6--hdfd78af_0`     | 1
`star:2.7.5a--0`                | 1
`star:2.7.9a--h9ee0642_0`       | 1

## Conda Environments
The scripts do not set up their Conda environments in a consistent way. Two
scripts activate an environment from a personal Miniconda installation:
[slurm-commands.sh](../wrappers/slurm-commands/slurm-commands.sh) shows
`fastqc` as an example, and
[fix-umi-headers.sh](../projects/project-368-umi-differential-expression-anish-kanhai/data/fix-umi-headers.sh)
activates `umi`.

Comments in three other scripts describe how to create environments. In
[run-pipeline.sh](../projects/project-334-nanopore-isoforms-thomaidou/pipeline-nanopore-ref-isoforms/run-pipeline.sh)
the environment is called `oxford` and is updated from `env.yml`, and the
script also runs Snakemake with `--use-conda`.
[download.sh](../projects/project-368-umi-differential-expression-anish-kanhai/data/download.sh)
creates `gsport` with Python 3.8, and
[2-correct.sh](../projects/project-365-nanopore-adenovirus-selas/documentation/2-correct.sh)
creates a FLAIR environment from `flair_conda_env.yaml`.

The Dockerfiles for Krona and TranscriptClean 2.0.2 install their packages
with Conda. TranscriptClean 1.0.7 and 1.0.8 install their Python packages
with `pip` and use Conda only for `bedtools`. See the
[docker images](../docker-images/README.md).

## Path Roots
The scripts refer to these root locations.

Root                           | Use
------------------------------ | ------------------------------------------------------------------------------------------------------------------------
`/exports/sasc/<project>/`     | Project folders on the SASC share, each with<br>`src/`, `data/` and `analysis/` folders
`/exports/sasc/jboom/`         | A personal folder with working directories<br>such as `project-karoly/`, the<br>`overdracht/flair/` folder and Miniconda
`/exports/sasc/common/`        | The shared Cromwell configuration and jar
`/exports/genomes/species/`    | Shared reference data, such as the<br>Ensembl 94 annotation for GRCh38
`/share/software/singularity/` | The Singularity installations, versions<br>3.7.0 and 3.8.0
`/home/jboom/`                 | A home directory with copies of the<br>repository files and input data

## Share Folders By Project
The scripts use the folder names on the share, which differ from the folder
names in this repository. The table lists the folders that the scripts of each
project refer to.

Project                                                                                   | Share Folder And Folders Used
----------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
[Project 271](../projects/project-271-ribosome-vered/README.md)                           | `/exports/sasc/project-271-VeredRibosome/`<br>`src/09_motifscan`<br>`src/11_map_to_transcriptome`
[Project 307](../projects/project-307-rnaseq-karoly/README.md)                            | `/exports/sasc/project-307-KarolyRNAseq/`<br>`src/01_BIOWDL`
[Project 334](../projects/project-334-nanopore-isoforms-thomaidou/README.md)              | `/exports/sasc/project-334-Thomaidou/`<br>`src/21_centrifuge_virome_h+v+c_sars_cov_2`<br>`src/34_sqanti3`<br>`src/41_flair`<br>`analysis/08_RERUN_TALON`
[Project 340](../projects/project-340-rnaseq-arens-floor/README.md)                       | `/exports/sasc/project-340-RNAseqArensFloor/`<br>`data`
[Project 357](../projects/project-357-glycorna-vered/README.md)                           | `/exports/sasc/project-357-glycoRNA-Vered/`<br>`doc`
[Project 365](../projects/project-365-nanopore-adenovirus-selas/README.md)                | `/exports/sasc/project-365-nanopore-adenovirus-selas/`<br>`src/01_basecalling`<br>`src/02_flair`<br>`src/03_qc`<br>`src/04_filtering`<br>`src/06_isoquant`<br>`src/08_stringtie`<br>`data/fast5_files`<br>`data/fastq_files`<br>`data/reference`<br>`analysis/01_basecalling_*`
[Project 367](../projects/project-367-page-dna-anne-fleur/README.md)                      | `/exports/sasc/project-367-Page-DNA-AnneFleur/`<br>`src/02_ngs_data`<br>`analysis/02_ngs_data`<br>`data/NGS_data`
[Project 368](../projects/project-368-umi-differential-expression-anish-kanhai/README.md) | `/exports/sasc/project-368-AnishKanhai/`<br>`src/01_biowdl_rnaseq`<br>`data/104350`<br>`data/104350_UMI`<br>`data/104350_LOGS`

The six `flair/t*-correct.sh` scripts in project 365 call FLAIR from the
project 334 folder (`src/41_flair/flair/flair.py`). The reference index used by
[run-hisat2.sh](../investigations/htseq-count-validation/run-hisat2.sh) in the
[investigations](../investigations/README.md) comes from the project 307
folder.

## Script Names
Some shell scripts call Python scripts by names with underscores, such as
`check_motifs.py`, while the files in this repository use hyphens, such as
`check-motifs.py`. This affects 39 shell scripts and 15 Python scripts.
Third-party tools, such as `sqanti3_qc.py` and `hisat2_extract_exons.py`, keep
their own names. The calls use names that no file in this repository has. See
[TODO.md](../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.