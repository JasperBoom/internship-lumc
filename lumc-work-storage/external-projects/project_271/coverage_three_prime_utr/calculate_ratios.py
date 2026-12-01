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
import numpy
from functools import reduce

def process_table(count_table):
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
    motif_count_dictionary = {}
    with open(count_table) as counts:
        for line in counts:
            if line.startswith('"Transcripts"'):
                pass
            else:
                line_split = line.strip("\n").split(",")
                transcript = line_split[0].strip('"')
                group = line_split[1].strip('"')
                number_of_motifs = line_split[2]
                ctrl_1 = float(line_split[3]) / float(number_of_motifs) / float(280207530) * 1000000
                ctrl_2 = float(line_split[4]) / float(number_of_motifs) / float(143234452) * 1000000
                ctrl_3 = float(line_split[5]) / float(number_of_motifs) / float(115144134) * 1000000
                ctrl_4 = float(line_split[6]) / float(number_of_motifs) / float(69085452) * 1000000
                ctrl_5 = float(line_split[7]) / float(number_of_motifs) / float(169684659) * 1000000
                sh81_1 = float(line_split[8]) / float(number_of_motifs) / float(94189753) * 1000000
                sh81_2 = float(line_split[9]) / float(number_of_motifs) / float(205820727) * 1000000
                sh81_3 = float(line_split[10]) / float(number_of_motifs) / float(83124759) * 1000000
                sh81_4 = float(line_split[11]) / float(number_of_motifs) / float(89408669) * 1000000
                sh81_5 = float(line_split[12]) / float(number_of_motifs) / float(94186460) * 1000000
                if transcript not in motif_count_dictionary:
                    if group == "Distal":
                        motif_count_dictionary[transcript] = [number_of_motifs, 0]
                    elif group == "Proximal":
                        motif_count_dictionary[transcript] = [0, number_of_motifs]
                elif transcript in motif_count_dictionary:
                    if group == "Distal":
                        motif_count_dictionary[transcript][0] = number_of_motifs
                    elif group == "Proximal":
                        motif_count_dictionary[transcript][1] = number_of_motifs
                if transcript not in ctrl_1_dictionary:
                    if group == "Distal":
                        ctrl_1_dictionary[transcript] = [ctrl_1, 0]
                        ctrl_2_dictionary[transcript] = [ctrl_2, 0]
                        ctrl_3_dictionary[transcript] = [ctrl_3, 0]
                        ctrl_4_dictionary[transcript] = [ctrl_4, 0]
                        ctrl_5_dictionary[transcript] = [ctrl_5, 0]
                        sh81_1_dictionary[transcript] = [sh81_1, 0]
                        sh81_2_dictionary[transcript] = [sh81_2, 0]
                        sh81_3_dictionary[transcript] = [sh81_3, 0]
                        sh81_4_dictionary[transcript] = [sh81_4, 0]
                        sh81_5_dictionary[transcript] = [sh81_5, 0]
                    elif group == "Proximal":
                        ctrl_1_dictionary[transcript] = [0, ctrl_1]
                        ctrl_2_dictionary[transcript] = [0, ctrl_2]
                        ctrl_3_dictionary[transcript] = [0, ctrl_3]
                        ctrl_4_dictionary[transcript] = [0, ctrl_4]
                        ctrl_5_dictionary[transcript] = [0, ctrl_5]
                        sh81_1_dictionary[transcript] = [0, sh81_1]
                        sh81_2_dictionary[transcript] = [0, sh81_2]
                        sh81_3_dictionary[transcript] = [0, sh81_3]
                        sh81_4_dictionary[transcript] = [0, sh81_4]
                        sh81_5_dictionary[transcript] = [0, sh81_5]
                elif transcript in ctrl_1_dictionary:
                    if group == "Distal":
                        ctrl_1_dictionary[transcript][0] = ctrl_1
                        ctrl_2_dictionary[transcript][0] = ctrl_2
                        ctrl_3_dictionary[transcript][0] = ctrl_3
                        ctrl_4_dictionary[transcript][0] = ctrl_4
                        ctrl_5_dictionary[transcript][0] = ctrl_5
                        sh81_1_dictionary[transcript][0] = sh81_1
                        sh81_2_dictionary[transcript][0] = sh81_2
                        sh81_3_dictionary[transcript][0] = sh81_3
                        sh81_4_dictionary[transcript][0] = sh81_4
                        sh81_5_dictionary[transcript][0] = sh81_5
                    elif group == "Proximal":
                        ctrl_1_dictionary[transcript][1] = ctrl_1
                        ctrl_2_dictionary[transcript][1] = ctrl_2
                        ctrl_3_dictionary[transcript][1] = ctrl_3
                        ctrl_4_dictionary[transcript][1] = ctrl_4
                        ctrl_5_dictionary[transcript][1] = ctrl_5
                        sh81_1_dictionary[transcript][1] = sh81_1
                        sh81_2_dictionary[transcript][1] = sh81_2
                        sh81_3_dictionary[transcript][1] = sh81_3
                        sh81_4_dictionary[transcript][1] = sh81_4
                        sh81_5_dictionary[transcript][1] = sh81_5
    return [ctrl_1_dictionary, ctrl_2_dictionary, ctrl_3_dictionary, ctrl_4_dictionary, ctrl_5_dictionary, sh81_1_dictionary, sh81_2_dictionary, sh81_3_dictionary, sh81_4_dictionary, sh81_5_dictionary, motif_count_dictionary]

