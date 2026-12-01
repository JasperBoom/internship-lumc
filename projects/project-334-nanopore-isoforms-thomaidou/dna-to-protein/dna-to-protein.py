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
import textwrap
import pandas
from Bio import SeqIO
from Bio.Seq import Seq
from Bio.Alphabet import generic_rna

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
    "TAG": "X",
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

ITEM_COUNT = 0


def translation(transcript_id, start_site, sequence):
    """
    The translation function:
    """
    start_site_position = int(start_site) - 1
    truncated_sequence = sequence[start_site_position:]
    read_list = textwrap.wrap(truncated_sequence, 3)
    read_list_checked = [
        nucleotides for nucleotides in read_list if len(nucleotides) == 3
    ]
    untranslated = "".join(read_list_checked)
    untranslated_biopython_object = Seq(untranslated, generic_rna)
    amino_acids = ""
    try:
        for item in read_list_checked:
            amino_acids = amino_acids + codon_dictionary[item]
    except KeyError:
        print("____________________")
        print("Found a N")
        print(item)
        print(transcript_id)
        print(start_site)
        print("____________________")
        global ITEM_COUNT
        ITEM_COUNT += 1
    protein = untranslated_biopython_object.translate()
    return protein


def get_read_info(nucleotide_dictionary, start_sites, output_csv):
    """
    The read_info function:
        Loop through the list of isolated transcript_ids/startsite items and
        get the ID, the start site, the sequence and the amino acids by
        calling the translation function. These items are all written to a
        csv file.
    """
    output_list = []
    for item in start_sites:
        transcript_id = item.split("_", 1)[0]
        start_site = item.split("_", 1)[1]
        sequence = nucleotide_dictionary[transcript_id]
        protein = translation(transcript_id, start_site, sequence)
        output_list.append([item, sequence, protein])
    output_dataframe = pandas.DataFrame(
        output_list, columns=["ID", "DNA", "PROTEIN"]
    )
    output_dataframe.to_csv(output_csv, index=False)


def get_nucleotides(dna_file, transcript_ids):
    """
    The get_nucleotides function:
        Extract nucleotide sequences from the gffread generated fasta file that
        match transcript IDs isolated in the get_transcript_id_and_start_sites
        function.
    """
    nucleotide_dictionary = {}
    with open(dna_file) as file:
        for record in SeqIO.parse(file, "fasta"):
            transcript_id = record.id
            if transcript_id in transcript_ids:
                nucleotide_dictionary[transcript_id] = str(record.seq)
    return nucleotide_dictionary


def get_transcript_id_and_start_sites(input_file):
    """
    The get_transcript_id_and_start_sites function:
        Load in the space delimited spreadsheet and isolate the unique
        transcript IDs and the transcript_ids/startsite combination column.
    """
    dataframe_file = pandas.read_csv(input_file)
    transcript_ids = dataframe_file["transcript"].tolist()
    unique_transcript_ids = list(set(transcript_ids))
    start_sites = dataframe_file["id"].tolist()
    return transcript_ids, unique_transcript_ids, start_sites


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python script that translates nucleotides to amino acids\
                  based on predefined start sites in a transcript sequence."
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
        help="Input transcript description file.",
    )
    parser.add_argument(
        "-d",
        "--dna",
        action="store",
        dest="dna_file",
        default=argparse.SUPPRESS,
        help="Input transcript sequences file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_csv",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    ids_and_start_sites = get_transcript_id_and_start_sites(
        user_arguments.input_file
    )
    nucleotide_dictionary = get_nucleotides(
        user_arguments.dna_file, ids_and_start_sites[1]
    )
    get_read_info(
        nucleotide_dictionary,
        ids_and_start_sites[2],
        user_arguments.output_csv,
    )
    global ITEM_COUNT
    print(ITEM_COUNT)


if __name__ == "__main__":
    main()

"""
Additional information:
    gffread \
        Homo_sapiens.GRCh38.99.gtf \
        -g Homo_sapiens.GRCh38.dna.primary_assembly.fa \
        -w gffread.fasta
"""
