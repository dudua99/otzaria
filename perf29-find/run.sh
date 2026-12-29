#!/bin/bash
# usage: run.sh <worktree> <out.tsv> [reps] [top]
cd "$1" && export PATH=~/flutter/bin:$PATH
FV_DB=/tmp/w/lib/seforim.db FV_Q=/tmp/w/fv/letters.txt FV_OUT="$2" FV_REP=${3:-3} FV_TOP=${4:-200} flutter test test/fv/fv_letters_test.dart > "$2.log" 2>&1
echo "EXIT $?" >> "$2.log"
