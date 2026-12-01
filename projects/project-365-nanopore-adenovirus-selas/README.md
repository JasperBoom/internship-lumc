# Internship LUMC projects project-365-nanopore-adenovirus-selas
This folder contains the scripts of SASC analysis project 365, which analyses
Nanopore sequencing data of an adenovirus project (the folder name ends in
`nanopore-adenovirus-selas`). The scripts basecall the reads with Guppy, run
quality control and read filtering, align the reads with FLAIR and then run
IsoQuant and StringTie on the alignments.

Six time points, T0 to T5, appear in the file names as `t0` to `t5`. The read
manifest labels them with the conditions `stage1` to `stage6`, all in
`batch1`. The files do not say what the time points or stages stand for.

## Folder Overview
Folder                              | Purpose
----------------------------------- | ----------------------------------------------------------------------------------------------
[basecalling/](basecalling/)        | Run Guppy basecalling on the FAST5 files of T0 to T5.
[documentation/](documentation/)    | Show the four FLAIR steps in numbered scripts,<br>with a flowchart and a read manifest.
[filtering/](filtering/)            | Filter the reads with NanoFilt and run NanoStat<br>on the filtered reads of T1.
[flair/](flair/README.md)           | Run FLAIR align and correct per time point, and<br>collapse and quantify over all time points.
[isoquant/](isoquant/)              | Sort and index the FLAIR BAM files of T1 to T5<br>and run IsoQuant on them.
[qc/](qc/README.md)                 | Run six quality-control tools on the FASTQ files<br>and sequencing summaries.
[references/](references/README.md) | Keep the third-party `prep-de.py`, which makes<br>count matrices from StringTie output.
[stringtie/](stringtie/README.md)   | Sort the FLAIR BAM files, run StringTie and<br>collect abundance and count tables.

## Order Of Work
The HPC folders in the scripts are numbered `01_basecalling`, `02_flair`,
`03_qc`, `04_filtering`, `06_isoquant` and `08_stringtie`. The numbers do not
follow the data flow, because `02_flair` reads the output of `04_filtering`.
The order below follows the input and output paths in the scripts, except for
step 1: the basecalling scripts write to `analysis/`, which no script reads.

1. [basecalling/](basecalling/) runs Guppy on the FAST5 files of each time
   point.
2. [qc/](qc/README.md) and [filtering/](filtering/) read the FASTQ files in
   `data/fastq_files/`. The QC scripts also read the sequencing summaries in
   `src/03_qc/summary_files/`.
3. [flair/](flair/README.md) aligns the filtered reads of each time point and
   corrects the alignments. It then collapses and quantifies the isoforms
   over all time points.
4. [isoquant/](isoquant/) and [stringtie/](stringtie/README.md) each sort and
   index the FLAIR BAM files and then work on the sorted files. StringTie also
   uses the isoform GTF files that FLAIR collapse writes.

## Basecalling Script Overview
Script                                                                                                                      | Purpose
--------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------
[basecalling-t0-gpu.sh](basecalling/basecalling-t0-gpu.sh)<br>to [basecalling-t5-gpu.sh](basecalling/basecalling-t5-gpu.sh) | Run Guppy on 3 GPUs for the FAST5 files of<br>one time point. One script per time point.
[basecalling-t5-cpu.sh](basecalling/basecalling-t5-cpu.sh)                                                                  | Run Guppy for T5 on 30 CPUs with the<br>`ont-guppy-cpu` installation, without a GPU.

All seven scripts use the flowcell `FLO-MIN106` and the kit `SQK-RNA002` with
`--trim_strategy "rna"`, `--reverse_sequence true`, `--u_substitution false`
and compressed FASTQ output. The GPU scripts write to
`analysis/01_basecalling_gpu_T<n>/` and the CPU script to
`analysis/01_basecalling_cpu_T5/`. The CPU script has no `--device` option and
sets CPU thread options such as `--cpu_threads_per_caller 2` instead of the
GPU runner options.

