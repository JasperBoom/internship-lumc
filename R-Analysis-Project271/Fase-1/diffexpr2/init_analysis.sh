#!/bin/bash

SELF_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
REMOTE_URL="$(cd $SELF_DIR; git config --get remote.origin.url )"

PROJECT_DIR=$1

if [ ! -d "$PROJECT_DIR" ]; then
  echo "'$PROJECT_DIR' directory does not exist in current path"
  exit 1;
fi

ANALYSIS_DIR=$PROJECT_DIR/analysis
if [ ! -d "$ANALYSIS_DIR" ]; then
  echo "'$ANALYSIS_DIR' directory does not exist in current path"
  exit 1;
fi

DIFFEXP_ANALYSIS_DIR=$ANALYSIS_DIR/10_diffexpr
if [ -d "$DIFFEXP_ANALYSIS_DIR" ]; then
  echo "'$DIFFEXP_ANALYSIS_DIR' directory already exists in current path"
  #exit 1;
fi
mkdir -p $DIFFEXP_ANALYSIS_DIR

( 
  cd $DIFFEXP_ANALYSIS_DIR
  git submodule init
  git submodule add "$REMOTE_URL" diffexpr2
  cp diffexpr2/analysis_template.Rmd analysis.Rmd
  cp diffexpr2/diffexpr.Rproj analysis.Rproj
)

