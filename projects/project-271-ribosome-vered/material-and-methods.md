# Project 271 motif check:
1.  Sort the ensembl gtf annotation file (v103) and use nano to remove the
    gtf header lines.
    `Homo_sapiens.GRCh38.103.sorted.gtf`
2.  Replace the "transcript_name" metadata field with the following information:
    "transcriptID $ score $ strand $ frame".
    `ensembl.103.gtf`
    *generate_files.sh*
3.  Use GFFREAD to extract transcript sequences with the gtf from the
    previous step.
    Make sure that GFFREAD includes the metadata column from the gtf file in
    the transcript header.
    `ensembl.103.transcripts.fa`
    *generate_files.sh*
4.  Using grep, extract all lines from the previous gtf file with the following
    string: "three_prime_utr".
    `ensembl.103.three.prime.utr.gtf
    *generate_files.sh*
5.  Replace all strings "three_prime_utr" with "transcript".
    `ensembl.103.three.prime.utr.gffread.gtf`
    *generate_files.sh*
6.  Sort the previous gtf file using igv tools.
    `ensembl.103.three.prime.utr.gffread.sorted.gtf`
7.  Use GFFREAD to extract the three prime utr regions using the previous
    gtf file.
    `ensembl.103.three.prime.utr.gffread.sorted.fa`
    *generate_files.sh*
8.  Use AWK to make both the transcript fasta file and the three prime utr fasta
    file single line nucleotides files instead of the multi line structure that
    GFFREAD outputs.
    `ensembl.103.transcripts.single.line.fa` & `ensembl.103.three.prime.utr.single.line.fa`
    *generate_files.sh*
9.  Loop through the three prime utr fasta file.
    Store the header and the associated nucleotides in a dictionary.
    All headers in this fasta files are transcript IDs. So if a three prime utr
    exists out of more than one three prime utr exon the transcript id will
    appear multiple times. This is handled by checking if the ID already exists
    in the dictionary. If this is the case, concatenate the new nucleotide
    string with the one in the dictionary.
    At the end of the file. Calculate the total lengths for all transcripts in
    the dictionary. This will result in the lengths of the
    three prime utr regions.
    `ensembl.103.three.prime.utr.single.line.lengths.tbl`
    *generate_gtf.py*
10. Loop through the transcript fasta file.
    Using the three prime utr lengths from the length table. The nucleotides
    from this three prime utr region are extracted. This is done by subtracting
    the three prime utr length from the transcript length and isolating the
    region between.
    The following three motif sequences are considered: AATAAA, CCYTCY, CWGGYC.
    In the case of ambiguity codes, a regex version of the sequence is created.
    Using the python re package, all locations of these three motifs are
    searched for in every transcript.
    A gtf file is created with all locations of the three motifs across all
    transcripts.
    Information such as strand and transcript id are collected from the
    transcript fasta file headers.
    `motif_positions_AATAAA_CCYTCY_CWGGYC.gtf`
    *check_motifs.py*
11. Create STAR index using ensembl reference genome and reference
    annotation v103.
    *star_indexing_jasper.sh*
12. Run STAR alignment in transcriptome mode.
    *run_star_ctrl_0.sh*
13. Run featureCounts using the motif gtf as annotation and count in fraction.
    *run_featurecount_ctrl_0.sh*
14. Combine all sample count tables into one large table.
    `featurecount_AATAAA_CCYTCY_CWGGYC_raw_counts.csv`
    *3_motif_prep.Rmd*
15. Loop through the combined raw count table and separate the samples.
    Also combine the counts per motif category.
    So if a transcript contains two distal and three proximal motifs, the
    counts for the distal will be combined and the counts for the proximal
    will be combined.
    Output a table per sample and include a line for every transcript with the
    counts in distal and in proximal.
    Also count the number of distal and proximal motifs per transcript and
    put these in a separate table.
    `table_featurecount_ctrl_0.csv`
    *combine_groups.py*
16. Combine all samples from the previous step into one table.
    Also include the number of motifs per transcript as a column.
    And include a column showing distal or proximal.
    `z_featurecount_raw_counts_split.csv`
    *combine_motif_counts.Rmd*
17. Use samtools flagstat to extract total read count per samples.
    These total read counts are used as library sizes to normalize the
    motif counts.
18. Loop through the previous csv file from step 16.
    Normalize all counts by dividing them by the number of motifs linked to the
    transcript. So distal counts / number of distal motifs and the same for
    proximal.
    Then divide the number by the calculated library size.
    And lastly multiply the number by 1000000.
    Store these normalized raw counts in dictionaries per sample.
    Also keep track of the number of motifs per transcript.
    Loop through the sample dictionaries and calculate ratio's.
    If both the distal and proximal raw count are zero in a sample for
    a transcript the ratio will also be zero, we show this zero as a empty
    string.
    If either the distal or proximal raw count in a sample for a transcript is
    zero put a "D" or "P". "D" for zero counts in proximal and "P" for zero
    counts in distal.
    If we have counts in both distal and proximal divide the distal count by
    the proximal count.
    The motifs per transcript, ratio's and normalized counts are stored is
    different csv files.
    `motif_counts_split.csv` & `featurecount_ratio_table_corrected.csv` & `featurecount_normalized_read_counts.csv`
    *calculate_ratios.py*
19. Using the normalized read counts we filter the transcripts based on a
    specifc threshold.
    Loop through the csv file. Check for every distal & proximal pair in the
    control samples if they have counts. Give a point when this is true.
    If a transcript has atleast 3 points, it is kept.
    Store the pass transcripts in a text file.
    `filtered_transcript_ids.txt`
    *check_count_pairs.py*
20. Output a combined table with all ratio's for all samples and transcripts.
    Also include the number of motifs per group and per transcript.
    Also include annotation of the transcripts, like gene id and biotype.
    And include the normalized raw counts per group and sample.
    Filter this final table based on the text file from the previous step.
    *transform_ratio_table.Rmd*
    `featurecount_AATAAA_CCYTCY_CWGGYC_corrected_plus_annotation.csv`
