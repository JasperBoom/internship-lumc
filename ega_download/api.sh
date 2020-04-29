#!/usr/bin/env bash

# LOGIN
curl -k -X POST -F loginrequest='{"username":"k%2Eszuhai%40lumc.nl","password":"Sarcoma_01"'} -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/users/login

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
curl -H "Accept: application/octet-stream" http://ega.ebi.ac.uk/ega/rest/ds/v2/downloads/d5cad739-bd44-47ff-bf89-e313ed902990

# LOGIN DATA
k.szuhai@lumc.nl
Sarcoma_01
SZUHAI
