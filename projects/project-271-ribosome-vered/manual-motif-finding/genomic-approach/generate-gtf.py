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


def process_gtf(gtf_file):
    """
    The process_gtf function:
    """
    with open(gtf_file) as file:
        for line in file:
            main_line = line.strip("\n")
            main_line_split = main_line.split("\t")
            chromosome = main_line_split[0]
            source = main_line_split[1]
            feature = main_line_split[2]
            start = main_line_split[3]
            end = main_line_split[4]
            score = main_line_split[5]
            strand = main_line_split[6]
            frame = main_line_split[7]
            metadata = main_line_split[8]
            transcript_id_end_position = re.search(
                "transcript_id", metadata
            ).end()
            transcript_id = metadata[
                transcript_id_end_position
                + 2 : transcript_id_end_position
                + 17
            ]
            transcript_id_position = (
                transcript_id
                + "$"
                + chromosome
                + "$"
                + start
                + "$"
                + end
                + "$"
                + score
                + "$"
                + strand
                + "$"
                + frame
            )
            metadata_replaced = metadata.replace(
                transcript_id, transcript_id_position
            )
            metadata_replaced = metadata_replaced.replace(" ", "&")
            print(
                metadata_replaced
                + "\t"
                + source
                + "\t"
                + feature
                + "\t"
                + score
                + "\t"
                + strand
                + "\t"
                + frame
                + "\t"
                + chromosome
                + "@"
                + start
                + "@"
                + end
            )


def fix_gtf_file(gtf_file):
    """
    The fix_gtf_file:
    """
    with open(gtf_file) as file:
        for line in file:
            main_line = line.strip("\n")
            main_line_split = main_line.split("\t")
            chromosome = main_line_split[0]
            source = main_line_split[1]
            feature = main_line_split[2]
            start = main_line_split[3]
            end = main_line_split[4]
            score = main_line_split[5]
            strand = main_line_split[6]
            frame = main_line_split[7]
            metadata = main_line_split[8]
            metadata_replaced = metadata.replace("&", " ")
            print(
                chromosome
                + "\t"
                + source
                + "\t"
                + feature
                + "\t"
                + start
                + "\t"
                + end
                + "\t"
                + score
                + "\t"
                + strand
                + "\t"
                + frame
                + "\t"
                + metadata_replaced
            )


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python script for processing a gtf file."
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
        type=str,
        default=argparse.SUPPRESS,
        help="The input gtf file.",
    )
    parser.add_argument(
        "-o",
        "--one",
        action="store",
        dest="step_one",
        type=bool,
        default=False,
        help="Specify to run the first step in the gtf process.",
    )
    parser.add_argument(
        "-t",
        "--two",
        action="store",
        dest="step_two",
        type=bool,
        default=False,
        help="Specify to run the second step in the gtf process.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    if user_arguments.step_one:
        process_gtf(user_arguments.input_file)
    elif user_arguments.step_two:
        fix_gtf_file(user_arguments.input_file)


if __name__ == "__main__":
    main()

"""
Additional information:
"""
