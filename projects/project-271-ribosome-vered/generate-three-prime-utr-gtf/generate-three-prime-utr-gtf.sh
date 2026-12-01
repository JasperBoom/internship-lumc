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
# Run python:
#############
python /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/generate_three_prime_utr_gtf.py \
    --input /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.transcripts.single.line.fa \
    --length /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.three.prime.utr.single.line.lengths.tbl \
    > /home/jboom/lumc-work-storage/project_271/generate_three_prime_utr_gtf/ensembl.103.three.prime.utr.gtf

#########################
# Additional information:
# 
#########################
