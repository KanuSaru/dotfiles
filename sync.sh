#!/usr/bin/env bash
# Copy the current machine's Kanu config INTO this repo (run before committing).
set -euo pipefail
cd "$(dirname "$0")"
grep -vE '^\s*(#|$)' files.txt | while read -r p; do
    if [[ "$p" == */ ]]; then
        mkdir -p "home/$p"
        rsync -a --delete "$HOME/$p" "home/$p"
    else
        mkdir -p "home/$(dirname "$p")"
        cp -p "$HOME/$p" "home/$p"
    fi
    echo "synced  ~/$p"
done

# Stop here if anything looks like a secret
./check-secrets.sh
