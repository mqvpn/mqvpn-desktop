#!/bin/bash
# Checks that the deb carries the mqvpn engine and its service: check-deb.sh <deb>
set -eu
[ "$#" -eq 1 ] && [ -f "$1" ] || { echo "expected one deb, got: $*" >&2; exit 1; }
list=$(dpkg-deb -c "$1")
e=usr/lib/mqvpn-desktop/engine
unit=usr/lib/systemd/system/mqvpn-desktop.service
grep -E "engine|systemd" <<<"$list" || true
has() { awk -v f="$1" -v mode="$2" '($NF == f || $NF == "./" f) && $1 ~ mode { ok = 1 } END { exit !ok }' <<<"$list"; }
has "$e/mqvpn" '^-rwxr-xr-x' || { echo "missing or not executable: $e/mqvpn"; exit 1; }
for f in "$e/desktop.conf" "$e/LICENSE" "$e/NOTICE" "$unit"; do has "$f" '^-' || { echo "missing: $f"; exit 1; }; done
# the unit starts the engine this deb carries
text=$(dpkg-deb --fsys-tarfile "$1" | tar -xO --wildcards "*$unit")
grep -qxF "ExecStart=/$e/mqvpn --config /$e/desktop.conf" <<<"$text" || { echo "unexpected ExecStart:"; grep ExecStart <<<"$text" || true; exit 1; }
# no mqvpn package is needed, and the unit an older mqvpn deb installed is taken over
depends=$(dpkg-deb -f "$1" Depends)
if grep -qE '(^|, )mqvpn( |,|$)' <<<"$depends"; then echo "Depends names mqvpn: $depends"; exit 1; fi
grep -qF 'mqvpn (<<' <<<"$(dpkg-deb -f "$1" Replaces)" || { echo "Replaces lacks mqvpn (<< ...)"; exit 1; }
echo "ok: $1"
