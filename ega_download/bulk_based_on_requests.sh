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
# Input file:
#############
InputFile=${1}

###########
# Download:
###########
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar \
        -p <ega-username> "<ega-password>" \
        -dr ${line} \
        -nt 4
done <${InputFile}

##########
# Decrypt:
##########
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar \
        -p <ega-username> "<ega-password>" \
        -dc ${line} \
        -dck abc
done <${InputFile}

#########################
# Additional information:
# 
#########################
