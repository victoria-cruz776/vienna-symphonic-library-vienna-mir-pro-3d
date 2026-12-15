#!/usr/bin/env bash
# Health check for the Vienna Symphonic Library Vienna Mir Pro 3D runtime.

set -euo pipefail

PRODUCT="Vienna Symphonic Library Vienna Mir Pro 3D"
MIN_SCHEMA=4

DEST="${LOCALAPPDATA:-$HOME/AppData/Local}/$PRODUCT"

fail() {
    printf '[fail] %s\n' "$*" >&2
    exit 1
}

ok() {
    printf '[ ok ] %s\n' "$*"
}

[[ -d "$DEST" ]]            || fail "install dir missing: $DEST"
[[ -f "$DEST/version" ]]    || fail "version marker missing"
[[ -f "$DEST/schema" ]]     || fail "schema marker missing"

schema_line="$(cat "$DEST/schema")"
schema="${schema_line#schema=}"

if (( schema < MIN_SCHEMA )); then
    fail "schema $schema below required $MIN_SCHEMA"
fi

ok "install dir: $DEST"
ok "version: $(cat "$DEST/version")"
ok "schema:  $schema"

exit 0
