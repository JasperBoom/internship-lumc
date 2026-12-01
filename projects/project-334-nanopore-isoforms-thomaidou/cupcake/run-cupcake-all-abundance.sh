#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

#SBATCH --job-name="run_cupcake_all_abundance"
#SBATCH --mem=50G
#SBATCH --cpus-per-task=2
#SBATCH --export=ALL
#SBATCH --output=run_cupcake_all_abundance.log
#SBATCH --error=run_cupcake_all_abundance.error
#SBATCH --time=51000:0:0
#SBATCH --partition=all,highmem

# KOE4641_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4641_PASS/KOE4641.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4641.report

# KOE4642_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4642_PASS/KOE4642.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4642.report

# KOE4643_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4643_PASS/KOE4643.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4643.report

# KOE4644_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/KOE4644_PASS/KOE4644.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/KOE4644.report

# MON3618_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/MON3618_PASS/MON3618.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3618.report

# MON3619_PASS:
/exports/sasc/project-334-Thomaidou/src/34_sqanti3/cDNA_Cupcake/build/scripts-3.7/get_abundance_post_collapse.py \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/MON3619_PASS/MON3619.collapsed \
    /exports/sasc/project-334-Thomaidou/src/34_sqanti3/collapse_cupcake/ABUNDANCE/MON3619.report