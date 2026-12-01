# Internship LUMC projects project-direct-rna-basecalling-raquel
This folder holds two Slurm scripts that run the Guppy basecaller on the same
input folder, `DNA_RNA_Raquel`. `direct-rna-manual.sh` writes to a folder
named `directRNAmanual` and `direct-rna-methylation.sh` writes to a folder
named `directRNAmethylation`. The `references/` folder holds a document on
Guppy options.

The folder name carries the name Raquel. The files do not say which samples
or organism the reads come from, what `DNA_RNA_Raquel` holds or which Guppy
version the installation is.

## Folder Overview
Folder                              | Purpose
----------------------------------- | ------------------------------------------------------------------------------
[references/](references/README.md) | Hold the Guppy option documentation, kept<br>verbatim as third-party material.

## Script Overview
Script                                                 | Purpose
------------------------------------------------------ | ----------------------------------------------------------------------------------------
[direct-rna-manual.sh](direct-rna-manual.sh)           | Run Guppy with a flow cell and kit<br>(`FLO-MIN106`, `SQK-RNA002`) and RNA options.
[direct-rna-methylation.sh](direct-rna-methylation.sh) | Run Guppy with the config file<br>`dna_r9.4.1_450bps_modbases_dam-dcm-cpg_hac_prom.cfg`.

## Requirements And Usage
Both scripts call `guppy_basecaller` from an `ont-guppy-cpu` installation.
The installation, the input and the output lie under
`/exports/sasc/jboom/project-raquel/`, in `src/01_Basecalling/`,
`data/Sequencing/DNA_RNA_Raquel` and `data/Basecalling/`. Both scripts ask
Slurm for 30G of memory, 7 CPUs and 400 hours on the partitions `all` and
`highmem`. Neither script uses a Conda environment or a container.

Both scripts set `--num_callers 3`, `--cpu_threads_per_caller 2`,
`--records_per_fastq 0`, `--compress_fastq`, `--fast5_out`,
`--qscore_filtering`, `--min_qscore 7` and `--nested_output_folder`. They
differ in these options:

- `direct-rna-manual.sh` sets `--flowcell FLO-MIN106`, `--kit SQK-RNA002`,
  `--reverse_sequence true`, `--u_substitution false` and
  `--trim_strategy rna`.
- `direct-rna-methylation.sh` sets
  `--config dna_r9.4.1_450bps_modbases_dam-dcm-cpg_hac_prom.cfg` and none of
  the options above.

[guppy-documentation.md](references/guppy-documentation.md) describes these
options, except `-i` and `-s`, which it does not mention. Its sections for
`--cpu_threads_per_caller` and `--trim_strategy` hold only a heading.

The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work
rather than commands that run in place. See [hpc.md](../../docs/hpc.md).

## Notes
- The `references/` folder holds third-party material. Third-party materials
  remain subject to their own terms; see [LICENSE.md](../../LICENSE.md).
- The sequencing data and the basecalled reads are not in the folder.
- The files do not say why the methylation script uses a config file whose
  name starts with `dna_r9.4.1`, or why it sets none of the RNA options of
  the manual script.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.