# Internship LUMC TODO
## Current
- Rotate the European Genome-phenome Archive (EGA) password used in
  [project 307](projects/project-307-rnaseq-karoly/README.md) and tell
  anyone else who uses that account. The login and a download ticket
  identifier are redacted in every commit, but GitHub still holds the old
  commits behind the pull request references `refs/pull/1/head` and
  `refs/pull/2/head`. A push cannot change them, so treat the password as
  exposed. Removing them needs GitHub Support or a new repository.
- Review the original HPC paths, Conda environments, Slurm settings and
  external datasets before running any script on another system. The shell
  scripts keep the absolute paths and the script names they had when they
  were run, so they are a record of the work rather than commands that run
  in place. See [docs/README.md](docs/README.md) and
  [docs/HPC.md](docs/HPC.md).
- Decide whether the shell wrappers should call the renamed scripts. Some
  still use the old underscore names, such as `calculate_abundance.py`,
  `combine_groups.py` and `process_peptides.py`.
- Validate the analyses with their original datasets and software. The style
  unification does not certify the research results or runtime behaviour.
- Decide what to do with the duplicated files below.
- Fix the problems under Script Review, or remove the scripts that are no
  longer needed.
- Settle the open points under Documentation Review, where a written
  description and the files it describes do not agree.
- Answer the questions under Open Questions, which the files do not answer,
  and add each answer to the README of the folder concerned.

## Duplicated Files
Identical copies are kept in place so every folder stays complete. The extra
copies together take about 7.5 MB.
- `motif-counts-split.csv` (1.4 MB) exists four times, once in each
  `featurecount-*` folder of project 271 `coverage-three-prime-utr`.
- `ensembl.103.three.prime.utr.single.line.lengths.tbl` (1.7 MB) exists in
  project 271 `generate-three-prime-utr-gtf` and in
  `manual-motif-finding/transcriptomic-approach`.
- `homo-sapiens.grch38.103.sorted.gtf.idx` (1.6 MB) exists in project 271
  `manual-motif-finding/reference` and in `run-star-indexing`.
- `homo-sapiens.grch38.dna.primary-assembly.fa.fai` and the same name
  without `.fa` are identical files in project 271
  `manual-motif-finding/reference`.
- `talon-diagram-b.png` exists in the images of both
  [pacbio-ccs-demultiplexing](presentations/pacbio-ccs-demultiplexing/README.md)
  and [talon-wdl-pipeline](presentations/talon-wdl-pipeline/README.md).
- `read.manifest.tsv` exists in `flair/` and in `documentation/` of
  [project 365](projects/project-365-nanopore-adenovirus-selas/README.md).

## Script Review
The Python scripts were documented and formatted without changing their
behaviour, and the shell scripts and R Markdown files were read against
their READMEs. This showed the problems below, which are left unfixed.
Almost every Python script sets its options to `default=argparse.SUPPRESS`
without `required=True`, so a missing option raises an `AttributeError`
instead of a usage message.

### Project 271
- `check-count-pairs.py`: the description says "processing read pairs", but
  the script compares Distal and Proximal counts.
- `calculate-ratios.py`: the description is copied from `combine-groups.py`,
  the output paths and library sizes are hard-coded, and `numpy` is unused.
- `combine-groups.py`: `process_counts_htseq` raises a `KeyError` for an
  unknown motif, an unknown `--type` silently does nothing, and the output
  paths are hard-coded.
- `generate-three-prime-utr-gtf.py`: the record parsing sits outside the
  `startswith(">")` test, so a line that is not a header repeats the previous
  record or raises a `NameError`. The start `length - utr_length` may be one
  too low for a 1-based GTF.
- `genomic-approach/check-motifs.py`: `process_motifs` never searches the
  sequences, because the search code sits in a bare string. `process_fasta`
  is never called and `re` is unused. In `process_fasta` the positions start
  at 0 for the first record and at the previous end plus one for later ones.
