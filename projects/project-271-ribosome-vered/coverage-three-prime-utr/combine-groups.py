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
import pandas

def process_counts_htseq(count_table):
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
    group_dictionary = {"AATAAA": "Distal",
                        "ATTAAA": "Distal",
                        "CCYTCY": "Proximal",
                        "CWGGYC": "Proximal",
                        "GARGAM": "Proximal"}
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
                transcript = motif_split[0] + "-" + group_dictionary[motif_split[1]]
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
    table_ctrl_1 = pandas.DataFrame(ctrl_1_dictionary.items(), columns = ["Transcripts", "Ctrl_1"])
    table_ctrl_2 = pandas.DataFrame(ctrl_2_dictionary.items(), columns = ["Transcripts", "Ctrl_2"])
    table_ctrl_3 = pandas.DataFrame(ctrl_3_dictionary.items(), columns = ["Transcripts", "Ctrl_3"])
    table_ctrl_4 = pandas.DataFrame(ctrl_4_dictionary.items(), columns = ["Transcripts", "Ctrl_4"])
    table_ctrl_5 = pandas.DataFrame(ctrl_5_dictionary.items(), columns = ["Transcripts", "Ctrl_5"])
    table_sh81_1 = pandas.DataFrame(sh81_1_dictionary.items(), columns = ["Transcripts", "Sh81_1"])
    table_sh81_2 = pandas.DataFrame(sh81_2_dictionary.items(), columns = ["Transcripts", "Sh81_2"])
    table_sh81_3 = pandas.DataFrame(sh81_3_dictionary.items(), columns = ["Transcripts", "Sh81_3"])
    table_sh81_4 = pandas.DataFrame(sh81_4_dictionary.items(), columns = ["Transcripts", "Sh81_4"])
    table_sh81_5 = pandas.DataFrame(sh81_5_dictionary.items(), columns = ["Transcripts", "Sh81_5"])
    table_ctrl_1.to_csv("table_ctrl_1.csv", index = False)
    table_ctrl_2.to_csv("table_ctrl_2.csv", index = False)
    table_ctrl_3.to_csv("table_ctrl_3.csv", index = False)
    table_ctrl_4.to_csv("table_ctrl_4.csv", index = False)
    table_ctrl_5.to_csv("table_ctrl_5.csv", index = False)
    table_sh81_1.to_csv("table_sh81_1.csv", index = False)
    table_sh81_2.to_csv("table_sh81_2.csv", index = False)
    table_sh81_3.to_csv("table_sh81_3.csv", index = False)
    table_sh81_4.to_csv("table_sh81_4.csv", index = False)
    table_sh81_5.to_csv("table_sh81_5.csv", index = False)

def process_counts_featurecount(count_table):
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
    group_dictionary = {"AATAAA": "Distal",
                        "CCYTCY": "Proximal",
                        "CWGGYC": "Proximal"}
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
                    transcript = motif_split[0] + "-" + group_dictionary[motif_split[1]]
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
    table_ctrl_1 = pandas.DataFrame(ctrl_1_dictionary.items(), columns = ["Transcripts", "Ctrl_1"])
    table_ctrl_2 = pandas.DataFrame(ctrl_2_dictionary.items(), columns = ["Transcripts", "Ctrl_2"])
    table_ctrl_3 = pandas.DataFrame(ctrl_3_dictionary.items(), columns = ["Transcripts", "Ctrl_3"])
    table_ctrl_4 = pandas.DataFrame(ctrl_4_dictionary.items(), columns = ["Transcripts", "Ctrl_4"])
    table_ctrl_5 = pandas.DataFrame(ctrl_5_dictionary.items(), columns = ["Transcripts", "Ctrl_5"])
    table_sh81_1 = pandas.DataFrame(sh81_1_dictionary.items(), columns = ["Transcripts", "Sh81_1"])
    table_sh81_2 = pandas.DataFrame(sh81_2_dictionary.items(), columns = ["Transcripts", "Sh81_2"])
    table_sh81_3 = pandas.DataFrame(sh81_3_dictionary.items(), columns = ["Transcripts", "Sh81_3"])
    table_sh81_4 = pandas.DataFrame(sh81_4_dictionary.items(), columns = ["Transcripts", "Sh81_4"])
    table_sh81_5 = pandas.DataFrame(sh81_5_dictionary.items(), columns = ["Transcripts", "Sh81_5"])
    table_number_of_motifs = pandas.DataFrame(number_of_motifs_dictionary.items(), columns = ["Transcripts", "Number_Of_Motifs"])
    table_ctrl_1.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_1.csv", index = False)
    table_ctrl_2.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_2.csv", index = False)
    table_ctrl_3.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_3.csv", index = False)
    table_ctrl_4.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_4.csv", index = False)
    table_ctrl_5.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_ctrl_5.csv", index = False)
    table_sh81_1.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_1.csv", index = False)
    table_sh81_2.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_2.csv", index = False)
    table_sh81_3.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_3.csv", index = False)
    table_sh81_4.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_4.csv", index = False)
    table_sh81_5.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_sh81_5.csv", index = False)
    table_number_of_motifs.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_AATAAA_CCYTCY_CWGGYC_REDO/table_featurecount_number_of_motifs.csv", index = False)

def parse_argvs():
    """
    The parse_argvs function:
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
    The main function:
    """
    user_arguments = parse_argvs()
    if user_arguments.input_type == "htseq":
        process_counts_htseq(user_arguments.input_file)
    elif user_arguments.input_type == "featurecount":
        process_counts_featurecount(user_arguments.input_file)

if __name__ == "__main__":
    main()

"""
Additional information:
"""
