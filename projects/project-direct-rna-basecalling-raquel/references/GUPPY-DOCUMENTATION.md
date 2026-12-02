# Nanopore basecalling:
https://community.nanoporetech.com/protocols/Guppy-protocol/v/gpb_2003_v1_revq_14dec2018/setting-up-a-run-configurations-and-parameters

## Config files - variable parameters:
In addition, Guppy must know which basecalling configuration to use.
This can be provided in one of two ways:

By selecting a flow cell and a kit:
```
Flow cell (-f or --flowcell):
The name of the flow cell used for sequencing (e.g. FLO-MIN106).
```
```
Kit (-k or --kit):
The name of the kit used for sequencing (e.g. SQK-LSK109).
```

Or by selecting a config file:
```
Config (-c or --config):
Either the name of the config file to use, or a full path to a config file
(see the section below). If the argument is only the name of a config file
then it must correspond to one of the standard configuration files provided
by the package.
```

Note:
If you use the --config argument, the --flowcell and --kit arguments will
be ignored. When in doubt, select a flow cell and kit and do not use --config.

## Number of parallel callers (--num_callers):
Number of parallel basecallers to create. A thread will be spawned for each
basecaller to use. Increasing this number will allow Guppy to make better
use of multi-core CPU systems, but may impact overall system performance.

## Reads per FASTQ file (-q or --records_per_fastq):
The number of reads to put in a single FASTQ file (see output format below).
Set this to zero to output all reads into one file (per run id, per caller).
The default value is 4000.

## Perform FASTQ compression (--compress_fastq):
Flag to enable gzip compression of output FASTQ files; this reduces file size
to about 50% of the original.

## Reverse RNA sequence (--reverse_sequence):
Reverse the called sequence (used for RNA sequencing, as RNA strands
translocate through the pore in the 3’ to 5’ direction). The default value is
"false" for DNA sequencing and "true" for RNA sequencing.

## Perform U to T substitution (--u_substitution):
Substitute 'U' for 'T' in the called sequence (for RNA sequencing). The
default value is "false" for DNA sequencing and "true" for RNA sequencing.

## (--cpu_threads_per_caller):

## (--trim_strategy):

## .fast5 file output (--fast5_out):
Flag to enable outupt of .fast5 files containing original raw reads, event
data from basecall and basecall result sequence. Off by default.

## Q-score filtering (--qscore_filtering):
Flag to enable filtering of reads into pass/fail folders inside the output
folder, based on their strand q-score. Off by default. See --min_qscore

## Minimum q-score (--min_qscore):
The minimum q-score a read must attain to pass qscore_filtering. The default
value for this is 7, roughly corresponding to basecall accuracy of 85%.

## Nested output folder structure (--nested_output_folder):
Optional flag, which if set will cause FASTQ files to be output to a nested
folder structure similar to that used by MinKNOW.
