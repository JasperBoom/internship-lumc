#!/usr/bin/env bash

# Copyright (C) 2018 Jasper Boom

# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License version 3 as
# published by the Free Software Foundation.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.

# You should have received a copy of the GNU Affero General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.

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

# Additional information:
# =======================
# Highest abundance:
# PB.2331.1:
# chr20:62387075-62388530
#
# PB.1553.1:
# chr17:28719999-28723922
#
# PB.3258.1:
# chr6:132814368-132817571
