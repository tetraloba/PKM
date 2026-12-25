#!/bin/bash
subcmd="${1:-help}"
shift || true

usage() {
    cat <<'EOF'
usage: pkm <sub-command> [args...]
sub-commands:
    create
    delete
    add
    pull
    commit
    push
    help
EOF
}

case "$subcmd" in
    create|c) pkm-create "$@" ;;
    delete|d) pkm-delete "$@" ;;
    help|-h|--help) usage ;;
    *)
        echo "sub command '${subcmd}' not found." >&2
        usage >&2
        return 1
        ;;
esac
