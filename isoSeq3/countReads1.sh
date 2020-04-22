#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N COUNT_READS
#$ -l h_vmem=20G
#$ -pe BWA 5
#$ -V
#$ -j Y

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/Sample-1-12-february-2019.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_12_february_2019.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_12_february_2019.fl.forward_5p--reverse_3p.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_12_february_2019.flnc.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/february.txt

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/Sample-1-4-march-2018.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_4_march_2018.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_4_march_2018.fl.forward_5p--reverse_3p.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_4_march_2018.flnc.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/march.txt

#---------------------------

echo "subreads:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/Sample-1-27-large-T-antigen.subreads.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt

echo "ccs:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_27_large_t_antigen.ccs.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt

echo "fl:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_27_large_t_antigen.fl.forward_5p--reverse_3p.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt

echo "flnc:" >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt
samtools view --threads 4 -c /exports/sasc/project-293-RNAseqJurrien/talon/data/First_IsoSeq_Run/sample_1_27_large_t_antigen.flnc.bam >> /exports/sasc/project-293-RNAseqJurrien/talon/meta/readCounts/firstRun/antigen.txt

#---------------------------
