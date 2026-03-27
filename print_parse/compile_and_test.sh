#!/usr/bin/env bash
# debug (-e: exit on command error; -u: unset vars are errors; -x: trace mode)
set -eux 

# check required arguments provided
if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <bisonFile.y> <flexFile.l> <testFile.txt>"
    exit 1
fi

# set arguments to variables
bisonFile=$1
flexFile=$2
testFile=$3


# program proper

bison -dy "$bisonFile" -Wcounterexamples

flex "$flexFile"

gcc lex.yy.c y.tab.c -lm -o "print_parse.out"

./print_parse.out < "$testFile"