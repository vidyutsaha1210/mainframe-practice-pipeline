#!/bin/sh
# usage: deploy.sh environment-directory. Keeps every release and records which one is current.
set -eu
ENVDIR=${1:?usage: deploy.sh environment-directory}
VERSION=$(cat build/VERSION)
mkdir -p "$ENVDIR/releases/$VERSION"
tar -xf build/app.tar -C "$ENVDIR/releases/$VERSION"
if [ "$(tail -n 1 "$ENVDIR/history" 2>/dev/null)" != "$VERSION" ]; then echo "$VERSION" >> "$ENVDIR/history"; fi
echo "$VERSION" > "$ENVDIR/CURRENT"
echo "Deployed $VERSION"
