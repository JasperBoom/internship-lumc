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
* np: Number Of Passes (NumPasses (1 for subreads, variable for CCS—encodes number of complete passes of the insert))

![file_naming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/context_flags.png)

![file_naming.png](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/read_group.png)

# PacBio exclamation marks
```
"The subread-bam/fastq files do not have quality values associated to the bases.
In fact none of our SMRT Analysis tools use or need them (e.g. the much improved
CCS2 algorithm doesn't need the qualities anymore), and because there is no
"placeholder" quality value as far as I know (like N for bases), the qualities
in the BAM files are set to the lowest value "!"."
```

# Pre-extension
## General SMRT sequencing:
PacBio SMRT sequencing operates within a silicon chip (a SMRTcell) fabricated
to contain a large number of microscopic holes (ZMWs, or zero-mode waveguides),
each assigned a hole number.

Within a ZMW, PacBio SMRT sequencing is performed on a circularized molecule
called a SMRTbell. The SMRTbell, depicted below, consists of:

* The customer’s double-stranded DNA insert (with sequence I, read following
  the arrow).
* (optional) Double-stranded DNA barcodes (sequences BL,BR) used for multiplexing
  DNA samples. While the barcodes are optional, they must be present at both ends
  if present at all. Barcodes may or may not be symmetric, where symmetric means BL=BRCR.
* SMRTbell adapters (sequences AL,AR), each consisting of a double stranded stem
  and a single-stranded hairpin loop. Adapters may or may not be symmetric,
  where symmetric means AL=AR.

![SMRTbell](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/smrtbell.png)

The ZMW read is the full output of the instrument/basecaller upon observing this
series of incorporations, subject to errors due to optical and other limitations.
Adapter regions and barcode regions are the spans of the ZMW read corresponding
to the adapter and barcode DNA. The subreads are the spans of the ZMW read
corresponding to the DNA insert.

One complication arises when one considers the possibility that a ZMW might not
contain a single sequencing reaction. Indeed it could could contain zero—in
which case the ensuing basecalls are a product of background noise—or it could
contain more than one, in which case the basecall sequence represents two
intercalated reads, effectively appearing as noise. To remove such noisy sequence,
the high quality (HQ) region finder in PostPrimary algorithmically detects a
maximal interval of the ZMW read where it appears that a single sequencing
reaction is taking place. This region is designated the HQ region, and in the
standard mode of operation, PostPrimary will only output the subreads detected
within the HQ region.

![ZMWread](https://github.com/JasperBoom/lumc-work-storage/blob/master/isoSeq3/imagesReadme/zmwread.png)

Unaligned BAM files representing the subreads will be produced natively by the
PacBio instrument. The subreads BAM will be the starting point for secondary
analysis. In addition, the scraps arising from cutting out adapter and barcode
sequences will be retained in a scraps.bam file, to enable reconstruction of
HQ regions of the ZMW reads, in case the customer needs to rerun barcode finding
with a different option.

## Pre-extension explained:
```
PacBio’s CCS system works by adding hairpin adapters ligated on each end of the
linear DNA molecule, to create a “SMRTbell” template. The polymerase, bound to
the adapter, moves from the adapter across the DNA insert, adding bases and
creating the read of the sequence. CCS produces HiFi (high fidelity) reads by
going around the adapter multiple times, continuing until the polymerase “dies”
creating multiple passes of the same molecule. Typically, CCS is not considered
a long-read technology. Wenger notes that the tradeoff to the platform’s high
accuracy has been been reads that are 1000–2000-bases long. But, here, they have
used the CCS approach to generate reads over 10,000 bases long.
```

```
Wenger says that one key was the technical innovation described in the paper
known as “pre-extension”. Because PacBio sequencing relies on a camera taking
frames, like in a movie, the polymerases are all independent of one another.
They’ll keep adding nucleotides until they die and end the read.
```

```
The polymerases fall off for different reasons, commonly because the DNA is
damaged. To this end, PacBio’s system is held captive to the quality of the
DNA that is put on the instrument. So, they devised a way to minimize the
amount of damaged DNA that gets placed on the instrument by selecting for
undamaged DNA molecules. Wenger explains that they start the sequencing
reaction before loading the DNA onto the instrument. After a few hours of
extension, if the polymerase is still going, they conclude that the DNA is
undamaged. Selectively loading that DNA onto the instrument is the key to
getting long reads using their CCS method.
```

```
In addition to this, the researchers ensured that the selected DNA molecules
are all about the same size by employing the SageELF instrument (made by Sage
Science in Beverly, MA). Because they knew the size of the molecules, they knew
the best duration for the pre-extension. This novel tweak was key to the process
because it allowed the polymerase to go much farther once inside the sequencing
instrument. This was “the last thing holding back the polymerase from stopping,”
notes Wenger.
```

# Source(s)
* https://pacbiofileformats.readthedocs.io/en/3.0/BAM.html
* https://pacbiofileformats.readthedocs.io/en/3.0/Primer.html
* https://www.genengnews.com/insights/dna-sequencing-accuracy-comes-a-long-way/
