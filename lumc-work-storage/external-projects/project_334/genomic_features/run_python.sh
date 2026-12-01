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
# Run gtf_to_transcripts ensembl:
#########################
python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtf_to_transcripts.py \
    --input /home/jboom/Documents/Homo_sapiens.GRCh38.99.with.chr.gtf \
    > strandInfoGtfVersion99.tsv

#########################
# Run gtf_to_transcripts talon:
#########################
python3 /home/jboom/Develop/lumc-work-storage/project_334/genomic_features/gtf_to_transcripts.py \
    --input /home/jboom/Documents/read_threshold_10_talon.sorted.gtf \
    > strandInfoGtf_read_threshold_10_talon.tsv

#########################
# Additional information:
# 
#########################
