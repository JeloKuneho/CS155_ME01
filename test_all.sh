#!/usr/bin/env bash
# debug (-e: exit on command error; -u: unset vars are errors;)
set -eu 


echo "# Test Case 1"
echo "## Calculator Output"
./calculator/calculator.out < test_case_1.txt
echo "## Print Parse Tree"
./print_parse/print_parse.out < test_case_1.txt


echo "# Test Case 2"
echo "## Calculator Output"
./calculator/calculator.out < test_case_2.txt
echo "## Print Parse Tree"
./print_parse/print_parse.out < test_case_2.txt