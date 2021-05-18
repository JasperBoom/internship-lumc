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

########
# Login:
########
curl -k -X POST -F loginrequest='{"username":"<ega-username>","password":"<ega-password>"'} -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/users/login

#########################
# List all authorised datasets:
#########################
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/datasets

#########################
# List files in a authorised dataset:
#########################
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/datasets/EGAD00001003121/files

#########################
# List all current requests:
#########################
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests

#########################
# List tickets in a request:
#########################
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/SZUHAI

###################
# Delete a request:
###################
curl -k -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/delete/SZUHAI

#########################
# Make a dataset request:
#########################
curl -k -X POST -F downloadrequest='{"rekey":"abc","downloadType":"STREAM","descriptor":"SZUHAI"'} -H "Accept: application/json" https://ega.ebi.ac.uk/ega/rest/access/v2/requests/new/datasets/EGAD00001003121

####################
# Download a ticket:
####################
curl -H "Accept: application/octet-stream" http://ega.ebi.ac.uk/ega/rest/ds/v2/downloads/<ega-ticket-id>

#############
# Login data:
#############
<ega-username>
<ega-password>
SZUHAI

#########################
# Additional information:
# 
#########################
