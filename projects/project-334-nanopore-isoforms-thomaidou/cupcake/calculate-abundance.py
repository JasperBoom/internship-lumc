#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
This script calculates the abundance of isoforms in CupCake results.

The input is a CupCake group.txt file: a tab-delimited file with an isoform
name in the first column and a comma-separated list of reads in the second
column. The output is a CSV file with the columns isoform and read_count,
holding the number of reads listed for each isoform.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import os
import pandas as pd


def parse_group_file(group_file, output):
    """
    This function takes a CupCake group file and an output path. It counts
    the comma-separated reads of every isoform and writes the isoform names
    and read counts to a CSV file with the columns isoform and read_count.
    """
    abundance_dictionary = {}
    with open(group_file) as file:
        for line in file:
            transcript = line.strip("\n")
            transcript = transcript.split("\t")
            name = transcript[0]
            reads = transcript[1].split(",")
            length = str(len(reads))
            abundance_dictionary[name] = length
    abundance_dataframe = pd.DataFrame(
        list(abundance_dictionary.items()), columns=["isoform", "read_count"]
    )
    abundance_dataframe.to_csv(output, index=False)


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python tool to calculate abundance in CupCake results."
    parser = argparse.ArgumentParser(
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.6]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The input group.txt file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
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
    user_arguments = parseArgvs()
    parse_group_file(user_arguments.input_file, user_arguments.output_file)


if __name__ == "__main__":
    main()
