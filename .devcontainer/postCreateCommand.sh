#!/bin/sh
set -eu

# Only wd sets WD_WORKSPACE, and what is in its workspace directory stays when the container is recreated
if [ -n "${WD_WORKSPACE:-}" ]; then
  auth="/workspaces/$WD_WORKSPACE/.wd/auth"
  mkdir -p "$auth/claude"
  ln -sfnT "$auth/claude" "$CLAUDE_CONFIG_DIR"
fi
