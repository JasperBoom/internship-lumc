#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Input files:
# ============
readHeaders=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331_1.txt
readHeaders=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.txt
readHeaders=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.txt
samFile=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/MON3619_PASS.sorted.sam
filteredSam=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.2331_1.sam
filteredSam=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.1553.1.sam
filteredSam=/home/jboom/Develop/lumc-work-storage/project_334/validate_cupcake/reads_PB.3258.1.sam

# Create empty sam file:
# ======================
touch ${filteredSam}

# Add headers to sam file:
# ========================
head -n 198 ${samFile} >> ${filteredSam}

# Grep specific reads from a isoform:
# ===================================
while read line
do
    cat ${samFile} | grep "${line}" >> ${filteredSam}
done < ${readHeaders}