#!/bin/bash

# cat gentrap.summary.json | jq '.gentrap.files.pipeline.annotation_refflat' | jq 'keys'
# cat gentrap.summary.json | jq -r '.gentrap.files.pipeline.annotation_refflat.path | tostring' 

# this is shark:/export/sasc/project-???/analysis/01_genetrap
GENETRAP_DIR=$1

ANN_REFFLAT=$( cat ${GENETRAP_DIR}/gentrap.summary.json | jq -r '.gentrap.files.pipeline.annotation_refflat.path | tostring' )

echo ${ANN_REFFLAT}
cat ${ANN_REFFLAT} | ./refflat2tsv.pl | gzip -c >'genes.tsv.gz'
