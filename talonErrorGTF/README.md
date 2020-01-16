# GENCODE GTF
## TABFIELDS:
```
['chr1', 'HAVANA', 'transcript', '11869', '14409', '.', '+', '.', 'gene_id "ENSG00000223972.5"; transcript_id "ENST00000456328.2"; gene_type "transcribed_unprocessed_pseudogene"; gene_name "DDX11L1"; transcript_type "lncRNA"; transcript_name "DDX11L1-202"; level 2; transcript_support_level "1"; hgnc_id "HGNC:37102"; tag "basic"; havana_gene "OTTHUMG00000000961.2"; havana_transcript "OTTHUMT00000362751.1";']
```

## DESCRIPTION:
```
gene_id "ENSG00000223972.5"; transcript_id "ENST00000456328.2"; gene_type "transcribed_unprocessed_pseudogene"; gene_name "DDX11L1"; transcript_type "lncRNA"; transcript_name "DDX11L1-202"; level 2; transcript_support_level "1"; hgnc_id "HGNC:37102"; tag "basic"; havana_gene "OTTHUMG00000000961.2"; havana_transcript "OTTHUMT00000362751.1";
```

## Last before ERROR:
```
['chr1', 'HAVANA', 'transcript', '62949', '63887', '.', '+', '.', 'gene_id "ENSG00000240361.2"; transcript_id "ENST00000492842.2"; gene_type "transcribed_unprocessed_pseudogene"; gene_name "OR4G11P"; transcript_type "transcribed_unprocessed_pseudogene"; transcript_name "OR4G11P-201"; level 2; transcript_support_level "NA"; hgnc_id "HGNC:31276"; ont "PGO:0000005"; ont "PGO:0000019"; tag "basic"; havana_gene "OTTHUMG00000001095.3"; havana_transcript "OTTHUMT00000003224.3";']
```
```
gene_id "ENSG00000240361.2"; transcript_id "ENST00000492842.2"; gene_type "transcribed_unprocessed_pseudogene"; gene_name "OR4G11P"; transcript_type "transcribed_unprocessed_pseudogene"; transcript_name "OR4G11P-201"; level 2; transcript_support_level "NA"; hgnc_id "HGNC:31276"; ont "PGO:0000005"; ont "PGO:0000019"; tag "basic"; havana_gene "OTTHUMG00000001095.3"; havana_transcript "OTTHUMT00000003224.3";
```

# NCBI GTF
## TABFIELDS:
```
['chr1', 'havana', 'transcript', '11869', '14409', '.', '+', '.', 'transcript_biotype "processed_transcript"; tag "basic"; gene_version "5"; gene_biotype "transcribed_unprocessed_pseudogene"; gene_id "ENSG00000223972"; transcript_version "2"; gene_name "DDX11L1"; transcript_id "ENST00000456328"; transcript_support_level "1"; transcript_source "havana"; gene_source "havana"; transcript_name "DDX11L1-202"']
```

## DESCRIPTION:
```
transcript_biotype "processed_transcript"; tag "basic"; gene_version "5"; gene_biotype "transcribed_unprocessed_pseudogene"; gene_id "ENSG00000223972"; transcript_version "2"; gene_name "DDX11L1"; transcript_id "ENST00000456328"; transcript_support_level "1"; transcript_source "havana"; gene_source "havana"; transcript_name "DDX11L1-202"
```

## Last before ERROR:
```
['chr1', 'havana', 'transcript', '62949', '63887', '.', '+', '.', 'transcript_biotype "transcribed_unprocessed_pseudogene"; tag "basic"; gene_version "2"; gene_biotype "transcribed_unprocessed_pseudogene"; gene_id "ENSG00000240361"; transcript_version "2"; gene_name "OR4G11P"; transcript_id "ENST00000492842"; transcript_support_level "NA (assigned to previous version 1)"; transcript_source "havana"; gene_source "havana"; transcript_name "OR4G11P-201"']
```
```
transcript_biotype "transcribed_unprocessed_pseudogene"; tag "basic"; gene_version "2"; gene_biotype "transcribed_unprocessed_pseudogene"; gene_id "ENSG00000240361"; transcript_version "2"; gene_name "OR4G11P"; transcript_id "ENST00000492842"; transcript_support_level "NA (assigned to previous version 1)"; transcript_source "havana"; gene_source "havana"; transcript_name "OR4G11P-201"
```

## PAIR:
```
transcript_biotype "transcribed_unprocessed_pseudogene"
tag "basic"
gene_version "2"
gene_biotype "transcribed_unprocessed_pseudogene"
gene_id "ENSG00000240361"
transcript_version "2"
gene_name "OR4G11P"
transcript_id "ENST00000492842"
transcript_support_level "NA (assigned to previous version 1)"
```

# ERROR explained
Hey Leon, I have been trying to run TALON on the LargeT data with the reference
and GTF you created, adding the viral stuff.  
Sadly, TALON crashes due to the GTF file. I was able to find the source of the
error.  
The TALON authors use the GTF files from ENCODE. So the TALON is based and
build on that (they do not use one of the GTF parsing libraries which are
available, but have written their own).  
In the NCBI GTF files, the field "transcript_support_level" can be "NA", but
this "NA" can also include this line = (assigned to previous version 1).  
Because that line is seen as a third part of this field, the parser crashes,
it expects only 2.  
This extra line isn't used in the ENCODE GTF files.

## TALON location:
* transcript.py
* --> extract_transcript_annotations_from_GTF
* ----> for pair in [x.strip() for x in description.split(";")]:
* ------> key, val = pair.split()
* --------> key, val expects two values, not three, which happens in the NCBI transcript_support_level field
