#!/usr/bin/env python3
# Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.

"""
Add up motif counts per transcript and motif group for ten samples.

The input is a comma-separated count table whose header line starts with
"Motifs". Every other line starts with a motif identifier, followed by the
counts of the samples Ctrl_1 to Ctrl_5 and Sh81_1 to Sh81_5. The first two
underscore-separated parts of the identifier are the transcript and the motif
sequence. The motif sequence decides the group, Distal or Proximal, and the
counts of all motifs in a group are added up per transcript. The output has
one CSV table per sample, with the columns Transcripts (values such as
<transcript>-Distal) and the sample name.

The --type option, htseq or featurecount, selects how the table is processed.
With htseq, AATAAA and ATTAAA are Distal motifs and CCYTCY, CWGGYC and GARGAM
are Proximal motifs. The tables table_<sample>.csv, for example
table_ctrl_1.csv, are written to the current directory. With featurecount,
only AATAAA (Distal), CCYTCY and CWGGYC (Proximal) are used and other motifs
are skipped. The number of motifs per group is counted as well. The tables
table_featurecount_<sample>.csv and table_featurecount_number_of_motifs.csv
are written to a hard-coded output directory.

Prerequisites:
- Python with pandas.
"""

# Imports
import argparse
import pandas


def process_counts_htseq(count_table):
    """
    This function reads an htseq motif count table and adds up the counts per
    transcript and motif group (Distal or Proximal) for ten samples. All five
    known motifs are used. It writes one CSV table per sample to the current
    directory.
    """
    ctrl_1_dictionary = {}
    ctrl_2_dictionary = {}
    ctrl_3_dictionary = {}
    ctrl_4_dictionary = {}
    ctrl_5_dictionary = {}
    sh81_1_dictionary = {}
    sh81_2_dictionary = {}
    sh81_3_dictionary = {}
    sh81_4_dictionary = {}
    sh81_5_dictionary = {}
    group_dictionary = {
        "AATAAA": "Distal",
        "ATTAAA": "Distal",
        "CCYTCY": "Proximal",
        "CWGGYC": "Proximal",
        "GARGAM": "Proximal",
    }
    with open(count_table) as counts:
        for line in counts:
            if line.startswith('"Motifs"'):
                pass
            else:
                line_split = line.strip("\n").split(",")
                motif = line_split[0]
                ctrl_1 = line_split[1]
                ctrl_2 = line_split[2]
                ctrl_3 = line_split[3]
                ctrl_4 = line_split[4]
                ctrl_5 = line_split[5]
                sh81_1 = line_split[6]
                sh81_2 = line_split[7]
                sh81_3 = line_split[8]
                sh81_4 = line_split[9]
                sh81_5 = line_split[10]
                motif_strip = motif.strip('"')
                motif_split = motif_strip.split("_")
                transcript = (
                    motif_split[0] + "-" + group_dictionary[motif_split[1]]
                )
                if transcript not in ctrl_1_dictionary:
                    ctrl_1_dictionary[transcript] = float(ctrl_1)
                    ctrl_2_dictionary[transcript] = float(ctrl_2)
                    ctrl_3_dictionary[transcript] = float(ctrl_3)
                    ctrl_4_dictionary[transcript] = float(ctrl_4)
                    ctrl_5_dictionary[transcript] = float(ctrl_5)
                    sh81_1_dictionary[transcript] = float(sh81_1)
                    sh81_2_dictionary[transcript] = float(sh81_2)
                    sh81_3_dictionary[transcript] = float(sh81_3)
                    sh81_4_dictionary[transcript] = float(sh81_4)
                    sh81_5_dictionary[transcript] = float(sh81_5)
                elif transcript in ctrl_1_dictionary:
                    ctrl_1_dictionary[transcript] += float(ctrl_1)
                    ctrl_2_dictionary[transcript] += float(ctrl_2)
                    ctrl_3_dictionary[transcript] += float(ctrl_3)
                    ctrl_4_dictionary[transcript] += float(ctrl_4)
                    ctrl_5_dictionary[transcript] += float(ctrl_5)
                    sh81_1_dictionary[transcript] += float(sh81_1)
                    sh81_2_dictionary[transcript] += float(sh81_2)
                    sh81_3_dictionary[transcript] += float(sh81_3)
                    sh81_4_dictionary[transcript] += float(sh81_4)
                    sh81_5_dictionary[transcript] += float(sh81_5)
    table_ctrl_1 = pandas.DataFrame(
        ctrl_1_dictionary.items(), columns=["Transcripts", "Ctrl_1"]
    )
    table_ctrl_2 = pandas.DataFrame(
        ctrl_2_dictionary.items(), columns=["Transcripts", "Ctrl_2"]
    )
    table_ctrl_3 = pandas.DataFrame(
        ctrl_3_dictionary.items(), columns=["Transcripts", "Ctrl_3"]
    )
    table_ctrl_4 = pandas.DataFrame(
        ctrl_4_dictionary.items(), columns=["Transcripts", "Ctrl_4"]
    )
    table_ctrl_5 = pandas.DataFrame(
        ctrl_5_dictionary.items(), columns=["Transcripts", "Ctrl_5"]
    )
    table_sh81_1 = pandas.DataFrame(
        sh81_1_dictionary.items(), columns=["Transcripts", "Sh81_1"]
    )
    table_sh81_2 = pandas.DataFrame(
        sh81_2_dictionary.items(), columns=["Transcripts", "Sh81_2"]
    )
    table_sh81_3 = pandas.DataFrame(
        sh81_3_dictionary.items(), columns=["Transcripts", "Sh81_3"]
    )
    table_sh81_4 = pandas.DataFrame(
        sh81_4_dictionary.items(), columns=["Transcripts", "Sh81_4"]
    )
    table_sh81_5 = pandas.DataFrame(
        sh81_5_dictionary.items(), columns=["Transcripts", "Sh81_5"]
    )
    table_ctrl_1.to_csv("table_ctrl_1.csv", index=False)
    table_ctrl_2.to_csv("table_ctrl_2.csv", index=False)
    table_ctrl_3.to_csv("table_ctrl_3.csv", index=False)
    table_ctrl_4.to_csv("table_ctrl_4.csv", index=False)
    table_ctrl_5.to_csv("table_ctrl_5.csv", index=False)
    table_sh81_1.to_csv("table_sh81_1.csv", index=False)
    table_sh81_2.to_csv("table_sh81_2.csv", index=False)
    table_sh81_3.to_csv("table_sh81_3.csv", index=False)
    table_sh81_4.to_csv("table_sh81_4.csv", index=False)
    table_sh81_5.to_csv("table_sh81_5.csv", index=False)


