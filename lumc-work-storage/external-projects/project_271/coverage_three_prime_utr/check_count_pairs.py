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
import pandas

def process_table(input_file):
    print("Transcripts")
    table = pandas.read_csv(input_file)
    for index, row in table.iterrows():
        transcript_points = 0
        if float(row["Reads_Ctrl_1_Distal"]) > 0 and float(row["Reads_Ctrl_1_Proximal"]) > 0:
            transcript_points += 1
        if float(row["Reads_Ctrl_2_Distal"]) > 0 and float(row["Reads_Ctrl_2_Proximal"]) > 0:
            transcript_points += 1
        if float(row["Reads_Ctrl_3_Distal"]) > 0 and float(row["Reads_Ctrl_3_Proximal"]) > 0:
            transcript_points += 1
        if float(row["Reads_Ctrl_4_Distal"]) > 0 and float(row["Reads_Ctrl_4_Proximal"]) > 0:
            transcript_points += 1
        if float(row["Reads_Ctrl_5_Distal"]) > 0 and float(row["Reads_Ctrl_5_Proximal"]) > 0:
            transcript_points += 1
        if transcript_points > 2:
            print(row["Transcripts"])

def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python package for processing read pairs."
    parser = argparse.ArgumentParser(
        prog="check_count_pairs",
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
        help="The input count table.",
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
    process_table(user_arguments.input_file)

if __name__ == "__main__":
    main()

"""
Additional information:
"""
