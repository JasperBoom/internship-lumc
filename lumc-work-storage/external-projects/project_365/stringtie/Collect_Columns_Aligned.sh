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

#SBATCH --job-name="Collect_Columns_Aligned"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Collect_Columns_Aligned.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Collect_Columns_Aligned.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# FPKM:
collect-columns \
    --value-column "7" \
    --names "T0" "T1" "T2" "T3" "T4" "T5" \
    --header \
    --sum-on-duplicate-id \
        /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/Aligned_FPKM.tsv \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_aligned/T0_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T1_aligned/T1_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T2_aligned/T2_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T3_aligned/T3_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_aligned/T4_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T5_aligned/T5_aligned_abundance.tsv

# TPM:
collect-columns \
    --value-column "8" \
    --names "T0" "T1" "T2" "T3" "T4" "T5" \
    --header \
    --sum-on-duplicate-id \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/Aligned_TPM.tsv \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_aligned/T0_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T1_aligned/T1_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T2_aligned/T2_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T3_aligned/T3_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_aligned/T4_aligned_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T5_aligned/T5_aligned_abundance.tsv
