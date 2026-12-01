# Internship LUMC projects project-365-nanopore-adenovirus-selas qc
This folder contains 32 Slurm scripts for six quality-control tools: FastQC,
NanoComp, NanoPlot, NanoQC, NanoStat and PycoQC. Five of the tools have one
script per time point, `t0` to `t5`. NanoComp and PycoQC have a script that
runs over all six time points, with `t-all` at the end of its name. NanoComp
has only that script.

The scripts belong to project 365; see the [project README](../README.md).
They read FASTQ files in `data/fastq_files/` or sequencing summaries in
`src/03_qc/summary_files/` and write into `src/03_qc/`.

## Script Overview
Script                                                                                  | Purpose
--------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------
[run-fastqc-t0.sh](run-fastqc-t0.sh)<br>to [run-fastqc-t5.sh](run-fastqc-t5.sh)         | Run FastQC 0.11.9 on the FASTQ file of one<br>time point. One script per time point.
[run-nanocomp-t-all.sh](run-nanocomp-t-all.sh)                                          | Run NanoComp 1.15.0 on the sequencing summaries<br>of T0 to T5. One script for all time points.
[run-nanoplot-t0.sh](run-nanoplot-t0.sh)<br>to [run-nanoplot-t5.sh](run-nanoplot-t5.sh) | Run NanoPlot 1.38.0 on the sequencing summary of<br>one time point. One script per time point.
[run-nanoqc-t0.sh](run-nanoqc-t0.sh)<br>to [run-nanoqc-t5.sh](run-nanoqc-t5.sh)         | Run NanoQC 0.9.4 with `--rna` on the FASTQ file<br>of one time point. One script per time point.
[run-nanostat-t0.sh](run-nanostat-t0.sh)<br>to [run-nanostat-t5.sh](run-nanostat-t5.sh) | Run NanoStat 1.5.0 on the sequencing summary of<br>one time point. One script per time point.
[run-pycoqc-t0.sh](run-pycoqc-t0.sh)<br>to [run-pycoqc-t5.sh](run-pycoqc-t5.sh)         | Run PycoQC 2.5.2 on the sequencing summary of<br>one time point. One script per time point.
[run-pycoqc-t-all.sh](run-pycoqc-t-all.sh)                                              | Run PycoQC 2.5.2 on the sequencing summaries of<br>T0 to T5. One script for all time points.

## Input And Output Overview
Tool     | Input                                                                                  | Output
-------- | -------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------
FastQC   | `data/fastq_files/`<br>`T<n>_fastq_pass.fastq.gz`                                      | `src/03_qc/fastqc/T<n>/`<br>(with `--extract`)
NanoComp | `src/03_qc/summary_files/`<br>`sequencing_summary_T<n>.txt`<br>for T0 to T5            | `src/03_qc/nanocomp/`<br>prefix `T_All_`, PNG plots,<br>`--raw` and `--tsv_stats`
NanoPlot | `src/03_qc/summary_files/`<br>`sequencing_summary_T<n>.txt`                            | `src/03_qc/nanoplot/T<n>/`<br>prefix `T<n>_`, `--raw`,<br>`--tsv_stats` and `--N50`
NanoQC   | `data/fastq_files/`<br>`T<n>_fastq_pass.fastq.gz`                                      | `src/03_qc/nanoqc/T<n>/`
NanoStat | `src/03_qc/summary_files/`<br>`sequencing_summary_T<n>.txt`                            | `src/03_qc/nanostat/T<n>/`<br>prefix `T<n>_`, name `NanoStat`
PycoQC   | `src/03_qc/summary_files/`<br>`sequencing_summary_T<n>.txt`<br>for T0 to T5 in `t-all` | `src/03_qc/pycoqc/T<n>.html`<br>and `T<n>.json`<br>`T_All.html` and `T_All.json`<br>in `t-all`

`<n>` stands for the time point, 0 to 5. The `t-all` scripts of NanoComp and
PycoQC list the six summaries of T0 to T5 in one command; NanoComp labels
them `T0` to `T5` with `--names`. The paths omit the HPC project folder
`/exports/sasc/project-365-nanopore-adenovirus-selas/`, which every path in
the scripts starts with. The scripts set only the output folder, the prefix
and the file names shown here. The files that each tool writes inside the
output folders are not recorded, and this folder holds no output.

## Requirements And Usage
The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work rather
than commands that run in place. See [hpc.md](../../../docs/hpc.md).

All scripts are Slurm jobs on the partition `all,highmem` with 30G of memory.
They write their Slurm logs to `src/03_qc/logs/`. The input data are not part
of this repository.

- Every tool runs in a container from `docker://quay.io/biocontainers/`,
  started with `exec --containall --bind /exports` by Singularity 3.7.0. No
  script activates a Conda environment or loads a module.
- FastQC, NanoComp, NanoPlot and NanoStat request 4 CPUs and 240 hours, and
  pass `--threads 4` to the tool. NanoQC requests 4 CPUs and 120 hours.
  PycoQC requests 1 CPU and 120 hours.
- NanoPlot runs with `--info_in_report` and the title `Sample T<n>`.
- PycoQC runs with `--min_pass_qual 7`, `--min_pass_len 0` and
  `--min_barcode_percent 0.1`, and titles its report `Sample T<n>`
  (`Sample T_All` in the `t-all` script).

## Notes
- FastQC and NanoQC read `T<n>_fastq_pass.fastq.gz` in `data/fastq_files/`,
  the same files that the scripts in [filtering/](../filtering/) read. No
  script here reads the filtered files.
  [t1-nanostat.sh](../filtering/t1-nanostat.sh) is the only NanoStat run on
  filtered reads.
- No script in the project creates the FASTQ files in `data/fastq_files/` or
  the sequencing summaries in `src/03_qc/summary_files/`. The basecalling
  scripts write Guppy output to `analysis/`, and no file records how that
  output became these inputs.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.