## Documentation File Overview
File                                                             | Purpose
---------------------------------------------------------------- | ---------------------------------------------------------------------------------------
[1-alignment.sh](documentation/1-alignment.sh)                   | Run `flair align` on a FASTQ file and a<br>reference genome (step 1).
[2-correct.sh](documentation/2-correct.sh)                       | Run `flair correct` on the alignment BED file<br>from a FLAIR checkout (step 2).
[3-collapse-stringent.sh](documentation/3-collapse-stringent.sh) | Run `flair collapse --stringent` on the<br>corrected BED file (step 3).
[4-quantify.sh](documentation/4-quantify.sh)                     | Run `flair quantify --tpm` with a read manifest<br>and the collapsed isoforms (step 4).
[flowchart.png](documentation/flowchart.png)                     | Show the FLAIR stages from `flair-align` to<br>`flair-diffExp` as a flowchart.
[read.manifest.tsv](documentation/read.manifest.tsv)             | List sample, condition, batch and filtered<br>reads file of T0 to T5.

The four numbered scripts are a walkthrough of the FLAIR steps `align`,
`correct`, `collapse` (with `--stringent`) and `quantify`, one script per
step. They use placeholder file names such as `sample.fastq`, `reference.fa`
and `reference.gtf` in the HPC folder `/exports/sasc/jboom/overdracht/flair/`.
Steps 2 to 4 read a placeholder name for the output of the step before
(`alignment_output.bed`, `correct_output.bed` and
`collapse_output_isoforms.fa`). Apart from the file names, their options
match those of the scripts in [flair/](flair/README.md). Each script ends
with the help text of its FLAIR command as comments.

`flowchart.png` shows the stages `flair-align`, `flair-correct`,
`flair-collapse`, `flair-quantify` and `flair-diffExp`. No script in the
project runs `flair-diffExp`. The image carries no caption or source text, so
its origin is not recorded. `read.manifest.tsv` has no header and one line per
time point: the sample, the condition, the batch and the HPC path of the
filtered reads. [flair/](flair/README.md) holds an identical copy.

## Filtering Script Overview
Script                                                                              | Purpose
----------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------
[t0-filter.sh](filtering/t0-filter.sh)<br>to [t5-filter.sh](filtering/t5-filter.sh) | Filter the reads of one time point with NanoFilt<br>(50 to 10000 bases). One script per time point.
[t1-nanostat.sh](filtering/t1-nanostat.sh)                                          | Run NanoStat on the filtered reads of T1 only.

Each filter script reads `data/fastq_files/T<n>_fastq_pass.fastq.gz` with
`zcat` and writes
`src/04_filtering/filtered/T<n>_fastq_pass.filtered.fastq.gz`. NanoFilt runs
with `--length 50 --maxlength 10000` and logs to
`src/04_filtering/logs/T<n>.log`. `t1-nanostat.sh` runs NanoStat with
`--fastq` on the filtered T1 file and writes into the same `filtered/` folder.

## IsoQuant Script Overview
Script                                            | Purpose
------------------------------------------------- | -----------------------------------------------------------------------------------------
[run-isoquant.sh](isoquant/run-isoquant.sh)       | Run IsoQuant 1.2.2 on the sorted BAM files of<br>T1 to T5 with a reference GTF and FASTA.
[sort-index-bams.sh](isoquant/sort-index-bams.sh) | Sort and index the FLAIR BAM files of T1 to T5<br>(samtools 1.12 in the T1 to T4 blocks).

`sort-index-bams.sh` sorts `src/02_flair/align/T<n>/T<n>.aligned.bam` into
`src/06_isoquant/bams/T<n>.sorted.bam` and indexes the result.
`run-isoquant.sh` passes the five sorted files to `isoquant.py` with the
labels `T1` to `T5`, `--data_type nanopore`, `--stranded none` and
`--check_canonical`. It writes to `src/06_isoquant/output`. Neither script
includes T0.

