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
import os
import sys
import xml.etree.ElementTree as etree


def process_file(directory_name):
    """
    The process_file function:
    """
    for file_name in os.listdir(directory_name):
        tree = etree.parse(directory_name + "/" + file_name)
        for item in tree.iter("FILE"):
            second = item.get("filename")
            first = item.get("unencrypted_checksum")
            add = file_name[:-8]
            line = first + "  " + add + "_" + second
            print(line)


def main():
    """
    The main function:
    """
    process_file(sys.argv[1])


if __name__ == "__main__":
    main()

"""
#########################
# Additional information:
#     The input should be a directory containing .xml files.
#########################
"""
