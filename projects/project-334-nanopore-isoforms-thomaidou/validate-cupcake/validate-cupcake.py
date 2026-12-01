#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Print the lines of a FASTA headers file to the screen.

The script is meant for validating CupCake merging. It accepts a BAM file
(--input) and a FASTA headers file (--fasta), but only the headers file is
read: each of its lines is printed without the trailing newline. The BAM file
is not used.

Prerequisites:
- Python; only standard-library modules are required.
"""

# Imports
import argparse


def extractReads(flInput, flFasta):
    """
    This function takes a BAM file and a FASTA headers file. It only reads the
    headers file and prints every line without its trailing newline; the BAM
    file is not used.
    """
    with open(flFasta) as oisFastaHeaders:
        for strLine in oisFastaHeaders:
            print(strLine.strip("\n"))


def parseArgvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    strDescription = "A python package that validates cupcake merging."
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
        help="Input bam file.",
    )
    parser.add_argument(
        "-f",
        "--fasta",
        action="store",
        dest="flFasta",
        default=argparse.SUPPRESS,
        help="Input fasta headers file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order.
    """
    argvs = parseArgvs()
    extractReads(argvs.flInput, argvs.flFasta)


if __name__ == "__main__":
    main()
