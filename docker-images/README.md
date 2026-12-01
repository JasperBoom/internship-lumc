# Internship LUMC docker-images
This directory holds ten Dockerfiles from the internship at the Sequencing
Analysis Support Core (SASC) of the Leiden University Medical Center (LUMC).
They follow the layout `<software>/<version>/Dockerfile` and cover Krona
2.7.1, TALON 4.1, 4.2, 4.4, 4.4.1, 4.4.2 and 5.0, and TranscriptClean 1.0.7,
1.0.8 and 2.0.2. Every Dockerfile names SASC as the maintainer and has a
`LABEL` block with the software name, version, summary, home page,
documentation and licence.

The labels describe Krona as a set of scripts that create Krona charts from
several tools and from text and XML files, TALON as a Python program that
identifies known and novel genes and isoforms in long read transcriptome
data sets, and TranscriptClean as a Python program that corrects mismatches,
microindels and noncanonical splice junctions in long reads mapped to the
genome. The TALON 5.0 label calls TALON a Python package that identifies and
quantifies the genes and isoforms.

## Image Overview
Software        | Version                                   | Base image                                     | Purpose And Notes
--------------- | ----------------------------------------- | ---------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------
Krona           | [2.7.1](krona/2.7.1/Dockerfile)           | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install Krona 2.7.1 with Conda and<br>`curl` with `apt-get`; run<br>`ktUpdateTaxonomy.sh`.
TALON           | [4.1](talon/4.1/Dockerfile)               | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install TALON 4.1 from the GitHub<br>zip file with `python3` and<br>`pathlib2` 2.3.4.
TALON           | [4.2](talon/4.2/Dockerfile)               | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install TALON 4.2 from the GitHub<br>zip file with `python3`,<br>`pathlib` 1.0.1, `pathlib2` 2.3.4<br>and `pandas` 0.25.1.
TALON           | [4.4](talon/4.4/Dockerfile)               | python:3.7-slim                                | Install TALON 4.4 with `pip`; pin<br>`pybedtools` 0.8.0, `pandas`<br>0.25.3 and `numpy` 1.17.3.
TALON           | [4.4.1](talon/4.4.1/Dockerfile)           | python:3.7-slim                                | Install TALON 4.4.1 with `pip`; pin<br>`pybedtools` 0.8.0, `pandas`<br>0.25.3 and `numpy` 1.17.3.
TALON           | [4.4.2](talon/4.4.2/Dockerfile)           | python:3.7-slim                                | Install TALON 4.4.2 with `pip`; pin<br>`pybedtools` 0.8.1, `pandas`<br>0.25.3 and `numpy` 1.18.1.
TALON           | [5.0](talon/5.0/Dockerfile)               | python:3.7-slim                                | Install TALON 5.0 with `pip` from<br>the `mortazavilab` archive; pin<br>`pybedtools` 0.8.1, `pandas`<br>0.25.3 and `numpy` 1.18.2.
TranscriptClean | [1.0.7](transcriptclean/1.0.7/Dockerfile) | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install TranscriptClean 1.0.7; pin<br>`pybedtools` 0.8.0, `pyfasta` 0.5.2,<br>`numpy` 1.16.04 and Conda<br>`bedtools` 2.28.0.
TranscriptClean | [1.0.8](transcriptclean/1.0.8/Dockerfile) | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install TranscriptClean 1.0.8; pin<br>`pybedtools` 0.8.0, `pyfasta` 0.5.2,<br>`numpy` 1.16.5 and Conda<br>`bedtools` 2.29.0.
TranscriptClean | [2.0.2](transcriptclean/2.0.2/Dockerfile) | biocontainers/<br>biocontainers:<br>v1.0.0_cv5 | Install TranscriptClean 2.0.2 with<br>Conda; pin Python 3.7,<br>`pybedtools` 0.8.0, `pyfasta` 0.5.2,<br>`numpy` 1.17.2, `bedtools` 2.29.0<br>and `samtools` 1.9.

## Requirements And Usage
Each `<software>/<version>/` folder holds only its Dockerfile. No Dockerfile
copies local files into the image: the base image, the `apt-get` packages, the
Python and Conda packages and the tool itself are downloaded while the image
is built. Krona comes from Bioconda, TALON and TranscriptClean from GitHub
archives. Only the Python and Conda packages named in the table are pinned;
the `apt-get` packages are not. The Krona image installs `curl`, the TALON 4.1
and 4.2 images install `python3` and `python3-pip`, the TALON 4.4 to 5.0
images install `build-essential`, `zlib1g-dev`, `libbz2-dev`, `liblzma-dev`,
`git` and `bedtools`, and the TranscriptClean images install `bc`,
`libbz2-dev` and `liblzma-dev`.

The Dockerfiles do not record how the images were built, which names or tags
they were given or where they were published.

## Notes
- The `LABEL version` is `1` in every Dockerfile except TALON 4.2 (`2`) and
  TALON 4.4 (`3`). The files do not record what it counts.
- The Krona, TALON 4.1, TALON 4.2 and TranscriptClean images start from
  `biocontainers/biocontainers:v1.0.0_cv5`. They install as `root` and end
  with `USER biodocker` and `WORKDIR /data/`. The TALON images that start
  from `python:3.7-slim` have no `USER` or `WORKDIR` line.
- In the TALON 4.1, TALON 4.2 and TranscriptClean images, `sed` adds a
  shebang line to the scripts and `ln -s` links them into `/usr/bin` without
  the `.py` or `.sh` extension. A closing comment lists the new names. TALON
  4.1 links six scripts, TALON 4.2 eight, TranscriptClean 1.0.7 and 1.0.8
  five and TranscriptClean 2.0.2 three.
- TALON 4.4, 4.4.1 and 4.4.2 install an archive of `dewyman/TALON` with
  `pip`. TALON 5.0 installs an archive of `mortazavilab/TALON`, which its
  labels name as the home page. These four Dockerfiles end with a comment that
  `talon_generate_report` does not work because of R dependencies.
- TranscriptClean 2.0.2 installs Python 3.7 and all its packages with Conda
  and runs `conda update --all` before and after the installation.
  TranscriptClean 1.0.7 and 1.0.8 install the Python packages with `pip` and
  use Conda only for `bedtools`.
- The software inside the images is third-party. The labels give BSD as the
  licence of Krona and MIT as the licence of TALON and TranscriptClean.
  Third-party materials remain subject to their own terms; see
  [LICENSE.md](../LICENSE.md).

--------------------

Copyright 2019-2026 Jasper Boom. All rights reserved. See LICENSE.md.