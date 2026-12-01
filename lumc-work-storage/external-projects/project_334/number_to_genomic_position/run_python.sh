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

# Run number_to_genomic_position on table 2:
# ==========================================
/home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/number_to_genomic_position.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/Table2.csv \
    -a /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/Homo_sapiens.GRCh38.99.gtf \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/filteredAnnotationFileV99.csv \
    -s "DOWNLOAD"

# Run number_to_genomic_position on table 5:
# ==========================================
/home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/number_to_genomic_position.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/Table5.csv \
    -a /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/read_threshold_10_talon.sorted.gtf \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/number_to_genomic/gtf_files/filteredAnnotationFileTALON.csv \
    -s "TALON"

# Additional information:
# =======================
#
