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

def process_gtf(gtf):
    print("Isoforms")
    with open(gtf) as gtf_file:
        for line in gtf_file:
            stripped = line.strip("\n")
            split = stripped.split("\t")
            if split[2] == "transcript":
                end_transcript_meta = re.search("transcript_id ", stripped).end()
                transcript_first = stripped[end_transcript_meta+1:]
                transcript_second = transcript_first[:-2]
                end_gene_meta = re.search("gene_id ", stripped).end()
                gene_first = stripped[end_gene_meta+1:]
                gene_second = gene_first.split('"')[0]
                print(transcript_second + "_" + gene_second)

def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python package for processing novel flair gtf file."
    parser = argparse.ArgumentParser(
        prog="Isolate_Flair_Novels",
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
        help="The input gtf file.",
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    argvs = parser.parse_args()
    return argvs

def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    process_gtf(user_arguments.input_file)

if __name__ == "__main__":
    main()

"""
Additional information:
"""
