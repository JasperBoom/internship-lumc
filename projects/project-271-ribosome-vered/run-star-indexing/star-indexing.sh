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

# Generate star index:
# ====================
STAR \
    --runThreadN 4 \
    --runMode genomeGenerate \
    --limitGenomeGenerateRAM 200000000000 \
    --genomeDir /home/jboom/lumc-work-storage/project_271/run_star_indexing/star_index \
    --genomeFastaFiles /home/jboom/lumc-work-storage/project_271/run_star_indexing/ensembl.103.transcripts.single.line.fa \
    --sjdbGTFfile /home/jboom/lumc-work-storage/project_271/run_star_indexing/Homo_sapiens.GRCh38.103.sorted.gtf

# Additional information:
# =======================
#
