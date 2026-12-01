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

#SBATCH --job-name="gsport"
#SBATCH --mem=40G
#SBATCH --cpus-per-task=6
#SBATCH --export=ALL
#SBATCH --output=gsport.log
#SBATCH --error=gsport.error
#SBATCH --time=400:0:0
#SBATCH --partition=all,highmem,short

# Install gsport:
# ===============
# conda create -n gsport python=3.8
# pip install gsport

# Run gsport:
# ===========
gsport \
    -p 104350 \ # Project number.
    -a \ # All files.
    -t 5 # Number of threads.

# Additional information:
# =======================
#
