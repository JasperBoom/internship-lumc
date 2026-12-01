#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Extract transcript identifiers and genomic positions from a GTF annotation
file and write them to a CSV file.

The GTF file (--annotation) is read line by line. Comment lines are skipped
and only lines with the feature type "transcript" are used. For each of those
the transcript identifier, chromosome, start, end and strand are collected.
The identifier is taken from a fixed field of the attribute column, which
depends on the source of the file (--source, TALON or DOWNLOAD). The
attributes of every transcript are also printed to the screen. The result is
written to the --output file as a CSV table with the columns TranscriptID,
Chromosome, Start, End and Strand. The --input option is accepted, but it is
not used.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import pandas as pd


def filterGtf(gtfFile, strSource):
    """
    This function takes a GTF file and its source (TALON or DOWNLOAD), which
    selects the attribute field with the transcript identifier. It prints the
    attributes of every transcript line and returns the identifier,
    chromosome, start, end and strand of each as a pandas dataframe.
    """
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
                        lstTranscriptId.append(
                            strMetaData[3].strip(";").strip('"')
                        )
                    elif strSource == "DOWNLOAD":
                        lstTranscriptId.append(
                            strMetaData[5].strip(";").strip('"')
                        )
                    else:
                        print("Source not spelled correctly.")
                    lstChromosomeNumber.append(lstLine[0])
                    lstStartPositions.append(lstLine[3])
                    lstEndPositions.append(lstLine[4])
                    lstStrandInformation.append(lstLine[6])
                else:
                    pass
    dfAnnotation = pd.DataFrame(
        {
            "TranscriptID": lstTranscriptId,
            "Chromosome": lstChromosomeNumber,
            "Start": lstStartPositions,
            "End": lstEndPositions,
            "Strand": lstStrandInformation,
        }
    )
    return dfAnnotation


def parseArgvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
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


def main():
    """
    This function calls all processing functions in correct order. It also
    writes the resulting table to the output file as CSV.
    """
    argvs = parseArgvs()
    dfAnnotation = filterGtf(argvs.flAnnotation, argvs.strSource)
    dfAnnotation.to_csv(argvs.flOutput, index=False)


if __name__ == "__main__":
    main()