- `transcriptomic-approach/generate-gtf.py`: step two (`--two`) prints no
  header line, but `check-motifs.py` needs the columns `transcript_id` and
  `utr_lengths`. The committed `.tbl` file has that header, so it was added
  by hand. The `-i` help says "gtf" although step two reads FASTA.
- Both `generate-gtf.py` scripts: `-o` and `-t` use `type=bool`, so even
  `False` switches a step on, and the transcript id is a fixed 15-character
  slice.
- `extract-three-prime-utr/three-prime-utr.sh` reads
  `three_prime_utr_ensembl_94_just_ids_first_filter.txt` (line 33) and
  `three_prime_utr_ensembl_94_final.txt` (line 38), but no command in the
  script writes either file.
- `motifscan/setup-motifscan.sh` scans
  `Homo_sapiens.GRCh38.94.correctedContigs.three_prime_utr.bed` (line 56),
  which no command creates. The GTF-to-BED block after the scan writes
  `Homo_sapiens.GRCh38.94.bed` in another folder.
- `coverage-three-prime-utr/combine-motif-counts.rmd`: the htseq `Ctrl_1`
  CPM calculation (line 126) uses `python_ctrl_1_total_reads`, whereas the
  other 19 `get_cpm` calls use their `_aligned_reads` totals. The
  `write.csv` lines of these sections are commented out.
- `test.txt` in `featurecount-3-motifs-normalized-total-read-count/` has no
  `Transcripts` header line, although `check-count-pairs.py` prints one (line
  30) and `filtered-transcript-ids.txt` starts with it.
- `transcriptomic-approach/generate-files.sh` (lines 7, 45 and 47) and
  `genomic-approach/generate-gtf.sh` (line 61) contain plain-text lines
  (`Use nano`, `Use igv tools.` and a bare path) that are not comments, so
  bash would try to run them as commands.
- `manual-motif-finding/check-utr-lengths.rmd` (lines 32 to 33 and 44 to 45):
  the `DEFAULT` branch of the nested `ifelse` cannot occur. `compare` is
  `FALSE` for unequal lengths, `TRUE` for equal lengths and `NA` when a
  length is missing, because `ifelse` returns `NA` for an `NA` test.
- Two scripts write a file named `ensembl.103.three.prime.utr.gtf` into
  different folders: `generate-three-prime-utr-gtf.sh` and the `grep` in
  `generate-files.sh`, which step 4 of the method text lists.

### Project 307
- `ega-download/process-xml.py`: every entry in the directory is parsed, not
  only `.xml` files, `file_name[:-8]` drops eight characters without a check,
  `sys.argv[1]` is not validated, and a `FILE` element without an attribute
  raises a `TypeError`.
- `ega-download/api-requests.sh`: seven of the eight `curl` calls use `-k`,
  which switches off the certificate check, the ticket download uses plain
  `http`, and no call after the login passes a session token or cookie.
- `ega-download/login-information.sh` is a note of EGA Java client commands
  with `...` placeholders, so it is not a runnable script.

### Project 328
- `combine-count-tables/combine-count-tables.rmd` loads `data.table` but
  never uses it.

### Project 334
- `number-to-genomic-position.py`: a `--source` other than TALON or DOWNLOAD
  only warns and then fails on unequal lengths, `--input` is unused, the name
  and help text do not describe the GTF-to-CSV job, and a leftover
  `print(strMetaData)` remains.
- `validate-cupcake.py`: the description says it validates the CupCake
  merging, but `extractReads` only prints the headers, and the BAM `--input`
  is unused.
- `sqanti-abundance/calculate-abundance.py`: `os` is imported but unused,
  and a blank line or a line without a second column raises an `IndexError`.
- `cupcake/calculate-abundance.py`: `main()` calls `parseArgvs()`, which does
  not exist (the function is `parse_argvs`), so the script raises a
  `NameError`. `os` is unused.
