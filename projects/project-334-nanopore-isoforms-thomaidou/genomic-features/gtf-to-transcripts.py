#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
This script transforms a GTF file into a transcript annotation table.

The table is printed to standard output as tab-delimited text, with a header
line and one line for every GTF line with the feature type transcript. Each
line holds the transcript ID, the strand and the chromosome. The transcript ID
is read from the second attribute of the ninth column; a code comment notes
that a normal Ensembl GTF needs the third attribute instead.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import pandas as pd


def parseGTF(gtfFile):
    """
    This function reads a GTF file and prints a tab-delimited header line,
    followed by the transcript ID, strand and chromosome of every line with the
    feature type transcript.
    """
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
                        strUnfilteredTranscriptID = strAnnotation.split(";")[
                            1
                        ]  # For normal ensembl GTF use [2].
                        strFilteredTranscriptID = (
                            strUnfilteredTranscriptID.strip('"')[16:]
                        )
                        print(
                            strFilteredTranscriptID
                            + "\t"
                            + strStrandInfo
                            + "\t"
                            + strChromosome
                        )
                intCount += 1


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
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


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    parseGTF(argvs.flInput)


if __name__ == "__main__":
    main()
