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
# Get transcript sequences (transcriptome):
#########################
/home/jboom/lumc-work-storage/project_271/manual_motif_finding/gffread/gffread \
    /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/special_transcripts.gtf \
    -g /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/Homo_sapiens.GRCh38.dna.primary_assembly.modified.fa \
    -w /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/total_transcripts_arnaud.fa \
    -F \
    -v

/home/jboom/lumc-work-storage/project_271/manual_motif_finding/gffread/gffread \
    /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/psmb9_and_hlac.gtf \
    -g /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/Homo_sapiens.GRCh38.dna.primary_assembly.modified.fa \
    -w /home/jboom/lumc-work-storage/project_334/psmb9_and_hlac/novel_regions_transcripts_arnaud.fa \
    -F \
    -v

#########################
# Additional information:
#     TRANSCRIPT OF INTEREST: TALONT000709680 - PSMB9 chr6:32854192-32859585
#     NOVEL TALON EXON:                               chr6:32854192-32856205
#
#     THE EXON BELOW ARE USED TO CALCULATE THE REGION WHICH IS NOVEL IN THE
#     EXON ABOVE:
#         ENSE00001884414.1 -                         chr6:32854148-32854289
#         ENSE00001877763.1 -                         chr6:32856138-32858134
#
#     Calculations:
#         Annotated exons = 32856138 - 32854289 = 1849
#         Novel exon length = 32856205 - 32854192 = 2013
#
#     TRANSCRIPT OF INTEREST: TALONT000700063 - HLA-C chr6:31268749-31270422
#     NOVEL TALON EXON:                               chr6:31269966-31270422

#     THE EXON BELOW ARE USED TO CALCULATE THE REGION WHICH IS NOVEL IN THE
#     EXON ABOVE:
#         ENSE00001946338.1                           chr6:31270210-31270422
#         ENSE00001845751.1                           chr6:31269493-31270085
#
#         ENSE00003626579.1                           chr6:31270210-31270485
#         ENSE00003474341.1                           chr6:31269966-31270085
#
#     Calculations:
#         Annotated exons = 31270210 - 31270085 = 125
#         Novel exon length = 31270422 - 31269966 = 456
#
#     TALONT000709680 = 32859585-32854192=5393
#
#         Exon 1: 32856205-32854192=2013
#         Exon 2: 32857394-32857263=131
#         Exon 3: 32858134-32858005=129
#         Exon 4: 32858505-32858364=141
#         Exon 5: 32859585-32859405=180
#         Total: 2013+131+129+141+180=2594
#
#     PSMB9: 32856097-32854289=1808
#     HLA-C: 31270210-31270085=125
#########################
