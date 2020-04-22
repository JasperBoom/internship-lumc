#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N GET_FASTQ
#$ -l h_vmem=40G
#$ -pe BWA 1
#$ -V
#$ -j Y

#---------------------------

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins1_1_1_n4--Prins1_1_1_n4.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_4_march_2018.fl.Prins1_1_1_n4.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins3_SCR_n4--Prins3_SCR_n4.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_4_march_2018.fl.Prins3_SCR_n4.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins4_2_1_n4--Prins4_2_1_n4.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_4_march_2018.fl.Prins4_2_1_n4.fastq

#---------------------------

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n2--11_n2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.11_n2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n3--11_n3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.11_n3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_t7--11_t7.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.11_t7.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n2--1_n2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.1_n2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n3--1_n3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.1_n3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_t7--1_t7.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.1_t7.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n2--3_n2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.3_n2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n3--3_n3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.3_n3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_t7--3_t7.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.3_t7.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n2--SCR_n2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.SCR_n2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n3--SCR_n3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.SCR_n3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_t7--SCR_t7.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_12_february_2019.fl.SCR_t7.fastq

#---------------------------

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_1--E_1_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_1_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_2--E_1_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_1_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_3--E_1_3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_1_3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_1--E_2_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_2_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_2--E_2_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_2_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_73--E_73.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_73.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_74--E_74.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_74.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_SCR--E_SCR.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_SCR.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_VEH--E_VEH.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.E_VEH.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_1--F_1_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_1_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_2--F_1_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_1_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_3--F_1_3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_1_3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_1--F_2_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_2_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_2--F_2_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_2_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_73--F_73.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_73.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_74--F_74.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_74.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_SCR--F_SCR.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_SCR.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_VEH--F_VEH.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.F_VEH.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_1--G_1_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_1_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_2--G_1_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_1_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_3--G_1_3.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_1_3.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_1--G_2_1.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_2_1.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_2--G_2_2.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_2_2.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_73--G_73.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_73.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_74--G_74.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_74.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_SCR--G_SCR.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_SCR.fastq

bedtools bamtofastq \
    -i /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_VEH--G_VEH.bam \
    -fq /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/fastq/sample_1_27_large_t_antigen.fl.G_VEH.fastq

#---------------------------
