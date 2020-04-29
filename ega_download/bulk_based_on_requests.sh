#!/usr/bin/env bash

InputFile=${1}

# DOWNLOAD
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar -p k.szuhai@lumc.nl "Sarcoma_01" -dr ${line} -nt 4
done <${InputFile}

# DECRYPT
while read line; do
    java -jar EGA_download_client_2.2.2/EgaDemoClient.jar -p k.szuhai@lumc.nl "Sarcoma_01" -dc ${line} -dck abc
done <${InputFile}
