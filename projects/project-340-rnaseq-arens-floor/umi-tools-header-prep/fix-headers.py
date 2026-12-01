#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
This script rewrites the header lines of a gzip-compressed FASTQ file.

In every line that starts with @, the last colon in the first space-separated
part is replaced with an underscore, and only the first two parts are kept.
All other lines are copied unchanged to the output file, which is not
compressed. The notes keep a Biopython SeqIO snippet that makes the same
header change; the script itself does not use Biopython.

Prerequisites:
- Python; only standard-library modules are required.

Notes:
    new_records = []
    for record in SeqIO.parse(file, "fastq"):
        header = record.id
        last_column = header.rfind(":")
        header_list = list(header)
        header_list[last_column] = "_"
        header = "".join(header_list)
        description = record.description
        record.description = description.split(" ")[1]
        record.id = header
        new_records.append(record)
    SeqIO.write(new_records, output_file, "fastq")
"""

# Imports
import argparse
import gzip as gz


def create_headers(input_file, output_file):
    """
    This function reads a gzip-compressed FASTQ file and writes it to a text
    file. In every line that starts with @, the last colon of the first
    space-separated part is replaced with an underscore and only the first two
    parts are kept.
    """
    writer_object = open(output_file, "w")
    with gz.open(input_file, "rt") as file:
        for line in file:
            line = line.strip("\n")
            if line.startswith("@"):
                part_one = line.split(" ")[0]
                part_two = line.split(" ")[1]
                last_column = part_one.rfind(":")
                header_list = list(part_one)
                header_list[last_column] = "_"
                header = "".join(header_list)
                line = header + " " + part_two
            writer_object.write(line + "\n")
        line = ""
    writer_object.close()


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python package that translates nucleotides to\
                   amino acids based on predefined start sites in a\
                   transcript sequence."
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
        help="Input fastq file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    create_headers(user_arguments.input_file, user_arguments.output_file)


if __name__ == "__main__":
    main()
