#!/usr/bin/env bash

vt decompose WES.multisample.final.vcf -o WES.multisample.decomposed.vcf

#stats: no. variants                 : 8469142
#       no. biallelic variants       : 8316122
#       no. multiallelic variants    : 153020
#
#       no. additional biallelics    : 178194
#       total no. of biallelics      : 8647336

vt normalize WES.multisample.decomposed.vcf -r reference.fa -o WES.multisample.normalized.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0

vt normalize WES.multisample.decomposed.vcf -r reference.fa | vt uniq - -o WES.multisample.normalized.uniq.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0
#
#stats: total number of observed variants   8647336
#       total number of unique variants     8647336

vt normalize WES.multisample.decomposed.vcf -r reference.fa -f "~VARIANT_CONTAINS_N" -o WES.multisample.normalized.noN.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0

vt decompose -s WES.multisample.final.vcf -o WES.multisample.decomposed.splitoption.vcf
#stats: no. variants                 : 8469142
#       no. biallelic variants       : 8316122
#       no. multiallelic variants    : 153020
#
#       no. additional biallelics    : 178194
#       total no. of biallelics      : 8647336

vt normalize WES.multisample.decomposed.splitoption.vcf -r reference.fa -o WES.multisample.splitoption.normalized.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0

vt normalize WES.multisample.decomposed.splitoption.vcf -r reference.fa | vt uniq - -o WES.multisample.splitoption.normalized.uniq.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0
#
#stats: total number of observed variants   8647336
#       total number of unique variants     8647336

vt normalize WES.multisample.decomposed.splitoption.vcf -r reference.fa -f "~VARIANT_CONTAINS_N" -o WES.multisample.splitoption.normalized.noN.vcf
#stats: biallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 79394
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. biallelic normalized           : 79394
#
#       multiallelic
#          no. left trimmed                      : 0
#          no. right trimmed                     : 0
#          no. left and right trimmed            : 0
#          no. right trimmed and left aligned    : 0
#          no. left aligned                      : 0
#
#       total no. multiallelic normalized        : 0
#
#       total no. variants normalized            : 79394
#       total no. variants observed              : 8647336
#       total no. reference observed             : 0
