#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Create a GTF file with the three prime UTR of every transcript, based on a
FASTA file and a table of three prime UTR lengths.

The FASTA file has one sequence line per record. Each header contains
"transcript_name=" followed by the transcript identifier, score, strand and
frame, separated by "$" and ended by ";". The length table is tab-separated
and has the columns transcript_id and utr_lengths.

For every transcript that is present in both files, one GTF line is printed
to standard output. It holds the transcript identifier, the source "sasc",
the feature three_prime_utr, the start and end of the UTR in the transcript,
the score, strand and frame from the header and a transcript_id attribute.
The UTR ends at the transcript length and starts one UTR length before it.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import re
import pandas as pd


def process_fasta(fasta_file, length_file):
    """
    This function takes a FASTA file with one sequence line per record and a
    table of three prime UTR lengths. For every transcript in both, it prints
    a GTF line for the UTR at the end of the transcript, with the score,
    strand and frame taken from the FASTA header.
    """
    length_dictionary = {}
    three_prime_utr_lengths = pd.read_csv(length_file, sep="\t")
    for index, row in three_prime_utr_lengths.iterrows():
        length_dictionary[row["transcript_id"]] = row["utr_lengths"]
    with open(fasta_file) as fasta:
        for line in fasta:
            line_strip = line.strip("\n")
            if line_strip.startswith(">"):
                header = line_strip
                nucleotides = next(fasta).strip("\n")
            information_start = re.search("transcript_name=", header).end()
            information = header[information_start:].split(";")[0].split("$")
            transcript_id = information[0]
            transcript_score = information[1]
            transcript_strand = information[2]
            transcript_frame = information[3]
            transcript_length = len(nucleotides)
            if transcript_id in length_dictionary:
                transcript_three_prime = length_dictionary[transcript_id]
                transcript_three_prime_start = (
                    transcript_length - transcript_three_prime
                )
                print(
                    transcript_id
                    + "\t"
                    + "sasc"
                    + "\t"
                    + "three_prime_utr"
                    + "\t"
                    + str(transcript_three_prime_start)
                    + "\t"
                    + str(transcript_length)
                    + "\t"
                    + transcript_score
                    + "\t"
                    + transcript_strand
                    + "\t"
                    + transcript_frame
                    + "\t"
                    + 'transcript_id "'
                    + transcript_id
                    + '"'
                )


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python script for creating a three prime utr gtf file."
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
        type=str,
        default=argparse.SUPPRESS,
        help="The input fasta file.",
    )
    parser.add_argument(
        "-l",
        "--length",
        action="store",
        dest="utr_lengths",
        type=str,
        default=argparse.SUPPRESS,
        help="The three prime utr lengths.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    process_fasta(user_arguments.input_file, user_arguments.utr_lengths)


if __name__ == "__main__":
    main()
