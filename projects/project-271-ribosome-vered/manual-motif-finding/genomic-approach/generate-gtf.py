#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Rewrite the lines of a GTF file in one of two steps and print the result.
This is the genomic-approach variant of the GTF script.

Step one (-o True) takes a GTF file in which every line has a transcript_id.
It prints the attribute column first, with the chromosome, start, end, score,
strand and frame added to the transcript id (separated by dollar signs) and
every space replaced by an ampersand. The source, feature, score, strand and
frame columns follow, and chromosome@start@end comes last.

Step two (-t True) takes a GTF file with nine tab-separated columns and
prints it with every ampersand in the attribute column replaced by a space.

The transcriptomic-approach variant differs: its step one replaces the
transcript name with the transcript id, score, strand and frame, and its step
two prints the length of every sequence in a FASTA file.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse
import re


def process_gtf(gtf_file):
    """
    This function reads a GTF file and prints every line rearranged. The
    attribute column comes first, with the chromosome, start, end, score,
    strand and frame added to the transcript id (15 characters) and spaces
    replaced by ampersands, then the other columns and chromosome@start@end.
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
            transcript_id_end_position = re.search(
                "transcript_id", metadata
            ).end()
            transcript_id = metadata[
                transcript_id_end_position
                + 2 : transcript_id_end_position
                + 17
            ]
            transcript_id_position = (
                transcript_id
                + "$"
                + chromosome
                + "$"
                + start
                + "$"
                + end
                + "$"
                + score
                + "$"
                + strand
                + "$"
                + frame
            )
            metadata_replaced = metadata.replace(
                transcript_id, transcript_id_position
            )
            metadata_replaced = metadata_replaced.replace(" ", "&")
            print(
                metadata_replaced
                + "\t"
                + source
                + "\t"
                + feature
                + "\t"
                + score
                + "\t"
                + strand
                + "\t"
                + frame
                + "\t"
                + chromosome
                + "@"
                + start
                + "@"
                + end
            )


def fix_gtf_file(gtf_file):
    """
    This function reads a GTF file with nine tab-separated columns and prints
    every line unchanged, except that ampersands in the attribute column are
    replaced by spaces. It undoes the space replacement of process_gtf.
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
            metadata_replaced = metadata.replace("&", " ")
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
    description = "A python script for processing a gtf file."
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
    step runs, chosen with -o (process_gtf) or else with -t (fix_gtf_file).
    """
    user_arguments = parse_argvs()
    if user_arguments.step_one:
        process_gtf(user_arguments.input_file)
    elif user_arguments.step_two:
        fix_gtf_file(user_arguments.input_file)


if __name__ == "__main__":
    main()
