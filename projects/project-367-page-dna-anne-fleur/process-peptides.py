#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Extract the phage peptides from the reads of a FASTQ file and translate them
into amino acids.

The input is a FASTQ file with one sequence line per read. The start and end
sequences that flank the peptide on the left and right are given as options
and matched as regular expressions. A read is used when exactly 21
nucleotides lie in between, every third nucleotide is a G or T and none is an
N. These nucleotides are translated with a standard DNA codon table, apart
from TAG, which is translated into glutamine (Q) instead of a stop codon. The
other stop codons, TAA and TGA, become X. The peptides, seven amino acids
each, are printed to standard output, one per line.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse
import ntpath
import os
import re
import textwrap

"""
Standard DNA codon table with one alteration.
TAG which is normally a stop codon is now translated into a Glutamine.
https://en.wikipedia.org/wiki/DNA_and_RNA_codon_tables
"""
codon_dictionary = {
    "TTT": "F",
    "TTC": "F",
    "TTA": "L",
    "TTG": "L",
    "CTT": "L",
    "CTC": "L",
    "CTA": "L",
    "CTG": "L",
    "ATT": "I",
    "ATC": "I",
    "ATA": "I",
    "ATG": "M",
    "GTT": "V",
    "GTC": "V",
    "GTA": "V",
    "GTG": "V",
    "TCT": "S",
    "TCC": "S",
    "TCA": "S",
    "TCG": "S",
    "AGT": "S",
    "AGC": "S",
    "CCT": "P",
    "CCC": "P",
    "CCA": "P",
    "CCG": "P",
    "ACT": "T",
    "ACC": "T",
    "ACA": "T",
    "ACG": "T",
    "GCT": "A",
    "GCC": "A",
    "GCA": "A",
    "GCG": "A",
    "TAT": "Y",
    "TAC": "Y",
    "TAA": "X",
    "TAG": "Q",
    "TGA": "X",
    "CAT": "H",
    "CAC": "H",
    "CAA": "Q",
    "CAG": "Q",
    "AAT": "N",
    "AAC": "N",
    "AAA": "K",
    "AAG": "K",
    "GAT": "D",
    "GAC": "D",
    "GAA": "E",
    "GAG": "E",
    "TGT": "C",
    "TGC": "C",
    "TGG": "W",
    "CGT": "R",
    "CGC": "R",
    "CGA": "R",
    "CGG": "R",
    "AGA": "R",
    "AGG": "R",
    "GGT": "G",
    "GGC": "G",
    "GGA": "G",
    "GGG": "G",
}


def translate_nucleotides(nucleotides_peptide_checked):
    """
    This function splices the peptide nucleotides into groups of 3 and puts
    them into a list.
    It loops through this list and uses the codon dictionary to retrieve
    the amino acids corresponding to the nucleotide groups.
    The final amino acid string is returned.
    """
    spliced_nucleotides = textwrap.wrap(nucleotides_peptide_checked, 3)
    translated = ""
    for item in spliced_nucleotides:
        translated = translated + codon_dictionary[item]
    return translated


def check_every_third_base(nucleotides_peptide):
    """
    This function checks the isolated peptide nucleotides.
    Every third nucleotide has to be either a "G" or "T".
    A predefined list with the position of every third nucleotide is
    created.
    Whilst looping through this list, the positions are used to retrieve
    the nucleotide on that position in the peptide string.
    This nucleotide is compared to "G" and "T".
    If they match a point is assigned to the peptide.
    When the peptide has a score of 7, it means every third nucleotide is
    either a "G" or "T" and the peptide can be used for further processing.
    In that case the nucleotides are returned, otherwise None is returned.
    """
    positions = [2, 5, 8, 11, 14, 17, 20]
    nucleotide_score = 0
    for integer in positions:
        if (
            nucleotides_peptide[integer] == "G"
            or nucleotides_peptide[integer] == "T"
        ):
            nucleotide_score += 1
    if nucleotide_score == 7:
        return nucleotides_peptide
    else:
        return None


def find_peptide(nucleotides, start_sequence, end_sequence):
    """
    This function searches for both the defined start and end sequences.
    It starts by setting the start and end locations to None, as well as
    the final nucleotide string variable.
    It will then search for the start sequence that flanks the peptide
    nucleotides on the left. It uses the "re" package for this.
    When an exact match with the start_sequence is found the function will
    also check if the right flanking sequence is present (end_sequence).
    If "re" has found positions for both flanking sequences the peptide is
    isolated and a length check is performed, to make sure the result is
    a 21 bp long sequence.
    Finally the function returns either a 21 bp long nucleotide sequence or
    None.
    """
    start_location = None
    end_location = None
    nucleotides_peptide = None
    try:
        start_location = re.search(start_sequence, nucleotides).end()
    except AttributeError:
        pass
    if start_location:
        try:
            end_location = re.search(end_sequence, nucleotides).start()
        except AttributeError:
            pass
    if start_location and end_location:
        nucleotides_peptide = nucleotides[start_location:end_location]
        if len(nucleotides_peptide) != 21:
            nucleotides_peptide = None
    return nucleotides_peptide


def process_fastq(input_file, start_sequence, end_sequence):
    """
    This function guides the whole process. It loops through the input
    fastq file and captures the header and sequences lines per read.
    It calls the function for finding the 21 nucleotides of interest,
    it calls the function for checking every third base in those 21
    nucleotides and it calls the function that translates the 21
    nucleotides into amino acids. It will end by printing the final
    peptide, after checking if the 21 nucleotides that are going to be
    used for translation don't contain an "N" character.
    """
    with open(input_file) as fastq_file:
        for line in fastq_file:
            line_strip = line.strip("\n")
            if line_strip.startswith("@"):
                header = line_strip
                nucleotides = next(fastq_file).strip("\n")
                nucleotides_peptide = find_peptide(
                    nucleotides, start_sequence, end_sequence
                )
                if nucleotides_peptide:
                    nucleotides_peptide_checked = check_every_third_base(
                        nucleotides_peptide
                    )
                    if nucleotides_peptide_checked:
                        if "N" in nucleotides_peptide_checked:
                            pass
                        else:
                            peptide = translate_nucleotides(
                                nucleotides_peptide_checked
                            )
                            print(peptide)


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python package for processing phage peptide data."
    parser = argparse.ArgumentParser(
        prog="Process Peptides",
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The input fastq file.",
    )
    parser.add_argument(
        "-s",
        "--start",
        action="store",
        dest="start_sequence",
        type=str,
        default=argparse.SUPPRESS,
        help="The starter sequence flanking left of the phage peptide.",
    )
    parser.add_argument(
        "-e",
        "--end",
        action="store",
        dest="end_sequence",
        type=str,
        default=argparse.SUPPRESS,
        help="The ending sequence flanking right of the phage peptide.",
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    user_arguments = parse_argvs()
    process_fastq(
        user_arguments.input_file,
        user_arguments.start_sequence,
        user_arguments.end_sequence,
    )


if __name__ == "__main__":
    main()
