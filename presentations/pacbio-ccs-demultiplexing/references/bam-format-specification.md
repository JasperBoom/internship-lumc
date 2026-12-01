# BAM format specification for PacBio:
The BAM format is a binary, compressed, record-oriented container format for
raw or aligned sequence reads. The associated SAM format is a text
representation of the same data. The specifications for BAM/SAM are maintained
by the SAM/BAM Format Specification Working Group.

PacBio-produced BAM files are fully compatible with the BAM specification. In
this document we describe the way we make use of the extensibility mechanisms
of the BAM specification to encode PacBio-specific information, as well as
conventions we adhere to.

An example file adhering to this specification will be maintained in the pbcore
Python library.

## Version:
The PacBio BAM specification version described here is 3.0.4. PacBio BAM files
adhering to this spec contain the tag pb:3.0.4 in the @HD header.

## Coordinate conventions:
The BAM format uses a 0-based coordinate system to refer to positions and
intervals on the reference.

PacBio also uses a 0-based coordinate system to refer to positions and intervals
within sequence reads. Positions in PacBio reads are reckoned from the first
ZMW read base (as base 0), not the first base in the HQ region.

Perhaps confusingly, the text SAM format uses 1-based coordinate system.

Note that following the SAM/BAM specification, 0-based coordinate intervals are
defined as half-open (end exclusive) while 1-based intervals are closed.

## Query versus aligned query terminology:
A sequence read presented to an aligner is termed a query; typically this query
will be a subsequence of an entire PacBio ZMW read—most commonly, it will be a
subread, which is basecalls from a single pass of the insert DNA molecule.

Upon alignment, generally only a subsequence of the query will align to the
reference genome, and that subsequence is referred to as the aligned query.
Under soft-clipping, the entirety of the query is stored in the aligned BAM,
but the CIGAR field indicates that some bases at either end are excluded
from the alignment.

Abstractly, we denote the extent of the query in ZMW read as [qStart, qEnd)
and the extent of the aligned subinterval as [aStart, aEnd) The following
graphic illustrates these intervals:

![qCoordiantes.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/qCoordiantes.png)

In our BAM files, the qStart, qEnd are contained in the qs and qe tags,
(and reflected in the QNAME); the bounds of the aligned query in the ZMW
read can be determined by adjusting qs and qe by the number of soft-clipped
bases at the ends of the alignment (as found in the CIGAR).

## QNAME convention:
By convention the QNAME ("query template name") for unrolled reads and subreads
is in the following format:

```
{movieName}/{holeNumber}/{qStart}_{qEnd}
```

Where {qStart, qEnd} is the 0-based coordinate interval representing the span 
of the query in the ZMW read, as above.

For CCS reads, the QNAME convention is:

```
{movieName}/{holeNumber}/ccs
```

## CIGAR conventions:
The "M" CIGAR op (BAM_CMATCH) is forbidden in PacBio BAM files. PacBio BAM
files use the more explicit ops "X" (BAM_CDIFF) and "=" (BAM_CEQUAL). PacBio
software will abort if BAM_CMATCH is found in a CIGAR field.

## BAM filename conventions:
![fileNaming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/fileNaming.png)

Data in a subreads.bam file should be analysis ready, meaning that all of the
data present is expected to be useful for down-stream analyses. Any subreads
for which we have strong evidence will not be useful (e.g. double-adapter
inserts, single-molecule artifacts) should be excluded from this file and placed
in scraps.bam as a Filtered with an SC tag of F.

## BAM sorting conventions:
Aligned PacBio BAM files shall be sorted by position in the standard fashion as
done by samtools sort. The BAM @HD::SO tag shall be set to coordinate.

Unaligned PacBio BAM files shall be sorted by QNAME, so that all subreads from
a ZMW hole are stored contiguously in a file, with groups by ZMW hole number in
numerical order, and within a ZMW, numerically by qStart. In case subreads and
CCS reads are combined in a BAM, the CCS reads will sort after the subreads
(ccs follows {qStart}_{qEnd}). Note that this sorting is not strictly
alphabetical, so we shall set the BAM @HD::SO tag to unknown.

## Use of headers for file-level information:

## Use of read tags for per-read information:

