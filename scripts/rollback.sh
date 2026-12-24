#!/bin/sh
# usage: rollback.sh environment-directory. Goes back to the release before the current one.
set -eu
ENVDIR=${1:?usage: rollback.sh environment-directory}
if [ ! -f "$ENVDIR/history" ] || [ "$(wc -l < "$ENVDIR/history")" -lt 2 ]; then
  echo "There is no earlier release to go back to."; exit 1
fi
sed '$d' "$ENVDIR/history" > "$ENVDIR/history.new"
mv "$ENVDIR/history.new" "$ENVDIR/history"
tail -n 1 "$ENVDIR/history" > "$ENVDIR/CURRENT"
echo "Current release is now $(cat "$ENVDIR/CURRENT")"
