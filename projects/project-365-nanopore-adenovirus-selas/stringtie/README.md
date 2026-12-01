# Internship LUMC projects project-365-nanopore-adenovirus-selas stringtie
This folder holds the StringTie scripts of project 365 and the scripts that
prepare their input or collect their output. `samtools.sh` sorts and indexes
the FLAIR alignments of the six time points, `T0` to `T5`. StringTie then runs
for each time point with a FLAIR isoform GTF file passed to `-G`. The
`collect-columns-*.sh` scripts collect the abundance tables of the six time
points, and `run-prep-de.sh` writes count matrices from sample lists.

The name `t<N>-<input>[-abundance].sh` gives the time point (`<N>` is 0 to 5),
the input and the kind of run. The input is `aligned` or `corrected` and
selects the FLAIR GTF file. Every `t<N>-*.sh` script reads the sorted BAM file
of the aligned reads, so `corrected` refers to the GTF file alone. The
`-abundance` scripts add the option `-e` and write to `abundance/`; the other
scripts write to `output/`.

The FLAIR steps are described in [flair/](../flair/README.md) and the project
in the [project README](../README.md).

## File Overview
File                                                                                                                | Purpose
------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------
[samtools.sh](samtools.sh)                                                                                          | Sort and index the FLAIR alignments of T0<br>to T5 with samtools.
[t0-aligned.sh](t0-aligned.sh)<br>to [t5-aligned.sh](t5-aligned.sh)                                                 | Run StringTie on one time point with the<br>stringent aligned FLAIR GTF. One script per<br>time point.
[t0-aligned-abundance.sh](t0-aligned-abundance.sh)<br>to [t5-aligned-abundance.sh](t5-aligned-abundance.sh)         | Run StringTie with `-e` on one time point<br>with the stringent aligned FLAIR GTF. One<br>script per time point.
[t0-corrected.sh](t0-corrected.sh)<br>to [t5-corrected.sh](t5-corrected.sh)                                         | Run StringTie on one time point with the<br>stringent corrected FLAIR GTF. One script<br>per time point.
[t0-corrected-abundance.sh](t0-corrected-abundance.sh)<br>to [t5-corrected-abundance.sh](t5-corrected-abundance.sh) | Run StringTie with `-e` on one time point<br>with the stringent corrected FLAIR GTF.<br>One script per time point.
[collect-columns-aligned.sh](collect-columns-aligned.sh)                                                            | Collect the six aligned abundance tables<br>into one FPKM and one TPM table.
[collect-columns-corrected.sh](collect-columns-corrected.sh)                                                        | Collect the six corrected abundance<br>tables into one FPKM and one TPM table.
[run-prep-de.sh](run-prep-de.sh)                                                                                    | Write gene and transcript count matrices<br>for the aligned and corrected results with<br>a Python count matrix helper file.

## Requirements And Usage
The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work rather
than commands that run in place. See [hpc.md](../../../docs/hpc.md).

The scripts feed each other in the order below. Paths are relative to
`/exports/sasc/project-365-nanopore-adenovirus-selas/` on the HPC.

1. `samtools.sh` runs `samtools sort` and `samtools index -b` for each time
   point. It reads `src/02_flair/align/T<N>/T<N>.aligned.bam` and writes
   `src/08_stringtie/bams/T<N>.aligned.sorted.bam` with its index.
2. The 24 `t<N>-*.sh` scripts run `stringtie` on that sorted BAM file with the
   GTF file
   `src/02_flair/collapse/w10/T.All.collapse.stringent.<input>.isoforms.gtf`.
   Each writes `T<N>_<input>.gtf` and `T<N>_<input>_abundance.tsv` (the `-A`
   option) to `src/08_stringtie/output/T<N>_<input>/`. The `-abundance`
   scripts write to `src/08_stringtie/abundance/T<N>_<input>/` instead.
3. `collect-columns-aligned.sh` and `collect-columns-corrected.sh` read the
   six `T<N>_<input>_abundance.tsv` files that the `-abundance` scripts write.
   Each script calls `collect-columns` twice with
   `--names "T0" "T1" "T2" "T3" "T4" "T5"`, `--header` and
   `--sum-on-duplicate-id`. The call with `--value-column "7"` writes
   `Aligned_FPKM.tsv` or `Corrected_FPKM.tsv`. The call with
   `--value-column "8"` writes `Aligned_TPM.tsv` or `Corrected_TPM.tsv`. All
   four tables go to `src/08_stringtie/abundance/`. The comments in the
   scripts label the two calls FPKM and TPM.
4. `run-prep-de.sh` writes `gene_count_matrix_<input>.csv` and
   `transcript_count_matrix_<input>.csv` to `src/08_stringtie/abundance/`,
   first for `aligned` and then for `corrected`. Its input is the sample list
   `src/08_stringtie/scripts/sample_list_<input>.txt`. The lists are not in
   the repository, so their content is not recorded.

All 24 StringTie scripts pass `-L`, `-v`, `-p 6`, `-A` and `--viral`. The 12
`-abundance` scripts add `-e`.

`run-prep-de.sh` runs a Python file in `src/08_stringtie/scripts/` on the HPC.
The [references/](../references/README.md) folder holds `prep-de.py`, a
third-party StringTie helper with the options `--input`, `-g`, `-t` and
`--length` that the script passes. Whether the two files are the same is not
recorded. The description in `prep-de.py` reads "Generates two CSV files
containing the count matrices for genes and transcripts, using the coverage
values found in the output of `stringtie -e`". Its help text describes
`--length` as "the average read length" with a default of 75, and `--input`
as "a folder containing all sample sub-directories, or a text file with sample
ID and path to its GTF file on each line". The script does not say why the
length is 1300.

Tools and versions seen in the scripts:

- StringTie 2.1.7, from the image
  `docker://quay.io/biocontainers/stringtie:2.1.7--h978d192_0`. The 24
  `t<N>-*.sh` scripts run it.
- samtools 1.13, from the image
  `docker://quay.io/biocontainers/samtools:1.13--h8c37831_0`. `samtools.sh`
  runs it.
- Singularity 3.8.0, started as `singularity exec --containall --bind /exports`
  through `/share/software/singularity/3.8.0/bin/singularity`, for both
  images.
- `collect-columns` and the count matrix helper, called directly without a
  container or an environment. No version is recorded for them.

All 28 scripts ask for 6 CPUs, `--mem=50G`, `--time=120:0:0` and the
partitions `all,highmem`.

## Notes
- The `-G` option of all 24 StringTie scripts points to a stringent collapse
  result of [flair/](../flair/README.md). No regular collapse result is used
  in this folder.
- No script in this folder reads the files in `src/08_stringtie/output/`,
  which the scripts without `-abundance` write.
- `prep-de.py` in [references/](../references/README.md) is third-party
  material. Third-party materials remain subject to their own terms; see
  [LICENSE.md](../../../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.