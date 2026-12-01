#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Count the reads per isoform in a CupCake group file and write the counts to a
CSV file.

Each line of the group.txt file (--input) is split on tabs. The first column
is used as the isoform name and the second column is split on commas to count
the reads of that isoform. If a name occurs more than once, the count of its
last line is kept. The counts are written to the --output file as a CSV table
with the columns isoform and read_count, without a row index.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import os
import pandas as pd


def parseGroupFile(flGroupFile, strOutput):
    """
    This function reads a tab-separated group file and counts the
    comma-separated reads in the second column of every line. The counts are
    stored per name (first column) and written to a CSV file with the columns
    isoform and read_count. Nothing is returned.
    """
    dicAbundance = {}
    with open(flGroupFile) as oisFile:
        for strLine in oisFile:
            strTranscript = strLine.strip("\n")
            strTranscript = strTranscript.split("\t")
            strName = strTranscript[0]
            strReads = strTranscript[1].split(",")
            strLength = str(len(strReads))
            dicAbundance[strName] = strLength
    dfAbundance = pd.DataFrame(
        list(dicAbundance.items()), columns=["isoform", "read_count"]
    )
    dfAbundance.to_csv(strOutput, index=False)


def parseArgvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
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


def main():
    """
    This function calls all processing functions in correct order.
    """
    disArgvs = parseArgvs()
    parseGroupFile(disArgvs.flInput, disArgvs.flOutput)


if __name__ == "__main__":
    main()
