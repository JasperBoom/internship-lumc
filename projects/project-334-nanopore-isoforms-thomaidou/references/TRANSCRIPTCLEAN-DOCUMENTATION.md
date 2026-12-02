# TranscriptClean:
`Maximum size indel to correct. Default = 5 bp.`
`Maximum distance from annotated splice junction to correct. Default = 5 bp.`

For each noncanonical splice site, TranscriptClean will find the nearest
annotated splice site in the file you provided. By default, if the nearest
splice site is ≤ 5 bp away, the original splice site will be modified to match
the annotated site. If you prefer to use a different distance threshold, you
may change it using the --maxSJOffset option.

# TALON:
`Minimum alignment coverage in order to use a SAM entry. Default = 0.9`
`Minimum alignment identity in order to use a SAM entry. Default = 0`

# Filtering your transcriptome v4.4.2:
If you have run TALON on biological replicates or other datasets you would
like to leverage for quality control, you might want to obtain a filtered
list of transcripts that are 1) known, or 2) reproducible in at least two
of your datasets. To get such a list, run the following TALON utility:

```
talon_filter_transcripts --h

Usage: talon_filter_transcripts [options]

Options:
  -h, --help            show this help message and exit
  --db=FILE             TALON database
  -a ANNOT, --annot=ANNOT
                        The name of the annotation version to use.
                        Will determine which annotation transcripts
                        are considered known or novel relative to.
                        Note: must be in the TALON database.
  -p FILE, --pairings=FILE
                        Optional: A file indicating which datasets
                        should be considered together when filtering
                        novel transcripts (i.e. biological replicates).
                        Format: Each line of the file constitutes a group,
                        with member datasets separated by commas.
                        If no file is provided, then novel transcripts
                        appearing in an
```

# Filtering your transcriptome for isoform-level analysis v5.0:
Before quantifying your results on the isoform level, it is important to
filter the novel transcript models because long-read platforms are prone
to several forms of artifacts. The most effective experimental design for
filtering is to use biological replicates. Some limited filtering is possible
even for singlet datasets, but keep in mind that this is likely to be far les
effective.

The talon_filter_transcripts module generates a whitelist of transcripts that
are either:
a) Known
b) Observed at least n times in each of k datasets.

The default value for n is 5 and the default for k is the total number of
datasets you provide for filtering. In addition, the filter requires that
all n reads used to support a novel transcript must not have evidence of
internal priming (default: internal priming defined as > 0.5 fraction As).
If you wish to disregard internal priming, set --maxFracA
to 1 (not generally recommended).

```
Usage: talon_filter_transcripts [options]

Options:
  -h, --help            show this help message and exit
  --db=FILE             TALON database
  -a ANNOT, --annot=ANNOT
                        Which annotation version to use. Will determine which
                        annotation transcripts are considered known or novel
                        relative to. Note: must be in the TALON database.
  --datasets=DATASETS   Datasets to include. Can be provided as a comma-
                        delimited list on the command line, or as a file with
                        one dataset per line. If this option is omitted, all
                        datasets will be included.
  --maxFracA=MAX_FRAC_A
                        Maximum fraction of As to allow in the window located
                        immediately after any read assigned to a novel
                        transcript (helps to filter out internal priming
                        artifacts). Default = 0.5. Use 1 if you prefer to not
                        filter out internal priming.
  --minCount=MIN_COUNT  Number of minimum occurrences required for a novel
                        transcript PER dataset. Default = 5
  --minDatasets=MIN_DATASETS
                        Minimum number of datasets novel transcripts must be
                        found in. Default = all datasets provided
  --allowGenomic        If this option is set, transcripts from the Genomic
                        novelty category will be permitted in the output
                        (provided they pass the thresholds). Default behavior
                        is to filter out genomic transcripts since they are
                        unlikely to be real novel isoforms.
  --o=FILE              Outfile name
```
