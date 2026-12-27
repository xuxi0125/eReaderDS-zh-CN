#!/bin/sh
# Ports menu entry for the standalone eReaderDS Simplified Chinese edition.
PORTS_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P) || exit 1
exec /bin/bash "$PORTS_DIR/eReaderDS-ZH/launch.sh" "$@"
