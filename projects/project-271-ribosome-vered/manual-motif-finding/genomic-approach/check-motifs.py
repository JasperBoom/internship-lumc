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


def process_fasta(fasta_file):
    nucleotide_dictionary = {}
    position_dictionary = {}
    local_position_dictionary = {}
    metadata_dictionary = {}
    with open(fasta_file) as file:
        for line in file:
            main_line = line.strip("\n")
            if main_line.startswith(">"):
                main_line_split = main_line.split("$")
                transcript_id = main_line_split[0].strip(">")
                print(transcript_id)
                transcript_chromosome = main_line_split[1]
                transcript_start = main_line_split[2]
                transcript_end = main_line_split[3]
                transcript_score = main_line_split[4]
                transcript_strand = main_line_split[5]
                transcript_frame = main_line_split[6]
                read = next(file).strip("\n")
                if transcript_id not in nucleotide_dictionary:
                    nucleotide_dictionary[transcript_id] = read
                    position_dictionary[transcript_id] = []
                    position_dictionary[transcript_id].append(
                        [int(transcript_start), int(transcript_end)]
                    )
                    local_position_dictionary[transcript_id] = []
                    local_position_dictionary[transcript_id].append(
                        [0, len(read)]
                    )
                    metadata_dictionary[transcript_id] = [
                        transcript_chromosome,
                        transcript_score,
                        transcript_strand,
                        transcript_frame,
                    ]
                elif transcript_id in nucleotide_dictionary:
                    nucleotide_dictionary[transcript_id] = str(
                        nucleotide_dictionary[transcript_id] + read
                    )
                    position_dictionary[transcript_id].append(
                        [int(transcript_start), int(transcript_end)]
                    )
                    last_local_position = local_position_dictionary[
                        transcript_id
                    ][-1][1]
                    local_position_dictionary[transcript_id].append(
                        [
                            last_local_position + 1,
                            last_local_position + len(read),
                        ]
                    )
    return (
        nucleotide_dictionary,
        position_dictionary,
        local_position_dictionary,
        metadata_dictionary,
    )


def process_motifs(fasta_file):
    """
    The process_motifs function:
    """
    motif_dictionary = {
        "distal_one": "AATAAA",
        "distal_two": "ATTAAA",
        "proximal_one": "CCYTCY",
        "proximal_two": "CWGGYC",
        "proximal_three": "GARGAM",
    }
    motif_dictionary_regex = {}
    for motif in motif_dictionary:
        motif_regex = get_regex(motif_dictionary[motif])
        motif_dictionary_regex[motif] = motif_regex
    print(motif_dictionary_regex)
    with open(fasta_file) as file:
        for line in file:
            main_line = line.strip("\n")
            if main_line.startswith(">"):
                print(main_line)


"""
    for motif in motif_dictionary_regex:
        for match in re.finditer(motif_dictionary_regex[motif], read):
            start = match.start()
            motif_start = str(int(transcript_start) + int(start))
            motif_end = str(int(motif_start) + len(motif_dictionary_regex[motif]))
             print(transcript_chromosome + "\t"
                   + "sasc"
                   + "\t"
                   + "motif"
                   + "\t"
                   + motif_start
                   + "\t"
                   + motif_end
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
                   + '"')
"""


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
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    process_motifs(user_arguments.input_file)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
