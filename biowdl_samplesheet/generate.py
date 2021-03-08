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
import itertools
import pandas as pd

# The processInputFile function:
# ==============================
def processInputFile(
    inputFile, dirPath, inputType, libraryBoolean, readgroupBoolean
):
    dataFrame = pd.DataFrame(
        columns=[
            "sample",
            "library",
            "readgroup",
            "R1",
            "R1_md5",
            "R2",
            "R2_md5",
        ]
    )
    initialRow = ["", "", ""]
    if libraryBoolean:
        initialRow[1] = "lib1"
    if readgroupBoolean:
        initialRow[2] = "rg1"
    with open(inputFile) as md5sum:
        if inputType == "paired":
            for lineOne, lineTwo in itertools.zip_longest(*[md5sum] * 2):
                lineOneList = lineOne.strip("\n").split()
                lineTwoList = lineTwo.strip("\n").split()
                appendRow = initialRow + [
                    str(dirPath + lineOneList[1]),
                    lineOneList[0],
                    str(dirPath + lineTwoList[1]),
                    lineTwoList[0],
                ]
                dataFrame.loc[len(dataFrame)] = appendRow
        if inputType == "single":
            for line in md5sum:
                lineList = line.strip("\n").split()
                appendRow = initialRow + [
                    str(dirPath + lineList[1]),
                    lineList[0],
                    "",
                    "",
                ]
                dataFrame.loc[len(dataFrame)] = appendRow
    dataFrame.to_csv("samplesheet.csv", index=False)

# The parseArgvs function:
# ========================
def parseArgvs():
    strDescription = "A python script for generating a BioWDL samplesheet."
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
        dest="inputFile",
        type=str,
        default=argparse.SUPPRESS,
        help="A md5sum file of all fastq files for a project\
              (run `md5sum *.fastq` in your data directory).",
    )
    parser.add_argument(
        "-p",
        "--path",
        action="store",
        dest="dirPath",
        type=str,
        default=argparse.SUPPRESS,
        help="The full path to the data directory\
              (e.g. /home/user/project/data (make sure to\
              include a trailing `/`)).",
    )
    parser.add_argument(
        "-t",
        "--type",
        action="store",
        dest="inputType",
        type=str,
        choices=["single", "paired"],
        nargs="?",
        default="paired",
        help="The type of data.",
    )
    parser.add_argument(
        "-l",
        "--library",
        action="store_true",
        dest="libraryBoolean",
        default=False,
        help="Add default lib1 to samplesheet.",
    )
    parser.add_argument(
        "-r",
        "--readgroup",
        action="store_true",
        dest="readgroupBoolean",
        default=False,
        help="Add default rg1 to samplesheet.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    userArguments = parseArgvs()
    processInputFile(
        userArguments.inputFile,
        userArguments.dirPath,
        userArguments.inputType,
        userArguments.libraryBoolean,
        userArguments.readgroupBoolean,
    )

if __name__ == "__main__":
    main()

# Additional information:
# =======================
#
