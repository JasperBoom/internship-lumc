#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Search the three prime UTR of transcript sequences for three motifs written
with IUPAC ambiguity codes and print every hit as a GTF line. This is the
transcriptomic-approach variant of the motif checker.

The FASTA file (-i) has one transcript per record, with the sequence on a
single line and a header that contains
transcript_name=<id>$<score>$<strand>$<frame>, ended by a semicolon or the
end of the line. The table (-l) is tab-separated, with a header line naming
the columns transcript_id and utr_lengths.

Only the transcripts in the table are searched, and only in their three prime
UTR: the last nucleotides of the sequence, as many as the table gives. The
motifs are AATAAA, CCYTCY and CWGGYC. Every hit is printed as a GTF line with
the transcript id as sequence name, sasc as source, motif as feature, the
1-based start and end within the transcript sequence, the score, strand and
frame from the header, and the attributes transcript_id, motif_id (the id,
the motif as listed above and the start, joined by underscores) and group
(distal or proximal).

The genomic-approach variant differs: it takes no table and knows five motifs
(also ATTAAA and GARGAM). It only prints the motifs as regular expressions
and the FASTA headers; its search code is left commented out.

Prerequisites:
- Python with pandas.

Notes:
- An earlier description of process_motifs referred to a transcript FASTA file
  from Ensembl annotation 94. The generate-files.sh script in this folder
  builds its input from Ensembl annotation 103.
"""

# Imports
import argparse
import re
import pandas as pd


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


def process_motifs(fasta_file, utr_lengths):
    """
    This function takes a FASTA file of transcript sequences and a table of
    three prime UTR lengths. For every record whose transcript id is in the
    table, it scans the three prime UTR for the regex versions of the motifs
    and prints each hit as a GTF line with 1-based positions.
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
    process_motifs(user_arguments.input_file, user_arguments.utr_lengths)


if __name__ == "__main__":
    main()
