#!/usr/bin/env bash

#comm sigGenes-C3-HE-3to7-cubicRegression.sorted.csv sigGenes-C3-HE-3to7-polynomial.sorted.csv > C3-HE-3to7-cubicRegression-vs-polynomial.txt

#comm sigGenes-C3-HE-7to12-cubicRegression.sorted.csv sigGenes-C3-HE-7to12-polynomial.sorted.csv > C3-HE-7to12-cubicRegression-vs-polynomial.txt

#comm sigGenes-C3-HE-cubicRegression.sorted.csv sigGenes-C3-HE-polynomial.sorted.csv > C3-HE-cubicRegression-vs-polynomial.txt

#comm sigGenes-C3-WT-3to7-cubicRegression.sorted.csv sigGenes-C3-WT-3to7-polynomial.sorted.csv > C3-WT-3to7-cubicRegression-vs-polynomial.txt

#comm sigGenes-C3-WT-7to12-cubicRegression.sorted.csv sigGenes-C3-WT-7to12-polynomial.sorted.csv > C3-WT-7to12-cubicRegression-vs-polynomial.txt

#comm sigGenes-C3-WT-cubicRegression.sorted.csv sigGenes-C3-WT-polynomial.sorted.csv > C3-WT-cubicRegression-vs-polynomial.txt

comm -3 sigGenes-C3-HE-3to7-cubicRegression.sorted.csv sigGenes-C3-HE-3to7-polynomial.sorted.csv > C3-HE-3to7-cubicRegression-vs-polynomial.difference.txt

comm -3 sigGenes-C3-HE-7to12-cubicRegression.sorted.csv sigGenes-C3-HE-7to12-polynomial.sorted.csv > C3-HE-7to12-cubicRegression-vs-polynomial.difference.txt

comm -3 sigGenes-C3-HE-cubicRegression.sorted.csv sigGenes-C3-HE-polynomial.sorted.csv > C3-HE-cubicRegression-vs-polynomial.difference.txt

comm -3 sigGenes-C3-WT-3to7-cubicRegression.sorted.csv sigGenes-C3-WT-3to7-polynomial.sorted.csv > C3-WT-3to7-cubicRegression-vs-polynomial.difference.txt

comm -3 sigGenes-C3-WT-7to12-cubicRegression.sorted.csv sigGenes-C3-WT-7to12-polynomial.sorted.csv > C3-WT-7to12-cubicRegression-vs-polynomial.difference.txt

comm -3 sigGenes-C3-WT-cubicRegression.sorted.csv sigGenes-C3-WT-polynomial.sorted.csv > C3-WT-cubicRegression-vs-polynomial.difference.txt
