#!/usr/bin/env python3

# Imports
import argparse
import pandas as pd
from Bio import SeqIO

# wget ftp://ftp.ensembl.org/pub/release-99/fasta/homo_sapiens/cdna/Homo_sapiens.GRCh38.cdna.all.fa.gz

# The getTranslation function.
def getTranslation(strId, strStartSite, strSequence):
    strTruncated = strSequence[strStartSite-1:]
    print(strId)
    print(strSequence)
    print("_")
    print(strTruncated)

# The getReadInfo function.
def getReadInfo(dicNucleotides, lstStartSites):
    for strItem in lstStartSites:
        strId = strItem.split("_", 1)[0]
        strStartSite = strItem.split("_", 1)[1]
        strSequence = dicNucleotides[strId]

# The getNucleotides function.
def getNucleotides(flDna, lstTranscriptIds):
    dicNucleotides = {}
    with open(flDna) as oisFile:
        for objRecord in SeqIO.parse(oisFile, "fasta"):
            strId = objRecord.id
            if strId in lstTranscriptIds:
                dicNucleotides[strId] = str(objRecord.seq)
    return dicNucleotides

# The getTranscriptIdAndStartSitesList function.
def getTranscriptIdAndStartSitesList(flInput):
    flDataframe = pd.read_csv(flInput, delim_whitespace=True)
    lstTranscriptIds = flDataframe["transcript"].tolist()
    lstTranscriptIdsUnique = list(set(lstTranscriptIds))
    lstStartSites = flDataframe["id"].tolist()
    return lstTranscriptIds, lstTranscriptIdsUnique, lstStartSites

# The argvs function.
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
    argvs = parser.parse_args()
    return argvs

# The main function.
def main():
    argvs = parseArgvs()
    IdsAndStartSites = getTranscriptIdAndStartSitesList(argvs.flInput)
    NucleotideDictionary = getNucleotides(argvs.flDna, IdsAndStartSites[1])
    getReadInfo(NucleotideDictionary, IdsAndStartSites[2])

if __name__ == "__main__":
    main()
