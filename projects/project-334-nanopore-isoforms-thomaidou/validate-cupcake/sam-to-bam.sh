#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Sam to bam:
# ===========
samtools view \
    -b \
    -S \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331.1.sam \
    > /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331.1.bam

# Sort bam:
# =========
samtools sort \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331.1.bam \
    -o /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331.1.sorted.bam

# Index bam:
# ==========
samtools index \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331.1.sorted.bam

# Sam to bam:
# ===========
samtools view \
    -b \
    -S \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.sam \
    > /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.bam

# Sort bam:
# =========
samtools sort \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.bam \
    -o /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.sorted.bam

# Index bam:
# ==========
samtools index \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.sorted.bam

# Sam to bam:
# ===========
samtools view \
    -b \
    -S \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.sam \
    > /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.bam

# Sort bam:
# =========
samtools sort \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.bam \
    -o /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.sorted.bam

# Index bam:
# ==========
samtools index \
    /home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.sorted.bam

# Notes:
# Highest abundance:
# PB.2331.1:
# chr20:62387075-62388530
#
# PB.1553.1:
# chr17:28719999-28723922
#
# PB.3258.1:
# chr6:132814368-132817571