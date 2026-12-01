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

##############
# Run gffread:
##############
/home/jboom/Downloads/gffread-0.11.8.Linux_x86_64/gffread \
    /home/jboom/Temp/lumc-work-storage/dna_to_protein/TALON_Transcript_Filtered.gtf \
    -g /home/jboom/Temp/lumc-work-storage/dna_to_protein/GRCh38.fasta \
    -w /home/jboom/Temp/lumc-work-storage/dna_to_protein/gffread_talon.fasta

#########################
# Additional information:
# 
#########################
