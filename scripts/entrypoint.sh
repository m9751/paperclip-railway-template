#!/bin/sh
set -e
# When Railway mounts a volume at /paperclip it is often not writable by the node user.
# Create dirs Paperclip needs and ensure the whole tree is owned by node.
mkdir -p /paperclip/instances/default/logs
chown -R node:node /paperclip
# Ensure env reflects non-root user so Claude Code doesn't block --dangerously-skip-permissions
export USER=node
export HOME=/home/node
export LOGNAME=node
exec gosu node "$@"
