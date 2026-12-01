# Widespread Influence of 3'-End Structures on Mammalian mRNA Processing and Stability
## Introduction:
* In silico analyses show that, un-like ncRNAs with structure-dependent
  functions, mRNAs are not predicted to be more stably folded than random
  sequences with the same nucleotide composition, even when only 5' or 3'
  untranslated regions (UTRs) are considered, raising questions as to whether
  most predicted structures in mRNAs are functional.
* Moreover, high-throughput chemical probing of mRNAs from diverse eukaryotes
  shows that substantially fewer regions are structured in cells than in vitro,
  in part due to ATP-dependent cellular processes that unfold mRNA structures.
* Cleavage and polyadenylation of Pol II transcripts are critical for
  transcription termination, cytoplasmic localization, RNA stability, and
  translation.
* Cleavage and polyadenylation depend on a set of well-positioned sequence
  motifs, mainly an upstream poly(A) signal (PAS), typically AAUAAA or AUUAAA,
  and a downstream U/G-rich or U-rich motif.
* Previous mutagenesis studies of a few model 30regions show that efficient
  processing requires a narrow range of 10–30 nt between the PAS and the
  cleavage-and-polyadenylationsite, hereafter called the poly(A) site.
* However, some human mRNAs appear to use a PAS that falls >30 nt upstream of
  the poly(A) site.
* RNA folding is proposed to facilitate the processing of these endog-enous
  cellular mRNAs by bringing poly(A) sites closer to the PASs.
* However, whether endogenous 3' regions are capable of folding and are
  actually folded in cells is an open question, as no endogenous mammalian genes
  have been shown to depend on this mechanism. We set out to answer this
  question and in the process discovered that, for many mRNAs, the 3'-end region
  is a privileged part of the mRNA that is less subject to the unfolding that
  happens else-where. Moreover, this folding of mRNA 3' regions also enhances
  mRNA stability and can influence the expression of downstream genes.

## Results:
* Although a clear preference for a PAS–poly(A) site distance of 13–25 nt was
  observed, of the 19,624 mRNAs with a canonical PAS (AAUAAA or AUUAAA) within
  100 nt of the poly(A) site, 2,545 (13%) had a PAS–poly(A) site distance
  of >27 nt.
* Of these 2,545, most (1,763) had no alternative PASs within 10–30 nt of the
  poly(A) site, suggesting that most of these distal canonical PASs were
  functional despite their suboptimal distances from the poly(A) sites.
* To examine the possibility that RNA structure influences the efficiency of
  3'-end processing, we computationally folded the sequences between the PAS
  and poly(A) sites in these artificial 3'-end regions using RNAfold.
  Compared to transcripts that were of identical length but not cleaved at the
  query poly(A) site, cleaved transcripts had lower predicted ensemble free
  energy (DG) when the PAS–poly(A) site distance exceeded 27 nt, which suggested
  that RNA structures facilitated processing at poly(A) sites with distal PASs.
* Interestingly, for transcripts with intermediate distances (17–27), the
  opposite was observed, implying that structure was slightly disfavored at
  these distances.
* A striking difference was observed on each side of this diagonal, with
  PAS-downstream regions (top right) predicted to be more folded than
  PAS-upstream regions (bottom left).
* For regions with PAS–poly(A) site distances ranging from 20–29 to 80–89 nt,
  the PAS-downstream sequences tended to have more stable predicted structures
  than their shuffled control sequences.
* In contrast, length-matched PAS-upstream sequences were not predicted to be
  significantly more stable than their shuffled control sequences.
* Like our results from artificial 3'-end regions, our analyses of endogenous
  3'-end regions strongly suggested that RNA structures facilitate the
  processing at poly(A) sites with distal PASs. Of the 14,771 genes represented
  by our 43,850 poly(A) sites, 5,197(or 35%) had at least one poly(A) site with
  a distal PAS (>27 nt upstream) and thus are potentially under the influence
  of RNA structure.
