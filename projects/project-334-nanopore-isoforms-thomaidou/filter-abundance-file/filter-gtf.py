#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
This script filters a GTF file on a list of transcript IDs.

The list is the annot_transcript_id column of a comma-separated table. Every
line of the GTF file whose transcript_id value is in that list is written to
the output GTF file.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import re
import pandas


def process_gtf(ids, gtf_file, output_file):
    """
    This function takes a list of transcript IDs, a GTF file and an output
    path. It writes every line of the GTF file whose transcript_id value is in
    the list to the output file.
    """
    writer = open(output_file, "w")
    with open(gtf_file) as file:
        for line in file:
            try:
                split_line = line.split("transcript_id", 1)[1]
                regex_line = re.search('"(.+?)"', split_line)
            except IndexError:
                pass
            try:
                if str(regex_line.group(1)) in ids:
                    writer.write(line)
            except UnboundLocalError:
                pass
    writer.close()


def transcript_ids(input_file):
    """
    This function reads a comma-separated table and returns the values of its
    annot_transcript_id column as a list.
    """
    transcript_file = pandas.read_csv(input_file)
    ids = list(transcript_file["annot_transcript_id"])
    return ids


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python script that generates a GTF of just transcripts\
                   based on a provided transcript ID list."
    parser = argparse.ArgumentParser(
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        default=argparse.SUPPRESS,
        help="Input transcript description file.",
    )
    parser.add_argument(
        "-g",
        "--gtf",
        action="store",
        dest="gtf_file",
        default=argparse.SUPPRESS,
        help="Input gtf file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
        default=argparse.SUPPRESS,
        help="Output gtf file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    ids = transcript_ids(argvs.input_file)
    process_gtf(ids, argvs.gtf_file, argvs.output_file)


if __name__ == "__main__":
    main()
