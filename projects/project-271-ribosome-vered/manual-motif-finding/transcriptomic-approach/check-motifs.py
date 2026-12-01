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


def get_regex(nucleotides):
    """
    The get_regex function:
        This function creates a regex string using a nucleotide string as
        input. This regex string is based on the IUPAC ambiguity codes. The
        function loops through a list version of the nucleotide string and
        checks per character if it is a ambiguous character. If a ambiguous
        character is found, it is replaced by a regex version. The function
        returns the new regex string.
        https://www.bioinformatics.org/sms/iupac.html
    """
    ambiguity_codes = {
        "R": "[AG]",
        "Y": "[CT]",
        "S": "[GC]",
        "W": "[AT]",
        "K": "[GT]",
        "M": "[AC]",
        "B": "[CGT]",
        "D": "[AGT]",
        "H": "[ACT]",
        "V": "[ACG]",
        "N": "[ATGC]",
    }
    nucleotide_list = list(nucleotides)
    for position in range(len(nucleotide_list)):
        if (
            nucleotide_list[position] != "A"
            and nucleotide_list[position] != "T"
            and nucleotide_list[position] != "G"
            and nucleotide_list[position] != "C"
        ):
            nucleotide_list[position] = ambiguity_codes[
                nucleotide_list[position]
            ]
        else:
            pass
    return "".join(nucleotide_list)


def process_motifs(fasta_file, utr_lengths):
    """
    The process_motifs function:
        This function first creates regex versions of the motifs in
        motif_dictionary, these are based on IUPAC codes.
        It then transforms the three prime utr lengths table into a dictionary.
        The next step loops through the transcript fasta file (a fasta file
        containing all transcript sequences from ensembl annotation 94).
        The transcript id, score, strand, frame and sequence are stored in
        variables. The transcript id is first checked on presence in the
        three prime utr lengths dictionary.
        If true, the start and end of the three prime utr region are calculated.
        This region is isolated and scanned for the specified motifs.
        If a motif is found, all information about this motif is printed in gtf
        format.
    """
    motif_dictionary = {
        "distal_one": "AATAAA",
        "proximal_one": "CCYTCY",
        "proximal_two": "CWGGYC",
    }
    length_dictionary = {}
    motif_dictionary_regex = {}
    for motif in motif_dictionary:
        motif_regex = get_regex(motif_dictionary[motif])
        motif_dictionary_regex[motif] = motif_regex
    three_prime_utr_lengths = pd.read_csv(utr_lengths, sep="\t")
    for index, row in three_prime_utr_lengths.iterrows():
        length_dictionary[row["transcript_id"]] = row["utr_lengths"]
    with open(fasta_file) as file:
        for line in file:
            main_line = line.strip("\n")
            if main_line.startswith(">"):
                transcript_name_end_position = re.search(
                    "transcript_name=", main_line
                ).end()
                transcript_name = main_line[transcript_name_end_position:]
                transcript_name_split = transcript_name.split(";")[0]
                transcript_name_split = transcript_name_split.split("$")
                transcript_id = transcript_name_split[0]
                transcript_score = transcript_name_split[1]
                transcript_strand = transcript_name_split[2]
                transcript_frame = transcript_name_split[3]
                read = next(file).strip("\n")
                if transcript_id in length_dictionary:
                    start_site = len(read) - length_dictionary[transcript_id]
                    three_prime_utr = read[start_site : len(read)]
                    for motif in motif_dictionary_regex:
                        for match in re.finditer(
                            motif_dictionary_regex[motif], three_prime_utr
                        ):
                            motif_start = match.start() + start_site
                            motif_end = str(
                                int(motif_start) + len(motif_dictionary[motif])
                            )
                            # Without +1 the motifs will be 7 long. Which means
                            # a nucleotide is included at the start which
                            # isn't actually part of the motif.
                            motif_start = motif_start + 1
                            print(
                                transcript_id
                                + "\t"
                                + "sasc"
                                + "\t"
                                + "motif"
                                + "\t"
                                + str(motif_start)
                                + "\t"
                                + str(motif_end)
                                + "\t"
                                + transcript_score
                                + "\t"
                                + transcript_strand
                                + "\t"
                                + transcript_frame
                                + "\t"
                                + 'transcript_id "'
                                + transcript_id
                                + '"; motif_id "'
                                + transcript_id
                                + "_"
                                + motif_dictionary[motif]
                                + "_"
                                + str(motif_start)
                                + '"'
                                + '; group "'
                                + str(motif.split("_")[0])
                                + '"'
                            )


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python script for processing motifs in a fasta file."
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
    process_motifs(user_arguments.input_file, user_arguments.utr_lengths)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
