#!/bin/bash
set -euo pipefail

if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

cd "${CLAUDE_PROJECT_DIR:-/home/user/GitNexus}"

# Root monorepo devDependencies (prettier, eslint, husky)
npm install

# Shared types package — must be built before gitnexus can reference it
cd gitnexus-shared
npm install
npm run build
cd ..

# Core CLI/MCP package — postinstall builds vendor tree-sitter parsers
cd gitnexus
npm install
npm run build
cd ..

# Web UI
cd gitnexus-web
npm install
cd ..
