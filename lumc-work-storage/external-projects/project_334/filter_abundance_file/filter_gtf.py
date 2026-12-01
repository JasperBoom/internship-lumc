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
import pandas


def process_gtf(ids, gtf_file, output_file):
    """
    The process_gtf function:
    """
    writer = open(output_file, "w")
    with open(gtf_file) as file:
        for line in file:
            try:
                split_line = line.split("transcript_id", 1)[1]
                regex_line = re.search('"(.+?)"', split_line)
            except IndexError:
                pass
            try:
                if str(regex_line.group(1)) in ids:
                    writer.write(line)
            except UnboundLocalError:
                pass
    writer.close()


def transcript_ids(input_file):
    """
    The transcript_ids function:
    """
    transcript_file = pandas.read_csv(input_file)
    ids = list(transcript_file["annot_transcript_id"])
    return ids


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python script that generates a GTF of just transcripts\
                   based on a provided transcript ID list."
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
        "-g",
        "--gtf",
        action="store",
        dest="gtf_file",
        default=argparse.SUPPRESS,
        help="Input gtf file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
        default=argparse.SUPPRESS,
        help="Output gtf file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    ids = transcript_ids(argvs.input_file)
    process_gtf(ids, argvs.gtf_file, argvs.output_file)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
