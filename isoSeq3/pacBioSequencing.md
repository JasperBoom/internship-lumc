# QNAME convention
By convention the QNAME (“query template name”) for unrolled reads and subreads
is in the following format:

```
{movieName}/{holeNumber}/{qStart}_{qEnd}
```

Where [qStart, qEnd) is the 0-based coordinate interval representing the span
of the query in the ZMW read, as above.

For CCS reads, the QNAME convention is:

```
{movieName}/{holeNumber}/ccs
```

# Query versus aligned query terminology

A sequence read presented to an aligner is termed a query; typically this query
will be a subsequence of an entire PacBio ZMW read—most commonly, it will be a
subread, which is basecalls from a single pass of the insert DNA molecule.

Upon alignment, generally only a subsequence of the query will align to the
reference genome, and that subsequence is referred to as the aligned query.
Under soft-clipping, the entirety of the query is stored in the aligned BAM,
but the CIGAR field indicates that some bases at either end are excluded from
the alignment.

Abstractly, we denote the extent of the query in ZMW read as [qStart, qEnd)
and the extent of the aligned subinterval as [aStart, aEnd) The following
graphic illustrates these intervals:

![qStart_qEnd.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/qStart_qEnd.png)

In our BAM files, the qStart, qEnd are contained in the qs and qe tags,
(and reflected in the QNAME); the bounds of the aligned query in the ZMW read
can be determined by adjusting qs and qe by the number of soft-clipped bases
at the ends of the alignment (as found in the CIGAR).

# BAM filename conventions

![file_naming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/file_naming.png)

Data in a subreads.bam file should be analysis ready, meaning that all of the
data present is expected to be useful for down-stream analyses. Any subreads
for which we have strong evidence will not be useful (e.g. double-adapter
inserts, single-molecule artifacts) should be excluded from this file and placed
in scraps.bam as a Filtered with an SC tag of F.

# PacBio tag descriptions

* cx: Context (Subread local context Flags)
* ip: IPD (IPD (raw frames or codec V1))
* qe: qEnd (0-based end of query in the ZMW read (absent in CCS))
* qs: qStart (0-based start of query in the ZMW read (absent in CCS))
* rq: Expected Accuracy (Float in [0, 1] encoding expected accuracy)
* sn: Signal Noise (4 floats for the average signal-to-noise ratio of A, C, G, and T (in that order) over the HQRegion)
* zm: ZMW (ZMW hole number)
* RG: Read Group

![file_naming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/context_flags.png)

![file_naming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/read_group.png)
