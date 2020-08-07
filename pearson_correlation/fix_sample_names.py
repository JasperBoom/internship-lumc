#!/usr/bin/env python3

# Imports
import argparse
import pandas as pd

def parseHRD(flHRD, flCountTable):
    dfHRD = pd.read_table(flHRD)
    dfCountTable = pd.read_table(flCountTable)
    HRDsamples = list(dfHRD["sample"])
    CountTableSamples = list(dfCountTable.columns)
    CountTableSamples.remove("Ensembl_ID")
    dfNewHRD = pd.DataFrame(columns=["Sample", "HRD"])
    intRowCount = 1
    for sample in CountTableSamples:
        if sample[:-1] in HRDsamples:
            print(sample)
            print(dfHRD.loc[dfHRD["sample"] == sample[:-1]])
            HRDline = dfHRD.loc[dfHRD["sample"] == sample[:-1], "HRD"].iloc[0]
            dfNewHRD.loc[intRowCount] = [sample, HRDline]
            intRowCount += 1
    dfNewHRD.to_csv("newHRDfile.tbl", sep="\t", encoding="utf-8", index=False)

# The argvs function.
def parseArgvs():
    strDescription = "A python package for correct sample names in a HRD score\
                      table."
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
        help="The input HRD score table.",
    )
    parser.add_argument(
        "-c",
        "--count",
        action="store",
        dest="flCount",
        default=argparse.SUPPRESS,
        help="The input count table.",
    )
    argvs = parser.parse_args()
    return argvs

# The main function.
def main():
    disArgvs = parseArgvs()
    parseHRD(disArgvs.flInput , disArgvs.flCount)

if __name__ == "__main__":
    main()

# Additional information:
# =======================
#
# HRD-score-table contains: 1236 sample names
# FPKM-count-table contains: 1217 sample names
# HRD-score-table has 26 samples that is not in the FPKM-count-table:
#     - TCGA-AR-A0U1-01        - TCGA-BH-A0BO-11
#     - TCGA-LD-A7W5-01        - TCGA-BH-A0DE-11
#     - TCGA-C8-A9FZ-01        - TCGA-BH-A0DI-11
#     - TCGA-AC-A5EI-01        - TCGA-BH-A18F-11
#     - TCGA-A8-A09C-01        - TCGA-BH-A1ES-11
#     - TCGA-E2-A14S-01        - TCGA-BH-A1EY-11
#     - TCGA-BH-A0BS-01        - TCGA-BH-A1F5-11
#     - TCGA-AC-A2FG-11        - TCGA-E2-A14Y-11
#     - TCGA-BH-A0BF-11        - TCGA-E2-A15L-11
#     - TCGA-BH-A0BL-11        - TCGA-E2-A1B5-11
#     - TCGA-E2-A1IF-11        - TCGA-E2-A1II-11
#     - TCGA-E2-A1IO-11        - TCGA-E2-A1LI-11
#     - TCGA-E9-A1N8-11        - TCGA-E9-A1NE-11
# FPKM-count-table has one sample that is not in the HRD-score-table:
#     - TCGA-BH-A0B2-01A
# FPKM-count-table has 6 samples which are duplicates (A/B/C) and one sample thats not in
# the HRD-score-table.
