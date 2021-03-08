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

# Imports:
# ========
import argparse
import textwrap
import pandas as pd
from Bio import SeqIO
from Bio.Seq import Seq
from Bio.Alphabet import generic_rna

dicCodonTableThymine = {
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

intCount = 0

# The getTranslation function:
# ============================
def getTranslation(strId, strStartSite, strSequence):
    intStartSite = int(strStartSite) - 1
    strTruncated = strSequence[intStartSite:]
    lstRead = textwrap.wrap(strTruncated, 3)
    lstReadChecked = [
        strNucleotides
        for strNucleotides in lstRead
        if len(strNucleotides) == 3
    ]
    strToTranslate = "".join(lstReadChecked)
    strBioPythonToTranslate = Seq(strToTranslate, generic_rna)
    strAminoAcids = ""
    try:
        for strItem in lstReadChecked:
            strAminoAcids = strAminoAcids + dicCodonTableThymine[strItem]
    except KeyError:
        print("____________________")
        print("FOUND A N")
        print(strItem)
        print(strId)
        print(strStartSite)
        print("____________________")
        global intCount
        intCount += 1
    strProtein = strBioPythonToTranslate.translate()
    return strProtein

# The getReadInfo function:
# Loop through the list of isolated transcriptID/startsite items and get the
# ID, the start site, the sequence and the amino acids by calling the
# getTranslation function. These items are all written to a csv file.
# ==========================================================================
def getReadInfo(dicNucleotides, lstStartSites, flOutput):
    lstOutput = []
    for strItem in lstStartSites:
        strId = strItem.split("_", 1)[0]
        strStartSite = strItem.split("_", 1)[1]
        strSequence = dicNucleotides[strId]
        strProtein = getTranslation(strId, strStartSite, strSequence)
        lstOutput.append([strItem, strSequence, strProtein])
    dfOutput = pd.DataFrame(lstOutput, columns=["ID", "DNA", "PROTEIN"])
    dfOutput.to_csv(flOutput, index=False)

# The getNucleotides function:
# Extract nucleotide sequences from the gffread generated fasta file that
# match transcript IDs isolated in the getTranscriptIdAndStartSitesList
# function.
# =======================================================================
def getNucleotides(flDna, lstTranscriptIds):
    dicNucleotides = {}
    with open(flDna) as oisFile:
        for objRecord in SeqIO.parse(oisFile, "fasta"):
            strId = objRecord.id
            if strId in lstTranscriptIds:
                dicNucleotides[strId] = str(objRecord.seq)
    return dicNucleotides

# The getTranscriptIdAndStartSitesList function:
# Load in the space delimited spreadsheet and isolate the unique transcript
# IDs and the transcriptID/startsite combination column.
# =========================================================================
def getTranscriptIdAndStartSitesList(flInput):
    flDataframe = pd.read_csv(flInput)
    lstTranscriptIds = flDataframe["transcript"].tolist()
    lstTranscriptIdsUnique = list(set(lstTranscriptIds))
    lstStartSites = flDataframe["id"].tolist()
    return lstTranscriptIds, lstTranscriptIdsUnique, lstStartSites

# The argvs function:
# ===================
def parseArgvs():
    strDescription = "A python package that translates nucleotides to\
                      amino acids based on predefined start sites in a\
                      transcript sequence."
    parser = argparse.ArgumentParser(
        description=strDescription,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="flInput",
        default=argparse.SUPPRESS,
        help="Input transcript description file.",
    )
    parser.add_argument(
        "-d",
        "--dna",
        action="store",
        dest="flDna",
        default=argparse.SUPPRESS,
        help="Input transcript sequences file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="flOutput",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function:
# ==================
def main():
    argvs = parseArgvs()
    IdsAndStartSites = getTranscriptIdAndStartSitesList(argvs.flInput)
    NucleotideDictionary = getNucleotides(argvs.flDna, IdsAndStartSites[1])
    getReadInfo(NucleotideDictionary, IdsAndStartSites[2], argvs.flOutput)
    #strTestNinReference = Seq("TTTTTTTTTTNTTTTANTTAG", generic_rna)
    #print(strTestNinReference.translate())
    global intCount
    print(intCount)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
# gffread \
#    Homo_sapiens.GRCh38.99.gtf \
#    -g Homo_sapiens.GRCh38.dna.primary_assembly.fa \
#    -w gffread.fasta
