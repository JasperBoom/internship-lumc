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
import gzip as gz


def create_headers(input_file, output_file):
    """
    The create_headers function:
    """
    writer_object = open(output_file, "w")
    with gz.open(input_file, "rt") as file:
        for line in file:
            line = line.strip("\n")
            if line.startswith("@"):
                part_one = line.split(" ")[0]
                part_two = line.split(" ")[1]
                last_column = part_one.rfind(":")
                header_list = list(part_one)
                header_list[last_column] = "_"
                header = "".join(header_list)
                line = header + " " + part_two
            writer_object.write(line + "\n")
        line = ""
    writer_object.close()


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python package that translates nucleotides to\
                   amino acids based on predefined start sites in a\
                   transcript sequence."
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
        help="Input fastq file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="output_file",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    create_headers(user_arguments.input_file, user_arguments.output_file)


if __name__ == "__main__":
    main()

"""
Additional information:
    new_records = []
    for record in SeqIO.parse(file, "fastq"):
        header = record.id
        last_column = header.rfind(":")
        header_list = list(header)
        header_list[last_column] = "_"
        header = "".join(header_list)
        description = record.description
        record.description = description.split(" ")[1]
        record.id = header
        new_records.append(record)
    SeqIO.write(new_records, output_file, "fastq")
"""

"""
#########################
# Additional information:
#    new_records = []
#    for record in SeqIO.parse(file, "fastq"):
#        header = record.id
#        last_column = header.rfind(":")
#        header_list = list(header)
#        header_list[last_column] = "_"
#        header = "".join(header_list)
#        description = record.description
#        record.description = description.split(" ")[1]
#        record.id = header
#        new_records.append(record)
#    SeqIO.write(new_records, output_file, "fastq")
#########################
"""
