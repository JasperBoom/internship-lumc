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

#################
# Run filter_gtf:
#################
/home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/filter_gtf.py \
    -i /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/TALON_transcripts_complete_list.csv \
    -g /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/Thomaidou_talon_observedOnly.gtf \
    -o /home/jboom/Temp/lumc-work-storage/talon_filter_abundance_file/filtered.gtf

#########################
# Additional information:
# 
#########################
