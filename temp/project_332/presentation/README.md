# Intro:
Good morning everyone.

I will be presenting some results Leon and I have on a project for Kees Fluiter
from KG. Along with a description of our approach.

# Project background:
Like I said, this project is from Kees Fluiter at KG, together with Frank Baas.
It involves two mouse lines, C3 and C22, which are used to study neurogenic
disorders.
We have the RNA-seq data from both the wild type and disease type in both of
these mouse lines.
The data is comprised of a set of 5 time points.
These are, 3 weeks, 5, 7, 9 and 12 weeks, basically adults.
In total we have 45 samples which had UMIs included for deduplication.

For the first processing of the samples we use our BioWDL RNAseq pipeline.

# The RNAseq pipeline:
This pipeline uses the fastq files as input and requires the pipeline settings.
These pipelines settings include things like the reference genome,
gene annotation and specific file indexes.

We run our pipelines using broad institute's Cromwell. Which basically takes
care of submitting all the different steps and tools as jobs to SHARK,
making sure each jobs gets the required resources.

The pipeline itself consists out of roughly these 5 green steps. This is the
most basic form of the pipeline. We have a number of extra features we did not
use in this particular project. Options like doing variant calling.

* The first step is basic quality control using FastQC & CutAdapt.
* After this we do alignment of the reads against the reference genome, using
  in our case, STAR, but HISAT2 is also a option.
* We do expression quantification to generate the count table using
  HTSeq-count.
* And we gather all metrics from the QC and alignment and such using MultiQC,
  which generates a nice complete report.
* One last step, which has not been integrated yet,
  is generating the annotation file which is needed for further downstream
  analysis

For standard DGE analysis, a former intern, now colleague developed a
Rshiny app.

# Rshiny app:
This app has been presented before, but I will go through it a bit.
As input it requires the count table from HTSeq, the annotation file I just
mentioned and a design matrix, which is basically the samplesheet.

We can explore a multitude of plots from here on.

We can check the raw data and see some QC.
We can run the analysis and check PCAs' and a list of differentially expressed
genes.
And there is options for enrichment analysis.

All of these results and plots can be extracted into multiple formats.

You can run DGE analysis from EdgeR, DSEQ2 and LIMMA. Which are Rmarkdown
scripts, run in the background.

# Project results:
For this particular project, most of the analysis in R was written by Roula.
I simply made some small adjustments and reran the scripts.
Except for the EdgeR time course analysis.

We have 4 types of results.

The first is from standard DGE analysis, which is similar to what we can
do with the Rshiny app.

Second we have a comparison based on the time points. In which we
use week 3 as a baseline.

We have third analysis that compares the slopes between time points and groups.

And lastly a separate analysis using EdgeR's time course manual.

Anything you want to add here Leon? Or shall I show some results on GitLab?
