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


def process_fasta(fasta_file):
    """
    The process_gtf function:
        This function loops through the input fasta file. It isolates the
        transcript id and adds this to the dictionary nucleotide_dictionary.
        The key will be the transcript id and the value will be the sequence.
        In the case a transcript id has already been added to the dictionary,
        the existing sequence and the sequence of the current fasta file line
        will be concatenated.
        After processing the whole fasta file, the information in the
        dictionary is printed. Instead of the sequences, the length of these
        sequences is printed.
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
    The fix_gtf_file:
        This function takes a gtf file as input. It isolates the different
        columns of the gtf file and puts them in variables.
        The function then focusses on the last column of the gtf file. The
        transcript id is isolated (if present (won't be present for gene rows)).
        It then searches for the transcript name. This name is replaced by a
        combination of the transcript id, score, strand and frame information.
        The information is separated by dollar signs.
        This altered transcript name is later used to reconstruct a gtf file
        which contains motifs.
        The different gtf columns are printed in the expected order.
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
    The parse_argvs function:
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
    The main function:
    """
    user_arguments = parse_argvs()
    if user_arguments.step_one:
        fix_gtf_file(user_arguments.input_file)
    elif user_arguments.step_two:
        process_fasta(user_arguments.input_file)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
