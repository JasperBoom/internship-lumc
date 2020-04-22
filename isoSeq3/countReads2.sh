#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N COUNT_READS
#$ -l h_vmem=20G
#$ -pe BWA 4
#$ -V
#$ -j Y

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-12-february-2019.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_12_february_2019.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n2--11_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_n3--11_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.11_t7--11_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n2--1_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_n3--1_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.1_t7--1_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n2--3_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_n3--3_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.3_t7--3_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n2--SCR_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_n3--SCR_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/February/sample_1_12_february_2019.fl.SCR_t7--SCR_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "11_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.11_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "1_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.1_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "3_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.3_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_n2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_n2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_n3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_n3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
echo "SCR_t7" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/February/sample_1_12_february_2019.flnc.SCR_t7.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/february.txt

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-4-march-2018.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins1_1_1_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins1_1_1_n4--Prins1_1_1_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins3_SRC_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins3_SCR_n4--Prins3_SCR_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins4_2_1_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/March/sample_1_4_march_2018.fl.Prins4_2_1_n4--Prins4_2_1_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins1_1_1_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins1_1_1_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins3_SRC_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins3_SCR_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
echo "Prins4_2_1_n4" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/March/sample_1_4_march_2018.flnc.Prins4_2_1_n4.bam  >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/march.txt

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/largeT/Sample-1-27-large-T-antigen.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_27_large_t_antigen.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_1--E_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_2--E_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_1_3--E_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_1--E_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_2_2--E_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_73--E_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_74--E_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_SCR--E_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.E_VEH--E_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_1--F_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_2--F_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_1_3--F_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_1--F_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_2_2--F_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_73--F_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_74--F_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_SCR--F_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.F_VEH--F_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_1--G_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_2--G_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_1_3--G_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_1--G_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_2_2--G_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_73--G_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_74--G_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_SCR--G_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.G_VEH--G_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "E_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.E_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "F_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.F_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_1_3" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_1_3.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_2_1" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_2_1.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_2_2" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_2_2.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_73" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_73.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_74" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_74.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_SCR" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_SCR.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
echo "G_VEH" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/FLNC/Antigen/sample_1_27_large_t_antigen.flnc.G_VEH.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/secondRun/antigen.txt

#---------------------------
