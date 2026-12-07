#!/usr/bin/env bash
# Checks every entry: a valid name, a git Source, only known keys.
set -u
cd "$(dirname "$0")"
fail=0
for f in packages/*; do
    name=${f#packages/}
    [[ $name =~ ^[A-Za-z_][A-Za-z0-9_-]*$ ]] || { echo "$f: '$name' is not a package name"; fail=1; }
    grep -qE '^Source: (https://|git@|ssh://)\S+$' "$f" || { echo "$f: needs 'Source: <git URL>'"; fail=1; }
    bad=$(grep -vE '^(Source|Description): |^#|^$' "$f")
    [ -z "$bad" ] || { echo "$f: unknown line: $bad"; fail=1; }
done
[ $fail -eq 0 ] && echo "registry: ok"
exit $fail
