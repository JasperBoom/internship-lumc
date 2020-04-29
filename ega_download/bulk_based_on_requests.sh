#!/usr/bin/env bash

InputFile=${1}

# DOWNLOAD
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar -p <ega-username> "<ega-password>" -dr ${line} -nt 4
done <${InputFile}

# DECRYPT
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar -p <ega-username> "<ega-password>" -dc ${line} -dck abc
done <${InputFile}
