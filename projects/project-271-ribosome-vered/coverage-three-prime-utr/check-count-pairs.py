#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
List the transcripts that have both Distal and Proximal reads in at least
three of the five Ctrl samples.

The input is a comma-separated count table with a Transcripts column and the
columns Reads_Ctrl_1_Distal and Reads_Ctrl_1_Proximal up to
Reads_Ctrl_5_Distal and Reads_Ctrl_5_Proximal. A sample counts for a
transcript when both of its values are above zero. The script prints a
Transcripts header line followed by the selected transcripts, one per line.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import pandas


def process_table(input_file):
    """
    This function reads a count table with pandas and counts the Ctrl samples
    in which a transcript has reads in both the Distal and Proximal group. It
    prints a Transcripts header line and then every transcript that has this
    in at least three samples.
    """
    print("Transcripts")
    table = pandas.read_csv(input_file)
    for index, row in table.iterrows():
        transcript_points = 0
        if (
            float(row["Reads_Ctrl_1_Distal"]) > 0
            and float(row["Reads_Ctrl_1_Proximal"]) > 0
        ):
            transcript_points += 1
        if (
            float(row["Reads_Ctrl_2_Distal"]) > 0
            and float(row["Reads_Ctrl_2_Proximal"]) > 0
        ):
            transcript_points += 1
        if (
            float(row["Reads_Ctrl_3_Distal"]) > 0
            and float(row["Reads_Ctrl_3_Proximal"]) > 0
        ):
            transcript_points += 1
        if (
            float(row["Reads_Ctrl_4_Distal"]) > 0
            and float(row["Reads_Ctrl_4_Proximal"]) > 0
        ):
            transcript_points += 1
        if (
            float(row["Reads_Ctrl_5_Distal"]) > 0
            and float(row["Reads_Ctrl_5_Proximal"]) > 0
        ):
            transcript_points += 1
        if transcript_points > 2:
            print(row["Transcripts"])


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python package for processing read pairs."
    parser = argparse.ArgumentParser(
        prog="check_count_pairs",
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The input count table.",
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    process_table(user_arguments.input_file)


if __name__ == "__main__":
    main()
