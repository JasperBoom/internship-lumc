# Internship LUMC projects project-365-nanopore-adenovirus-selas flair
This folder holds the FLAIR scripts of project 365 and the read manifest that
FLAIR quantify reads. The scripts run four FLAIR steps in this order: `align`,
`correct`, `collapse` and `quantify`. The first two steps run once for each
time point, `T0` to `T5`. The last two steps run once over all time points.

The file names show what a script covers. `t<N>-align.sh` and
`t<N>-correct.sh` belong to one time point, where `<N>` is 0 to 5. The names
`t-all-<step>-<mode>-<input>.sh` belong to all time points, which the scripts
write as `T.All` or `T_All`. The step is `collapse` or `quantify`, the mode is
`regular` or `stringent`, and the input is `aligned` or `corrected`.

The [documentation/](../documentation/) folder of the project holds a
four-step FLAIR walkthrough (`1-alignment.sh` to `4-quantify.sh`) with generic
file names, a flowchart and a copy of `read.manifest.tsv`. The project is
described in the [project README](../README.md). The scripts in
[stringtie/](../stringtie/README.md) read the alignments and the stringent
collapse results that the scripts here write.

## File Overview
File                                                                           | Purpose
------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------
[t0-align.sh](t0-align.sh)<br>to [t5-align.sh](t5-align.sh)                    | Run FLAIR align on the filtered reads<br>of one time point. One script per time<br>point.
[t0-correct.sh](t0-correct.sh)<br>to [t5-correct.sh](t5-correct.sh)            | Run FLAIR correct on the aligned reads<br>of one time point. One script per time<br>point.
[t-all-collapse-regular-aligned.sh](t-all-collapse-regular-aligned.sh)         | Run FLAIR collapse on the aligned reads<br>of all time points.
[t-all-collapse-regular-corrected.sh](t-all-collapse-regular-corrected.sh)     | Run FLAIR collapse on the corrected<br>reads of all time points.
[t-all-collapse-stringent-aligned.sh](t-all-collapse-stringent-aligned.sh)     | Run FLAIR collapse with `--stringent`<br>on the aligned reads of all time<br>points.
[t-all-collapse-stringent-corrected.sh](t-all-collapse-stringent-corrected.sh) | Run FLAIR collapse with `--stringent`<br>on the corrected reads of all time<br>points.
[read.manifest.tsv](read.manifest.tsv)                                         | List the filtered FASTQ file of each<br>time point for FLAIR quantify.
[t-all-quantify-regular-aligned.sh](t-all-quantify-regular-aligned.sh)         | Run FLAIR quantify on the isoforms of<br>the regular aligned collapse.
[t-all-quantify-regular-corrected.sh](t-all-quantify-regular-corrected.sh)     | Run FLAIR quantify on the isoforms of<br>the regular corrected collapse.
[t-all-quantify-stringent-aligned.sh](t-all-quantify-stringent-aligned.sh)     | Run FLAIR quantify on the isoforms of<br>the stringent aligned collapse.
[t-all-quantify-stringent-corrected.sh](t-all-quantify-stringent-corrected.sh) | Run FLAIR quantify on the isoforms of<br>the stringent corrected collapse.

## Requirements And Usage
The scripts keep the absolute HPC paths, Conda environments and Slurm
settings they had when they were run, so they are a record of the work rather
than commands that run in place. See [HPC.md](../../../docs/HPC.md).

The scripts run in the order below. Paths are relative to
`/exports/sasc/project-365-nanopore-adenovirus-selas/` on the HPC.

1. `t<N>-align.sh` runs `flair.py align` on the filtered reads
   `src/04_filtering/filtered/T<N>_fastq_pass.filtered.fastq` and the genome
   `data/reference/WT_AdV-lumc007_WGS.fa`. The output prefix is
   `src/02_flair/align/T<N>/T<N>.aligned`. The next step reads
   `T<N>.aligned.bed` from that folder, and
   [samtools.sh](../stringtie/samtools.sh) reads `T<N>.aligned.bam`.
2. `t<N>-correct.sh` runs `flair.py correct` on `T<N>.aligned.bed` from the
   previous step. It adds the genome and the annotation
   `data/reference/AdV-lumc007_LUMC.gtf`. The output prefix is
   `src/02_flair/correct/w10/T<N>/T<N>.corrected`.
