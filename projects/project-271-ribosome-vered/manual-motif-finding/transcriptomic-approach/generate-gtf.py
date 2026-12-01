#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Rewrite the transcript names in a GTF file, or list the sequence lengths in a
FASTA file, in one of two steps. This is the transcriptomic-approach variant
of the GTF script.

Step one (-o True) takes a GTF file with nine tab-separated columns. Where a
line has both a transcript_id and a transcript_name, the transcript name is
replaced by the transcript id, score, strand and frame, separated by dollar
signs. This altered name is later used to reconstruct a GTF file that
contains motifs. Other lines, such as gene lines, are kept as they are. All
lines are printed with the same nine columns.

Step two (-t True) takes a FASTA file with every sequence on a single line.
It joins the sequences that share a header and prints each header (without
the >) and the length of its sequence, separated by a tab. The output has no
line with column names.

The genomic-approach variant differs: its step one prints the attribute
column first, with the chromosome, start, end, score, strand and frame added
to the transcript id and spaces replaced by ampersands, and its step two
turns the ampersands back into spaces.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse
import re


def process_fasta(fasta_file):
    """
    This function reads a FASTA file with single-line sequences, joins the
    sequences that share a header (without the leading >) and prints every
    header with the length of its sequence, separated by a tab.
    """
    nucleotide_dictionary = {}
    with open(fasta_file) as file:
        for line in file:
            main_line = line.strip("\n")
            if main_line.startswith(">"):
                transcript_id = main_line.strip(">")
                read = next(file).strip("\n")
                if transcript_id not in nucleotide_dictionary:
                    nucleotide_dictionary[transcript_id] = read
                elif transcript_id in nucleotide_dictionary:
                    nucleotide_dictionary[transcript_id] = str(
                        nucleotide_dictionary[transcript_id] + read
                    )
    for transcript in nucleotide_dictionary:
        print(transcript + "\t" + str(len(nucleotide_dictionary[transcript])))


def fix_gtf_file(gtf_file):
    """
    This function reads a GTF file and prints every line with the same nine
    columns. Where the attribute column has both a transcript_id and a
    transcript_name, the name is replaced by the transcript id (taken as 15
    characters), score, strand and frame, separated by dollar signs.
    """
    with open(gtf_file) as file:
        for line in file:
            main_line = line.strip("\n")
            main_line_split = main_line.split("\t")
            chromosome = main_line_split[0]
            source = main_line_split[1]
            feature = main_line_split[2]
            start = main_line_split[3]
            end = main_line_split[4]
            score = main_line_split[5]
            strand = main_line_split[6]
            frame = main_line_split[7]
            metadata = main_line_split[8]
            try:
                transcript_id_end_position = re.search(
                    "transcript_id", metadata
                ).end()
                transcript_id = metadata[
                    transcript_id_end_position
                    + 2 : transcript_id_end_position
                    + 17
                ]
                transcript_name_end_position = re.search(
                    "transcript_name", metadata
                ).end()
                transcript_name = metadata[transcript_name_end_position + 2 :]
                transcript_name_split = transcript_name.split('"')[0]
                transcript_name_extra = (
                    transcript_id + "$" + score + "$" + strand + "$" + frame
                )
                metadata_replaced = metadata.replace(
                    transcript_name_split, transcript_name_extra
                )
            except AttributeError:
                metadata_replaced = metadata
            print(
                chromosome
                + "\t"
                + source
                + "\t"
                + feature
                + "\t"
                + start
                + "\t"
                + end
                + "\t"
                + score
                + "\t"
                + strand
                + "\t"
                + frame
                + "\t"
                + metadata_replaced
            )


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python script for processing a gtf or fasta file."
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
        help="The input gtf file.",
    )
    parser.add_argument(
        "-o",
        "--one",
        action="store",
        dest="step_one",
        type=bool,
        default=False,
        help="Specify to run the first step in the gtf process.",
    )
    parser.add_argument(
        "-t",
        "--two",
        action="store",
        dest="step_two",
        type=bool,
        default=False,
        help="Specify to run the second step in the gtf process.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order. Only one
    step runs, chosen with -o (fix_gtf_file) or else with -t (process_fasta).
    """
    user_arguments = parse_argvs()
    if user_arguments.step_one:
        fix_gtf_file(user_arguments.input_file)
    elif user_arguments.step_two:
        process_fasta(user_arguments.input_file)


if __name__ == "__main__":
    main()
