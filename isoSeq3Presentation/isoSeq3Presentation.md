# cx:
Some algorithms can make use of knowledge that a subread was flanked on both
sides by adapter or barcode hits, or that the subread was in one orientation
or the other (as can be deduced when asymmetric adapters or barcodes are used).

To facilitate such algorithms, we furnish the cx bitmask tag for subread
records. The cx value is calculated by binary OR-ing together values from
this flags enum:

enum LocalContextFlags  
{  
    ADAPTER_BEFORE = 1,  
    ADAPTER_AFTER  = 2,  
    BARCODE_BEFORE = 4,  
    BARCODE_AFTER  = 8,  
    FORWARD_PASS   = 16,  
    REVERSE_PASS   = 32  
};

Orientation of a subread (designated by one of the mutually exclusive
FORWARD_PASS or REVERSE_PASS bits) can be reckoned only if either the
adapters or barcode design is asymmetric, otherwise these flags must be
left unset. The convention for what is considered a “forward” or “reverse”
pass is determined by a per-ZMW convention, defining one element of the
asymmetric barcode/adapter pair as the “front” and the other as the “back”.
It is up to tools producing the BAM to determine whether to use adapters or
barcodes to reckon the orientation, but if pass directions cannot be
confidently and consistently assessed for the subreads from a ZMW, neither
orientation flag should be set. Tools consuming the BAM should be aware that
orientation information may be unavailable for subreads in a ZMW, but if is
available for any subread in the ZMW, it will be available for all subreads
in the ZMW.

The ADAPTER_* and BARCODE_* flags reflect whether the subread is flanked by
adapters or barcodes at the ends.

This tag is mandatory for subread records, but will be absent from non-subread
records (scraps, ZMW read, CCS read, etc.)

| Tag | Type | Description |
|-----|-----|-----|
| cx | i | Subread local context Flags |

| Scenario | bc | bq | cx |
|-----|-----|-----|-----|
| No barcodes, end-to-end, unknown orientation | absent | absent | 1+2 = 3 |
| Asymmetric barcodes, end-to-end, forward pass | {1, 37} | 35 | 1+2+4+8+16 = 31 |
| Symmetric barcodes, end-to end | {8, 8} | 33 | 1+2+4+8 = 15 |
| Barcoded, HQ region terminates before second barcode; unknown orientation | {8, 8} | 33 | 1+4 = 5 |

# sn:
| Tag | Type | Description |
|-----|-----|-----|
| sn | B,f | 4 floats for the average signal-to-noise ratio of A, C, G, and T (in that order) over the HQRegion |

# RG:
@RG (read group) header entries:

Read group identifiers for PacBio data are calculated as follows:
* RGID_STRING := md5(movieName + "//" + readType))[:8]
* RGID_INT    := int32.Parse(RGID_STRING)

# rq:
| Tag | Type | Description |
|-----|-----|-----|
| rq | f | Float in [0, 1] encoding expected accuracy |

# CCS
```
ccs --min-rq 0.9 \
    --report-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/reportFileMarch.txt \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/logFileMarch.txt \
    --log-level INFO \
    --num-threads 4 \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-4-march-2018.subreads.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam
```

# CCS report
Below SNR threshold
```
Signal-to-Noise Ratio.
```

Heteroduplexes
```
In general, whenever bases on one strand of the SMRTbell are not the reverse
complement of the other strand, as small as a single base A with a matching G.
ccs would polish this to one of the bases and reflect the ambiguity in the
base QV. In our case, when one strand has more than 20 additional bases that
the other strand does not have, ccs won't be able to converge to a consensus
sequence, and consequently will remove the ZMW and increase the counter for
heteroduplexes found in the ccs_report.txt file.
```

Draft generation error
```
Subreads don't agree to generate a draft sequence.
```

CCS did not converge
```
Draft has too many errors that can't be polished in time.
```

# LIMA
```
lima --num-threads 4 \
     --split-bam-named \
     --ccs \
     --min-score 40 \
     --same \
     --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/march.log \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam \
     /exports/sasc/project-293-RNAseqJurrien/talon/meta/marchBarcodes.fasta \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/sample_1_4_march_2018.fl.bam
```

# min score (barcode score)
Barcode score and clipping position are computed by a Smith-Waterman algorithm.
The dynamic-programming matrix has the barcode on the vertical and the target
sequence on the horizontal axis. The initialization of the first row and column
follows a glocal alignment; global in the reference, local in the query. The
best score is determined by chosing the maximum in the last row, which is also
the clipping position. This allows us to skip overhang from the adapter or alien
DNA like primer IDs or known as molecular identifiers.

For the trailing barcode region, the sequence of the reference window gets
reverse-complemented and the clipping position gets transformed back into the
correct coordinate system.

The barcode score is an indicator how well the chosen barcode pair matches.
After identifying the highest barcode score, it gets normalized:

```
(100 * sw_score) / (sw_match_score * barcode_length)
```

The range is between 0 and 100, whereas 0 is no hit and 100 perfect match.
The provided mean score is the mean of both normalized barcode scores.

Threshold for the average barcode score of the leading and trailing ends.
ZMWs with barcode score below N are omitted. The default is 0. It is advised to
set it to 26.

# min end score
This threshold is applied to the two individual barcode scores, the leading and
trailing barcode. ZMWs with at least one individual barcode score below N are
omitted. The default is 0.

Simplified example: A ZMW is tagged with two barcodes A and B. All leading
barcode regions match to A with score 90 and all trailing barcode regions match
B with score 30. On average, the barcode score is (90+30)/2=60. Option
--min-end-score filters on an individual barcode level, checking 90 and 30.
Using --min-end-score 45, this ZMW would not pass, because B is below the
threshold.

This filter can be used to remove ZMWs that have one good and one bad call,
only useful for asymmetric barcoding schemes with different barcodes in a pair.
For libraries with the same barcode in pair, this option is identical
to --min-score.

# min score lead
The score lead measures how close the best barcode call is to the second best.
Possible solutions without seeing your data:

* Is that sample actually barcoded?
* Are your barcode sequences genetically too close for SMRT sequencing? Try CCS2
  calling first and demultiplex with --ccs.
* Are the synthesized products clean and not degenerate?
* Did the sequencing run perform optimally, is the accuracy in the expected range?
* Did you run lima twice, first on the original and then on the already
  demultiplexed data? This is not supported, as the barcodes have been clipped and removed.

Try to decrease --score-lead, with the potential risk of introducing false positives.

# min ref span
Option --min-ref-span defines the minimum reference span relative to the barcode
length to call a barcode region scoring.
