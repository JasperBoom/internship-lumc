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

# The extractReads function:
# ==========================
def extractReads(flInput, flFasta):
    with open(flFasta) as oisFastaHeaders:
        for strLine in oisFastaHeaders:
            print(strLine.strip("\n"))

# The argvs function:
# ===================
def parseArgvs():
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

# The main function:
# ==================
def main():
    argvs = parseArgvs()
    extractReads(argvs.flInput, argvs.flFasta)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
# 
