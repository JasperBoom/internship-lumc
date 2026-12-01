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

#########################
# Run dna_to_protein control:
#########################
/home/jboom/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/for_translation_control_nanopore \
    -d /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/control_nanopore.csv

#########################
# Run dna_to_protein cytokines:
#########################
/home/jboom/Temp/lumc-work-storage/dna_to_protein/dna_to_protein.py \
    -i /home/jboom/Temp/lumc-work-storage/dna_to_protein/for_translation_cyto_nanopore \
    -d /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta \
    -o /home/jboom/Temp/lumc-work-storage/dna_to_protein/cytokines_nanopore.csv

#########################
# Additional information:
# 
#########################
