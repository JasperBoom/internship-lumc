#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Print the unencrypted checksum and file name of every FILE element in a
directory of XML files.

The directory is given as the first command-line argument. Each file in it is
parsed as XML. For every FILE element one line is printed: the value of its
unencrypted_checksum attribute, two spaces, the name of the XML file without
its last eight characters, an underscore and the value of its filename
attribute.

Prerequisites:
- Python; only standard-library modules are required.

Notes:
    The input should be a directory containing .xml files.
"""

# Imports
import os
import sys
import xml.etree.ElementTree as etree


def process_file(directory_name):
    """
    This function takes a directory name and parses every file in it as XML.
    For each FILE element it prints the unencrypted checksum, two spaces and
    the filename, prefixed with the XML file name (without its last eight
    characters) and an underscore. Nothing is returned.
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
    This function calls all processing functions in correct order. The
    directory to process is the first command-line argument.
    """
    process_file(sys.argv[1])


if __name__ == "__main__":
    main()
