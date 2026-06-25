#!/usr/bin/env bash
# SessionEnd hook: stop the memsearch watch singleton.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/common.sh"

( run_maintenance ) </dev/null &>/dev/null &

stop_watch
cleanup_stale_index_pid

exit 0
