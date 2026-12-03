#!/usr/bin/env bash
# Refuse to continue if any file in this repo looks like it contains a secret.
# Runs from sync.sh and as a git pre-commit hook. Exit 1 = something found.
set -uo pipefail
cd "$(dirname "$(readlink -f "$0")")"

patterns=(
    'gh[pousr]_[A-Za-z0-9]{36}'                       # GitHub tokens
    'github_pat_[A-Za-z0-9_]{22,}'                    # GitHub fine-grained tokens
    'sk-ant-[A-Za-z0-9_-]{20,}'                       # Anthropic
    'sk-(proj-)?[A-Za-z0-9_-]{32,}'                   # OpenAI
    'AKIA[0-9A-Z]{16}'                                # AWS access key
    'AIza[0-9A-Za-z_-]{35}'                           # Google API key
    'xox[abprs]-[A-Za-z0-9-]{10,}'                    # Slack
    '-----BEGIN [A-Z ]*PRIVATE KEY-----'              # private keys
    '(api[_-]?key|token|secret|passw(or)?d)[A-Za-z_]*["'"'"']?[[:space:]]*[:=][[:space:]]*["'"'"']?[A-Za-z0-9_/+.-]{16,}'  # KEY=longvalue
)
regex=$(IFS='|'; echo "${patterns[*]}")

hits=$(find . -path ./.git -prune -o -type f -print0 | xargs -0 grep -nIiE -- "$regex" 2>/dev/null)
if [[ -n "$hits" ]]; then
    echo "✗ Possible secret found — not continuing:" >&2
    echo "$hits" | sed 's/^/    /' >&2
    echo "  Move it to ~/.secrets (not tracked) and try again." >&2
    exit 1
fi
echo "✓ no secrets found"
