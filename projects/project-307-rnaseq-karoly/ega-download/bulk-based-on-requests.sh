#!/usr/bin/env bash
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

# Input file:
InputFile=${1}

# Download:
while read line; do
    java \
        -jar EGA_download_client_2.2.2/EgaDemoClient.jar \
        -p "<ega-username>" "<ega-password>" \
        -dr ${line} \
        -nt 4
done <${InputFile}

# Decrypt:
while read line; do
    java \
        -jar EGA_download_client_2.2.2/EgaDemoClient.jar \
        -p "<ega-username>" "<ega-password>" \
        -dc ${line} \
        -dck abc
done <${InputFile}