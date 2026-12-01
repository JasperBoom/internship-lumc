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

#############
# Run Python:
#############
python3 /home/jboom/lumc-work-storage/project_334/isolate_flair_novels/isolate_flair_novels.py \
    -i "/exports/sasc/project-334-Thomaidou/src/41_flair/intersect/novel.gtf" \
    > novel_isoforms.tsv

#########################
# Additional information:
# 
#########################
