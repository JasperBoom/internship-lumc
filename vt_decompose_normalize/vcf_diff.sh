#!/usr/bin/env bash

#In the most recent version of vcftools (v0.1.12b) the IN_FILE column in the output file is one of four possible values:
#1 - Site is only found in the first file
#2 - Site is only found in the second file
#B - Site is found in both files
#O - Site from one file overlaps with a site from the other file

vcftools --gzvcf WES.subset.vcf.gz --gzdiff WES.subset.decomposed.vcf.gz --diff-site

AFTER DECOMPOSE:
    "REF1: WES.subset.vcf.gz"
    "REF2: WES.subset.decomposed.vcf.gz"

#CHROM   POS1     POS2     IN_FILE  REF1         REF2         ALT1                                 ALT2
#chr1    15274    15274    B        A            A            T,G                                  T
#chr1    .        15274    2        .            A            .                                    G
#
#chr1    17172    17172    B        G            G            A,C                                  A
#chr1    .        17172    2        .            G            .                                    C
#
#chr1    66162    66162    B        A            A            T,*                                  T
#chr1    .        66162    2        .            A            .                                    *
#
#chr1    98999    98999    B        TTTTATTTA    TTTTATTTA    TTTTATTTATTTA,TTTTATTTATTTATTTA,T    TTTTATTTATTTA
#chr1    .        98999    2        .            TTTTATTTA    .                                    TTTTATTTATTTATTTA
#chr1    .        98999    2        .            TTTTATTTA    .                                    T
#
#chr1    99092    99092    B        CTTTTT       CTTTTT       C,TTTTTT                             C
#chr1    .        99092    2        .            CTTTTT       .                                    TTTTTT
#
#chr1    275616   275616   B        TCC          TCC          T,CCC                                T
#chr1    .        275616   2        .            TCC          .                                    CCC
#
#chr1    275664   275664   B        CTTTT        CTTTT        CT,C                                 CT
#chr1    .        275664   2        .            CTTTT        .                                    C
#
#chr1    598934  598934    B        CGGG         CGGG         CGG,C,CG                             CGG
#chr1    598935  598934    O        G            CGGG         *,A                                  C
#chr1    .       598934    2        .            CGGG         .                                    CG
#chr1    .       598935    2        .            G            .                                    *
#chr1    .       598935    2        .            G            .                                    A

vcftools --gzvcf WES.subset.decomposed.vcf.gz --gzdiff WES.subset.decomposed.normalized.vcf.gz --diff-site

AFTER NORMALIZE:
    "REF1/ALT1: WES.subset.decomposed.vcf.gz"
    "REF2/ALT2: WES.subset.decomposed.normalized.vcf.gz"

98990-99010   GenomeBrowser: TAGGGTTGCTTTTATTTATTT
99085-99105   GenomeBrowser: TTTCTTTCTTTTTTTTTTTTT
275575-275595 GenomeBrowser: AGAGTTGCTTTTATTTATTTA
275605-275625 GenomeBrowser: TTATTTATTTTTCCTTTTTTT
275655-275675 GenomeBrowser: CTTTTCTTTCTTTTTTTTTTT
598925-598945 GenomeBrowser: AGAACACGGCGGGGGGGGGGG

#CHROM   POS1     POS2     IN_FILE  REF1        REF2   ALT1                 ALT2
#chr1    98999    98999    O        TTTTATTTA   T      TTTTATTTATTTA        TTTTA
#chr1    98999    98999    O        TTTTATTTA   T      TTTTATTTATTTATTTA    TTTTATTTA
#
#chr1    99092    99092    O        CTTTTT      C      TTTTTT               T
#
#chr1    275583   275583   O        TTTTA       T      TTTTATTTA            TTTTA
#chr1    275583   275583   O        TTTTA       T      TTTTATTTATTTA        TTTTATTTA
#
#chr1    275616   275616   O        TCC         T      CCC                  C
#
#chr1    275664   275664   O        CTTTT       CTTT   CT                   C
#
#chr1    598934   598934   O        CGGG        CG     CGG                  C
#chr1    598934   598934   0        CGGG        CGG    CG                   C
