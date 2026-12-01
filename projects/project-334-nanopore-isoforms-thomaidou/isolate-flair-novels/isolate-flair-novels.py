#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
This script prints the transcript and gene ID combinations of a FLAIR GTF file.

For every line with the feature type transcript, the transcript_id and gene_id
values are joined with an underscore and printed to standard output, below a
header line that reads Isoforms. The transcript_id attribute must be the last
attribute of the line.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse
import re


def process_gtf(gtf):
    """
    This function reads a GTF file and prints a header line, followed by the
    transcript_id and gene_id values of every line with the feature type
    transcript, joined with an underscore.
    """
    print("Isoforms")
    with open(gtf) as gtf_file:
        for line in gtf_file:
            stripped = line.strip("\n")
            split = stripped.split("\t")
            if split[2] == "transcript":
                end_transcript_meta = re.search(
                    "transcript_id ", stripped
                ).end()
                transcript_first = stripped[end_transcript_meta + 1 :]
                transcript_second = transcript_first[:-2]
                end_gene_meta = re.search("gene_id ", stripped).end()
                gene_first = stripped[end_gene_meta + 1 :]
                gene_second = gene_first.split('"')[0]
                print(transcript_second + "_" + gene_second)


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python package for processing novel flair gtf file."
    parser = argparse.ArgumentParser(
        prog="Isolate_Flair_Novels",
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
        help="The input gtf file.",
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
    process_gtf(user_arguments.input_file)


if __name__ == "__main__":
    main()
