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

# The filterGtf function:
# =======================
def filterGtf(gtfFile, strSource):
    lstTranscriptId = []
    lstChromosomeNumber = []
    lstStartPositions = []
    lstEndPositions = []
    lstStrandInformation = []
    with open(gtfFile) as oisGtfFile:
        for strLine in oisGtfFile:
            if strLine.startswith("#"):
                pass
            else:
                strLine = strLine.strip("\n")
                lstLine = strLine.split("\t")
                if lstLine[2] == "transcript":
                    strMetaData = lstLine[8].split(" ")
                    print(strMetaData)
                    if strSource == "TALON":
                        lstTranscriptId.append(strMetaData[3].strip(";").strip('"'))
                    elif strSource == "DOWNLOAD":
                        lstTranscriptId.append(strMetaData[5].strip(";").strip('"'))
                    else:
                        print("Source not spelled correctly.")
                    lstChromosomeNumber.append(lstLine[0])
                    lstStartPositions.append(lstLine[3])
                    lstEndPositions.append(lstLine[4])
                    lstStrandInformation.append(lstLine[6])
                else:
                    pass
    dfAnnotation = pd.DataFrame({"TranscriptID": lstTranscriptId,
                                 "Chromosome": lstChromosomeNumber,
                                 "Start": lstStartPositions,
                                 "End": lstEndPositions,
                                 "Strand": lstStrandInformation})
    return dfAnnotation

# The argvs function:
# ===================
def parseArgvs():
    strDescription = "A python package that extracts transcripts and specific\
                      metadata about those transcripts and puts them in a file."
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
        help="Input psite table.",
    )
    parser.add_argument(
        "-a",
        "--annotation",
        action="store",
        dest="flAnnotation",
        default=argparse.SUPPRESS,
        help="Gtf annotation file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="flOutput",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    parser.add_argument(
        "-s",
        "--source",
        action="store",
        dest="strSource",
        default=argparse.SUPPRESS,
        help="Source of the gtf file (TALON or DOWNLOAD).",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    argvs = parseArgvs()
    dfAnnotation = filterGtf(argvs.flAnnotation, argvs.strSource)
    dfAnnotation.to_csv(argvs.flOutput, index = False)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
# 
