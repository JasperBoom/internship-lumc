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

# Additional information:
# =======================
#
