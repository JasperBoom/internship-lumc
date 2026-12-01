#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Generate a BioWDL samplesheet (samplesheet.csv) from an md5sum listing of
FASTQ files.

The input file (-i) lists one FASTQ file per line as an md5 checksum and a
file name, as written by md5sum. With -t paired (the default) every two
consecutive lines are read as the R1 and R2 files of one row; with -t single
every line is an R1 file. The data directory (-p) is placed in front of every
file name, so it needs a trailing slash.

The samplesheet.csv file is written to the current directory, replacing any
existing file, with the columns sample, library, readgroup, R1, R1_md5, R2 and
R2_md5. The sample column is left empty. The library and readgroup columns are
only filled, with lib1 and rg1, when -l and -r are given.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import itertools
import pandas


def process_input_file(
    file_input, dir_path, input_type, library_boolean, readgroup_boolean
):
    """
    This function reads an md5sum file and writes samplesheet.csv in the
    current directory. Paired mode makes a row (R1 and R2) of every two lines,
    single mode a row (R1) of every line, with the data directory before the
    file names. Library and readgroup are only filled on request.
    """
    data_frame = pandas.DataFrame(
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
    This function handles all positional arguments that the script accepts,
    including version and help pages.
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
    This function calls all processing functions in correct order.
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
