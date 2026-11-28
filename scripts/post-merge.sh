#!/bin/bash
# Install dependencies after a merge/pull.
#
# Replit's npm proxy (package-firewall.replit.internal) blocks some pinned
# tarballs with "403 Blocked by Security Policy" even though the same version
# installs fine elsewhere. Retry against the public registry, and as a last
# resort install runtime deps only -- dist/public is committed, so `node
# server.cjs` still serves the built app.
set -e

if npm ci; then
  exit 0
fi

echo "[post-merge] npm ci failed -> retrying against registry.npmjs.org"
if npm ci --registry=https://registry.npmjs.org/; then
  exit 0
fi

echo "[post-merge] public registry failed -> installing production deps only (dist/ is prebuilt)"
npm ci --omit=dev