def process_samples(sample_list, motifs):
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
    sample_dataframes = []
    normalized_read_dataframes = []
    sample_names = ["Ctrl_1", "Ctrl_2", "Ctrl_3", "Ctrl_4", "Ctrl_5", "Sh81_1", "Sh81_2", "Sh81_3", "Sh81_4", "Sh81_5"]
    sample_dictionaries = [ctrl_1_dictionary, ctrl_2_dictionary, ctrl_3_dictionary, ctrl_4_dictionary, ctrl_5_dictionary, sh81_1_dictionary, sh81_2_dictionary, sh81_3_dictionary, sh81_4_dictionary, sh81_5_dictionary]
    count = 0
    for sample in sample_list:
        dist_name = "Reads_" + str(sample_names[count]) + "_Distal"
        prox_name = "Reads_" + str(sample_names[count]) + "_Proximal"
        normalized_counts = pandas.DataFrame(sample.items(), columns = ["Transcripts", "Reads"])
        normalized_counts[[dist_name, prox_name]] = pandas.DataFrame(normalized_counts.Reads.tolist(), index = normalized_counts.index)
        del normalized_counts["Reads"]
        normalized_read_dataframes.append(normalized_counts)
        sample_dataframes.append(calculate_ratio(sample_dictionaries[count], sample, sample_names[count]))
        count += 1
    final_read_dataframe = reduce(lambda left, right: pandas.merge(left,right,on="Transcripts"), normalized_read_dataframes)
    final_dataframe = reduce(lambda left, right: pandas.merge(left,right,on="Transcripts"), sample_dataframes)
    motif_counts = pandas.DataFrame(motifs.items())
    motif_counts.columns = ["Transcripts", "Counts"]
    motif_counts[["Distal", "Proximal"]] = pandas.DataFrame(motif_counts.Counts.tolist(), index = motif_counts.index)
    motif_counts_split = motif_counts[["Transcripts", "Distal", "Proximal"]]
    motif_counts_split.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_3_motifs_normalized_total_read_count_REDO/motif_counts_split.csv", index = False)
    final_dataframe = final_dataframe.set_index("Transcripts")
    final_dataframe = final_dataframe[(final_dataframe.T != 0.0).any()]
    final_dataframe.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_3_motifs_normalized_total_read_count_REDO/featurecount_ratio_table_corrected.csv", index = True)
    final_read_dataframe = final_read_dataframe.set_index("Transcripts")
    final_read_dataframe.to_csv("/home/jboom/lumc-work-storage/project_271/coverage_three_prime_utr/featurecount_3_motifs_normalized_total_read_count_REDO/featurecount_normalized_read_counts.csv", index = True)

def calculate_ratio(sample_dic, sample, sample_name):
    for item in sample:
        if float(sample[item][0]) == 0 and float(sample[item][1]) == 0:
            sample_dic[item] = ""
        elif float(sample[item][0]) == 0 and float(sample[item][1]) > 0:
            sample_dic[item] = "P"
        elif float(sample[item][0]) > 0 and float(sample[item][1]) == 0:
            sample_dic[item] = "D"
        else:
            ratio = float(sample[item][0]) / float(sample[item][1])
            sample_dic[item] = ratio
    second_column = "Ratio_" + sample_name
    dataframe = pandas.DataFrame(list(sample_dic.items()), columns = ["Transcripts", second_column])
    return dataframe

def parse_argvs():
    """
    The parse_argvs function:
    """
    description = "A python package for processing motif groups."
    parser = argparse.ArgumentParser(
        prog="calculate_ratios",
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
        "-v", "--version", action="version", version="%(prog)s [0.1]"
    )
    argvs = parser.parse_args()
    return argvs

def main():
    """
    The main function:
    """
    user_arguments = parse_argvs()
    first_process = process_table(user_arguments.input_file)
    sample_list = first_process[:10]
    motifs = first_process[10]
    process_samples(sample_list, motifs)

if __name__ == "__main__":
    main()

"""
Additional information:
"""