* To develop a method more suitable for examining folding in mRNA 3'-end
  regions, we combined features of DMS-seq with those of a method for profiling
  3' ends called poly(A)-primedsequencing or 2P-seq.
* In this hybrid method, we treated the cells with DMS, isolated polyadenylated
  RNA, fragmented this RNA by partial digestion with ribonuclease T1
  (which cuts after G), purified fragments with a poly(A) tail, reverse
  transcribed these fragments using a primer that pairs to the beginning of
  poly(A) tails, and then sequenced the cDNA.
* We call this hybrid assay DIM-2P-seq (DMS-induced mutations mapped by 2P-seq).
* For this mRNA, cleavage and polyadenylation nearly always occurs 28–30 nt
  downstream of a highly conserved PAS, which would lead to very poor processing
  unless rescued by RNA folding.
* In summary, our global intracellular probing results indicated that segments
  within 3'-end regions that spanned PASs and poly(A) sites were often folded
  in vivo despite the tendency of structures elsewhere in mRNAs to be less
  folded. These results motivated experiments to explore functional
  ramifications for the folding of this privileged mRNA region.
* To establish causality and further quantify the effect of folding on the
  processing at poly(A) sites, we performed a high-throughput analysis of many
  variants of a highly conserved predicted stem-loop in the 3'-end region of
  centromere protein B (CENPB) mRNA. The 3'-end processing of this abundant
  mRNA occurs 43 nt downstream of the AAUAAA motif yet is highly precise
  and efficient, as 3P-seq detects no other poly(A) sites between this poly(A)
  site and the downstream gene (Figure 4A). This high processing efficiency
  despite such an extended PAS–poly(A) site distance is presumably facilitated
  by a 29-nt stem-loop predicted to reduce the effective distance to 16 nt
  (assuming the stem-loop contributed 2 nt). The predicted stem-loop appears to
  have been conserved across 62 sequenced mammalian genomes, with 3 of its 11
  base pairs undergoing covariation that maintained pairing (Figure 4A).
* Having confirmed the accuracy and robustness of our measurements, we examined
  the relationship between variant usage and folding potential. A strong
  correlation between poly(A)-site usage and predicted folding stability was
  observed (r s = 0.76; Figure 4C), indicating that RNA folding is critical for
  CENPB poly(A)-site usage.
* In contrast, single-nucleotide substitutions in the loop or in wobble or
  mismatched pairs had less effect, with slight increases in usage for changes
  predicted to stabilize the structure, including mutations in the first
  base-pair that converted the G–U wobble to a C–G or U–A base-pair, and
  mutations that converted the internal C–A mismatch to a U–A or C–G
  base-pair (Figure 4D).
* Thus, our saturating mutation–rescue analysis confirmed a causal role for RNA
  structure in enhancing poly(A)-site usage.
* As observed in our experimental examination of ectopically expressed mRNAs
  (Figures 1 and 4), the accumulation of mRNAs endogenously expressed from
  these genomic mutants strongly correlated with predicted 3'-end folding.
  These results indicated that 3'-end folding facilitates 3'-end processing of
  mRNAs endogenously expressed from their native genomic locus.
* In addition to altering the predicted 3 0 -end structure, the Cas9-induced
  deletions shortened the distance between the PAS and poly(A) site (Figure 5A).
  However, the beneficial effect of this shortening was not apparent until the
  PAS–poly(A) site distances were reduced to less than 28 nt (Figure 5C).
  Presumably the detrimental structural consequences of the more moderate
  deletions offset the favorable effects of these deletions on the PAS–poly(A)
  site distance. Interestingly, several mutants for which the deletion removed
  most of the stem-loop and created PAS–poly(A) site distances of about 15 nt
  were processed with efficiencies resembling or exceeding that of wild-type.
* Although consistent with the model in which the stem-loop structures merely
  function to reduce effective distance, these results raised the question as
  to why the stem-loop structures have not been deleted over the course of
  evolution to achieve the most efficient usage.
* One potential advantage of the structures is that they provide an opportunity
  for regulation through factors or conditions that influence stem-loop folding.
