#!/usr/bin/env python3
# Copyright ©2001-2019 Python Software Foundation

# Author: Jasper Boom

# Imports.
import os
import sys
import xml.etree.ElementTree as ET

# The getFile function.
def getFile(strDirName):
    for strFileName in os.listdir(strDirName):
        tree = ET.parse(strDirName + "/" + strFileName)
        for x in tree.iter("FILE"):
            second = x.get("filename")
            first = x.get("unencrypted_checksum")
            add = strFileName[:-8]
            line = first + "  " + add + "_" + second
            print(line)

# The main function.
def main():
    getFile(sys.argv[1])

if __name__ == "__main__":
    main()

# The input should be a directory containing .xml files.