- `filter-abundance-file/filter-gtf.py` and
  `genomic-features/gtf-to-transcripts.py`: `main()` uses `argvs` instead of
  `user_arguments`, so both raise a `NameError`. In `gtf-to-transcripts.py`
  `pandas` is unused. In `filter-gtf.py` a line without `transcript_id`
  reuses the previous match and is copied if that match was kept.
- `dna-to-protein/dna-to-protein.py`: `from Bio.Alphabet import generic_rna`
  needs a Biopython release older than 1.78. The hand-built amino-acid string
  only flags unknown codons, because the returned protein comes from the
  Biopython `translate()` call.
- `validate-cupcake/create-sam-file.sh` sets `readHeaders` and `filteredSam`
  three times, so only the PB.3258.1 pair takes effect. The first pair names
  `PB.2331_1`, while `sam-to-bam.sh` uses `PB.2331.1`.
- `psmb9-and-hlac/psmb9-and-hlac.gtf` and `psmb9-and-hlac.sorted.gtf`: a TAB
  sits between the attributes `transcript_status` and `transcript_name` in the
  PSMB9 line, so it has ten fields instead of nine. The PSMB9 header in
  `novel-regions-transcripts-arnaud.fa` stops at `transcript_status=NOVEL`,
  while the HLA-C header continues with the transcript name, the TALON
  identifiers and `NIC_transcript=TRUE`.
- `psmb9-and-hlac/psmb9-and-hlac.sh`: the length comments give 1808 nt (PSMB9)
  and 125 nt (HLA-C), one nucleotide less than the 1809 nt and 126 nt of the
  matching records in `transcripts.fa`. The first `gffread` call writes
  `total_transcripts_arnaud.fa`, which is not in the folder, and nothing
  records how `transcripts.fa` (963, 2599, 126 and 1809 nt) was made.
- `gprofiler/gprofiler.rmd` reads `T24_T4_vs_EV_shiny_analysis_deg.csv` and
  `Cancer_pathways_gene_signature.xlsx`, which are not in the folder.
- `pipeline-nanopore-ref-isoforms/run-pipeline.sh` runs `snakemake` with the
  target `all`, but the folder holds no Snakefile. The `repo` URL in
  `config.yml` returns a 404 error.
- `genomic-features/number-to-genomic-position.rmd` writes
  `Supplementary_Table_5_psites_transcriptome.csv`, where
  `number-to-genomic-position/number-to-genomic-position.rmd` writes
  `Supplementary_Table_5_psites_nanopore.csv` for the same table.

### Project 335
- `project-335-pearson.rmd` reads `newHRDfileWithPoints.tbl`, but
  `fix-sample-names.py` writes `new_hrd_file.tbl`, and nothing in the folder
  creates the first name.
- The loop in `project-335-pearson.rmd` runs over the fixed range `1:60483`
  instead of the number of rows of the FPKM table.

### Project 340
- `umi-tools-header-prep/fix-headers.py`: the description is copied from
  `dna-to-protein.py`. Every line that starts with `@`, including a quality
  line, is treated as a header, and a header without a space raises an
  `IndexError`. When the first part of a header has no colon, `rfind`
  returns -1 and the last character of that part is replaced.

### Project 342
- `time-course-min-dox-treated.rmd`, `time-course-min-dox-wt.rmd`,
  `time-course-plus-dox-treated.rmd` and `time-course-plus-dox-wt.rmd` load
  `org.Dm.eg.db` but never use it. Only `time-course-edger-default.rmd` uses
  it, to map FlyBase identifiers to gene symbols.

### Project 357
- `combine-annotation-and-counts.rmd` line 207 takes the HTSeq summary rows
  for the table with deduplication from `rnaseq_combined`, the table without
  deduplication, so those library sizes mix the two tables.

### Project 365
- The six `filtering/t*-filter.sh` scripts write
  `T<N>_fastq_pass.filtered.fastq.gz`, but the `flair/t*-align.sh` scripts
  and both `read.manifest.tsv` files name `T<N>_fastq_pass.filtered.fastq`.
  No script decompresses the filtered reads.
