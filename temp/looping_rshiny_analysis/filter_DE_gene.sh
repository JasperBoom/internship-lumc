INPUT_DIR=/exports/sasc/project-332-RNAseqFrank/src/looped_DEG

for dirname in `ls -d $INPUT_DIR/*/`; do
    echo $dirname
    awk -F, '$18 != 0' < $dirname/deTab.csv > $dirname/DE_gene_only.csv
done
