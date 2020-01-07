#!/bin/bash
#$ -S /bin/bash
#$ -N COUNT_READS
#$ -l h_vmem=5G
#$ -pe BWA 2
#$ -V
#$ -j Y

echo "subreads:" >> /exports/sasc/jboom/project-jurrien/data/february.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-12-february-2019.subreads.bam >> /exports/sasc/jboom/project-jurrien/data/february.txt
echo "ccs:" >> /exports/sasc/jboom/project-jurrien/data/february.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.ccs.bam >> /exports/sasc/jboom/project-jurrien/data/february.txt
echo "fl:" >> /exports/sasc/jboom/project-jurrien/data/february.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.fl.forward_5p--reverse_3p.bam >> /exports/sasc/jboom/project-jurrien/data/february.txt
echo "flnc:" >> /exports/sasc/jboom/project-jurrien/data/february.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_12_february_2019.flnc.bam >> /exports/sasc/jboom/project-jurrien/data/february.txt

echo "subreads:" >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-27-large-T-antigen.subreads.bam >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
echo "ccs:" >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.ccs.bam >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
echo "fl:" >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.fl.forward_5p--reverse_3p.bam >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
echo "flnc:" >> /exports/sasc/jboom/project-jurrien/data/antigen.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_27_large_t_antigen.flnc.bam >> /exports/sasc/jboom/project-jurrien/data/antigen.txt

echo "subreads:" >> /exports/sasc/jboom/project-jurrien/data/march.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/Sample-1-4-march-2018.subreads.bam >> /exports/sasc/jboom/project-jurrien/data/march.txt
echo "ccs:" >> /exports/sasc/jboom/project-jurrien/data/march.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.ccs.bam >> /exports/sasc/jboom/project-jurrien/data/march.txt
echo "fl:" >> /exports/sasc/jboom/project-jurrien/data/march.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.fl.forward_5p--reverse_3p.bam >> /exports/sasc/jboom/project-jurrien/data/march.txt
echo "flnc:" >> /exports/sasc/jboom/project-jurrien/data/march.txt
samtools view -c /exports/sasc/jboom/project-jurrien/data/LargeT/sample_1_4_march_2018.flnc.bam >> /exports/sasc/jboom/project-jurrien/data/march.txt
