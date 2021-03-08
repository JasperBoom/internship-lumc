#!/usr/bin/env python3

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

# Imports:
# ========
import argparse
import re
import pandas as pd

# The processGtf function:
# ========================
def processGtf(lstIds, flGtf, flOutput):
    oosWriter = open(flOutput, "w")
    with open(flGtf) as oisFile:
        for strLine in oisFile:
            try:
                strSplit = strLine.split("transcript_id", 1)[1]
                strRegex = re.search('"(.+?)"', strSplit)
            except IndexError:
                pass
            try:
                if str(strRegex.group(1)) in lstIds:
                    # print(strRegex.group(1))
                    oosWriter.write(strLine)
            except UnboundLocalError:
                pass
    oosWriter.close()

# The getTranscriptIds function:
# ==============================
def getTranscriptIds(flInput):
    flTranscripts = pd.read_csv(flInput)
    lstIds = list(flTranscripts["annot_transcript_id"])
    return lstIds

# The argvs function:
# ===================
def parseArgvs():
    strDescription = "A python package that generates a GTF of just transcripts\
                      based on a provided transcript ID list."
    parser = argparse.ArgumentParser(
        description=strDescription,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="flInput",
        default=argparse.SUPPRESS,
        help="Input transcript description file.",
    )
    parser.add_argument(
        "-g",
        "--gtf",
        action="store",
        dest="flGtf",
        default=argparse.SUPPRESS,
        help="Input gtf file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="flOutput",
        default=argparse.SUPPRESS,
        help="Output gtf file.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    argvs = parseArgvs()
    lstIds = getTranscriptIds(argvs.flInput)
    processGtf(lstIds, argvs.flGtf, argvs.flOutput)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
#
