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

#SBATCH --job-name="Oxford"
#SBATCH --mem=100G
#SBATCH --cpus-per-task=20
#SBATCH --export=ALL
#SBATCH --output=/exports/sasc/project-334-Thomaidou/src/35_oxford/log.log
#SBATCH --error=/exports/sasc/project-334-Thomaidou/src/35_oxford/error.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# conda create -n oxford
# conda activate oxford
# conda env update --file env.yml

snakemake --use-conda -j 15 all
