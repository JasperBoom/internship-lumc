# Samples:
* 21 samples of 21 different tissues
* 1  sample of amplified library
* 1  sample of naive library

# Interesting sequences:
* Reads start with: CCTTTAGTGGTACCTTTCTATTCTCACTCT
  Reverse complement of this sequence is: AGAGTGAGAATAGAAAGGTACCACTAAAGG
* Reads end with:   GGTGGAGGT
  Reverse complement of this sequence is: ACCTCCACC
* Interesting area is 7 times: NNK NNK NNK NNK NNK NNK NNK
  This interesting area is between the above mentioned sequences.

* Sample 24:
  Total reads = 1020244
  CCTTTAGTGGTACCTTTCTATTCTCACTCT = 679087
  GGTGGAGGT = 724115
  CCTTTAGTGGTACCTTTCTATTCTCACTCT & GGTGGAGGT = 667527

# Details of NNK area:
* All Ks should be either "G" or "T".
* The length of this area is 21 nucleotides long.
* This area should be translated into proteins (aminoacids).
* TAG should be a Glutamine.

# Test set:
01: AAGTCTCATCCTCCGCTGCTG *KSHPPLL*

02: *Missing CCTTTAGTGGTACCTTTCTATTCTCACTCT*

03: GTGCTTGCTCAGTCGGTGCCT *VLAQSVP*

04: GAGCCGTTGCGGACGTTTCGG *EPLRTFR*

05: GAGCCATTGCGGACGTTTCGG *Has a A on position 6*

06: *Missing GGTGGAGGT*

07: GGTGCTTGCTCAGTCGGTGCCT *Is longer than 21 nucleotides*

08: GNGCCGTTGCGGACGTTTCGG *Contains a N*

09: GAGCCGTTGCGGACGTTTCGG *EPLRTFR*

10: TGCTTGCTCAGTCGGTGCCT *Is shorter than 21 nucleotides*

11: CATCAGGGGGCTTGGTCTTCG *HQGAWSS*

# Further filtering:
* Check which peptides have a count of > 2,34 in sample 45.
* Remove the peptides above from all other samples.
* Keep track how many peptides are removed using the above method.
* Calculate the percentages of removed peptides per sample.
* Top 10000 per sample, sorted on high to low.
* Combine all samples into one table, include all peptides.

# Visualization:
* First plot:
  Een punt plot van een aantal samples. 3 groepen:
  24 t/m 30 - 31 t/m 37 - 38 t/m 44.
  Groepeer de peptide op hun count.
  Dus als peptide A, D en F een count van 10 hebben krijg je een groep:
  Count 10 == 3.
  B en C zijn dan count 100, dus:
  Count 100 == 2.
  En E heeft een count van 1000:
  Count 1000 == 1.
  Deze groepen dan per sample maken.
  En dan uitzetten in een plot.
  Dus op de X-as zet ik de 3, 2 en 1.
  En op de y-as zet ik de counts. Dus van 0 t/m 1000 in dit geval.
* Second plot:
  Visualizatie van de verschillen tussen de samples.
  Daarbij moet er gewicht worden gehangen aan de counts van de peptides.
