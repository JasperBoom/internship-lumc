#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="Collect_Columns_Corrected"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Collect_Columns_Corrected.log
#SBATCH --error=/exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/logs/Collect_Columns_Corrected.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# FPKM:
collect-columns \
    --value-column "7" \
    --names "T0" "T1" "T2" "T3" "T4" "T5" \
    --header \
    --sum-on-duplicate-id \
        /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/Corrected_FPKM.tsv \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_corrected/T0_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T1_corrected/T1_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T2_corrected/T2_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T3_corrected/T3_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_corrected/T4_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T5_corrected/T5_corrected_abundance.tsv

# TPM:
collect-columns \
    --value-column "8" \
    --names "T0" "T1" "T2" "T3" "T4" "T5" \
    --header \
    --sum-on-duplicate-id \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/Corrected_TPM.tsv \
    /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T0_corrected/T0_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T1_corrected/T1_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T2_corrected/T2_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T3_corrected/T3_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T4_corrected/T4_corrected_abundance.tsv /exports/sasc/project-365-nanopore-adenovirus-selas/src/08_stringtie/abundance/T5_corrected/T5_corrected_abundance.tsv