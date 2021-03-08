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
import pandas as pd

# The parseGTF function:
# ======================
def parseGTF(gtfFile):
    print("transcript" + "\t" + "strand" + "\t" "chromosome")
    with open(gtfFile) as oisFile:
        for strLine in oisFile:
            strLine = strLine.strip("\n")
            lstLine = strLine.split("\t")
            intCount = 0
            for strItem in lstLine:
                if intCount == 2:
                    strMetaData = strItem
                    if strMetaData == "transcript":
                        strAnnotation = list(lstLine)[8]
                        strStrandInfo = list(lstLine)[6]
                        strChromosome = list(lstLine)[0]
                        strUnfilteredTranscriptID = strAnnotation.split(";")[1] # For normal ensembl GTF use [2].
                        strFilteredTranscriptID = strUnfilteredTranscriptID.strip('"')[16:]
                        print(strFilteredTranscriptID + "\t" + strStrandInfo + "\t" + strChromosome)
                intCount += 1

# The argvs function:
# ===================
def parseArgvs():
    strDescription = "Transform a GTF file to transcript annotation."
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
        help="Input GTF file.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    argvs = parseArgvs()
    parseGTF(argvs.flInput)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
#
