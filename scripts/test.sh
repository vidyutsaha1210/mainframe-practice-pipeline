#!/bin/sh
set -eu
build/PAYCALC > build/actual.txt
diff -u tests/expected.txt build/actual.txt && echo "TEST PASSED"
