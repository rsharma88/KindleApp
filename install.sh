#!/bin/sh
# Downloads the original kindle-trmnl project and adds the changes in patches/.
# Usage: ./install.sh [folder]      (default: ~/kindle-trmnl)
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
DEST=${1:-$HOME/kindle-trmnl}
BASE=e9cba26  # the version these patches were made for
if [ -e "$DEST" ]; then
    echo "$DEST already exists. Choose another folder: ./install.sh <folder>" >&2
    exit 1
fi
git clone --quiet https://github.com/kairothq/kindle-trmnl "$DEST"
cd "$DEST"
git checkout --quiet -b kindle-app "$BASE"
for p in "$HERE"/patches/*.patch; do
    git apply --index "$p"
    echo "Added $(basename "$p")"
done
echo "Ready in $DEST. Start it with: python3 $DEST/scripts/start_server.py"
