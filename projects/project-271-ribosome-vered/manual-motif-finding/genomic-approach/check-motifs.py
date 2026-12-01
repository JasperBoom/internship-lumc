#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Convert five motifs written with IUPAC ambiguity codes into regular
expressions and print them, followed by the header line of every record in a
FASTA file. This is the genomic-approach variant of the motif checker.

The FASTA file is given with -i. Its sequences are not searched: the code
that scans them for the motifs is left commented out in the file. The motifs
are AATAAA, ATTAAA, CCYTCY, CWGGYC and GARGAM. The function process_fasta,
which main does not call, reads records with a single-line sequence and a
header like >id$chromosome$start$end$score$strand$frame.

The transcriptomic-approach variant differs: it also reads a table of three
prime UTR lengths (-l), searches the three prime UTR at the end of every
listed transcript sequence for AATAAA, CCYTCY and CWGGYC, and prints every
hit as a GTF line.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse
import re


def get_regex(nucleotides):
    """
    This function creates a regex string from a nucleotide string, based on
    the IUPAC ambiguity codes. Every ambiguous character is replaced by its
    regex version, for example R by [AG], and the new string is returned.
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
    """
    This function reads a FASTA file with single-line sequences and headers
    like >id$chromosome$start$end$score$strand$frame, printing every id, and
    returns four dictionaries keyed by id: the sequence (joined when an id
    repeats), its genomic and local positions and its other header fields.
    """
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
    This function creates a regex version of every motif in motif_dictionary
    and prints the resulting dictionary. It then reads a FASTA file and prints
    its header lines. The sequences are not searched for the motifs.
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
    This function handles all positional arguments that the script accepts,
    including version and help pages.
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
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    process_motifs(user_arguments.input_file)


if __name__ == "__main__":
    main()