- No script creates `T.All.fastq.pass.filtered.fastq`, `T.All.aligned.bed`
  or `T.All.corrected.bed`, which the four `flair/t-all-collapse-*.sh`
  scripts read.
- The six `filtering/t*-filter.sh` scripts have the comment
  `# Run flair align:` above NanoFilt, and the four
  `flair/t-all-quantify-*.sh` scripts have `# Run flair correct:` above
  `flair.py quantify`.
- The six `flair/t*-correct.sh` scripts run `flair.py correct` with `python`
  from a FLAIR checkout in the project 334 folder, so no container image or
  Conda environment is recorded.
- The T5 block of `isoquant/sort-index-bams.sh` calls `samtools` directly,
  while the T1 to T4 blocks use a Singularity image.
- `documentation/flowchart.png` ends with `flair-diffExp`, which no script in
  the project runs.

### Project 367
- `process-peptides.py`: every line that starts with `@` is treated as a
  FASTQ header, and `ntpath` and `os` are imported but unused.
- `combine-count-tables.rmd` says that `run_process_peptides.sh` generated
  the count tables, but the files it reads come from `scripts/sample-*.sh`.
  The wrapper only processes `small_test_set.fastq`.
- In `combine-count-tables.rmd` the `Before_Normalization` tables take the
  top 10,000 peptides of each sample before the peptides above 2.34 CPM in
  sample 45 are removed, while the normalised tables remove them first.

### Project 368
- `data/download.sh` lines 21 to 23: each comment follows a backslash and a
  space, which does not continue the line. `gsport` gets only `-p 104350`
  plus the comment words, and `-a` and `-t 5` run as separate commands that
  fail.

### Project 369
- `check-fold-change-manually/check-fold-change-manually.rmd` stores the
  result of `filterByExpr` in `genes_to_keep` on line 31, but line 32 subsets
  the `DGEList` with `keep`, which is never assigned, so the chunk fails.

### Canu Region Assembly
- `run-canu.sh` has no `canu` command between the image name and `-p karoly`,
  so Singularity would try to run `-p`.
- `run-canu.sh` reads FASTA files from `project-karoly-canu/data`, while
  `fastq-to-fasta.sh` writes its FASTA file to `project-karoly/data`.

### Investigations
- `htseq-count-validation/run-hisat2.sh` passes the same R1 file to `-1` and
  `-2` and runs `hisat2` with `-p 4` under `--cpus-per-task=1`.
- `generate-count-table/generate-count-table.rmd` reads
  `GSE96058_Sample_Mapping.csv`, but the only code that uses it is commented
  out. It also loads `xml2`, `httr` and `rvest` without using them.
- `talon-validation/talon-validation.rmd` reads a TALON abundance file into
  `talon_abundance` but never uses it.

### Wrappers
- `biowdl-samplesheet/generate.py`: an odd number of lines in paired mode
  crashes on `None.strip`, a bare `-t` leaves `input_type` empty and writes
  an empty samplesheet, `samplesheet.csv` is always written to the current
  directory, and the backslash-continued `help` strings contain stray spaces.
- `reference-indexing/download.sh` downloads human GRCh38 files, but its last
  command and the other `reference-indexing/` scripts name mouse GRCm38
  files. It downloads `snp151Common.txt.gz`, but the `awk` command reads
  `snp151Common.txt`.
- `reference-indexing/hisat2-indexing.sh` extracts splice sites and exons,
  but no script runs `hisat2-build`.
- `reference-indexing/gtf-indexing.sh` runs `gtfToGenePred` without `./`, so
  it works only when the current directory is in `PATH`.
- `slurm-commands/slurm-commands.sh` is a cheat sheet of commands with
  placeholders such as `<jobid>`, so it is not a runnable script.

## Documentation Review
The notes and method descriptions were copy-edited without changing what
they say. Checking them against the files in this repository showed the
points below, which are left open.

