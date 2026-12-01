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

gtf_file="Mus_musculus.GRCm38.102"

# Download gtfToGenePred:
wget http://hgdownload.cse.ucsc.edu/admin/exe/linux.x86_64/gtfToGenePred

# Fix permissions:
chmod 777 gtfToGenePred

# Run gtfToGenePred:
gtfToGenePred \
    -genePredExt \
    ${gtf_file}.gtf \
    genePredFile.file

# Isolate correct columns:
awk 'BEGIN { OFS="\t"} {print $12, $1, $2, $3, $4, $5, $6, $7, $8, $9, $10}' genePredFile.file \
    > ${gtf_file}.refflat

#########################
# Additional information:
# 
#########################
