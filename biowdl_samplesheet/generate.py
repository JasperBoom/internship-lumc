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
import itertools
import pandas


def process_input_file(
    file_input, dir_path, input_type, library_boolean, readgroup_boolean
):
    """
    The process_input_file function:
    """
    data_cframe = pandas.DataFrame(
        columns=[
            "sample",
            "library",
            "readgroup",
            "R1",
            "R1_md5",
            "R2",
            "R2_md5",
        ]
    )
    initial_row = ["", "", ""]
    if library_boolean:
        initial_row[1] = "lib1"
    if readgroup_boolean:
        initial_row[2] = "rg1"
    with open(file_input) as md5sum:
        if input_type == "paired":
            for line_one, line_two in itertools.zip_longest(*[md5sum] * 2):
                line_one_list = line_one.strip("\n").split()
                line_two_list = line_two.strip("\n").split()
                append_row = initial_row + [
                    str(dir_path + line_one_list[1]),
                    line_one_list[0],
                    str(dir_path + line_two_list[1]),
                    line_two_list[0],
                ]
                data_frame.loc[len(data_frame)] = append_row
        if input_type == "single":
            for line in md5sum:
                line_list = line.strip("\n").split()
                append_row = initial_row + [
                    str(dir_path + line_list[1]),
                    line_list[0],
                    "",
                    "",
                ]
                data_frame.loc[len(data_frame)] = append_row
    data_frame.to_csv("samplesheet.csv", index=False)


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python script for generating a BioWDL samplesheet."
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
        help="A md5sum file of all fastq files for a project\
              (run `md5sum *.fastq` in your data directory).",
    )
    parser.add_argument(
        "-p",
        "--path",
        action="store",
        dest="dir_path",
        type=str,
        default=argparse.SUPPRESS,
        help="The full path to the data directory\
              (e.g. /home/user/project/data (make sure to\
              include a trailing `/`)).",
    )
    parser.add_argument(
        "-t",
        "--type",
        action="store",
        dest="input_type",
        type=str,
        choices=["single", "paired"],
        nargs="?",
        default="paired",
        help="The type of data.",
    )
    parser.add_argument(
        "-l",
        "--library",
        action="store_true",
        dest="library_boolean",
        default=False,
        help="Add default lib1 to samplesheet.",
    )
    parser.add_argument(
        "-r",
        "--readgroup",
        action="store_true",
        dest="readgroup_boolean",
        default=False,
        help="Add default rg1 to samplesheet.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    process_input_file(
        user_arguments.input_file,
        user_arguments.dir_path,
        user_arguments.input_type,
        user_arguments.library_boolean,
        user_arguments.readgroup_boolean,
    )


if __name__ == "__main__":
    main()

"""
#########################
# Additional information:
#
#########################
"""
