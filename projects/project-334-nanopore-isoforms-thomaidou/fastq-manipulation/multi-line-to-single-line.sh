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

#SBATCH --job-name="multi_line_to_single_line"
#SBATCH --mem=25G
#SBATCH --cpus-per-task=1
#SBATCH --export=ALL
#SBATCH --output=multi_line_to_single_line.log
#SBATCH --error=multi_line_to_single_line.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Change a fasta file from multi line nulceotides to a single line:
dirName="/exports/sasc/project-334-Thomaidou/src/21_centrifuge_virome_h+v+c_sars_cov_2/data/*.fa"

for fileName in ${dirName}
do
    awk '/^>/ {printf("\n%s\n",$0);next; } { printf("%s",$0);}  END {printf("\n");}' \
        < ${fileName} \
        > "${fileName}sta"
done

#########################
# Additional information:
# 
#########################
