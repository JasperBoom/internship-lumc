#!/usr/bin/env bash
#$ -S /bin/bash
#$ -N LIMA
#$ -l h_vmem=20G
#$ -pe BWA 4
#$ -V
#$ -j Y

#---------------------------

lima --num-threads 4 \
     --split-bam-named \
     --ccs \
     --min-score 40 \
     --same \
     --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/february.log \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_12_february_2019.ccs.bam \
     /exports/sasc/project-293-RNAseqJurrien/talon/meta/februaryBarcodes.fasta \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/February/sample_1_12_february_2019.fl.bam

#---------------------------

lima --num-threads 4 \
     --split-bam-named \
     --ccs \
     --min-score 40 \
     --same \
     --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/antigen.log \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_27_large_t_antigen.ccs.bam \
     /exports/sasc/project-293-RNAseqJurrien/talon/meta/antigenBarcodes.fasta \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/Antigen/sample_1_27_large_t_antigen.fl.bam

#---------------------------

lima --num-threads 4 \
     --split-bam-named \
     --ccs \
     --min-score 40 \
     --same \
     --log-file /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/march.log \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/secondIsoSeqRun/CCS/sample_1_4_march_2018.ccs.bam \
     /exports/sasc/project-293-RNAseqJurrien/talon/meta/marchBarcodes.fasta \
     /exports/sasc/project-293-RNAseqJurrien/talon/data/thirdIsoSeqRun/FL/March/sample_1_4_march_2018.fl.bam

#---------------------------
