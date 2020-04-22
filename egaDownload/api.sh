#!/usr/bin/env bash

# LOGIN
curl -k -X POST -F loginrequest='{"username":"<ega-username>","password":"<ega-password>"'} -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/users/login

# LIST ALL AUTHORISED DATASETS
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/datasets

# LIST FILES IN A AUTHORISED DATASET
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/datasets/EGAD00001003121/files

# LIST ALL CURRENT REQUESTS
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests

# LIST TICKETS IN A REQUEST
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/SZUHAI

# DELETE A REQUEST
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/delete/SZUHAI

# MAKE A DATASET REQUEST
curl -k -X POST -F downloadrequest='{"rekey":"abc","downloadType":"STREAM","descriptor":"SZUHAI"'} -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/new/datasets/EGAD00001003121

# DOWNLOAD A TICKET
curl -H "Accept: application/octet-stream" http://ega.ebi.ac.uk/ega/rest/ds/v2/downloads/<ega-ticket-id>

# LOGIN DATA
<ega-username>
<ega-password>
SZUHAI
