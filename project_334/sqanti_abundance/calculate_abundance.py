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
import os
import pandas as pd

# The parseGroupFile function:
# ============================
def parseGroupFile(flGroupFile, strOutput):
    dicAbundance = {}
    with open(flGroupFile) as oisFile:
        for strLine in oisFile:
            strTranscript = strLine.strip("\n")
            strTranscript = strTranscript.split("\t")
            strName = strTranscript[0]
            strReads = strTranscript[1].split(",")
            strLength = str(len(strReads))
            dicAbundance[strName] = strLength
    dfAbundance = pd.DataFrame(list(dicAbundance.items()), columns=["isoform", "read_count"])
    dfAbundance.to_csv(strOutput, index = False)

# The parseArgvs function:
# ========================
def parseArgvs():
    strDescription = "A python tool to calculate abundance in CupCake results."
    parser = argparse.ArgumentParser(
        description=strDescription,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.6]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="flInput",
        type=str,
        default=argparse.SUPPRESS,
        help="The input group.txt file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="flOutput",
        type=str,
        default=argparse.SUPPRESS,
        help="The output CSV file.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    disArgvs = parseArgvs()
    parseGroupFile(disArgvs.flInput, disArgvs.flOutput)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
# 
