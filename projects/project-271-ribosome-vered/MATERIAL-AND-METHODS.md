# Project 271 Motif Check
This document lists the 20 steps of the motif check for project 271. The steps
search the three prime UTR of every Ensembl v103 transcript for three motifs,
count the reads that overlap the motif locations and compare the distal and
proximal counts. Each step lists its output files and the script that
produced them, with a link relative to this folder.

The output file names are the names the scripts wrote on the cluster. The
`run_star_ctrl_0.sh` and `run_featurecount_ctrl_0.sh` scripts are not stored
in this repository. The `-redo` folders in `coverage-three-prime-utr/` hold
the redone runs of steps 14 to 20, and the shell scripts in that folder use
them.

## Steps
1. Sort the Ensembl GTF annotation file (v103) and use nano to remove the GTF
   header lines.
   - Output: `Homo_sapiens.GRCh38.103.sorted.gtf`
2. Replace the `transcript_name` metadata field with the following
   information: "transcriptID $ score $ strand $ frame".
   - Output: `ensembl.103.gtf`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
3. Use gffread to extract transcript sequences with the GTF file from the
   previous step. Make sure that gffread includes the metadata column of the
   GTF file in the transcript header.
   - Output: `ensembl.103.transcripts.fa`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
4. Use grep to extract all lines from the previous GTF file that contain the
   string "three_prime_utr".
   - Output: `ensembl.103.three.prime.utr.gtf`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
5. Replace all strings "three_prime_utr" with "transcript".
   - Output: `ensembl.103.three.prime.utr.gffread.gtf`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
6. Sort the previous GTF file using IGV tools.
   - Output: `ensembl.103.three.prime.utr.gffread.sorted.gtf`
7. Use gffread to extract the three prime UTR regions using the previous GTF
   file.
   - Output: `ensembl.103.three.prime.utr.gffread.sorted.fa`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
8. Use awk to turn both the transcript FASTA file and the three prime UTR
   FASTA file into single-line nucleotide files instead of the multi-line
   structure that gffread outputs.
   - Output: `ensembl.103.transcripts.single.line.fa`
   - Output: `ensembl.103.three.prime.utr.single.line.fa`
   - Script: [generate-files.sh](manual-motif-finding/transcriptomic-approach/generate-files.sh)
9. Loop through the three prime UTR FASTA file. Store the header and the
   associated nucleotides in a dictionary. All headers in this FASTA file are
   transcript IDs, so if a three prime UTR consists of more than one three
   prime UTR exon, the transcript ID appears multiple times. This is handled
   by checking whether the ID already exists in the dictionary. If it does,
   concatenate the new nucleotide string with the one in the dictionary. At
   the end of the file, calculate the total lengths for all transcripts in the
   dictionary. This results in the lengths of the three prime UTR regions.
   - Output: `ensembl.103.three.prime.utr.single.line.lengths.tbl`
   - Script: [generate-gtf.py](manual-motif-finding/transcriptomic-approach/generate-gtf.py)
10. Loop through the transcript FASTA file. Use the three prime UTR lengths
    from the length table to extract the nucleotides of the three prime UTR
    region of each transcript. This is done by subtracting the three prime UTR
    length from the transcript length and isolating the sequence from that
    position to the end of the transcript. The following three motifs are
    considered: AATAAA (distal), CCYTCY (proximal) and CWGGYC (proximal). For
    ambiguity codes, a regex version of the sequence is created. Using the
    Python `re` package, all locations of these three motifs are searched for
    in every transcript. A GTF file is created with all locations of the three
    motifs across all transcripts. Information such as the strand and the
    transcript ID is collected from the transcript FASTA file headers.
    - Output: `motif_positions_AATAAA_CCYTCY_CWGGYC.gtf`
    - Script: [check-motifs.py](manual-motif-finding/transcriptomic-approach/check-motifs.py)
11. Create a STAR index using the Ensembl reference genome and reference
    annotation v103.
    - Script: [star-indexing.sh](run-star-indexing/star-indexing.sh)
12. Run the STAR alignment in transcriptome mode.
    - Script: `run_star_ctrl_0.sh`, which is not stored in this repository
13. Run featureCounts with the motif GTF file as annotation and count in
    fractions.
    - Script: `run_featurecount_ctrl_0.sh`, which is not stored in this
      repository
14. Combine all sample count tables into one large table.
    - Output: `featurecount_AATAAA_CCYTCY_CWGGYC_raw_counts.csv`
    - Script: [3-motif-prep.rmd](coverage-three-prime-utr/featurecount-aataaa-ccytcy-cwggyc/3-motif-prep.rmd)
15. Loop through the combined raw count table and separate the samples. Also
    combine the counts per motif category. So if a transcript contains two
    distal and three proximal motifs, the counts for the distal motifs are
    combined and the counts for the proximal motifs are combined. Output a
    table per sample with a line for every transcript, holding the counts in
    distal and in proximal. Also count the number of distal and proximal
    motifs per transcript and put these in a separate table.
    - Output: `table_featurecount_ctrl_0.csv`
    - Script: [combine-groups.py](coverage-three-prime-utr/combine-groups.py)
16. Combine all samples from the previous step into one table. Also include
    the number of motifs per transcript as a column, and a column showing
    distal or proximal.
    - Output: `z_featurecount_raw_counts_split.csv`
    - Script: [combine-motif-counts.rmd](coverage-three-prime-utr/combine-motif-counts.rmd)
17. Use samtools flagstat to extract the total read count per sample. These
    total read counts are used as library sizes to normalise the motif
    counts.
18. Loop through the CSV file from step 16. Normalise all counts by dividing
    them by the number of motifs linked to the transcript, so the distal
    counts are divided by the number of distal motifs and the same for
    proximal. Then divide the number by the calculated library size and
    multiply it by 1000000. Store these normalised raw counts in dictionaries
    per sample. Also keep track of the number of motifs per transcript. Loop
    through the sample dictionaries and calculate the ratios. If both the
    distal and proximal raw counts are zero in a sample for a transcript, the
    ratio is also zero and this zero is shown as an empty string. If either
    the distal or the proximal raw count in a sample for a transcript is zero,
    put a "D" or a "P": "D" for zero counts in proximal and "P" for zero
    counts in distal. If there are counts in both distal and proximal, divide
    the distal count by the proximal count. The motifs per transcript, ratios
    and normalised counts are stored in different CSV files.
    - Output: `motif_counts_split.csv`
    - Output: `featurecount_ratio_table_corrected.csv`
    - Output: `featurecount_normalized_read_counts.csv`
    - Script: [calculate-ratios.py](coverage-three-prime-utr/calculate-ratios.py)
19. Filter the transcripts on a threshold using the normalised read counts.
    Loop through the CSV file. Check for every distal and proximal pair in
    the five control samples whether both have counts, and give a point when
    this is true. If a transcript has at least 3 points, it is kept. Store the
    passing transcripts in a text file.
    - Output: `filtered_transcript_ids.txt`
    - Script: [check-count-pairs.py](coverage-three-prime-utr/check-count-pairs.py)
20. Output a combined table with all ratios for all samples and transcripts.
    Also include the number of motifs per group and per transcript, the
    annotation of the transcripts, such as gene ID and biotype, and the
    normalised raw counts per group and sample. Filter this final table using
    the text file from the previous step.
    - Output: `featurecount_AATAAA_CCYTCY_CWGGYC_corrected_plus_annotation.csv`
    - Script: [transform-ratio-table.rmd](coverage-three-prime-utr/transform-ratio-table.rmd)

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.