### Presentations
- [EXAMPLE-TRANSCRIPT-READ-COUNTS.md](presentations/flair-pipeline/results/EXAMPLE-TRANSCRIPT-READ-COUNTS.md)
  gives the counts 19 (default) and 20 (stringent) for ENST00000196061 and 9
  and 20 for ENST00000216237. The `enst*.txt` read lists next to it hold 47
  (regular) and 46 (stringent) read identifiers for the first transcript and
  53 and 48 for the second. Each stringent list is a subset of its regular
  list, yet the stringent count is the higher one in both rows, so what the
  counts measure is not recorded.
- [SPEAKER-NOTES.md](presentations/talon-wdl-prelude-to-sofia/SPEAKER-NOTES.md)
  ends slide 11 with "Full Splice Match.", but the notes page of that slide in
  `talon-wdl-shorter.pptx` continues "and counted as such.".
- The `SPEAKER-NOTES.md` files follow the notes pages of the decks with
  spelling and grammar corrected. For example, "exists out of" became "consists
  of", and "0,9" became "0.9" on slide 7 of the PacBio deck.
- `talon-abundance-issue/SPEAKER-NOTES.md` also differs in wording: slide 2
  adds "both due to high sensitivity and the quality of the Nanopore data," and
  slide 3 omits "the main author" before Sofia.
- `pacbio-ccs-demultiplexing/SPEAKER-NOTES.md` has a "Slide 18" section with
  "Thank you for your attention!", while the notes page of slide 18 in
  `pacbio.pptx` is empty. The footer of that slide reads the Dutch template
  text "Presentatie voorbeeld".
- Slide 7 of `flair-pipeline/flair.pptx` and
  `flair-pipeline/results/ISOFORM-STATISTICS.md` give the same values under
  swapped sample names. The slide shows 866013 (default) and 976782 (stringent)
  for MON3618, where the file lists them for MON3619, and the other way round.
- `talon-wdl-pipeline/` has no `SPEAKER-NOTES.md`, although the notes pages of
  slides 1 to 28 of `talon-wdl.pptx` hold text.
- `igv-arrows.png` differs between `talon-wdl-prelude-to-sofia/images/`
  (138,739 bytes) and `talon-wdl-pipeline/images/` (194,736 bytes).
- `talon-wdl-pipeline/images/talon-flowchart.png` lacks the last 8 bytes of its
  PNG end chunk, and the CRC of its `mxGraphModel` text chunk does not match.
  The image data are complete.
- [BAM-FORMAT-SPECIFICATION.md](presentations/pacbio-ccs-demultiplexing/references/BAM-FORMAT-SPECIFICATION.md)
  has 8 headings with no text below them, out of 20.

### Project 271
- Step 11 of
  [MATERIAL-AND-METHODS.md](projects/project-271-ribosome-vered/MATERIAL-AND-METHODS.md)
  says the STAR index is built from the Ensembl reference genome, but
  `star-indexing.sh` uses `ensembl.103.transcripts.single.line.fa`, which is
  a transcript FASTA file.
- The method text called the script of step 11 `star_indexing_jasper.sh`.
  That name is not in the repository or its history, so the step links
  `star-indexing.sh`.
- `run_star_ctrl_0.sh` and `run_featurecount_ctrl_0.sh` (steps 12 and 13)
  were never stored in this repository.
- Step 20 of
  [MATERIAL-AND-METHODS.md](projects/project-271-ribosome-vered/MATERIAL-AND-METHODS.md)
  links the root `transform-ratio-table.rmd` and says to filter the table
  with the text file of step 19, but that script reads no ids file. Only the
  versions in the two `*-total-read-count*` folders read
  `filtered_transcript_ids.txt`, and they write the annotated table under a
  different name than step 20 gives.

### Project 334
- [METHODS-TEXT.md](projects/project-334-nanopore-isoforms-thomaidou/text-for-paper/METHODS-TEXT.md)
  describes a filter on the group sums, a filter on the number of samples
  with counts and a cutoff of 10 reads on the group average. The 10-read
  workflow in
  [filter-gtf.rmd](projects/project-334-nanopore-isoforms-thomaidou/filter-abundance-file/filter-gtf.rmd)
  first removes transcripts shorter than 30 bp and finally removes the
  transcripts with the ISM novelty category. The text mentions neither step.