3. The four `t-all-collapse-*` scripts run `flair.py collapse` with the same
   genome and annotation on the reads
   `src/04_filtering/filtered/T.All.fastq.pass.filtered.fastq`. The query is
   `src/02_flair/align/T.All.aligned.bed` for `aligned` and
   `src/02_flair/correct/w10/T.All.corrected.bed` for `corrected`. The output
   prefix is `src/02_flair/collapse/w10/T.All.collapse.<mode>.<input>`.
4. The four `t-all-quantify-*` scripts run `flair.py quantify`. The isoforms
   are the `.isoforms.fa` file of the collapse with the same mode and input.
   The read manifest is `src/02_flair/scripts_w10/read.manifest.tsv`. The
   output prefix is `src/02_flair/quantify/w10/T.All.quantify.<mode>.<input>`.

The scripts set these FLAIR options:

- `align`: `--threads 6`, `--nvrna`, `--version1.3` and `--psl`. The help text
  quoted in [1-alignment.sh](../documentation/1-alignment.sh) describes
  `--version1.3` as "specify if samtools version 1.3+".
- `correct`: `--nvrna`, `--threads 6`, `--window 10` and `--print_check`.
- `collapse`: `--threads 5`, `--keep_intermediate`, `--window 100`,
  `--support 3`, `--max_ends 2`, `--quality 1`, `--generate_map` and
  `--temp_dir`. The stringent scripts add `--stringent`.
- `quantify`: `--threads 6`, `--quality 1`, `--tpm` and `--temp_dir`.

The regular and stringent collapse scripts differ in one FLAIR option. The
stringent scripts pass `--stringent` and the regular ones do not; the
walkthrough notes that collapse can also run without it. The help text quoted
in [3-collapse-stringent.sh](../documentation/3-collapse-stringent.sh)
describes `--stringent` as "specify if all supporting reads need to be
full-length (80% coverage and spanning 25 bp of the first and last exons)".
The quantify scripts have no such option: a regular and a stringent quantify
script pass the same options, and only the isoforms file and the names differ.
Apart from the names, aligned and corrected collapse scripts differ in
`--query`, and aligned and corrected quantify scripts differ in `--isoforms`
and in memory.

Tools and versions seen in the scripts:

- FLAIR 1.5, from the image `docker://quay.io/biocontainers/flair:1.5--3`. The
  `align`, `collapse` and `quantify` scripts run it.
- Singularity 3.7.0, started as `singularity exec --containall --bind /exports`
  through `/share/software/singularity/3.7.0/bin/singularity`.
- `flair.py` from the folder of project 334, started with `python` as
  `/exports/sasc/project-334-Thomaidou/src/41_flair/flair/flair.py`. The
  `correct` scripts use it, and its FLAIR version is not recorded.

The walkthrough step [2-correct.sh](../documentation/2-correct.sh) says that
the image was not used for `correct` because of an unresolved issue with
temporary file space, and that a Conda environment was used instead. It names
`misc/flair_conda_env.yaml` in the FLAIR repository as the source of that
environment. The `t<N>-correct.sh` scripts do not activate an environment, and
no script in this folder loads a module.

All 20 scripts ask for `--time=120:0:0` on the partitions `all,highmem`. The
resources depend on the step: `align` uses 6 CPUs and 40G, `correct` 6 CPUs
and 200G, `collapse` 5 CPUs and 400G, and `quantify` 6 CPUs with 400G for
aligned input or 20G for corrected input.

`read.manifest.tsv` has no header and six rows, one for each time point. Its
four tab-separated columns are the time point (`T0` to `T5`), `stage1` to
`stage6`, `batch1` in every row, and the path of the filtered FASTQ file of
that time point. The help text quoted in
[4-quantify.sh](../documentation/4-quantify.sh) describes the manifest as a
"tab delimited file containing sample id, condition, batch, reads.fq". The
`documentation/` folder holds a copy with the same content.

## Notes
- The collapse scripts read `T.All.aligned.bed`, `T.All.corrected.bed` and
  `T.All.fastq.pass.filtered.fastq`. No script in the repository creates these
  files, so it is not recorded how the six time points were combined.
- The align scripts and the manifest read `T<N>_fastq_pass.filtered.fastq`.
  The scripts in [filtering/](../filtering/) write
  `T<N>_fastq_pass.filtered.fastq.gz`, and no script that decompresses these
  files is recorded.
- The paths of the `correct`, `collapse` and `quantify` scripts contain a
  `w10` folder level that the scripts do not explain.
- The comment above `flair.py quantify` in the four quantify scripts reads
  `# Run flair correct:`.
- The flowchart [flowchart.png](../documentation/flowchart.png) ends with a
  `flair-diffExp` step. This folder has no script for it.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.