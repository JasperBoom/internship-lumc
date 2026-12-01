#!/usr/bin/env python3

# Copyright (C) 2018 Jasper Boom

# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU Affero General Public License version 3 as
# published by the Free Software Foundation.

# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
# GNU Affero General Public License for more details.

# You should have received a copy of the GNU Affero General Public License
# along with this program. If not, see <https://www.gnu.org/licenses/>.

"""
Imports:
"""
import argparse
import re
import pandas as pd

def process_fasta(fasta_file, length_file):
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
                transcript_three_prime_start = transcript_length - transcript_three_prime
                print(transcript_id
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
                      + '"')

def parse_argvs():
    """
    The parse_argvs function:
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
    The main function:
    """
    user_arguments = parse_argvs()
    process_fasta(user_arguments.input_file, user_arguments.utr_lengths)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
