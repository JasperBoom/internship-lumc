#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N REFINE
#$ -l h_vmem=20G
#$ -pe BWA 4
#$ -V
#$ -j Y

#---------------------------

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/Prins1_1_1_n4.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins1_1_1_n4--Prins1_1_1_n4.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins1_1_1_n4.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/Prins3_SCR_n4.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins3_SCR_n4--Prins3_SCR_n4.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins3_SCR_n4.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/Prins4_2_1_n4.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins4_2_1_n4--Prins4_2_1_n4.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins4_2_1_n4.bam

#---------------------------

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/11_n2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n2--11_n2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_n2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/11_n3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n3--11_n3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_n3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/11_t7.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_t7--11_t7.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_t7.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/1_n2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n2--1_n2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_n2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/1_n3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n3--1_n3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_n3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/1_t7.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_t7--1_t7.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_t7.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/3_n2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n2--3_n2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_n2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/3_n3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n3--3_n3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_n3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/SCR_n2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n2--SCR_n2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_n2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/3_t7.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_t7--3_t7.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_t7.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/SCR_n3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n3--SCR_n3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_n3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/SCR_t7.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_t7--SCR_t7.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_t7.bam

#---------------------------

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_1_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_1--E_1_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_1_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_2--E_1_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_1_3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_3--E_1_3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_2_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_1--E_2_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_2_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_2_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_2--E_2_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_2_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_73.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_73--E_73.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_73.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_74.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_74--E_74.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_74.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_SCR.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_SCR--E_SCR.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_SCR.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/E_VEH.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_VEH--E_VEH.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_VEH.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_1_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_1--F_1_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_1_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_2--F_1_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_1_3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_3--F_1_3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_2_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_1--F_2_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_2_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_2_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_2--F_2_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_2_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_73.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_73--F_73.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_73.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_74.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_74--F_74.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_74.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_SCR.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_SCR--F_SCR.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_SCR.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/F_VEH.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_VEH--F_VEH.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_VEH.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_1_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_1--G_1_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_1_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_2--G_1_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_1_3.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_3--G_1_3.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_3.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_2_1.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_1--G_2_1.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_2_1.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_2_2.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_2--G_2_2.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_2_2.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_73.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_73--G_73.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_73.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_74.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_74--G_74.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_74.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_SCR.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_SCR--G_SCR.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_SCR.bam

isoseq3 refine \
    --num-threads 4 \
    --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/G_VEH.log \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_VEH--G_VEH.bam \
    /exports/sasc/project-293-RNAseqJurrien/talon/meta/primers.fasta \
    /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_VEH.bam

#---------------------------
