# Internship LUMC projects project-direct-rna-basecalling-raquel references
This folder holds one file, `GUPPY-DOCUMENTATION.md`, a Markdown document on
options of the Guppy basecaller. It is third-party material and is kept
verbatim. It starts with the heading "Nanopore basecalling:", and its second
line holds the address
`https://community.nanoporetech.com/protocols/Guppy-protocol/v/gpb_2003_v1_revq_14dec2018/setting-up-a-run-configurations-and-parameters`
without further attribution.

## File Overview
File                                             | Purpose
------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------
[GUPPY-DOCUMENTATION.md](GUPPY-DOCUMENTATION.md) | Describe Guppy options for the run<br>configuration, parallel callers, FASTQ and<br>`.fast5` output and q-score filtering.

## Requirements And Usage
The file is plain Markdown for reading and needs no tools. It has one section
for each of these options: `--flowcell`, `--kit` and `--config` (together in
one section), `--num_callers`, `--records_per_fastq`, `--compress_fastq`,
`--reverse_sequence`, `--u_substitution`, `--cpu_threads_per_caller`,
`--trim_strategy`, `--fast5_out`, `--qscore_filtering`, `--min_qscore` and
`--nested_output_folder`. It states that `--flowcell` and `--kit` are ignored
when `--config` is used.

The two scripts in the parent folder,
[direct-rna-manual.sh](../direct-rna-manual.sh) and
[direct-rna-methylation.sh](../direct-rna-methylation.sh), set these options.
Their `-i` and `-s` options are not described in the file, and the sections
for two of the other options hold only a heading (see Notes).

## Notes
- Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).
- The file does not state its terms or licence.
- The sections for `--cpu_threads_per_caller` and `--trim_strategy` have a
  heading and no text.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.