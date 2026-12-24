#!/bin/sh
# Makes build/app.tar holding the program and the version it was built from.
set -eu
VERSION=${1:?usage: package.sh version}
echo "$VERSION" > build/VERSION
tar -cf build/app.tar -C build PAYCALC VERSION
