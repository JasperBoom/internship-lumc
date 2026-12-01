# Internship LUMC projects project-307-rnaseq-karoly
This folder holds `ega-download/`, five files about downloading data from the
European Genome-phenome Archive (EGA). They are `curl` calls to the EGA REST
API, a note on the EGA Java client, a script that runs that client for every
line of an input file, a script that prints checksums from XML run metadata
and an example of that metadata. Two of the files name the dataset
`EGAD00001003121`.

The folder name mentions RNA-seq. The files do not record what the dataset
holds or what the download was for.

## File Overview
File                                                                | Purpose
------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------
[api-requests.sh](ega-download/api-requests.sh)                     | Call the EGA REST API with `curl` to log in,<br>list, request and download files.
[bulk-based-on-requests.sh](ega-download/bulk-based-on-requests.sh) | Download and decrypt the entries listed in<br>an input file with the EGA download client.
[example.xml](ega-download/example.xml)                             | Show third-party EGA/ENA run metadata for<br>one run with two fastq.gz files.
[login-information.sh](ega-download/login-information.sh)           | List the EGA Java client commands `files`,<br>`request`, `download` and `decryptkeep`.
[process-xml.py](ega-download/process-xml.py)                       | Print the unencrypted checksum and file name<br>of every `FILE` element in a directory of<br>XML files.

## Requirements And Usage
The REST calls need `curl`. The bulk script needs Java and the EGA download
client 2.2.2, which is not part of the repository and is expected at
`EGA_download_client_2.2.2/EgaDemoClient.jar`. `process-xml.py` needs Python 3
and uses only the standard library.

The files in this folder hold no credentials, so supply your own.
`api-requests.sh`, `login-information.sh` and `bulk-based-on-requests.sh` show
the EGA user name and password as the placeholders `<ega-username>` and
`<ega-password>`. The ticket download in `api-requests.sh` shows its ticket
identifier as `<ega-ticket-id>`.

`api-requests.sh` holds eight separate `curl` calls to the EGA REST API: log
in, list the authorised datasets, list the files of the dataset, list the
requests, list the tickets of a request, delete a request, make a dataset
request and download a ticket.

`login-information.sh` lists the Java client commands in this order:
1. `files` lists the files of the dataset. `api-requests.sh` has the same
   listing as a REST call.
2. `request` requests a file with a key. `api-requests.sh` makes a dataset
   request with the same key (`rekey`).
3. `download` downloads the requested files. `api-requests.sh` downloads a
   ticket, and the first loop of `bulk-based-on-requests.sh` runs the client
   for every line of its input file.
4. `decryptkeep` decrypts the downloaded files with the same key. The second
   loop of `bulk-based-on-requests.sh` does this for every line.

No file calls another. The files do not record where `process-xml.py` belongs
in this order.

The two scripts that read arguments are called as follows. The files do not
record what a line of the input file holds.
```bash
bash bulk-based-on-requests.sh <input-file>
python3 process-xml.py <directory-with-xml-files>
```

For every `FILE` element of every file in the directory, `process-xml.py`
prints the `unencrypted_checksum`, two spaces, the XML file name without its
last eight characters, an underscore and the `filename`. The result has the
layout of `md5sum` output.

## Notes
- The login and the ticket identifier in these files are placeholders. The
  password of the EGA account that was used needs rotating; see the first
  item under Current in [TODO.md](../../TODO.md).
- `login-information.sh` is a note rather than a shell script: its lines are
  EGA client commands, some shortened with `...`.
- Seven of the eight `curl` calls in `api-requests.sh` use `-k`, which turns
  off the certificate check. The ticket download is the only call without it,
  and it uses `http`. None of the calls passes a session token.
- `example.xml` is third-party run metadata from the EGA/ENA (European
  Nucleotide Archive) and is kept as it is. It describes run `ERR1768665` of
  experiment `ERX1834215` on an Illumina HiSeq 2500, with forward and reverse
  reads in `EWN1069T.R1.fastq.gz` and `EWN1069T.R2.fastq.gz`. Third-party
  materials remain subject to their own terms; see
  [LICENSE.md](../../LICENSE.md).
- Known problems in `process-xml.py` are listed under Script Review in
  [TODO.md](../../TODO.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.