- The output file names in `filter-gtf.rmd` contain `length_minimum_10`, but
  the code keeps transcripts longer than 29 bp. A commented-out earlier
  version used a threshold of 9.
- [ISOSEQ-PIPELINE-DOCUMENTATION.md](projects/project-334-nanopore-isoforms-thomaidou/references/ISOSEQ-PIPELINE-DOCUMENTATION.md)
  mixes the quoted `isoseq refine` usage text (lines 6 to 28, in a code fence),
  tool text without quote marks (lines 34 to 39) and remarks of the author in
  the first person (lines 41 to 48), so it is not clear whether the file is
  owned or third-party.
- [TRANSCRIPTCLEAN-DOCUMENTATION.md](projects/project-334-nanopore-isoforms-thomaidou/references/TRANSCRIPTCLEAN-DOCUMENTATION.md)
  cuts the usage text of `talon_filter_transcripts` (v4.4.2) in the middle of a
  sentence, after "appearing in an".

### Project 367
- `combine-count-tables.rmd` calls sample 45 naive and sample 46 amplified.
  By their barcodes, `sample-045.sh` belongs to row 22 (AMP. L.) and
  `sample-046.sh` to row 23 (NAIVE L.) of the primer table in
  [overview-and-action-points-2-new.docx](projects/project-367-page-dna-anne-fleur/references/overview-and-action-points-2-new.docx),
  which is the opposite order.
- [SAMPLE-AND-SEQUENCE-NOTES.md](projects/project-367-page-dna-anne-fleur/SAMPLE-AND-SEQUENCE-NOTES.md)
  speaks of 21 samples of 21 different tissues, but `create-heatmaps.rmd`
  sorts the samples into three groups with the same seven column names:
  Diaphragm, Gastrocnemius, Triceps, Heart, Liver, Kidney and Brain.

### Direct RNA Basecalling
- [GUPPY-DOCUMENTATION.md](projects/project-direct-rna-basecalling-raquel/references/GUPPY-DOCUMENTATION.md)
  holds only the heading of `--cpu_threads_per_caller` and of
  `--trim_strategy`, and it does not describe the options `-i` and `-s` that
  the scripts use.

## Open Questions
The files do not answer the questions below. Add each answer to the README
of the folder concerned.

### Project 271
- What the motifs and their distal and proximal groups mean, what Sh81
  stands for and what the project was for.
- Why the steps were run again in the `-redo` folders, and what `normalized`
  and `total-read-count` in the folder names mean.
- Where `genomic-approach/counts.txt`, `test.txt` and `test1.txt` come from.
- Which analysis made `annotation.txt` and the two fold change tables of
  `analysis/12_diffexpr/`, none of which are stored.
- What the two other length tables that `check-utr-lengths.rmd` reads hold.

### Project 307
- What the dataset `EGAD00001003121` holds and what the download was for.
- What a line of the input file of `bulk-based-on-requests.sh` holds, and
  where `process-xml.py` belongs in the download order.

### Project 328
- What FR and RF stand for, what the `ARH` samples are and why `ARH25_S25`
  is taken from the RF table.

### Project 334
- Who Thomaidou, Flip, Arnaud and Sofia are, and when the work was done.
- What the research question was, and whether Guppy or Metrichor produced the
  basecalls.
- Which route gave the final transcripts, and which variant of Supplementary
  Table 5 the paper used.
- What "modified" means in the name of the genome FASTA file, and what
  `batch1`, `MON3619_CHR11` and `MON3619_CHR11_Filtered` stand for.
- Why the annotation releases differ: GENCODE v33, Ensembl 99 and 102, and
  EnsDb v86.
