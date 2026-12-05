# Internship LUMC projects project-334-nanopore-isoforms-thomaidou pipeline-nanopore-ref-isoforms
This folder holds the files for running the Oxford Nanopore Technologies
pipeline `pipeline-nanopore-ref-isoforms` on the reads of KOE4641, one of the
samples of project 334. `config.yml` sets the parameters, `env.yml` lists the
Conda packages and `run-pipeline.sh` runs Snakemake as a Slurm job.

`config.yml` and `env.yml` are third-party files: they are adapted from the
files of that pipeline, with the values of this run. `run-pipeline.sh` is the
only file in the folder that is not third-party; it carries the notice of this
repository.

## File Overview
File                               | Third-Party | Purpose
---------------------------------- | ----------- | ------------------------------------------------------------------------------
[config.yml](config.yml)           | Yes         | Set the name, input paths and tool options<br>of the pipeline run for KOE4641.
[env.yml](env.yml)                 | Yes         | List the Conda channels and the packages<br>of the pipeline environment.
[run-pipeline.sh](run-pipeline.sh) | No          | Run `snakemake --use-conda -j 15 all` as<br>a Slurm job.

## Requirements And Usage
`run-pipeline.sh` asks Slurm for 100G of memory, 20 CPUs and 120 hours on the
partitions `all,highmem`. It then runs `snakemake --use-conda -j 15 all`. Its
comments describe the environment: `conda create -n oxford`,
`conda activate oxford` and `conda env update --file env.yml`. The folder
holds no Snakefile and no output of the pipeline.

`env.yml` takes the channels `conda-forge` and `bioconda`. It lists
`snakemake-minimal`, `minimap2`, `samtools`, `bedtools`, `pychopper`,
`pandas`, `seaborn`, `requests`, `gffread`, `seqkit`, `csvtk`, `stringtie`
(2.1.1), `gffcompare`, `curl`, `hmmer`, `pysam` and `spoa` (3.4.0).

`config.yml` sets the key `pipeline` to `"KOE4641"`; the comment above it
reads "Name of the pipeline". The key `reads_fastq` points to
`KOE4641_PASS.fastq.gz`, `genome_fasta` to a GRCh38 primary assembly FASTA
and `existing_annotation` to `Homo_sapiens.GRCh38.102.gtf`. The key
`workdir_top` points to a folder `workdir`. All paths are on the HPC share,
under `/exports/sasc/project-334-Thomaidou/src/35_oxford/`. The other settings
are:

- `concatenate: false` and `run_pychopper: false`. The comment above the
  second key says to turn pychopper off for direct RNA reads. The key
  `pychopper_opts` is an empty string.
- `minimap_index_opts: "-k15"`, `minimap2_opts: "-uf -k15"` and
  `minimum_mapping_quality: 40`.
- `poly_context: 24`, `max_poly_run: 8` and `bundle_min_reads: 50000`.
- `use_guide_annotation: true`, `stringtie_opts: " --conservative"` and
  `gffcompare_opts: " -R"`.
- `plot_gffcmp_stats: false` and `threads: 15`.

The script and the configuration file keep the absolute HPC paths and
settings they had when they were run, so they are a record of the work rather
than a setup that runs in place. See [HPC.md](../../../docs/HPC.md).

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).
- The `repo` key of `config.yml` names
  https://github.com/nanoporetech/pipeline-nanopore-ref-isoforms.git. That
  address returned a 404 error when this README was written. The repository
  https://github.com/philres/pipeline-nanopore-ref-isoforms has the same name
  and holds a Snakefile, which this folder lacks, and a `config.yml` and an
  `env.yml`.
- `config.yml` and `env.yml` carry no copyright or licence notice and no
  notice of this repository, and the files do not record the upstream
  copyright or licence. The `COPYRIGHT` file in that repository reads "(c)
  2018 Oxford Nanopore Technologies Ltd." and its `LICENSE.md` holds the
  Mozilla Public License 2.0.
- Compared with the files in that repository, `env.yml` has no `bsipos`
  channel, uses `seqkit` for `seqkit_bsipos`, adds `snakemake-minimal` and
  `pysam` and pins `stringtie` and `spoa`. `config.yml` has the same keys,
  apart from `context_plt_alns`, which only the other file has, and
  `plot_gffcmp_stats`, which only this file has. The values for the sample
  name, the paths of project 334, `concatenate`, `run_pychopper`, the minimap2
  options and `threads` differ.
- Only KOE4641 is configured. The other samples of the project have no
  configuration here; see the [project README](../README.md) for the samples.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.