## Tool Overview
Tool      | Image, module or folder                                                   | Used in
--------- | ------------------------------------------------------------------------- | --------------------------------------
Guppy     | `ont-guppy/` (GPU) and<br>`ont-guppy-cpu/` (CPU),<br>version not recorded | `basecalling/`
CUDA      | module `library/cuda/11.2`                                                | `basecalling/` (GPU scripts)
NanoFilt  | `nanofilt:2.8.0--py_0`                                                    | `filtering/`
NanoStat  | `nanostat:1.5.0--py_0`                                                    | `filtering/`, `qc/`
FastQC    | `fastqc:0.11.9--hdfd78af_1`                                               | `qc/`
NanoComp  | `nanocomp:1.15.0--pyhdfd78af_0`                                           | `qc/`
NanoPlot  | `nanoplot:1.38.0--pyhdfd78af_0`                                           | `qc/`
NanoQC    | `nanoqc:0.9.4--py_0`                                                      | `qc/`
PycoQC    | `pycoqc:2.5.2--py_0`                                                      | `qc/`
FLAIR     | `flair:1.5--3`                                                            | `documentation/`, `flair/`
samtools  | `samtools:1.12--h9aed4be_1`<br>`samtools:1.13--h8c37831_0`                | `isoquant/` (T1 to T4)<br>`stringtie/`
IsoQuant  | `isoquant:1.2.2--hdfd78af_0`                                              | `isoquant/`
StringTie | `stringtie:2.1.7--h978d192_0`                                             | `stringtie/`

The images come from `docker://quay.io/biocontainers/`.

## Requirements And Usage
The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work rather
than commands that run in place. See [hpc.md](../../docs/hpc.md).

All shell scripts are Slurm jobs. The six GPU basecalling scripts use the
`gpu` partition with `--gres=gpu:3`; every other script uses `all,highmem`.
Most paths in the scripts start at
`/exports/sasc/project-365-nanopore-adenovirus-selas/` on the HPC. The four
scripts in `documentation/` use `/exports/sasc/jboom/overdracht/flair/`
instead, and the six `flair/t*-correct.sh` scripts call FLAIR from the HPC
folder of project 334. The data are not part of this repository.

- Singularity starts through
  `/share/software/singularity/3.7.0/bin/singularity` in `documentation/`,
  `filtering/`, `qc/`, `flair/` and `isoquant/sort-index-bams.sh`, and through
  `/share/software/singularity/3.8.0/bin/singularity` in
  `isoquant/run-isoquant.sh` and `stringtie/`. Every call is
  `exec --containall --bind /exports`.
- Guppy runs without a container, from the installations in
  `src/01_basecalling/` of the HPC project folder. The GPU scripts run
  `module purge` and `module add library/cuda/11.2` first.
- `flair correct` runs as `python .../flair.py correct` from a FLAIR checkout,
  without a container. A comment in `documentation/2-correct.sh` says that the
  container image had an unresolved problem with temporary file space, and
  that a Conda environment from `misc/flair_conda_env.yaml` of the FLAIR
  repository was used instead. No script activates an environment.
- The `collect-columns` calls in `stringtie/` run directly. No container,
  module or environment is recorded for them.
- The input data are FAST5 files in `data/fast5_files/T<n>/`, FASTQ files in
  `data/fastq_files/`, the genome `data/reference/WT_AdV-lumc007_WGS.fa` and
  the annotation `data/reference/AdV-lumc007_LUMC.gtf`.

## Notes
- `basecalling-t5-cpu.sh` and `basecalling-t5-gpu.sh` both basecall T5. The
  files do not say why T5 has both.
- IsoQuant and the BAM sorting before it cover T1 to T5, whereas the other
  steps cover T0 to T5. The files do not say why T0 is left out.
- The T5 block of `isoquant/sort-index-bams.sh` calls `samtools` directly,
  without the container that the T1 to T4 blocks use.
- The filter scripts write `.filtered.fastq.gz` files, but the FLAIR
  alignment scripts and the read manifests name `.filtered.fastq` files. No
  script in the project decompresses the filtered reads.
- No script in the project creates the FASTQ files in `data/fastq_files/`, the
  sequencing summaries in `src/03_qc/summary_files/` or the `T.All.*` files
  that the FLAIR collapse scripts read.
- [references/](references/README.md) holds third-party material, kept
  verbatim. Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.