- Under which licence `config.yml` and `env.yml` in
  `pipeline-nanopore-ref-isoforms/` may be kept. They are modified versions of
  files of the Oxford Nanopore isoform pipeline. A repository with the same
  name at `github.com/philres` holds both files with a `COPYRIGHT` file that
  reads "(c) 2018 Oxford Nanopore Technologies Ltd." and a `LICENSE.md` with
  the Mozilla Public License 2.0. The files here carry neither. Decide whether
  to add the notice and the licence text or to remove the files. The Mozilla
  Public License 2.0 works per file, so check what it requires before the
  repository is shared.

### Project 335
- What HRD stands for, where the FPKM count table and the HRD score table
  come from, and how `newHRDfileWithPoints.tbl` was made.

### Project 340
- How UMI-tools relates to the files, and what the rewritten headers are used
  for.

### Project 342
- Which organism and experiment the input tables of the four `DOX` files
  describe, what `DOX` stands for, what the cell lines are and which unit the
  `age` values use.

### Project 357
- What the biological question and the samples are, what RPI stands for and
  which annotations the tables `v100` and `v102` come from.

### Project 365
- What the time points T0 to T5, the stages `stage1` to `stage6`, `batch1`
  and the `w10` folder level stand for.
- Why T5 is basecalled on both CPU and GPU, and why IsoQuant and the BAM
  sorting before it leave out T0.
- Which Guppy and FLAIR versions were used, which Conda environment the
  `flair correct` scripts need and how the six time points were combined
  into the `T.All.*` files.
- Where `documentation/flowchart.png` and `references/prep-de.py` come from,
  and under which licence.

### Project 367
- What "page" in the folder name stands for and what `cys`, `sub-cys` and
  `pattern-cys` mean.
- Who wrote the two Perl scripts in `references/`, whether they were used and
  how the files in `text/` were made.

### Project 368
- What treated, untreated and wildtype stand for, which samples belong to
  which group, what the `DE` values -1 and 1 mean and why only five of the 32
  sample names end in `R`.
- What `gsport` is, where it stores the files and how the reads with UMI
  headers led to the tables that the R Markdown file reads.

### Project 369
- What the `american` table is, which columns the positions 38 and 39 and 43
  and 44 refer to and why two samples are removed.
- What `check-fold-change-manually.rmd` was meant to check and why its notes
  list `ADAMTS5` and `IL11`.

### Canu Region Assembly
- What CHM1 and HG002 are, which locus the region covers and what the
  assembly gave.
- How the FASTA file reached the Canu folder, and so which FASTA file was
  assembled.

### Direct RNA Basecalling
- Which samples or organism the reads come from, what `DNA_RNA_Raquel` holds
  and which Guppy version was used.
- Why the methylation script uses a configuration whose name starts with
  `dna_r9.4.1` and sets none of the RNA options of the manual script.

### Docker Images
- How, where and under which names the images were built and published, and
  what `LABEL version` counts.

### Investigations
- What each investigation was meant to show, and how `hisat2`, `samtools` and
  `htseq-count` were installed for the scripts in `htseq-count-validation/`.

### Notes
- Who wrote the three reference documents in `notes/references/` and where
  they come from.

### Presentations
- Where `igv-arrows.png`, `talon-diagram-a.png` and `talon-diagram.png` in
  `talon-wdl-pipeline/images/` come from. No picture embedded in the six decks
  is byte-identical to them.
- Where the flowchart on slide 3 of `flair.pptx` and the picture on slide 14 of
  `talon-wdl.pptx` in `talon-wdl-pipeline/` come from. The `images/` folders
  hold no copy of them.
- Whether the FLAIR deck and the TALON abundance deck use the data of project
  334. No slide or notes page names the project. The introductions of the
  speaker notes and `flair-pipeline/results/ISOFORM-STATISTICS.md` do, and the
  sample names match.
- What part Sofia played. She appears in the folder name
  `talon-wdl-prelude-to-sofia/`, in the notes pages of three decks and on slide
  11 of `talon-abundance-issue.pptx`.

### Wrappers
- Which project the md5sum listings in `biowdl-samplesheet/` belong to.

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.