def process_counts_featurecount(count_table):
    """
    This function reads a featurecount motif count table and adds up the
    counts per transcript and motif group for ten samples, using only AATAAA,
    CCYTCY and CWGGYC. It writes a CSV table per sample and one with the
    number of motifs to a hard-coded output directory.
    """
    ctrl_1_dictionary = {}
    ctrl_2_dictionary = {}
    ctrl_3_dictionary = {}
    ctrl_4_dictionary = {}
    ctrl_5_dictionary = {}
    sh81_1_dictionary = {}
    sh81_2_dictionary = {}
    sh81_3_dictionary = {}
    sh81_4_dictionary = {}
    sh81_5_dictionary = {}
    number_of_motifs_dictionary = {}
    # "ATTAAA": "Distal",
    # "GARGAM": "Proximal"
    group_dictionary = {
        "AATAAA": "Distal",
        "CCYTCY": "Proximal",
        "CWGGYC": "Proximal",
    }
    with open(count_table) as counts:
        for line in counts:
            if line.startswith('"Motifs"'):
                pass
            else:
                line_split = line.strip("\n").split(",")
                motif = line_split[0]
                ctrl_1 = line_split[1].strip('"')
                ctrl_2 = line_split[2].strip('"')
                ctrl_3 = line_split[3].strip('"')
                ctrl_4 = line_split[4].strip('"')
                ctrl_5 = line_split[5].strip('"')
                sh81_1 = line_split[6].strip('"')
                sh81_2 = line_split[7].strip('"')
                sh81_3 = line_split[8].strip('"')
                sh81_4 = line_split[9].strip('"')
                sh81_5 = line_split[10].strip('"')
                motif_strip = motif.strip('"')
                motif_split = motif_strip.split("_")
                if motif_split[1] in group_dictionary:
                    transcript = (
                        motif_split[0] + "-" + group_dictionary[motif_split[1]]
                    )
                    if transcript not in ctrl_1_dictionary:
                        ctrl_1_dictionary[transcript] = float(ctrl_1)
                        ctrl_2_dictionary[transcript] = float(ctrl_2)
                        ctrl_3_dictionary[transcript] = float(ctrl_3)
                        ctrl_4_dictionary[transcript] = float(ctrl_4)
                        ctrl_5_dictionary[transcript] = float(ctrl_5)
                        sh81_1_dictionary[transcript] = float(sh81_1)
                        sh81_2_dictionary[transcript] = float(sh81_2)
                        sh81_3_dictionary[transcript] = float(sh81_3)
                        sh81_4_dictionary[transcript] = float(sh81_4)
                        sh81_5_dictionary[transcript] = float(sh81_5)
                        number_of_motifs_dictionary[transcript] = 1
                    elif transcript in ctrl_1_dictionary:
                        ctrl_1_dictionary[transcript] += float(ctrl_1)
                        ctrl_2_dictionary[transcript] += float(ctrl_2)
                        ctrl_3_dictionary[transcript] += float(ctrl_3)
                        ctrl_4_dictionary[transcript] += float(ctrl_4)
                        ctrl_5_dictionary[transcript] += float(ctrl_5)
                        sh81_1_dictionary[transcript] += float(sh81_1)
                        sh81_2_dictionary[transcript] += float(sh81_2)
                        sh81_3_dictionary[transcript] += float(sh81_3)
                        sh81_4_dictionary[transcript] += float(sh81_4)
                        sh81_5_dictionary[transcript] += float(sh81_5)
                        number_of_motifs_dictionary[transcript] += 1
    table_ctrl_1 = pandas.DataFrame(
        ctrl_1_dictionary.items(), columns=["Transcripts", "Ctrl_1"]
    )
    table_ctrl_2 = pandas.DataFrame(
        ctrl_2_dictionary.items(), columns=["Transcripts", "Ctrl_2"]
    )
    table_ctrl_3 = pandas.DataFrame(
        ctrl_3_dictionary.items(), columns=["Transcripts", "Ctrl_3"]
    )
    table_ctrl_4 = pandas.DataFrame(
        ctrl_4_dictionary.items(), columns=["Transcripts", "Ctrl_4"]
    )
    table_ctrl_5 = pandas.DataFrame(
        ctrl_5_dictionary.items(), columns=["Transcripts", "Ctrl_5"]
    )
    table_sh81_1 = pandas.DataFrame(
        sh81_1_dictionary.items(), columns=["Transcripts", "Sh81_1"]
    )
    table_sh81_2 = pandas.DataFrame(
        sh81_2_dictionary.items(), columns=["Transcripts", "Sh81_2"]
    )
    table_sh81_3 = pandas.DataFrame(
        sh81_3_dictionary.items(), columns=["Transcripts", "Sh81_3"]
    )
    table_sh81_4 = pandas.DataFrame(
        sh81_4_dictionary.items(), columns=["Transcripts", "Sh81_4"]
    )
    table_sh81_5 = pandas.DataFrame(
        sh81_5_dictionary.items(), columns=["Transcripts", "Sh81_5"]
    )
    table_number_of_motifs = pandas.DataFrame(
        number_of_motifs_dictionary.items(),
        columns=["Transcripts", "Number_Of_Motifs"],
    )
    table_ctrl_1.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_1.csv",
        index=False,
    )
    table_ctrl_2.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_2.csv",
        index=False,
    )
    table_ctrl_3.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_3.csv",
        index=False,
    )
    table_ctrl_4.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_4.csv",
        index=False,
    )
    table_ctrl_5.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_5.csv",
        index=False,
    )
    table_sh81_1.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_1.csv",
        index=False,
    )
    table_sh81_2.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_2.csv",
        index=False,
    )
    table_sh81_3.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_3.csv",
        index=False,
    )
    table_sh81_4.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_4.csv",
        index=False,
    )
    table_sh81_5.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_5.csv",
        index=False,
    )
    table_number_of_motifs.to_csv(
        "/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_number_of_motifs.csv",
        index=False,
    )


def parse_argvs():
    """
    This function handles all positional arguments that the script accepts,
    including version and help pages.
    """
    description = "A python package for processing motif groups."
    parser = argparse.ArgumentParser(
        prog="combine_groups",
        description=description,
        formatter_class=argparse.ArgumentDefaultsHelpFormatter,
    )
    parser.add_argument(
        "-i",
        "--input",
        action="store",
        dest="input_file",
        type=str,
        default=argparse.SUPPRESS,
        help="The input count table.",
    )
    parser.add_argument(
        "-t",
        "--type",
        action="store",
        dest="input_type",
        type=str,
        default=argparse.SUPPRESS,
        help="The input count table type (htseq or featurecount).",
    )
    parser.add_argument(
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    argvs = parser.parse_args()
    return argvs


def main():
    """
    This function calls all processing functions in correct order. The input
    type decides which of the two processing functions is called.
    """
    user_arguments = parse_argvs()
    if user_arguments.input_type == "htseq":
        process_counts_htseq(user_arguments.input_file)
    elif user_arguments.input_type == "featurecount":
        process_counts_featurecount(user_arguments.input_file)


if __name__ == "__main__":
    main()
