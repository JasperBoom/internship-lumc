# QNAME convention:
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

In our BAM files, the qStart, qEnd are contained in the qs and qe tags,
(and reflected in the QNAME); the bounds of the aligned query in the ZMW read
can be determined by adjusting qs and qe by the number of soft-clipped bases
at the ends of the alignment (as found in the CIGAR).

# Query versus aligned query terminology

A sequence read presented to an aligner is termed a query; typically this query will be a subsequence of an entire PacBio ZMW read—most commonly, it will be a subread, which is basecalls from a single pass of the insert DNA molecule.

Upon alignment, generally only a subsequence of the query will align to the reference genome, and that subsequence is referred to as the aligned query. Under soft-clipping, the entirety of the query is stored in the aligned BAM, but the CIGAR field indicates that some bases at either end are excluded from the alignment.

Abstractly, we denote the extent of the query in ZMW read as [qStart, qEnd) and the extent of the aligned subinterval as [aStart, aEnd) The following graphic illustrates these intervals:

# BAM filename conventions


