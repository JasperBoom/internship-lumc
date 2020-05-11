# Imports
import argparse
import gzip as gz
from Bio import SeqIO

# The setHeaders function.
def setHeaders(flInput, flOutput):
    oosWriter = open(flOutput, "w")
    with gz.open(flInput, "rt") as oisFile:
        for strLine in oisFile:
            strLine = strLine.strip("\n")
            if strLine.startswith("@"):
                strFirstPart = strLine.split(" ")[0]
                strSecondPart = strLine.split(" ")[1]
                intLastColon = strFirstPart.rfind(":")
                lstHeader = list(strFirstPart)
                lstHeader[intLastColon] = "_"
                strHeader = "".join(lstHeader)
                strLine = strHeader + " " + strSecondPart
            oosWriter.write(strLine + "\n")
        strLine = ""
    oosWriter.close()

# The argvs function.
def parseArgvs():
    strDescription = "A python package that translates nucleotides to\
                      amino acids based on predefined start sites in a\
                      transcript sequence."
    parser = argparse.ArgumentParser(
        description=strDescription,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="flInput",
        default=argparse.SUPPRESS,
        help="Input fastq file.",
    )
    parser.add_argument(
        "-o",
        "--output",
        action="store",
        dest="flOutput",
        default=argparse.SUPPRESS,
        help="Output file.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function.
def main():
    argvs = parseArgvs()
    setHeaders(argvs.flInput, argvs.flOutput)
    
if __name__ == "__main__":
    main()

#    lstNewRecord = []
#    for objRecord in SeqIO.parse(oisFile, "fastq"):
#        strHeader = objRecord.id
#        intLastColon = strHeader.rfind(":")
#        lstHeader = list(strHeader)
#        lstHeader[intLastColon] = "_"
#        strHeader = "".join(lstHeader)
#        strDescription = objRecord.description
#        objRecord.description = strDescription.split(" ")[1]
#        objRecord.id = strHeader
#        lstNewRecord.append(objRecord)
#    SeqIO.write(lstNewRecord, flOutput, "fastq")
