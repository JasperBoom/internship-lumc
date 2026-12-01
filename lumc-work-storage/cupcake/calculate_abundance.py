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
import os
import pandas as pd


def parse_group_file(group_file, output):
    """
    The parse_group_file function.
    """
    abundance_dictionary = {}
    with open(group_file) as file:
        for line in file:
            transcript = line.strip("\n")
            transcript = transcript.split("\t")
            name = transcript[0]
            reads = transcript[1].split(",")
            length = str(len(reads))
            abundance_dictionary[name] = length
    abundance_dataframe = pd.DataFrame(
        list(abundance_dictionary.items()), columns=["isoform", "read_count"]
    )
    abundance_dataframe.to_csv(output, index=False)


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python tool to calculate abundance in CupCake results."
    parser = argparse.ArgumentParser(
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.6]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The input group.txt file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The output CSV file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parseArgvs()
    parse_group_file(user_arguments.input_file, user_arguments.output_file)


if __name__ == "__main__":
    main()

"""
#########################
# Additional information:
#
#########################
"""
