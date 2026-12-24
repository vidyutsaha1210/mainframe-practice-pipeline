#!/bin/sh
set -eu
mkdir -p build
cobc -x -I copy -o build/PAYCALC src/PAYCALC.cbl