## Use of read tags for per-read-base information:

## How to annotate scrap reads:

## QUAL:
The QUAL field in BAM alignments is intended to reflect the reliability of a
basecall, using the Phred-encoding convention, as described in the SAM spec.

Both CCS and raw read BAM files respect this convention; historically, and for
the present moment, the encoded probability reflects the confidence of a
basecall against alternatives including substitution, deletion, and insertion.

"We expect that more details will follow here in a later spec revision."

## Subread local context:
Some algorithms can make use of knowledge that a subread was flanked on both
sides by adapter or barcode hits, or that the subread was in one orientation
or the other (as can be deduced when asymmetric adapters or barcodes are used).

To facilitate such algorithms, we furnish the cx bitmask tag for subread
records. The cx value is calculated by binary OR-ing together values from
this flags enum:

![contextFlags.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/contextFlags.png)

Orientation of a subread (designated by one of the mutually exclusive
FORWARD_PASS or REVERSE_PASS bits) can be reckoned only if either the adapters
or barcode design is asymmetric, otherwise these flags must be left unset. The
convention for what is considered a "forward" or "reverse" pass is determined
by a per-ZMW convention, defining one element of the asymmetric barcode/adapter
pair as the "front" and the other as the "back". It is up to tools producing
the BAM to determine whether to use adapters or barcodes to reckon the
orientation, but if pass directions cannot be confidently and consistently
assessed for the subreads from a ZMW, neither orientation flag should be set.
Tools consuming the BAM should be aware that orientation information may be
unavailable for subreads in a ZMW, but if is available for any subread in the
ZMW, it will be available for all subreads in the ZMW.

The ADAPTER_* and BARCODE_* flags reflect whether the subread is flanked by
adapters or barcodes at the ends.

This tag is mandatory for subread records, but will be absent from non-subread
records (scraps, ZMW read, CCS read, etc.)

![picture]()

## Barcode analysis:
In multiplexed workflows, we record per-subread tags representing the barcode
call and a score representing the confidence of that call. The actual data used
to inform the barcode calls—the barcode sequences and associated pulse
features—will be retained in the associated scraps.bam file, so that bam2bam
can be used at a later time to reconstitute the full-length ZMW reads in order,
for example, to repeat barcode calling with different options.

![picture]()

* Both the bc and bq tags are calculated per-ZMW, so every subread belonging to
  a given ZMW should share identical bc and bq values. The tags are also
  inter-depedent, so if a subread has the bc tag, it must also have a bq tag
  and vise-versa. If the tags are present for any subread in a ZMW, they must
  be present for all of them. In the absence of barcodes, both the bc and bq
  tags will be absent.
* The bc tag contains the barcode call, a uint16 representing the inferred
  forward and reverse barcodes sequences (as determined by their ordering in
  the Barcode FASTA), or more succinctly, it contains the integer pair BF,BR.
  Integer codes represent 0-based position in the FASTA file of barcodes.
* The integer (int) bq tag contains the barcode call confidence. If the
  BarcodeQuality element of the header is set to Score, then the tag represents
  the mean normalized sum of the calculated Smith-Waterman scores that support
  the call in the bc tag across all subreads. For each barcode, the sum of the
  Smith-Waterman score is normalized by the length of the barcode times the
  match score, then multiplied by 100 and rounded; this provides an integer
  value between 0 - 100. On the other hand, if the value of the header-tag is
  Probability instead, then the tag value is a the Phred-scaled posterior
  probability that the barcode call in bc is correct. In both cases, the value
  will never exceed the int8 range, but for backward-compatibility reasons we
  keep the BAM bq as int. This contract allows the PBI to store bq as a much smaller int8`.

Barcode information will follow the same convention in CCS output
(ccs.bam files).

## Examples (subreads):

## Alignment: the contract for a mapper:

## Alignment: soft-clipping:

## Encoding of kinetics pulse features:

## Source(s):
* https://pacbiofileformats.readthedocs.io/en/3.0/BAM.html
* https://pacbiofileformats.readthedocs.io/en/3.0/Primer.html
* https://www.genengnews.com/insights/dna-sequencing-accuracy-comes-a-long-way/
