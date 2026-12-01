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
import pandas as pd


def parse_hrd(hrd_file, count_table):
    """
    The parse_hrd function:
    """
    hrd_dataframe = pd.read_table(hrd_file)
    count_table_dataframe = pd.read_table(count_table)
    hrd_samples = list(hrd_dataframe["sample"])
    count_table_samples = list(count_table_dataframe.columns)
    count_table_samples.remove("Ensembl_ID")
    new_hrd_dataframe = pd.DataFrame(columns=["Sample", "HRD"])
    row_counter = 1
    for sample in count_table_samples:
        if sample[:-1] in hrd_samples:
            print(sample)
            print(hrd_dataframe.loc[hrd_dataframe["sample"] == sample[:-1]])
            hrd_line = hrd_dataframe.loc[
                hrd_dataframe["sample"] == sample[:-1], "HRD"
            ].iloc[0]
            new_hrd_dataframe.loc[row_counter] = [sample, hrd_line]
            row_counter += 1
    new_hrd_dataframe.to_csv(
        "new_hrd_file.tbl", sep="\t", encoding="utf-8", index=False
    )


def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python package for correct sample names in a HRD score\
                   table."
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
        help="The input HRD score table.",
    )
    parser.add_argument(
        "-c",
        "--count",
        action="store",
        dest="count_file",
        default=argparse.SUPPRESS,
        help="The input count table.",
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    parse_hrd(user_arguments.input_file, user_arguments.count_file)


if __name__ == "__main__":
    main()

"""
#########################
# Additional information:
#     HRD-score-table contains: 1236 sample names
#     FPKM-count-table contains: 1217 sample names
#     HRD-score-table has 26 samples that is not in the FPKM-count-table:
#         - TCGA-AR-A0U1-01        - TCGA-BH-A0BO-11
#         - TCGA-LD-A7W5-01        - TCGA-BH-A0DE-11
#         - TCGA-C8-A9FZ-01        - TCGA-BH-A0DI-11
#         - TCGA-AC-A5EI-01        - TCGA-BH-A18F-11
#         - TCGA-A8-A09C-01        - TCGA-BH-A1ES-11
#         - TCGA-E2-A14S-01        - TCGA-BH-A1EY-11
#         - TCGA-BH-A0BS-01        - TCGA-BH-A1F5-11
#         - TCGA-AC-A2FG-11        - TCGA-E2-A14Y-11
#         - TCGA-BH-A0BF-11        - TCGA-E2-A15L-11
#         - TCGA-BH-A0BL-11        - TCGA-E2-A1B5-11
#         - TCGA-E2-A1IF-11        - TCGA-E2-A1II-11
#         - TCGA-E2-A1IO-11        - TCGA-E2-A1LI-11
#         - TCGA-E9-A1N8-11        - TCGA-E9-A1NE-11
#
#     FPKM-count-table has one sample that is not in the HRD-score-table:
#         - TCGA-BH-A0B2-01A
#
#     FPKM-count-table has 6 samples which are duplicates (A/B/C) and one
#     sample thats not in the HRD-score-table.
#########################
"""
