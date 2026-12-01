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

#SBATCH --job-name="get_abundance_file"
#SBATCH --mem=20G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=get_abundance_file.log
#SBATCH --error=get_abundance_file.error
#SBATCH --time=120:0:0
#SBATCH --partition=all,highmem

# Run talon_abundance:
# ====================
talon_abundance \
    --db=sample_name.db \
    -a "gencode_v33" \
    -b "hg38" \
    --o=sample_name

# Additional information:
# =======================
#
